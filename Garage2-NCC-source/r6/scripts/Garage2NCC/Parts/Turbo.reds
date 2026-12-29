module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Turbo {

  public static func Tiers() -> array<String> {
    return [
      "1|Street Turbo|10|7500|Single small turbo  //  +10% torque|One small-frame turbo bolted to the manifold. Boost comes in around 3000 rpm: a clear push out of corners without upsetting the car.",
      "2|Sport Twin-Turbo|20|15500|Twin turbos  //  +20% torque|A matched pair of mid-frame turbos with a bigger intercooler. Strong mid-range shove; stacks with Engine Tune.",
      "3|Race Twin-Turbo|32|29000|Big twin turbos  //  +32% torque|Big-frame race turbos, forged internals and a stand-alone boost controller. Violent past 4000 rpm."
    ];
  }
  public static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }
  public static func RowOf(tier: Int32) -> String {
    for r in NCC_Turbo.Tiers() { if StringToInt(NCC_Turbo.Field(r, 0), 0) == tier { return r; } }
    return "";
  }

  public static func Price(recordId: String, tier: Int32) -> Int32 {
    let row: String = NCC_Turbo.RowOf(tier);
    if Equals(row, "") { return 0; }
    return NCC_Pricing.Round50(Cast<Float>(StringToInt(NCC_Turbo.Field(row, 3), 0)) * NCC_Pricing.VehicleTierMult(recordId));
  }

  public static func TierOf(const car: script_ref<NCC_SavedCar>) -> Int32 {
    let arr: array<CName> = Deref(car).ownedKeys;
    for k in arr {
      let s: String = NameToString(k);
      if StrBeginsWith(s, "turbo|") { return StringToInt(StrAfterFirst(s, "|"), 0); }
    }
    return 0;
  }

  public static func BuildMenu(veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let low: String = StrLower(recordId);
    if StrContains(low, "vehicle.av_") || StrContains(low, "_av_") { return null; }
    let cur: Int32 = NCC_Turbo.TierOf(saved);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "turbo";
    root.label = "Turbo";
    root.desc = "Forced induction: more torque out of the same engine. Stacks with Engine Tune and Engine Swap. Handling applies when you leave the shop.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.EngineBay;
    let none: ref<NCC_MenuItem> = new NCC_MenuItem();
    none.id = "turbo_0";
    none.label = "No Turbo";
    none.sub = "Naturally aspirated";
    none.desc = "Take the turbo out. The engine makes its Engine Tune torque again.";
    none.kind = NCC_ItemKind.PerfTier;
    none.statGroup = "turbo";
    none.tierIdx = 0;
    none.camPreset = NCC_CamPreset.EngineBay;
    none.isStock = true;
    none.installed = cur == 0;
    ArrayPush(root.children, none);
    for r in NCC_Turbo.Tiers() {
      let t: Int32 = StringToInt(NCC_Turbo.Field(r, 0), 0);
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "turbo_" + IntToString(t);
      it.label = NCC_Turbo.Field(r, 1);
      it.kind = NCC_ItemKind.PerfTier;
      it.statGroup = "turbo";
      it.tierIdx = t;
      it.camPreset = NCC_CamPreset.EngineBay;
      it.price = NCC_Turbo.Price(recordId, t);
      it.ownedKey = "trbown|" + IntToString(t);
      it.sub = NCC_Turbo.Field(r, 4);
      it.desc = NCC_Turbo.Field(r, 5);
      it.badge = "TURBO";
      it.installed = cur == t;
      ArrayPush(root.children, it);
    }

    let intake: ref<NCC_MenuItem> = NCC_Turbo.BuildIntake(veh, recordId, saved);
    if IsDefined(intake) { ArrayPush(root.children, intake); }
    root.sub = cur == 0 ? "Not fitted" : ("Fitted: " + NCC_Turbo.Field(NCC_Turbo.RowOf(cur), 1));
    root.badge = cur == 0 ? "" : "TURBO";
    return root;
  }

  private static func BuildIntake(veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if !IsDefined(veh) { return null; }
    let tf: array<String> = ["scoop", "Intake / Hood Scoop", "Hood", "2400"];
    let sub: ref<NCC_MenuItem> = NCC_Universal.BuildType(veh, recordId, saved, NCC_Universal.Options(), tf, NCC_Pricing.VehicleTierMult(recordId));
    if !IsDefined(sub) { return null; }
    sub.id = "tu_scoop";
    sub.desc = "The turbo's air intake on the hood. The same parts as Bodywork > Aero & Utility > Hood Scoop.";
    for ch in sub.children {
      let cid: String = ch.id;
      if StrBeginsWith(cid, "uni_scoop") { ch.id = "tu_" + StrMid(cid, 4); }
    }
    return sub;
  }

}
