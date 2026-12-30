module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_BareAppData {
  public static func Fix(meshPath: String, app: String) -> String {
    let k: String = StrLower(meshPath) + "|" + app;
    switch k {
      case "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_stwheel_01.mesh|mr_hands_01": return "suburban_01";
      case "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_stwheel_01.mesh|default": return "suburban_01";
      case "ep1\\vehicles\\sport\\v_sport1_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado_hearse__int01_stwheel_01.mesh|default": return "suburban_01";
      case "ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__int01_stwheel_01.mesh|default": return "player_01";
      case "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_stwheel_01.mesh|default": return "player_01";
      case "ep1\\vehicles\\standard\\v_standard3_makigai_tanishi\\entities\\meshes\\v_standard3_makigai_tanishi__ext01_wheel_03.mesh|default": return "black";
      case "base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_wheel_bl_a_01.mesh|default": return "aldecados_01";
      case "ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__ext01_tire_fl_01.mesh|default": return "dusty";
      case "ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__ext01_tire_bl_03.mesh|default": return "dusty";
    }
    return app;
  }
}
