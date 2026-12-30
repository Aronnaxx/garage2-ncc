module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Type66Build {

  public static func Menu(parts: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if !IsDefined(parts) { return null; }
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.kind = NCC_ItemKind.Submenu;
    root.id = "pro_builds";
    root.label = "Pro Builds";
    root.sub = "Complete Type-66 conversions";
    root.desc = "Choose one factory specification for all 15 assemblies. Individual parts remain in Performance & Armor.";
    root.camPreset = NCC_CamPreset.Overview;
    let index: Int32 = 0;
    while index < 2 {
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = index == 0 ? "pro_640_ts" : "pro_javelina";
      it.label = index == 0 ? "640 TS" : "Javelina";
      it.sub = index == 0 ? "Road  /  Rear drive  /  Unarmed" : "Nomad  /  All-wheel drive  /  Twin guns";
      it.desc = "All 15 factory assemblies, including body, cabin, wheels, engine, gearbox, suspension, protection and weapons. Frame and finish settle on recall.";
      it.kind = NCC_ItemKind.Type66;
      it.statGroup = "t66_build";
      it.tierIdx = index;
      it.camPreset = NCC_CamPreset.Overview;

      for slot in ["t66_engine", "t66_trans", "t66_drive", "t66_susp", "t66_brakes", "t66_grip",
                   "t66_armor", "t66_guns", "t66_shell", "t66_hood", "t66_front", "t66_rear",
                   "t66_deck", "t66_cabin", "t66_wheels"] {
        let id: String = slot + (index == 0 ? "_road" : "_nomad");
        let row: ref<NCC_MenuItem> = NCC_Links.FindById(parts.children, id);
        if !IsDefined(row) || NotEquals(row.kind, NCC_ItemKind.Type66) || NotEquals(row.statGroup, slot) || row.tierIdx != index {
          return null;
        }
        ArrayPush(it.build66, row);
      }
      NCC_Type66Build.Quote(it, saved);
      ArrayPush(root.children, it);
      index += 1;
    }
    return root;
  }

  public static func Quote(it: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> Void {
    let c: NCC_SavedCar = Deref(saved);
    it.price = 0;
    it.installed = ArraySize(it.build66) == 15 && !NCC_Type66.Wraiths(c)
      && !IsNameValid(c.skinApp) && !c.ccActive && ArraySize(c.paints) == 0 && ArraySize(c.parts) == 0
      && c.stanceHeight == 0.0 && c.stanceTrack == 0.0 && c.stanceCamber == 0.0
      && c.engineTier + c.transTier + c.brakesTier + c.suspTier + c.tyresTier + c.weightTier + c.driftTier + c.armorTier == 0
      && NCC_Turbo.TierOf(c) == 0;
    for light in c.lights { if light.custom { it.installed = false; } }
    for row in it.build66 {
      row.installed = NCC_Type66.Fitted(c, row);
      if !row.installed {
        it.installed = false;
        if !row.isStock && !NCC_Pricing.IsOwned(c, row.ownedKey) { it.price += row.price; }
      }
    }
  }

}
