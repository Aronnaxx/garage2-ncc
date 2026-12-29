module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Type66Body {

  public static func NomadRig(veh: wref<VehicleObject>) -> Bool {
    return StrBeginsWith(NameToString(veh.GetCurrentAppearanceName()), "quadra_type66_nomad_");
  }

  private static func IsPedal(name: CName) -> Bool =
    Equals(name, n"pedals_01") || Equals(name, n"v_common__int01_pedal_standard_01");

  private static func BothPedals(veh: wref<VehicleObject>) -> Bool =
    IsDefined(veh.FindComponentByName(n"pedals_01")) && IsDefined(veh.FindComponentByName(n"v_common__int01_pedal_standard_01"));

  public static func Parts(veh: wref<VehicleObject>, slot: CName, nomad: Bool) -> array<ref<NCC_Type66Part>> {
    let rows: array<ref<NCC_Type66Part>> = NCC_Type66Data.Parts(slot, nomad, NotEquals(nomad, NCC_Type66Body.NomadRig(veh)));

    if Equals(slot, n"t66_cabin") && !NCC_Type66Body.BothPedals(veh) {
      let i: Int32 = ArraySize(rows) - 1;
      while i >= 0 {
        if NCC_Type66Body.IsPedal(StringToName(rows[i].patch.compName)) { ArrayErase(rows, i); }
        i -= 1;
      }
    }
    return rows;
  }

}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_Type66Part {
  public let patch: NCC_PartPatch;
  public let scale: Vector3;
  public let offset: Vector3;

  public static func Hide(name: String) -> ref<NCC_Type66Part> {
    let row: ref<NCC_Type66Part> = new NCC_Type66Part();
    row.patch.compName = name;
    row.patch.meshIdx = -1;
    row.patch.hideComp = true;
    return row;
  }

  public static func Fit(name: String, path: String, app: String, mask: Uint64, scale: Vector3, offset: Vector3) -> ref<NCC_Type66Part> {
    let row: ref<NCC_Type66Part> = NCC_Type66Part.Hide(name);
    row.patch.meshPath = path;
    row.patch.meshApp = app;
    row.patch.chunkMask = mask;
    row.patch.hideComp = false;
    row.offset = offset;
    row.scale = scale;
    return row;
  }

}
