module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_Type66Fit {
  public let changes: array<NCC_PartPatch>;
  public let label: String;
  public let ownedKey: String;
  public let price: Int32;
  public let refusal: String;

  public static func SeatCutout(veh: wref<VehicleObject>, p: NCC_PartPatch) -> Void {
    if p.meshIdx != 458 || p.hideComp || NotEquals(p.compName, "hood_a") ||
       !TDBID.IsValid(NCC_Type66.Origin(veh.GetRecordID())) { return; }
    let hood: ref<MeshComponent> = veh.FindComponentByName(n"hood_a") as MeshComponent;
    if !IsDefined(hood) { return; }
    for row in NCC_Type66Body.Parts(veh, n"t66_hood", false) {
      if Equals(row.patch.compName, "hood_a") {
        let v: Vector3 = row.offset;
        hood.SetLocalPosition(new Vector4(v.X, v.Y, v.Z, 1.0));
        return;
      }
    }
  }

  public static func Displaced(const car: script_ref<NCC_SavedCar>, it: ref<NCC_MenuItem>) -> array<String> {
    let outNames: array<String>;
    let saved: NCC_SavedCar = Deref(car);
    if !IsDefined(it) || ArraySize(saved.parts) == 0 { return outNames; }
    let rows: array<ref<NCC_Type66Part>> = NCC_Type66Data.Parts(StringToName(it.statGroup), it.tierIdx == 1, false);
    for row in rows {
      for part in saved.parts {
        if Equals(part.compName, StringToName(row.patch.compName)) {
          ArrayPush(outNames, row.patch.compName);
          break;
        }
      }
    }
    return outNames;
  }

  public static func HasOverride(const car: script_ref<NCC_SavedCar>, it: ref<NCC_MenuItem>) -> Bool {
    let names: array<String> = NCC_Type66Fit.Displaced(car, it);
    return ArraySize(names) > 0;
  }

}
