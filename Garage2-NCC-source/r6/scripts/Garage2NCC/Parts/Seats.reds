module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Seats {

  public static func MeshBase() -> Int32 { return 1000000; }

  public static func MeshPathOf(idx: Int32) -> String {
    let m: array<String> = NCC_SeatData.Meshes();
    if idx < 0 || idx >= ArraySize(m) { return ""; }
    return m[idx];
  }

  private static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }

  private static func HasComp(veh: wref<VehicleObject>, comp: String) -> Bool {
    return IsDefined(veh) && IsDefined(veh.FindComponentByName(StringToName(comp)) as MeshComponent);
  }

  public static func RowsFor(veh: wref<VehicleObject>, recordId: String) -> array<String> {
    let all: array<String> = NCC_SeatData.Rows(NCC_PartsEngine.ModelKey(recordId));
    let badKeys: array<String>;
    for r in all {
      if !NCC_Seats.HasComp(veh, NCC_Seats.Field(r, 4)) { ArrayPush(badKeys, NCC_Seats.Field(r, 0)); }
    }
    let out: array<String>;
    for r2 in all {
      if !NCC_PartsEngine.ArrayContainsStr(badKeys, NCC_Seats.Field(r2, 0)) { ArrayPush(out, r2); }
    }
    return out;
  }

  public static func BuildSeatsMenu(veh: wref<VehicleObject>, recordId: String,
                                    const origs: script_ref<array<NCC_OrigCompState>>,
                                    const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let rows: array<String> = NCC_Seats.RowsFor(veh, recordId);
    if ArraySize(rows) == 0 { return null; }
    let keys: array<String>;
    let labels: array<String>;
    let slots: array<String>;
    let factory: array<String>;
    for r in rows {
      let k: String = NCC_Seats.Field(r, 0);
      if !NCC_PartsEngine.ArrayContainsStr(keys, k) { ArrayPush(keys, k); ArrayPush(labels, NCC_Seats.Field(r, 1)); }
      ArrayPush(slots, NCC_Seats.Field(r, 4));
      let hides: array<String> = StrSplit(NCC_Seats.Field(r, 3), ",");
      for h in hides {
        if NotEquals(h, "") && !NCC_PartsEngine.ArrayContainsStr(factory, h) && NCC_Seats.HasComp(veh, h) { ArrayPush(factory, h); }
      }
    }
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);
    let base: Int32 = NCC_Seats.MeshBase();

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "xseats";
    root.label = "Seats";
    root.desc = "Front seats out of another car, bolted to this car's rails at the factory seat's height.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Interior;

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "xseat_factory";
    fac.label = "Factory Seats";
    fac.sub = "As the car came";
    fac.kind = NCC_ItemKind.PartSwap;
    fac.camPreset = NCC_CamPreset.Interior;
    fac.isStock = true;
    for s in slots {
      let hp: NCC_PartPatch;
      hp.compName = s;
      hp.meshIdx = -1;
      hp.meshPath = "";
      hp.hideComp = true;
      ArrayPush(fac.patches, hp);
    }
    for f in factory {
      let sp: NCC_PartPatch;
      sp.compName = f;
      sp.meshIdx = -2;
      sp.showOnly = true;
      ArrayPush(fac.patches, sp);
    }
    ArrayPush(root.children, fac);

    let fittedLabel: String = "";
    let i: Int32 = 0;
    while i < ArraySize(keys) {
      let key: String = keys[i];
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "xseat_" + key;
      it.label = labels[i] + " Seats";
      it.sub = "Pair, driver + passenger";
      it.desc = "The " + labels[i] + "'s front seats, refitted to this car's floor.";
      it.kind = NCC_ItemKind.PartSwap;
      it.camPreset = NCC_CamPreset.Interior;
      it.price = NCC_Pricing.Round50(3500.0 * tier);
      it.ownedKey = "seat|" + key;
      let allOn: Bool = true;
      for r2 in rows {
        let slot: String = NCC_Seats.Field(r2, 4);
        let p: NCC_PartPatch;
        p.compName = slot;
        if Equals(NCC_Seats.Field(r2, 0), key) {
          let mi: Int32 = StringToInt(NCC_Seats.Field(r2, 5), -1);
          p.meshIdx = base + mi;
          p.meshPath = NCC_Seats.MeshPathOf(mi);
          p.meshApp = NCC_Seats.Field(r2, 6);
          let hid: Bool = false;
          if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, slot, hid), p.meshPath) || hid { allOn = false; }
        } else {
          p.meshIdx = -1;
          p.meshPath = "";
          p.hideComp = true;
        }
        ArrayPush(it.patches, p);
      }
      for f2 in factory {
        let fp: NCC_PartPatch;
        fp.compName = f2;
        fp.meshIdx = -1;
        fp.hideComp = true;
        ArrayPush(it.patches, fp);
      }
      it.installed = allOn;
      if allOn { fittedLabel = labels[i]; }
      ArrayPush(root.children, it);
      i += 1;
    }
    fac.installed = Equals(fittedLabel, "");
    root.sub = Equals(fittedLabel, "") ? IntToString(ArraySize(keys)) + " seat sets" : fittedLabel + " seats fitted";
    return root;
  }

  private static func TrimMeshIdx(const meshes: script_ref<array<String>>, path: String) -> Int32 {
    let lp: String = StrLower(path);
    let i: Int32 = 0;
    let m: array<String> = Deref(meshes);
    while i < ArraySize(m) {
      if Equals(m[i], lp) { return i; }
      i += 1;
    }
    return -1;
  }

  private static func TrimExact(const exact: script_ref<array<String>>, idx: Int32, app: String) -> Bool {
    let e: array<String> = Deref(exact);
    if idx < 0 || idx >= ArraySize(e) { return false; }
    let row: String = e[idx];
    return NCC_PartsEngine.ArrayContainsStr(StrSplit(row, ";"), Equals(app, "") ? "default" : app);
  }

  public static func TrimComps(veh: wref<VehicleObject>, recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                               const saved: script_ref<NCC_SavedCar>, out apps: array<String>, out paths: array<String>,
                               out ok: Bool) -> array<String> {
    let meshes: array<String> = NCC_TrimData.Meshes();
    let exact: array<String> = NCC_TrimData.ExactApps();
    let comps: array<String>;
    ArrayClear(apps);
    ArrayClear(paths);
    ok = true;
    for o in Deref(origs) {
      if !o.wasEmpty && !NCC_PartsEngine.ArrayContainsStr(comps, o.compName) {
        let hid: Bool = false;
        let sp: String = NCC_PartsEngine.GetSavedPartPath(saved, o.compName, hid);
        let path: String = o.meshPath;
        let app: String = NameToString(o.meshApp);
        let swapped: Bool = NotEquals(sp, "") && NotEquals(StrLower(sp), StrLower(o.meshPath));
        if swapped {

          path = sp;
          app = NCC_Stitch.SwapApp(sp);
        }
        let mi: Int32 = NotEquals(app, "") && !hid ? NCC_Seats.TrimMeshIdx(meshes, path) : -1;
        if mi >= 0 {
          if NCC_Seats.TrimExact(exact, mi, app) {
            ArrayPush(comps, o.compName);
            ArrayPush(apps, Equals(app, "") ? "default" : app);
            ArrayPush(paths, path);
          } else if !swapped {
            ok = false;
          }
        }
      }
    }
    let rows: array<String> = NCC_Seats.RowsFor(veh, recordId);
    for r in rows {
      let slot: String = NCC_Seats.Field(r, 4);
      let hid2: Bool = false;
      let spath: String = NCC_PartsEngine.GetSavedPartPath(saved, slot, hid2);
      let sapp: String = NCC_Seats.Field(r, 6);
      let si: Int32 = !hid2 && NotEquals(spath, "") ? NCC_Seats.TrimMeshIdx(meshes, spath) : -1;
      if si >= 0 && !NCC_PartsEngine.ArrayContainsStr(comps, slot) && NCC_Seats.TrimExact(exact, si, sapp) {
        ArrayPush(comps, slot);
        ArrayPush(apps, Equals(sapp, "") ? "default" : sapp);
        ArrayPush(paths, spath);
      }
    }
    return comps;
  }

  public static func MeshHashHasTrimApp(meshHash: Uint64, app: String) -> Bool {
    let trim: String = NCC_Stitch.TrimOf(app);
    if meshHash == 0ul || !Equals(trim, app) { return false; }
    let known: Bool = false;
    for t in NCC_TrimData.Trims() {
      if Equals(NCC_Seats.Field(t, 0), app) { known = true; }
    }
    if !known { return false; }
    for m in NCC_TrimData.Meshes() {
      if ResRef.GetHash(ResRef.FromString(m)) == meshHash { return true; }
    }
    return false;
  }

  public static func BuildTrimsMenu(veh: wref<VehicleObject>, recordId: String,
                                    const origs: script_ref<array<NCC_OrigCompState>>,
                                    const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let apps: array<String>;
    let paths: array<String>;
    let exactOk: Bool = true;
    let comps: array<String> = NCC_Seats.TrimComps(veh, recordId, origs, saved, apps, paths, exactOk);
    if ArraySize(comps) == 0 || !exactOk { return null; }

    let keys: array<String>;
    let curTrim: String = "";
    let ki: Int32 = 0;
    while ki < ArraySize(comps) {
      let sa: String = NCC_Bodywork.SavedPaintOf(saved, comps[ki]);
      ArrayPush(keys, NCC_Stitch.StitchKeyOf(sa));
      let tr: String = NCC_Stitch.TrimOf(sa);
      if NotEquals(tr, "") { curTrim = tr; }
      ki += 1;
    }
    let trims: array<String> = NCC_TrimData.Trims();
    if ArraySize(trims) == 0 { return null; }
    let own: String = NCC_PartsEngine.ModelKey(recordId);
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "xtrims";
    root.label = "Leather From Other Cars";
    root.desc = "Re-hide the seats, cabin and steering wheel in another maker's leather. Your thread colour, plastics and carpet stay.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Interior;

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "xtrim_factory";
    fac.label = "Factory Leather";
    fac.sub = "As the car came";
    fac.kind = NCC_ItemKind.PartPaint;
    fac.camPreset = NCC_CamPreset.Interior;
    fac.isStock = true;
    let i: Int32 = 0;
    while i < ArraySize(comps) {
      let fp: NCC_PartPatch;
      fp.compName = comps[i];
      fp.meshIdx = -1;
      fp.meshApp = NCC_Stitch.Compose(paths[i], keys[i], "", apps[i]);
      ArrayPush(fac.patches, fp);
      i += 1;
    }
    fac.installed = Equals(curTrim, "");
    ArrayPush(root.children, fac);

    for t in trims {
      let app: String = NCC_Seats.Field(t, 0);
      if NotEquals(NCC_Seats.Field(t, 2), own) {
        let it: ref<NCC_MenuItem> = new NCC_MenuItem();
        it.id = "xtrim_" + app;
        it.label = NCC_Seats.Field(t, 1);
        it.sub = "Seats, cabin + wheel leather";
        it.kind = NCC_ItemKind.PartPaint;
        it.camPreset = NCC_CamPreset.Interior;
        it.price = NCC_Pricing.Round50(2200.0 * tier);
        it.ownedKey = "xtrim|" + app;
        let pj: Int32 = 0;
        while pj < ArraySize(comps) {
          let p: NCC_PartPatch;
          p.compName = comps[pj];
          p.meshIdx = -1;
          p.meshApp = NCC_Stitch.Compose(paths[pj], keys[pj], app, apps[pj]);
          ArrayPush(it.patches, p);
          pj += 1;
        }
        it.installed = Equals(curTrim, app);
        ArrayPush(root.children, it);
      }
    }
    root.sub = IntToString(ArraySize(root.children) - 1) + " leathers";
    return ArraySize(root.children) >= 2 ? root : null;
  }
}
