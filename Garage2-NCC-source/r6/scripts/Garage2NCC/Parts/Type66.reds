module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Type66 {
  public static func Road() -> TweakDBID = t"Vehicle.v_sport2_quadra_type66_base_player";
  public static func Nomad() -> TweakDBID = t"Vehicle.v_sport2_quadra_type66_nomad_player";
  public static func Origin(id: TweakDBID) -> TweakDBID {
    if Equals(id, NCC_Type66.Road()) || Equals(id, NCC_Type66.Nomad()) { return id; }
    return t"";
  }

  public static func Other(id: TweakDBID) -> TweakDBID =
    Equals(id, NCC_Type66.Road()) ? NCC_Type66.Nomad() : NCC_Type66.Road();

  public static func Source(const car: script_ref<NCC_SavedCar>, slot: CName) -> TweakDBID {
    let c: NCC_SavedCar = Deref(car);
    let base: TweakDBID = NCC_Type66.Origin(c.recordId);
    return ArrayContains(c.type66Parts, slot) ? NCC_Type66.Other(base) : base;
  }

  public static func Fitted(const car: script_ref<NCC_SavedCar>, it: ref<NCC_MenuItem>) -> Bool {
    if Equals(it.statGroup, "t66_finish") {
      return Equals(NCC_Type66.Source(car, n"t66_shell"), NCC_Type66.Nomad()) && Equals(NCC_Type66.Wraiths(car), it.tierIdx == 1);
    }
    if NCC_Type66Fit.HasOverride(car, it) { return false; }
    return Equals(it.tierIdx == 1 ? NCC_Type66.Nomad() : NCC_Type66.Road(), NCC_Type66.Source(car, StringToName(it.statGroup)));
  }

  public static func Wraiths(const car: script_ref<NCC_SavedCar>) -> Bool =
    ArrayContains(Deref(car).type66Parts, n"t66_finish") && Equals(NCC_Type66.Source(car, n"t66_shell"), NCC_Type66.Nomad());

  private static func FinishMenu(root: ref<NCC_MenuItem>, const car: script_ref<NCC_SavedCar>, recordId: String) -> Void {
    let group: ref<NCC_MenuItem> = new NCC_MenuItem();
    group.kind = NCC_ItemKind.Submenu;
    group.id = "t66_finish";
    group.label = "Nomad Finish";
    group.camPreset = NCC_CamPreset.Overview;
    group.desc = "Requires a fitted Javelina frame. Paint preview here. Roof equipment changes on recall.";
    let i: Int32 = 0;
    while i < 2 {
      let item: ref<NCC_MenuItem> = new NCC_MenuItem();
      item.kind = NCC_ItemKind.Type66;
      item.statGroup = group.id;
      item.camPreset = group.camPreset;
      item.tierIdx = i;
      item.id = i == 0 ? "t66_finish_stock" : "t66_finish_wraiths";
      item.label = i == 0 ? "Javelina Factory Finish" : "Nomad Wraiths + Roof Light";
      item.sub = i == 0 ? "Tan Nomad finish without the roof lamp" : "Cyan hood, graphics, roof lamp and cable";
      item.desc = item.sub + ". Requires Javelina frame. Roof changes on recall. Existing paint overrides remain.";
      item.isStock = i == 0;
      item.installed = NCC_Type66.Fitted(car, item);
      if i == 1 {
        item.ownedKey = "livery|quadra_type66_nomad_wraiths_01";
        item.price = NCC_Pricing.PartPrice(recordId, "paint_skin", false);
      }
      ArrayPush(group.children, item);
      i += 1;
    }
    ArrayPush(root.children, group);
  }

  private static func Pair(root: ref<NCC_MenuItem>, const car: script_ref<NCC_SavedCar>, slot: String, title: String,
                           road: String, nomad: String, price: Int32, camera: NCC_CamPreset) -> Void {
    let group: ref<NCC_MenuItem> = new NCC_MenuItem();
    group.kind = NCC_ItemKind.Submenu;
    group.id = slot;
    group.label = title;
    group.sub = "640 TS / Javelina";
    group.desc = "Compare the two factory specifications. Refit purchased parts at no parts cost.";
    group.camPreset = camera;
    let c: NCC_SavedCar = Deref(car);
    let i: Int32 = 0;
    while i < 2 {
      let item: ref<NCC_MenuItem> = new NCC_MenuItem();
      let source: TweakDBID = i == 0 ? NCC_Type66.Road() : NCC_Type66.Nomad();
      item.kind = NCC_ItemKind.Type66;
      item.id = slot + (i == 0 ? "_road" : "_nomad");
      item.statGroup = slot;
      item.tierIdx = i;
      item.label = (i == 0 ? "640 TS " : "Javelina ") + title;
      item.sub = i == 0 ? road : nomad;
      item.desc = item.sub + ". Fitted when the car returns to the road. Other Type-66 choices stay fitted.";
      item.camPreset = camera;
      item.isStock = Equals(source, NCC_Type66.Origin(c.recordId));
      item.installed = NCC_Type66.Fitted(car, item);
      item.price = item.isStock ? 0 : price;
      if Equals(slot, "t66_guns") && i == 0 { item.price = 0; }
      item.ownedKey = item.isStock ? "" : item.id;
      ArrayPush(group.children, item);
      i += 1;
    }
    ArrayPush(root.children, group);
  }

  public static func Menu(recordId: String, const car: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if !TDBID.IsValid(NCC_Type66.Origin(TDBID.Create(recordId))) { return null; }
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.kind = NCC_ItemKind.Submenu;
    root.id = "type66_conversion";
    root.label = "Type-66 Conversion";
    root.sub = "640 TS / Javelina";
    root.desc = "Build your Type-66 one assembly at a time. Keep the original title and every purchased part.";
    root.camPreset = NCC_CamPreset.Side;
    NCC_Type66.Pair(root, car, "t66_engine", "Engine", "Road motor, 7100 RPM limit", "Nomad motor, 8100 RPM limit",
      NCC_Pricing.PerfPrice(recordId, "engine", 3), NCC_CamPreset.EngineBay);
    NCC_Type66.Pair(root, car, "t66_trans", "Gearbox", "Sport ratios, 0.23 s shifts", "Muscle ratios, 0.20 s shifts",
      NCC_Pricing.PerfPrice(recordId, "trans", 2), NCC_CamPreset.Side);
    NCC_Type66.Pair(root, car, "t66_drive", "Drivetrain", "Rear-wheel drive and road steering", "All-wheel drive and Nomad steering",
      NCC_Pricing.PerfPrice(recordId, "trans", 3), NCC_CamPreset.Stance);
    NCC_Type66.Pair(root, car, "t66_susp", "Suspension", "Road springs, damping and alignment", "Long travel springs, damping and alignment",
      NCC_Pricing.PerfPrice(recordId, "susp", 3), NCC_CamPreset.Stance);
    NCC_Type66.Pair(root, car, "t66_brakes", "Brakes", "Road brakes, 600 front torque", "Nomad brakes, 850 front torque",
      NCC_Pricing.PerfPrice(recordId, "brakes", 2), NCC_CamPreset.Wheels);
    NCC_Type66.Pair(root, car, "t66_grip", "Traction", "Sport friction map and road grip", "Nomad friction map and all-terrain grip",
      NCC_Pricing.PerfPrice(recordId, "tyres", 2), NCC_CamPreset.Tyres);
    NCC_Type66.Pair(root, car, "t66_armor", "Protection", "Road protection, 1700 kg base mass", "Armored chassis, 1800 kg base mass",
      NCC_Pricing.PerfPrice(recordId, "armor", 3), NCC_CamPreset.Side);
    NCC_Type66.Pair(root, car, "t66_guns", "Weapon Mounts", "Remove the gun pair and restore standard driver combat", "Twin crystal-dome machine guns and mounted combat",
      NCC_Pricing.Round50(22000.0 * NCC_Pricing.VehicleTierMult(recordId)), NCC_CamPreset.Front);
    NCC_Type66.Pair(root, car, "t66_shell", "Body Structure", "Road frame, doors, arches, glass and lamps", "Nomad frame, doors, arches and armored glass",
      NCC_Pricing.PerfPrice(recordId, "weight", 2), NCC_CamPreset.Side);
    NCC_Type66.Pair(root, car, "t66_hood", "Hood", "Road hood and hinges", "Nomad hood and hinge adapters",
      NCC_Pricing.PartPrice(recordId, "bonnet", false), NCC_CamPreset.Hood);
    NCC_Type66.Pair(root, car, "t66_front", "Front Bumper", "Two-piece road nose", "Nomad front guard",
      NCC_Pricing.PartPrice(recordId, "bumpers_front", false), NCC_CamPreset.Front);
    NCC_Type66.Pair(root, car, "t66_rear", "Rear Bumper", "Road bumper and plate where mounted", "Nomad rear guard, removes road plate",
      NCC_Pricing.PartPrice(recordId, "bumpers_rear", false), NCC_CamPreset.Rear);
    NCC_Type66.Pair(root, car, "t66_deck", "Rear Deck", "Road trunk, lamp and shadow", "Nomad rear deck and shadow, removes road lamp",
      NCC_Pricing.PartPrice(recordId, "boot", false), NCC_CamPreset.Spoiler);
    NCC_Type66.Pair(root, car, "t66_cabin", "Cockpit", "Road interior and steering wheel, removes Nomad equipment", "Nomad interior, steering wheel and six accessories",
      NCC_Pricing.PartPrice(recordId, "roof", false), NCC_CamPreset.Interior);
    NCC_Type66.Pair(root, car, "t66_wheels", "Wheel Set", "Road tyres, rims and dimensions", "All-terrain wheels and dimensions, requires Nomad arches",
      NCC_Pricing.PartPrice(recordId, "wheels", false), NCC_CamPreset.Wheels);
    NCC_Type66.FinishMenu(root, car, recordId);
    return root;
  }
}
