module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_EngineLook {

  public static func AppOf(level: Int32) -> String {
    if level == 0 { return "ncce_worn"; }
    if level == 2 { return "ncce_clean"; }
    if level == 3 { return "ncce_show"; }
    return "";
  }

  public static func LevelOfApp(app: String) -> Int32 {
    if StrBeginsWith(app, "ncce_worn") { return 0; }
    if StrBeginsWith(app, "ncce_clean") { return 2; }
    if StrBeginsWith(app, "ncce_show") { return 3; }
    return 1;
  }

  private static func KeyOf(level: Int32) -> String {
    if level == 0 { return "worn"; }
    if level == 2 { return "clean"; }
    if level == 3 { return "show"; }
    return "";
  }

  public static func MeshHasLevel(h: Uint64, level: Int32) -> Bool {
    if level == 1 { return true; }
    let k: String = NCC_EngineLook.KeyOf(level);
    for x in StrSplit(NCC_EngineLookData.Levels(h), ";") { if Equals(x, k) { return true; } }
    return false;
  }

  private static func VariantHas(h: Uint64, base: String, level: Int32) -> Bool {
    let k: String = NCC_EngineLook.KeyOf(level);
    if Equals(k, "") || Equals(base, "") { return false; }
    for e in StrSplit(NCC_EngineLookData.VariantApps(h), ";") {
      let parts: array<String> = StrSplit(e, ":");
      if ArraySize(parts) == 2 {
        let look: String = parts[0];
        let lvls: String = parts[1];
        if Equals(look, base) {
          for x in StrSplit(lvls, ",") { if Equals(x, k) { return true; } }
          return false;
        }
      }
    }
    return false;
  }

  public static func AppFor(h: Uint64, base: String, level: Int32) -> String {
    let app: String = NCC_EngineLook.AppOf(level);
    if Equals(app, "") { return ""; }
    if NCC_EngineLook.ExactOk(h, base) {
      if NCC_EngineLook.MeshHasLevel(h, level) { return app; }
      return "";
    }
    if NCC_EngineLook.VariantHas(h, base, level) { return app + "__" + base; }
    return "";
  }

  private static func FactoryOf(h: Uint64, app: String) -> String {
    if !StrBeginsWith(app, "ncce_") { return app; }
    let i: Int32 = StrFindFirst(app, "__");
    if i >= 0 { return StrMid(app, i + 2); }
    let ex: array<String> = StrSplit(NCC_EngineLookData.ExactApps(h), ";");
    if ArraySize(ex) > 0 {
      let first: String = ex[0];
      return first;
    }
    return "default";
  }

  public static func HasLevel(veh: wref<VehicleObject>, level: Int32) -> Bool {
    for comp in NCC_EngineLook.CoveredBayComps(veh) {
      if level == 1 { return true; }
      let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, comp);
      let c: ref<IComponent> = veh.FindComponentByName(StringToName(comp));
      let base: String = NCC_EngineLook.FactoryOf(h, NameToString(NCC_PartsEngine.MeshCompApp(c)));
      if NotEquals(NCC_EngineLook.AppFor(h, base, level), "") { return true; }
    }
    return false;
  }

  public static func BayCompNames() -> array<String> {
    return ["engine", "engine_a", "engine_b", "engine_01", "engine_bandit", "engine_scoop", "engine_cables",
            "engine_cables_swapped", "engine_parts_01", "engine_rotor_01", "v_standard3_makigai_tanishi__ext01_engine_01"];
  }

  public static func MeshHashHasApp(h: Uint64, app: String) -> Bool {
    if h == 0ul { return false; }
    if StrBeginsWith(app, "ncce_") { return NCC_EngineLookData.CoversHash(h); }
    if StrEndsWith(app, "_brakes") {
      for a in StrSplit(NCC_EngineLookData.BrakeApps(h), ";") { if Equals(a, app) { return true; } }
    }
    return false;
  }

  private static func ExactOk(h: Uint64, base: String) -> Bool {
    let ex: String = NCC_EngineLookData.ExactApps(h);
    if Equals(ex, "*") { return true; }
    for a in StrSplit(ex, ";") { if Equals(a, base) { return true; } }
    return false;
  }

  public static func CoveredBayComps(veh: wref<VehicleObject>) -> array<String> {
    let out: array<String>;
    if !IsDefined(veh) { return out; }
    for n in NCC_EngineLook.BayCompNames() {
      let c: ref<IComponent> = veh.FindComponentByName(StringToName(n));
      if NCC_PartsEngine.IsMeshComp(c) && NCC_EngineLookData.CoversHash(NCC_PartsEngine.MeshCompHash(c)) { ArrayPush(out, n); }
    }
    return out;
  }

  public static func CurrentLevel(veh: wref<VehicleObject>, const car: script_ref<NCC_SavedCar>) -> Int32 {
    for n in NCC_EngineLook.CoveredBayComps(veh) {
      let app: String = NCC_Bodywork.SavedPaintOf(car, n);
      if NotEquals(app, "") { return NCC_EngineLook.LevelOfApp(app); }
    }
    return 1;
  }

  public static func BuildMenu(veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if ArraySize(NCC_EngineLook.CoveredBayComps(veh)) == 0 { return null; }

    if !NCC_EngineLook.HasLevel(veh, 0) && !NCC_EngineLook.HasLevel(veh, 2) && !NCC_EngineLook.HasLevel(veh, 3) { return null; }
    let cur: Int32 = NCC_EngineLook.CurrentLevel(veh, saved);
    let tm: Float = NCC_Pricing.VehicleTierMult(recordId);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "englook";
    root.label = "Engine Bay Condition";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.EngineBay;
    root.desc = "How the engine bay looks under the hood: from neglected to show-car. Engine Tune L1-L2 restores it, L3+ polishes it. Changes the look only, not the stats.";
    let labels: array<String> = ["Weathered", "Factory Finish", "Restore Engine Bay", "Show Polish"];
    let subs: array<String> = ["Grime, rust and oil left on  //  look only", "As it left the factory", "Degreased, rust treated  //  look only", "Detailed and polished metal  //  look only"];
    let descs: array<String> = [
      "Leave the bay the way the street left it: grime in every corner, surface rust on the metal. For the rat-rod look. No stat change.",
      "The bay the way the factory shipped it.",
      "The cheap fix: the crew degreases the block, treats the rust and wipes the bay down. Looks after itself; no stat change.",
      "Everything degreased and the metal polished to a shine: the bay you open at a car meet. No stat change."];
    let prices: array<Float> = [150.0, 0.0, 450.0, 2400.0];
    let lv: Int32 = 0;
    while lv < 4 {
      if NCC_EngineLook.HasLevel(veh, lv) {
        let it: ref<NCC_MenuItem> = new NCC_MenuItem();
        it.id = "englook_" + IntToString(lv);
        it.label = labels[lv];
        it.sub = subs[lv];
        it.desc = descs[lv];
        it.kind = NCC_ItemKind.PerfTier;
        it.statGroup = "englook";
        it.tierIdx = lv;
        it.camPreset = NCC_CamPreset.EngineBay;
        it.isStock = lv == 1;
        it.price = lv == 1 ? 0 : NCC_Pricing.Round50(prices[lv] * tm);
        it.ownedKey = lv == 1 ? "" : ("englook|" + IntToString(lv));
        it.installed = cur == lv;
        ArrayPush(root.children, it);
      }
      lv += 1;
    }
    root.sub = labels[cur];
    return root;
  }

}
