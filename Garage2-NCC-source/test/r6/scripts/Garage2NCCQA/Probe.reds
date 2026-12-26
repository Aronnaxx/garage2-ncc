module Garage2NCCQA

import Garage2NCC.*
import NightCityCustoms.*
import VehicleCore.*
import VehicleCore.Internal.*
import VehicleCore.Schema.*
import Garage.*
import Garage.Data.*
import Garage.Services.*
import Garage.Economy.*
import Garage.World.*
import Garage.Aftermarket.*
import Garage.Vehicle.*
import Garage.UI.*

// Test-only guard for public NCC and Lab. Reject an unrelated game lock.
@addMethod(SaveLocksManager)
public func NccGarageHasTestLock() -> Bool {
  return ArrayContains(this.m_saveLocks, n"NCCTest");
}

// Temporary dev project, never included in the installable zip.
public class NccGarageQA extends ScriptableSystem {
  private let car: wref<VehicleObject>;
  private let parts: ref<GarageParts>;
  private let fit: ref<NccGarageFit>;
  private let tested: array<String>;
  private let slots: array<CName>;
  private let cursor: Int32;
  private let started: Bool;
  private let checked: Int32;
  private let failed: Int32;
  private let patches: Int32;
  private let changes: Int32;

  public func Safe() -> Bool {
    let s = NCC_System.Get(this.GetGameInstance());
    let locks = GameInstance.GetScriptableSystemsContainer(this.GetGameInstance()).Get(n"SaveLocksManager") as SaveLocksManager;
    return IsDefined(s) && IsDefined(locks) && locks.NccGarageHasTestLock() && s.IsTestSavingLocked();
  }

  public func Registry() -> String {
    let count = 0;
    let errors = "";
    for e in VehicleRegistry.Get().Entries() {
      if IsDefined(e.car as NccGarageCar) {
        count += 1;
        if !e.status.registered || e.status.IsBroken() || !IsDefined(TweakDBInterface.GetVehicleRecord(e.car.schema.recordId)) {
          errors += "|" + NameToString(e.status.id);
        }
      }
    }
    return IntToString(count) + "|" + ToString(IsDefined(GarageSystem.Get().Addon(n"aftermarket") as NccAftermarket)) + errors;
  }

  public func HasTemplate(record: TweakDBID) -> Bool {
    let entry = TweakDBInterface.GetVehicleRecord(record);
    return IsDefined(entry) && GameInstance.GetResourceDepot().ResourceExists(entry.EntityTemplatePath());
  }

  public func Open(v: ref<VehicleObject>) -> Bool {
    return this.Safe() && GaragePopup.Open(v, GarageSystem.Get().Data().GetLocation(n"sunset_auto"));
  }

  private func Count(id: CName) -> Int32 {
    let choices = this.parts.Choices(id);
    let category = this.fit.schema.GetCategory(id);
    if !IsDefined(category) { return -1000000; }
    for choice in choices {
      if !category.HasChoice(choice.id) { return -1000000; }
    }
    return ArraySize(choices) - 1;
  }

  public func Start(v: ref<VehicleObject>) -> String {
    if !this.Safe() || !IsDefined(v) || !v.IsAttached() { return "unsafe"; }
    if this.started || GarageSystem.Get().IsGarageOpen() { return "busy"; }
    let loc = GarageSystem.Get().Data().GetLocation(n"sunset_auto");
    if !IsDefined(loc) || !IsDefined(AftermarketAddon.Parts()) { return "offline"; }
    let visit = GarageVisit.Make(loc, v, null);
    if !NccGarageCar.Prepare(visit) { return "no-fit"; }
    this.parts = new GarageParts();
    if !this.parts.Begin(visit) { return "begin"; }
    this.car = v;
    this.fit = v.nccGarageFit;
    this.cursor = 0;
    this.checked = 0;
    this.failed = 0;
    this.patches = 0;
    this.changes = 0;
    ArrayClear(this.tested);
    ArrayClear(this.slots);
    let n = 0;
    for section in this.parts.Sections() {
      for cat in this.parts.CategoriesIn(section) {
        if cat.isFolder {
          for child in this.parts.CategoriesInFolder(cat.id) { n += this.Count(child.id); }
        } else { n += this.Count(cat.id); }
      }
    }
    this.started = true;
    let components = v.GetComponents();
    return "ready|" + NameToString(this.fit.schema.id) + "|" + this.fit.model + "|" + NameToString(v.GetCurrentAppearanceName()) + "|" + IntToString(ArraySize(this.fit.schema.categories)) + "|" + IntToString(ArraySize(this.fit.options)) + "|" + IntToString(n) + "|" + IntToString(ArraySize(this.fit.rejected)) + "|" + IntToString(ArraySize(components));
  }

