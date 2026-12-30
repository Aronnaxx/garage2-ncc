module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_GlassTint {

  private static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }
  private static func IsGlass(compName: String) -> Bool {
    let n: String = StrLower(compName);
    if !StrContains(n, "window") && !StrContains(n, "windshield") { return false; }
    return !StrContains(n, "sticker") && !StrContains(n, "shadow") && !StrContains(n, "frame") && !StrContains(n, "bullet");
  }

  public static func MeshHashHasApp(h: Uint64, app: String) -> Bool {
    return StrBeginsWith(app, "nccg_") && NCC_GlassTintData.CoversHash(h);
  }

  public static func BuildMenu(veh: wref<VehicleObject>, recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                               const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if !IsDefined(veh) || !NCC_GlassTintData.Built() { return null; }
    let comps: array<String>;
    let facApps: array<String>;
    let o: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(o) {
      let oc: NCC_OrigCompState = o[i];
      if !oc.wasEmpty && NCC_GlassTint.IsGlass(oc.compName) && NCC_GlassTintData.CoversHash(NCC_Bodywork.MeshHashOf(veh, oc.compName)) {
        ArrayPush(comps, oc.compName);
        ArrayPush(facApps, NameToString(oc.meshApp));
      }
      i += 1;
    }
    if ArraySize(comps) == 0 { return null; }
    let mult: Float = NCC_Pricing.VehicleTierMult(recordId);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "wtint";
    root.label = "Window Colour";
    root.desc = "Coloured tint film on every window: the factory glass with its tint colour changed.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Side;
    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "wtint_factory";
    fac.label = "Factory Glass";
    fac.sub = "As it left the plant";
    fac.kind = NCC_ItemKind.PartPaint;
    fac.camPreset = NCC_CamPreset.Side;
    fac.isStock = true;
    let k: Int32 = 0;
    let anyCol: Bool = false;
    while k < ArraySize(comps) {
      let p: NCC_PartPatch;
      p.compName = comps[k];
      p.meshApp = facApps[k];
      p.meshIdx = -1;
      ArrayPush(fac.patches, p);
      if StrBeginsWith(NCC_Bodywork.SavedPaintOf(saved, comps[k]), "nccg_") { anyCol = true; }
      k += 1;
    }
    fac.installed = !anyCol;
    ArrayPush(root.children, fac);
    let cur: String = "";
    for row in NCC_GlassTintData.Colours() {
      let key: String = NCC_GlassTint.Field(row, 0);
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "wtint_" + key;
      it.label = NCC_GlassTint.Field(row, 1);
      it.sub = "Tint film  //  " + IntToString(ArraySize(comps)) + " glass piece" + (ArraySize(comps) == 1 ? "" : "s");
      it.kind = NCC_ItemKind.PartPaint;
      it.camPreset = NCC_CamPreset.Side;
      it.price = NCC_Pricing.Round50(350.0 * mult);
      let all: Bool = true;
      let c: Int32 = 0;
      while c < ArraySize(comps) {
        let p2: NCC_PartPatch;
        p2.compName = comps[c];
        p2.meshApp = "nccg_" + key;
        p2.meshIdx = -1;
        ArrayPush(it.patches, p2);
        if NotEquals(NCC_Bodywork.SavedPaintOf(saved, comps[c]), p2.meshApp) { all = false; }
        c += 1;
      }
      it.installed = all;
      if all { cur = it.label; }

      it.badge = "";
      ArrayPush(root.children, it);
    }
    root.sub = (Equals(cur, "") ? "Factory glass" : ("Fitted: " + cur)) + "  //  " + IntToString(ArraySize(root.children) - 1) + " colours";
    return root;
  }

}
