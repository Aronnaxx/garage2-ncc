module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Packages {

  public static func Rows() -> array<String> {
    return [
      "pkg_factory|Factory Setup|Factory height, alignment, springs and rubber.|0|0|0|0|0",
      "pkg_street|Street Pack|Lowered 2 cm on street coilovers, flush spacers and street-compound tyres.|2|0|3|1|1",
      "pkg_track|Track Pack|4 cm drop, -3 deg camber, competition coilovers and racing slicks.|4|3|0|3|3",
      "pkg_drift|Drift Pack|4 cm drop, -6 deg drift camber, flush spacers, sport coilovers on street rubber so the tail lets go.|4|6|3|2|1",
      "pkg_show|Show Stance|Slammed 7 cm, -9 deg camber, widebody spacers: built to be looked at.|7|9|6|1|0",
      "pkg_rally|Rally Lift|Lifted 3 cm, flush spacers, sport coilovers and semi-slicks for broken Badlands roads.|-3|0|3|2|2"
    ];
  }
  public static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }

  public static func Height(row: String) -> Float { return StringToFloat(NCC_Packages.Field(row, 3), 0.0); }
  public static func Camber(row: String) -> Float { return StringToFloat(NCC_Packages.Field(row, 4), 0.0); }
  public static func Track(row: String) -> Float { return StringToFloat(NCC_Packages.Field(row, 5), 0.0); }
  public static func Susp(row: String) -> Int32 { return StringToInt(NCC_Packages.Field(row, 6), 0); }
  public static func Tyres(row: String) -> Int32 { return StringToInt(NCC_Packages.Field(row, 7), 0); }

  public static func Matches(row: String, const c: script_ref<NCC_SavedCar>) -> Bool {
    let car: NCC_SavedCar = Deref(c);
    return AbsF(car.stanceHeight - NCC_Packages.Height(row)) < 0.2 && AbsF(car.stanceCamber - NCC_Packages.Camber(row)) < 0.2
      && AbsF(car.stanceTrack - NCC_Packages.Track(row)) < 0.2 && car.suspTier == NCC_Packages.Susp(row) && car.tyresTier == NCC_Packages.Tyres(row);
  }

  public static func Price(recordId: String, row: String, const c: script_ref<NCC_SavedCar>) -> Int32 {
    let car: NCC_SavedCar = Deref(c);
    let total: Int32 = 0;
    let stance: Int32 = NCC_Pricing.PartPrice(recordId, "stance", false);
    if AbsF(car.stanceHeight - NCC_Packages.Height(row)) >= 0.2 { total += stance; }
    if AbsF(car.stanceCamber - NCC_Packages.Camber(row)) >= 0.2 { total += stance; }
    if AbsF(car.stanceTrack - NCC_Packages.Track(row)) >= 0.2 { total += stance; }
    if car.suspTier != NCC_Packages.Susp(row) { total += NCC_Pricing.PerfPrice(recordId, "susp", NCC_Packages.Susp(row)); }
    if car.tyresTier != NCC_Packages.Tyres(row) { total += NCC_Pricing.PerfPrice(recordId, "tyres", NCC_Packages.Tyres(row)); }
    return NCC_Pricing.Round50(Cast<Float>(total) * 0.85);
  }

  public static func BuildMenu(recordId: String, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let low: String = StrLower(recordId);
    if StrContains(low, "vehicle.av_") || StrContains(low, "_av_") { return null; }
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "pkg";
    root.label = "Stance & Grip Packages";
    root.desc = "Matched wheel and suspension setups in one purchase: ride height, camber, track, springs and tyres. Live preview in the bay.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Stance;
    root.sub = "Factory setup";
    for r in NCC_Packages.Rows() {
      let id: String = NCC_Packages.Field(r, 0);
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = id;
      it.label = NCC_Packages.Field(r, 1);
      it.desc = NCC_Packages.Field(r, 2);
      it.kind = NCC_ItemKind.StanceOpt;
      it.statGroup = "package";
      it.camPreset = NCC_CamPreset.Stance;
      it.isStock = Equals(id, "pkg_factory");
      it.installed = NCC_Packages.Matches(r, saved);
      it.price = it.installed ? 0 : NCC_Packages.Price(recordId, r, saved);
      it.badge = it.isStock ? "" : "KIT";
      it.sub = it.installed ? "Currently installed" : "Live stance preview  //  15% package discount";
      if it.installed { root.sub = "Fitted: " + it.label; }
      ArrayPush(root.children, it);
    }
    return root;
  }
}