  private func Check(p: NCC_PartPatch, stock: Bool) -> String {
    let c = this.car.FindComponentByName(StringToName(p.compName));
    if !IsDefined(c) { return "missing"; }
    if stock || p.restoreFactory {
      let i = this.fit.Capture(this.car, p.compName);
      if i < 0 { return "no-original"; }
      let o: NCC_OrigCompState = this.fit.original[i];
      if NotEquals(c.IsEnabled(), o.wasEnabled) { return "enabled"; }
      if o.toggleOnly { return ""; }
      if NCC_PartsEngine.MeshCompHash(c) != ResRef.GetHash(o.meshRes) { return "resource"; }
      if NotEquals(NCC_PartsEngine.MeshCompApp(c), o.meshApp) { return "appearance"; }
      if NCC_PartsEngine.MeshCompChunkMask(c) != o.chunkMask { return "mask"; }
      let m = c as MeshComponent;
      if IsDefined(m) && o.hasVisualScale {
        if Vector4.Distance(m.GetLocalPosition(), o.origLocalPos) > 0.001 { return "position"; }
        let s = m.visualScale;
        if AbsF(s.X-o.origVisualScale.X) > 0.001 || AbsF(s.Y-o.origVisualScale.Y) > 0.001 || AbsF(s.Z-o.origVisualScale.Z) > 0.001 { return "scale"; }
      }
      return "";
    }
    if !NCC_Livery.IsPartPatch(p) && !p.paintOnly && !p.toggleLight {
      if NotEquals(NCC_PartsEngine.MeshCompApp(c), StringToName(p.meshApp)) { return "paint"; }
      return "";
    }
    if Equals(c.IsEnabled(), p.hideComp) { return "toggle"; }
    if p.hideComp || p.showOnly || p.toggleLight { return ""; }
    if !p.paintOnly && NCC_PartsEngine.MeshCompHash(c) != ResRef.GetHash(ResRef.FromString(p.meshPath)) { return "mesh"; }
    let app = Equals(p.meshApp, "") ? "default" : p.meshApp;
    if !p.paintOnly { app = NCC_BareAppData.Fix(p.meshPath, app); }
    if NotEquals(NCC_PartsEngine.MeshCompApp(c), StringToName(app)) { return "material"; }
    if p.chunkMask != 0ul && NCC_PartsEngine.MeshCompChunkMask(c) != p.chunkMask { return "chunks"; }
    if this.fit.Baked(p) {
      let fitted = c as MeshComponent;
      if !IsDefined(fitted) { return "no-mesh"; }
      let pos = fitted.GetLocalPosition();
      let size = fitted.visualScale;
      let rot = fitted.GetLocalOrientation();
      if AbsF(pos.X) + AbsF(pos.Y) + AbsF(pos.Z) > 0.001 { return "fitted-position"; }
      if AbsF(size.X - 1.0) + AbsF(size.Y - 1.0) + AbsF(size.Z - 1.0) > 0.001 { return "fitted-scale"; }
      if AbsF(rot.i) + AbsF(rot.j) + AbsF(rot.k) > 0.001 { return "fitted-rotation"; }
    }
    return "";
  }

