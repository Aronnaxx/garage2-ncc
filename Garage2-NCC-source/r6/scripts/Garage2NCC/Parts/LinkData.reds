module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_LinkData {
  public static func Cars() -> array<String> { return []; }
  public static func Rows(car: String) -> array<String> { return []; }
}
