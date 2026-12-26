module Garage2NCC

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import NightCityCustoms.*

// These stock exceptions exist in both NCC generations. Keep the adapter
// independent of the vehicle framework introduced after NCC 2.99.17.
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
public abstract class NccGarageStock {
  public static func Structural(v: ref<VehicleObject>, name: String) -> Bool {
    let part = StrLower(name);
    if Equals(v.GetRecordID(), t"Vehicle.v_kaukaz_z71_aras") { return Equals(part, "body_01"); }
    if !IsDefined(v as BikeObject) { return false; }
    return Equals(part, "body_a_01") || Equals(part, "body_01") || Equals(part, "fork_01")
        || Equals(part, "handlebar_01") || Equals(part, "steering_01");
  }

  public static func ExcludeRim(record: String, name: String) -> Bool {
    let id = StrLower(record);
    let part = StrLower(name);
    if StrContains(id, "herrera_riptide") { return StrEndsWith(part, "_a_02"); }
    if StrContains(id, "shion_targa") { return Equals(part, "wheel_custom_fl_01"); }
    return StrContains(id, "shion_nomad") && (Equals(part, "wheel_bl_02") || Equals(part, "wheel_br_02")
        || StrEndsWith(part, "__ext01_wheel_bl_01") || StrEndsWith(part, "__ext01_wheel_br_01"));
  }

  // Keep the existing Garage slot and choice IDs when upgrading from v0.4.
  private static func Option(slot: ref<NCC_MenuItem>, id: String, label: String, detail: String, price: Int32) -> ref<NCC_MenuItem> {
    let item = new NCC_MenuItem();
    item.id = "spec_v_kaukaz_z71_aras_" + StrRight(slot.id, StrLen(slot.id) - 10) + "_" + id;
    item.label = label;
    item.kind = NCC_ItemKind.PartSwap;
    item.camPreset = slot.camPreset;
    item.desc = detail;
    item.sub = detail;
    item.price = price;
    ArrayPush(slot.children, item);
    return item;
  }

  private static func Patch(item: ref<NCC_MenuItem>, name: String, opt finish: String) -> Void {
    let p: NCC_PartPatch;
    p.compName = name;
    p.meshIdx = -1;
    p.meshApp = finish;
    p.hideComp = Equals(finish, "");
    p.paintOnly = !p.hideComp;
    ArrayPush(item.patches, p);
  }

  public static func Aras() -> ref<NCC_MenuItem> {
    let body = new NCC_MenuItem();
    body.kind = NCC_ItemKind.Submenu;
    body.id = "bodywork";
    body.label = "Bodywork";
    let shell = new NCC_MenuItem();
    shell.kind = NCC_ItemKind.Submenu;
    shell.id = "spec_slot_aras_shell";
    shell.label = "Body finish";
    shell.desc = "Factory shell finishes";
    shell.camPreset = NCC_CamPreset.Side;
    NccGarageStock.Patch(NccGarageStock.Option(shell, "aras_distraction", "Distraction", "Alternate factory body finish", 1200), "body_01", "distraction");
    NccGarageStock.Patch(NccGarageStock.Option(shell, "aras_standard", "Standard", "Standard body finish", 1200), "body_01", "default");
    ArrayPush(body.children, shell);
    let equipment = new NCC_MenuItem();
    equipment.kind = NCC_ItemKind.Submenu;
    equipment.id = "spec_slot_aras_sweeper";
    equipment.label = "Sweeping equipment";
    equipment.desc = "Roller and intake";
    equipment.camPreset = NCC_CamPreset.Front;
    NccGarageStock.Patch(NccGarageStock.Option(equipment, "aras_no_roller", "Remove roller", "Keep the intake in place", 300), "roller");
    let clear = NccGarageStock.Option(equipment, "aras_clear", "Remove sweeper", "Remove the roller and intake assembly", 650);
    NccGarageStock.Patch(clear, "roller");
    NccGarageStock.Patch(clear, "vacuum");
    NccGarageStock.Patch(clear, "vacuum_shadow");
    ArrayPush(body.children, equipment);
    return body;
  }
}