  private func Kit(o: ref<NccGarageOption>) -> ref<NccGarageOption> {
    if !o.isPaint || !NCC_BoltPaint.IsSlot(o.patches[0].compName) { return null; }
    for candidate in this.fit.options {
      if !candidate.isPaint {
        for p in candidate.patches {
          if !p.hideComp && NotEquals(p.meshPath, "") && Equals(p.compName, o.patches[0].compName) {
            return candidate;
          }
        }
      }
    }
    return null;
  }

  private func Test(o: ref<NccGarageOption>) -> String {
    let kit = this.Kit(o);
    let count = 1;
    if IsDefined(kit) {
      this.parts.AddPick(this.parts.Assess(kit.slot, kit.id));
      count = 2;
    }
    let ok = this.parts.Preview(o.slot, o.id);
    let errors = "";
    if !ok || ArraySize(this.fit.rendered) != count || this.fit.rendered[count-1] != o || ArraySize(this.fit.errors) > 0 {
      errors += " preview";
    }
    let seen: array<String>;
    let changed = false;
    let i = ArraySize(o.patches);
    while i > 0 {
      i -= 1;
      let p: NCC_PartPatch = o.patches[i];
      let mount = o.isPaint && NCC_BoltPaint.IsSlot(p.compName);
      let empty = mount && NCC_PartsEngine.MeshCompHash(this.car.FindComponentByName(StringToName(p.compName))) == 0ul;
      if !empty && !ArrayContains(seen, p.compName) {
        ArrayPush(seen, p.compName);
        let issue = this.Check(p, false);
        if NotEquals(issue, "") { errors += " " + p.compName + "/" + issue; }
        if NotEquals(this.Check(p, true), "") { changed = true; }
        this.patches += 1;
        if !ArrayContains(this.tested, p.compName) { ArrayPush(this.tested, p.compName); }
      }
    }
    if ArraySize(seen) == 0 { errors += " no-target"; }
    if changed { this.changes += 1; }
    let left = this.parts.LeaveSlot(o.slot);
    if IsDefined(kit) {
      this.parts.ClearCart();
      for p in kit.patches {
        let issue = this.Check(p, true);
        if NotEquals(issue, "") { errors += " " + p.compName + "/kit-" + issue; }
      }
    }
    let remaining = VehicleCoreApi.PreviewedCategories(this.fit.schema.id);
    if !left { errors += " leave"; }
    if ArraySize(this.fit.rendered) > 0 { errors += " still-fitted"; }
    if ArraySize(remaining) > 0 { errors += " preview-left"; }
    for p in o.patches {
      let issue = this.Check(p, true);
      if NotEquals(issue, "") { errors += " " + p.compName + "/reset-" + issue; }
    }
    this.checked += 1;
    if NotEquals(errors, "") { this.failed += 1; }
    return (changed ? "+" : "=") + NameToString(o.slot) + "/" + NameToString(o.id) + errors;
  }

  public func Run(limit: Int32, all: Bool) -> String {
    if !this.Safe() || !this.started || !IsDefined(this.car) || this.fit != this.car.nccGarageFit { return "unsafe"; }
    let log = "";
    let end = this.checked + limit;
    while this.cursor < ArraySize(this.fit.options) && this.checked < end {
      let o = this.fit.options[this.cursor];
      let needed = all || !ArrayContains(this.slots, o.slot) || Equals(o.slot, n"ng_uni_wing") || Equals(o.slot, n"ng_uni_skirt");
      if !needed {
        for p in o.patches { if !ArrayContains(this.tested, p.compName) { needed = true; } }
      }
      if needed {
        if !ArrayContains(this.slots, o.slot) { ArrayPush(this.slots, o.slot); }
        log += "\n" + this.Test(o);
      }
      this.cursor += 1;
    }
    return IntToString(this.cursor) + "|" + IntToString(this.checked) + "|" + IntToString(this.failed) + "|" + IntToString(this.patches) + "|" + IntToString(ArraySize(this.tested)) + "|" + IntToString(this.changes) + "|" + IntToString(ArraySize(this.slots)) + log;
  }

  public func Finish() -> Bool {
    if IsDefined(this.parts) { this.parts.End(); }
    this.parts = null;
    this.started = false;
    this.car = null;
    this.fit = null;
    return true;
  }
}
