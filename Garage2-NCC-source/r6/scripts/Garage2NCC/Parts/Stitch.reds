module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Stitch {

  private static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }

  public static func BasesOf(meshLower: String) -> String {
    let rows: array<String> = NCC_StitchData.Meshes();
    let i: Int32 = 0;
    while i < ArraySize(rows) {
      let row: String = rows[i];
      if Equals(NCC_Stitch.Field(row, 0), meshLower) { return NCC_Stitch.Field(row, 1); }
      i += 1;
    }
    return "";
  }

  public static func HasStitch(meshPath: String, app: String) -> Bool {
    let bases: String = NCC_Stitch.BasesOf(StrLower(meshPath));
    if Equals(bases, "") { return false; }
    let list: array<String> = StrSplit(bases, ";");
    return NCC_PartsEngine.ArrayContainsStr(list, Equals(app, "") ? "default" : app);
  }

  public static func MeshHashHasStitchApp(meshHash: Uint64, app: String) -> Bool {
    if meshHash == 0ul { return false; }
    let sep: Int32 = StrFindFirst(app, "__");
    if sep < 0 { return false; }
    let base: String = StrRight(app, StrLen(app) - sep - 2);
    let rows: array<String> = NCC_StitchData.Meshes();
    let i: Int32 = 0;
    while i < ArraySize(rows) {
      let row: String = rows[i];
      let path: String = NCC_Stitch.Field(row, 0);
      if ResRef.GetHash(ResRef.FromString(path)) == meshHash {
        let list: array<String> = StrSplit(NCC_Stitch.Field(row, 1), ";");
        return NCC_PartsEngine.ArrayContainsStr(list, base);
      }
      i += 1;
    }
    return false;
  }

  public static func AppFor(key: String, factoryApp: String) -> String {
    return "nccs_" + key + "__" + (Equals(factoryApp, "") ? "default" : factoryApp);
  }

  public static func StitchKeyOf(app: String) -> String {
    if !StrBeginsWith(app, "nccs_") { return ""; }
    let rest: String = StrMid(app, 5);
    let sep: Int32 = StrFindFirst(rest, "__");
    return sep > 0 ? StrLeft(rest, sep) : "";
  }

  public static func TrimOf(app: String) -> String {
    if StrBeginsWith(app, "nccx_") { return app; }
    if StrBeginsWith(app, "nccs_") {
      let sep: Int32 = StrFindFirst(app, "__");
      if sep > 0 {
        let base: String = StrRight(app, StrLen(app) - sep - 2);
        if StrBeginsWith(base, "nccx_") { return base; }
      }
    }
    return "";
  }

  public static func Compose(meshPath: String, key: String, trim: String, factoryApp: String) -> String {
    let fa: String = Equals(factoryApp, "") ? "default" : factoryApp;
    let base: String = NotEquals(trim, "") ? trim : fa;
    if NotEquals(key, "") && NCC_Stitch.HasStitch(meshPath, base) { return NCC_Stitch.AppFor(key, base); }
    if NotEquals(key, "") && NotEquals(trim, "") && !NCC_Stitch.HasStitch(meshPath, base) {
      return trim;
    }
    return base;
  }

  public static func SwapApp(path: String) -> String {
    let rows: array<String> = NCC_CrossData.GetSteeringRows();
    let lp: String = StrLower(path);
    for r in rows {
      let f: array<String> = StrSplit(r, "|");
      if ArraySize(f) > 4 {
        let rp: String = f[3];
        if Equals(StrLower(rp), lp) {
          let fins: array<String> = StrSplit(f[4], ";");
          return ArraySize(fins) > 0 ? fins[0] : "default";
        }
      }
    }
    return "";
  }

  public static func StitchComps(veh: wref<VehicleObject>, recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                                 const saved: script_ref<NCC_SavedCar>, out apps: array<String>, out paths: array<String>) -> array<String> {
    let comps: array<String>;
    ArrayClear(apps);
    ArrayClear(paths);
    for o in Deref(origs) {
      let app: String = NameToString(o.meshApp);
      if !o.wasEmpty && !NCC_PartsEngine.ArrayContainsStr(comps, o.compName) {
        let hid: Bool = false;
        let sp: String = NCC_PartsEngine.GetSavedPartPath(saved, o.compName, hid);
        if Equals(sp, "") || Equals(StrLower(sp), StrLower(o.meshPath)) {
          if NCC_Stitch.HasStitch(o.meshPath, app) {
            ArrayPush(comps, o.compName);
            ArrayPush(apps, Equals(app, "") ? "default" : app);
            ArrayPush(paths, o.meshPath);
          }
        } else if !hid {

          let wa: String = NCC_Stitch.SwapApp(sp);
          if NotEquals(wa, "") && NCC_Stitch.HasStitch(sp, wa) {
            ArrayPush(comps, o.compName);
            ArrayPush(apps, wa);
            ArrayPush(paths, sp);
          }
        }
      }
    }
    let rows: array<String> = NCC_Seats.RowsFor(veh, recordId);
    for r in rows {
      let slot: String = NCC_Stitch.Field(r, 4);
      let hid2: Bool = false;
      let path: String = NCC_PartsEngine.GetSavedPartPath(saved, slot, hid2);
      let sapp: String = NCC_Stitch.Field(r, 6);
      if !hid2 && NotEquals(path, "") && NCC_Stitch.HasStitch(path, sapp) && !NCC_PartsEngine.ArrayContainsStr(comps, slot) {
        ArrayPush(comps, slot);
        ArrayPush(apps, Equals(sapp, "") ? "default" : sapp);
        ArrayPush(paths, path);
      }
    }
    return comps;
  }

  public static func BuildStitchMenu(veh: wref<VehicleObject>, recordId: String,
                                     const origs: script_ref<array<NCC_OrigCompState>>,
                                     const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let apps: array<String>;
    let paths: array<String>;
    let comps: array<String> = NCC_Stitch.StitchComps(veh, recordId, origs, saved, apps, paths);

    let trims: array<String>;
    let curKey: String = "";
    let ci: Int32 = 0;
    while ci < ArraySize(comps) {
      let sa: String = NCC_Bodywork.SavedPaintOf(saved, comps[ci]);
      ArrayPush(trims, NCC_Stitch.TrimOf(sa));
      let sk: String = NCC_Stitch.StitchKeyOf(sa);
      if NotEquals(sk, "") { curKey = sk; }
      ci += 1;
    }
    if ArraySize(comps) == 0 { return null; }
    let pal: array<String> = NCC_StitchData.Palette();
    if ArraySize(pal) == 0 { return null; }
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "xstitch";
    root.label = "Stitching";
    root.desc = "Re-thread the seams of the dash, door cards, seats and wheel. Leather (factory or bought) and plastics stay.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Interior;

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "xstitch_factory";
    fac.label = "Factory Stitching";
    fac.sub = "As the car came";
    fac.kind = NCC_ItemKind.PartPaint;
    fac.camPreset = NCC_CamPreset.Interior;
    fac.isStock = true;
    let i: Int32 = 0;
    while i < ArraySize(comps) {
      let fp: NCC_PartPatch;
      fp.compName = comps[i];
      fp.meshIdx = -1;
      fp.meshApp = NCC_Stitch.Compose(paths[i], "", trims[i], apps[i]);
      ArrayPush(fac.patches, fp);
      i += 1;
    }
    fac.installed = Equals(curKey, "");
    ArrayPush(root.children, fac);

    for t in pal {
      let key: String = NCC_Stitch.Field(t, 0);
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "xstitch_" + key;
      it.label = NCC_Stitch.Field(t, 1) + " Stitching";
      it.sub = "Seams on " + IntToString(ArraySize(comps)) + " interior pieces";
      it.kind = NCC_ItemKind.PartPaint;
      it.camPreset = NCC_CamPreset.Interior;
      it.price = NCC_Pricing.Round50(700.0 * tier);
      it.ownedKey = "xstitch|" + key;
      let j: Int32 = 0;
      while j < ArraySize(comps) {
        let p: NCC_PartPatch;
        p.compName = comps[j];
        p.meshIdx = -1;
        p.meshApp = NCC_Stitch.Compose(paths[j], key, trims[j], apps[j]);
        ArrayPush(it.patches, p);
        j += 1;
      }
      it.installed = Equals(curKey, key);
      ArrayPush(root.children, it);
    }
    root.sub = IntToString(ArraySize(pal)) + " thread colours  //  " + IntToString(ArraySize(comps)) + " pieces";
    return root;
  }
}
