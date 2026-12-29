module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Livery {

  public static func ZoneOf(compName: String, withRims: Bool) -> String {
    let n: String = StrLower(compName);
    let cat: String = NCC_PartsEngine.Categorise(compName);
    if NCC_BoltPaint.IsSlot(compName) { return ""; }
    if Equals(cat, "wheels") {
      return (withRims && NCC_Bodywork.CompInPaintZone(compName, "rims")) ? "rims" : "";
    }
    if StrContains(n, "sticker") || StrContains(n, "number") || StrContains(n, "stripe") || StrContains(n, "light") || StrContains(n, "lamp") { return ""; }
    if Equals(cat, "bonnet") { return "hood"; }
    if Equals(cat, "boot") { return "trunk"; }
    if Equals(cat, "bumpers") { return NCC_PartsEngine.IsFrontBumper(compName) ? "bumper_f" : "bumper_b"; }
    if Equals(cat, "doors") {
      if StrContains(n, "_fl") { return "door_l"; }
      if StrContains(n, "_fr") { return "door_r"; }
      if StrContains(n, "_bl") || StrContains(n, "_br") || StrContains(n, "_rl") || StrContains(n, "_rr") { return "doors_rear"; }
      return "doors";
    }
    if Equals(cat, "mirrors") { return "mirrors"; }
    if Equals(cat, "aero") { return "aero"; }
    if Equals(cat, "roof") { return "roof"; }
    if Equals(cat, "body") || Equals(cat, "fuel") { return "body"; }
    return "";
  }

  public static func ParentZone(z: String) -> String {
    if Equals(z, "door_l") || Equals(z, "door_r") || Equals(z, "doors_rear") { return "doors"; }
    if Equals(z, "bumper_f") || Equals(z, "bumper_b") { return "bumpers"; }
    if Equals(z, "body") || Equals(z, "rims") || Equals(z, "") { return ""; }
    return "body";
  }

  public static func ResolveZone(zones: array<String>, apps: array<String>, zone: String) -> String {
    let z: String = zone;
    let guard: Int32 = 0;
    while NotEquals(z, "") && guard < 4 {
      let i: Int32 = 0;
      while i < ArraySize(zones) {
        if Equals(zones[i], z) { return apps[i]; }
        i += 1;
      }
      z = NCC_Livery.ParentZone(z);
      guard += 1;
    }
    return "";
  }

  public static func MeshHasLiveryApp(recordId: String, h: Uint64, app: String) -> Bool {
    if h == 0ul || Equals(app, "") { return false; }
    let raw: String = NCC_LiveryData.MeshApps(NCC_PartsEngine.ModelKey(recordId), h);
    if Equals(raw, "") { return false; }
    for a in StrSplit(raw, ";") { if Equals(a, app) { return true; } }
    return false;
  }

  private static func FactoryHex(veh: wref<VehicleObject>, recordId: String, compName: String, app: String) -> String {
    let rows: array<NCC_PaintRow> = NCC_Bodywork.PaintRowsFor(veh, recordId, compName);
    for r in rows { if Equals(r.app, app) { return r.hex; } }
    return "";
  }

  private static func ZoneShare(z: String) -> Float {
    if Equals(z, "body") { return 0.70; }
    if Equals(z, "doors") { return 0.30; }
    if Equals(z, "hood") { return 0.20; }
    if Equals(z, "trunk") || Equals(z, "roof") || Equals(z, "bumpers") { return 0.15; }
    if Equals(z, "door_l") || Equals(z, "door_r") || Equals(z, "doors_rear") || Equals(z, "aero") { return 0.12; }
    if Equals(z, "rims") { return 0.40; }
    if Equals(z, "bumper_f") || Equals(z, "bumper_b") { return 0.08; }
    return 0.05;
  }

  public static func IsPartPatch(p: NCC_PartPatch) -> Bool {
    return p.showOnly || p.hideComp || p.meshIdx != -1 || NotEquals(p.meshPath, "");
  }

  public static func PreviewPatch(veh: wref<VehicleObject>, p: NCC_PartPatch) -> Void {
    if p.paintOnly || NCC_Livery.IsPartPatch(p) { NCC_PartsEngine.ApplyPatchToVehicle(veh, p); }
    else { NCC_Bodywork.ApplyPaintToComp(veh, p.compName, p.meshApp); }
  }

  private static func Targets(const origs: script_ref<array<NCC_OrigCompState>>, withRims: Bool) -> array<String> {
    let out: array<String>;
    let o: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(o) {
      let oc: NCC_OrigCompState = o[i];
      if !oc.wasEmpty && oc.wasEnabled && NotEquals(NCC_Livery.ZoneOf(oc.compName, withRims), "")
         && !NCC_PartsEngine.ArrayContainsStr(out, oc.compName) {
        ArrayPush(out, oc.compName);
      }
      i += 1;
    }
    return out;
  }

  public static func Has(targets: array<String>, avail: array<String>, comp: String, app: String) -> Bool {
    let i: Int32 = 0;
    while i < ArraySize(targets) && i < ArraySize(avail) {
      if Equals(targets[i], comp) { return StrContains(avail[i], ";" + app + ";"); }
      i += 1;
    }
    return false;
  }

  private static func Avail(veh: wref<VehicleObject>, recordId: String, targets: array<String>) -> array<String> {
    let out: array<String>;
    let mk: String = NCC_PartsEngine.ModelKey(recordId);
    let i: Int32 = 0;
    while i < ArraySize(targets) {
      let comp: String = targets[i];
      let acc: String = ";";
      let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, comp);
      if h != 0ul {
        let rows: array<NCC_PaintRow> = NCC_Bodywork.ParsePaintRows(NCC_Bodywork.RawPaintRows(recordId, h));
        for r in rows { acc += r.app + ";"; }
        let lv: String = NCC_LiveryData.MeshApps(mk, h);
        if NotEquals(lv, "") { acc += lv + ";"; }
      }
      ArrayPush(out, acc);
      i += 1;
    }
    return out;
  }

  private static func AddSchemePatches(targets: array<String>, avail: array<String>,
                                       exactComps: array<String>, exactApps: array<String>,
                                       zones: array<String>, apps: array<String>, withRims: Bool,
                                       const saved: script_ref<NCC_SavedCar>, it: ref<NCC_MenuItem>, out allSaved: Bool) -> Int32 {
    let n: Int32 = 0;
    allSaved = true;
    let i: Int32 = 0;
    while i < ArraySize(targets) {
      let comp: String = targets[i];
      let app: String = "";
      let k: Int32 = 0;
      while k < ArraySize(exactComps) {
        if Equals(exactComps[k], comp) { app = exactApps[k]; break; }
        k += 1;
      }
      if Equals(app, "") { app = NCC_Livery.ResolveZone(zones, apps, NCC_Livery.ZoneOf(comp, withRims)); }
      if NotEquals(app, "") && i < ArraySize(avail) && StrContains(avail[i], ";" + app + ";") {
        let p: NCC_PartPatch;
        p.compName = comp;
        p.meshIdx = -1;
        p.meshApp = app;
        ArrayPush(it.patches, p);
        if !Equals(NCC_Bodywork.SavedPaintOf(saved, comp), app) { allSaved = false; }
        n += 1;
      }
      i += 1;
    }
    if n == 0 { allSaved = false; }
    return n;
  }

  private static func StickerPatch(compName: String, lookApp: String, const origs: script_ref<array<NCC_OrigCompState>>,
                                   const catalog: script_ref<array<NCC_CatalogLookEntry>>, out p: NCC_PartPatch) -> Bool {
    p.compName = compName;
    let cl: array<NCC_CatalogLookEntry> = Deref(catalog);
    let li: Int32 = 0;
    while li < ArraySize(cl) {
      let look: NCC_CatalogLookEntry = cl[li];
      if Equals(look.skinApp, lookApp) {
        let i: Int32 = 0;
        while i < ArraySize(look.compNames) {
          if Equals(look.compNames[i], compName) && NotEquals(look.meshPaths[i], "") {
            p.meshIdx = look.meshIdxs[i];
            p.meshPath = look.meshPaths[i];
            p.meshApp = look.meshApps[i];
            p.chunkMask = (i < ArraySize(look.masks)) ? look.masks[i] : 0ul;
            return true;
          }
          i += 1;
        }
      }
      li += 1;
    }
    let o: array<NCC_OrigCompState> = Deref(origs);
    for oc in o {
      if Equals(oc.compName, compName) && !oc.wasEmpty {
        p.meshIdx = -1;
        p.meshPath = "";
        p.meshApp = NameToString(oc.meshApp);
        p.showOnly = true;
        return true;
      }
    }
    li = 0;
    while li < ArraySize(cl) {
      let look2: NCC_CatalogLookEntry = cl[li];
      let j: Int32 = 0;
      while j < ArraySize(look2.compNames) {
        if Equals(look2.compNames[j], compName) && NotEquals(look2.meshPaths[j], "") {
          p.meshIdx = look2.meshIdxs[j];
          p.meshPath = look2.meshPaths[j];
          p.meshApp = look2.meshApps[j];
          p.chunkMask = (j < ArraySize(look2.masks)) ? look2.masks[j] : 0ul;
          return true;
        }
        j += 1;
      }
      li += 1;
    }
    return false;
  }

  private static func NewItem(id: String, label: String, sub: String, desc: String) -> ref<NCC_MenuItem> {
    let it: ref<NCC_MenuItem> = new NCC_MenuItem();
    it.id = id;
    it.label = label;
    it.sub = sub;
    it.desc = desc;
    it.kind = NCC_ItemKind.PartPaint;
    it.camPreset = NCC_CamPreset.Overview;
    return it;
  }

  private static func NewTab(id: String, label: String, desc: String) -> ref<NCC_MenuItem> {
    let t: ref<NCC_MenuItem> = new NCC_MenuItem();
    t.id = id;
    t.label = label;
    t.desc = desc;
    t.kind = NCC_ItemKind.Submenu;
    t.camPreset = NCC_CamPreset.Overview;
    return t;
  }

  public static func BuildLiveryMenu(gi: GameInstance, veh: wref<VehicleObject>, recordId: String,
                                     const origs: script_ref<array<NCC_OrigCompState>>,
                                     const catalog: script_ref<array<NCC_CatalogLookEntry>>,
                                     const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if !IsDefined(veh) { return null; }
    let targets: array<String> = NCC_Livery.Targets(origs, false);
    if ArraySize(targets) == 0 { return null; }
    let avail: array<String> = NCC_Livery.Avail(veh, recordId, targets);
    let root: ref<NCC_MenuItem> = NCC_Livery.NewTab("livery", "Livery",
      "Factory liveries of the line-up, curated two-tone schemes, and your own saved schemes. Your parts stay on.");

    let fac: ref<NCC_MenuItem> = NCC_Livery.FactoryTab(veh, recordId, targets, avail, origs, catalog, saved, "L");
    if IsDefined(fac) { ArrayPush(root.children, fac); }
    let col: ref<NCC_MenuItem> = NCC_Livery.FactoryTab(veh, recordId, targets, avail, origs, catalog, saved, "F");
    if IsDefined(col) { ArrayPush(root.children, col); }
    let pre: ref<NCC_MenuItem> = NCC_Livery.PresetTab(recordId, targets, avail, saved);
    if IsDefined(pre) { ArrayPush(root.children, pre); }

    if ArraySize(root.children) == 0 { return null; }
    root.sub = IntToString(ArraySize(root.children)) + " collections  //  liveries, presets, saved schemes";
    return root;
  }

  private static func FactoryTab(veh: wref<VehicleObject>, recordId: String, targets: array<String>, avail: array<String>,
                                 const origs: script_ref<array<NCC_OrigCompState>>,
                                 const catalog: script_ref<array<NCC_CatalogLookEntry>>,
                                 const saved: script_ref<NCC_SavedCar>, kind: String) -> ref<NCC_MenuItem> {
    let raw: String = NCC_LiveryData.Looks(NCC_PartsEngine.ModelKey(recordId));
    if Equals(raw, "") { return null; }
    let isLiv: Bool = Equals(kind, "L");
    let tab: ref<NCC_MenuItem> = NCC_Livery.NewTab(isLiv ? "livery_tab_factory" : "livery_tab_colours",
      isLiv ? "Factory Liveries" : "Factory Colours",
      isLiv ? "Gang, race and story liveries of this model, with their decals." : "Every factory paint scheme of this model, whole car at once.");
    let price: Int32 = NCC_Pricing.PartPrice(recordId, "paint_skin", false);
    let curApp: String = NameToString(veh.GetCurrentAppearanceName());
    let o: array<NCC_OrigCompState> = Deref(origs);

    let stickersOn: array<String>;
    for oc in o {
      if !oc.wasEmpty && oc.wasEnabled && Equals(NCC_PartsEngine.Categorise(oc.compName), "stickers") { ArrayPush(stickersOn, oc.compName); }
    }

    if isLiv {

      let st: ref<NCC_MenuItem> = NCC_Livery.NewItem("livery_factory", "Factory Livery", "As this look came", "Restore the factory paint and decals of every panel.");
      st.isStock = true;
      let anyMod: Bool = false;
      for tc in targets {
        let oapp: String = "";
        for oc in o { if Equals(oc.compName, tc) { oapp = NameToString(oc.meshApp); } }
        let lapp: String = NCC_Livery.LookAppFor(raw, curApp, tc);
        let app: String = (NotEquals(lapp, "") && NCC_Livery.Has(targets, avail, tc, lapp)) ? lapp : oapp;
        if NotEquals(app, "") {
          let p: NCC_PartPatch;
          p.compName = tc;
          p.meshIdx = -1;
          p.meshApp = app;
          ArrayPush(st.patches, p);
          if NotEquals(NCC_Bodywork.SavedPaintOf(saved, tc), "") { anyMod = true; }
        }
      }
      for oc in o {
        if Equals(NCC_PartsEngine.Categorise(oc.compName), "stickers") {
          let sp: NCC_PartPatch;
          sp.compName = oc.compName;
          sp.meshIdx = -1;
          sp.meshPath = oc.meshPath;
          sp.meshApp = NameToString(oc.meshApp);
          sp.hideComp = oc.wasEmpty || !oc.wasEnabled;

          sp.showOnly = !sp.hideComp && Equals(oc.meshPath, "");
          ArrayPush(st.patches, sp);
        }
      }
      st.installed = !anyMod;
      ArrayPush(tab.children, st);
    }

    let rows: array<String> = StrSplit(raw, ";");
    let r: Int32 = 0;
    while r < ArraySize(rows) {
      let f: array<String> = StrSplit(rows[r], "|");

      if ArraySize(f) >= 5 && Equals(f[2], kind) && NotEquals(f[0], curApp) {
        let lookApp: String = f[0];
        let label: String = f[1];
        let exactComps: array<String>;
        let exactApps: array<String>;
        let zones: array<String>;
        let zoneComps: array<String>;
        let apps: array<String>;
        for pair in StrSplit(f[3], ",") {
          let kv: array<String> = StrSplit(pair, "=");
          if ArraySize(kv) == 2 {
            ArrayPush(exactComps, kv[0]);
            ArrayPush(exactApps, kv[1]);
            let z: String = NCC_Livery.ZoneOf(kv[0], false);
            if NotEquals(z, "") {
              let zi: Int32 = -1;
              let q: Int32 = 0;
              while q < ArraySize(zones) { if Equals(zones[q], z) { zi = q; } q += 1; }
              if zi < 0 {
                ArrayPush(zones, z); ArrayPush(zoneComps, kv[0]); ArrayPush(apps, kv[1]);
              } else {

                let held: String = zoneComps[zi];
                if StrBeginsWith(StrLower(kv[0]), "body") && !StrBeginsWith(StrLower(held), "body") {
                  zoneComps[zi] = kv[0]; apps[zi] = kv[1];
                }
              }
            }
          }
        }
        let it: ref<NCC_MenuItem> = NCC_Livery.NewItem("livery_" + lookApp, label, "", "");
        let allSaved: Bool = false;
        let n: Int32 = NCC_Livery.AddSchemePatches(targets, avail, exactComps, exactApps, zones, apps, false, saved, it, allSaved);

        if n >= 2 && n * 2 >= ArraySize(targets) {
          let nDecals: Int32 = 0;
          let want: array<String>;
          if NotEquals(f[4], "") { want = StrSplit(f[4], ","); }
          for sname in want {
            let sp: NCC_PartPatch;
            if NCC_Livery.StickerPatch(sname, lookApp, origs, catalog, sp) {
              ArrayPush(it.patches, sp);
              nDecals += 1;
            }
          }
          for son in stickersOn {
            if !ArrayContains(want, son) {
              let hp: NCC_PartPatch;
              hp.compName = son;
              hp.meshIdx = -1;
              hp.hideComp = true;
              ArrayPush(it.patches, hp);
            }
          }
          let bodyApp: String = NCC_Livery.ResolveZone(zones, apps, "body");
          let hex: String = "";
          for tc in targets {
            if Equals(hex, "") && Equals(NCC_Livery.ZoneOf(tc, false), "body") { hex = NCC_Livery.FactoryHex(veh, recordId, tc, bodyApp); }
          }
          it.sub = (NotEquals(hex, "") ? "#" + StrUpper(hex) + "  //  " : "") + IntToString(n) + "/" + IntToString(ArraySize(targets)) + " panels"
            + (nDecals > 0 ? "  //  " + IntToString(nDecals) + " decals" : "");
          it.desc = label + (isLiv ? " livery" : " factory scheme") + " on the body panels this car has. Your parts stay on; painting a panel later overrides it there.";
          it.badge = isLiv ? "LIVERY" : "FACTORY";
          it.price = isLiv ? price : NCC_Pricing.Round50(Cast<Float>(price) * 0.75);
          it.ownedKey = "livery|" + lookApp;
          it.installed = allSaved && Equals(lookApp, NCC_Livery.SavedLook(saved, lookApp));
          ArrayPush(tab.children, it);
        }
      }
      r += 1;
    }
    let min: Int32 = isLiv ? 2 : 1;
    if ArraySize(tab.children) < min { return null; }
    tab.sub = IntToString(ArraySize(tab.children) - (isLiv ? 1 : 0)) + (isLiv ? " liveries" : " schemes");
    return tab;
  }

  private static func LookAppFor(raw: String, lookApp: String, compName: String) -> String {
    for row in StrSplit(raw, ";") {
      let f: array<String> = StrSplit(row, "|");
      if ArraySize(f) >= 4 && Equals(f[0], lookApp) {
        for pair in StrSplit(f[3], ",") {
          let kv: array<String> = StrSplit(pair, "=");
          if ArraySize(kv) == 2 && Equals(kv[0], compName) { return kv[1]; }
        }
        return "";
      }
    }
    return "";
  }

  private static func SavedLook(const saved: script_ref<NCC_SavedCar>, lookApp: String) -> String {
    return NCC_Pricing.IsOwned(saved, "livery|" + lookApp) ? lookApp : "";
  }

  private static func PresetTab(recordId: String, targets: array<String>, avail: array<String>,
                                const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let tab: ref<NCC_MenuItem> = NCC_Livery.NewTab("livery_tab_presets", "Presets",
      "Two-tone, racing deck, blackout trim and harlequin schemes in NCC Paint colours.");
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);
    for row in StrSplit(NCC_LiveryData.Presets(), ";") {
      let f: array<String> = StrSplit(row, "|");
      if ArraySize(f) >= 6 {
        let zones: array<String>;
        let apps: array<String>;
        let cost: Float = 0.0;
        for pair in StrSplit(f[5], ",") {
          let kv: array<String> = StrSplit(pair, "=");
          if ArraySize(kv) == 2 {
            let af: array<String> = StrSplit(kv[1], "~");
            ArrayPush(zones, kv[0]);
            ArrayPush(apps, af[0]);
            let fin: String = ArraySize(af) > 1 ? af[1] : "Gloss";
            cost += NCC_Bodywork.FinishBase(fin) * 2.5 * NCC_Livery.ZoneShare(kv[0]);
          }
        }
        let none: array<String>;
        let it: ref<NCC_MenuItem> = NCC_Livery.NewItem("livery_preset_" + f[0], f[1] + ": " + f[2], "", "");
        let allSaved: Bool = false;
        let n: Int32 = NCC_Livery.AddSchemePatches(targets, avail, none, none, zones, apps, false, saved, it, allSaved);
        if n >= 2 {
          it.sub = (NotEquals(f[3], "") ? "#" + StrUpper(f[3]) + "  //  " : "") + (NotEquals(f[4], "") ? "#" + StrUpper(f[4]) + " second  //  " : "")
            + IntToString(n) + "/" + IntToString(ArraySize(targets)) + " panels";
          it.desc = NCC_LiveryData.StyleDesc(f[1]) + " " + f[2] + ". 15% off a panel-by-panel respray.";
          it.badge = "PRESET";
          it.price = NCC_Pricing.Round50(cost * 0.85 * tier);
          it.ownedKey = "livery|preset|" + f[0];
          it.installed = allSaved;
          ArrayPush(tab.children, it);
        }
      }
    }
    if ArraySize(tab.children) == 0 { return null; }
    tab.sub = IntToString(ArraySize(tab.children)) + " schemes";
    return tab;
  }

}
