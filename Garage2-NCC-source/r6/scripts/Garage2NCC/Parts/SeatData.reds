module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_SeatData {

  public static func Meshes() -> array<String> {
    let m: array<String>;
    ArrayPush(m, "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_fl_01.mesh");
    ArrayPush(m, "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_fr_01.mesh");
    ArrayPush(m, "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_seat_fl_01.mesh");
    ArrayPush(m, "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_seat_fr_01.mesh");
    ArrayPush(m, "ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_seats_fl_01.mesh");
    ArrayPush(m, "ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_seats_fr_01.mesh");
    return m;
  }
  public static func Rows(modelKey: String) -> array<String> {
    let r: array<String>;
    switch modelKey {
      case "v_sport1_quadra_sport":

        ArrayPush(r, "merrimac|Thorton Merrimac|r|seat_fr_01|ncc_seat_seat_fr_01_merrimac|1|player_01");
        ArrayPush(r, "merrimac|Thorton Merrimac|l|seat_fl_01|ncc_seat_seat_fl_01_merrimac|0|player_01");
        ArrayPush(r, "centurion|Chevalier Centurion|r|seat_fr_01|ncc_seat_seat_fr_01_centurion|5|suburban_01");
        ArrayPush(r, "centurion|Chevalier Centurion|l|seat_fl_01|ncc_seat_seat_fl_01_centurion|4|suburban_01");
        break;
      case "v_standard25_thorton_merrimac":

        ArrayPush(r, "sport_r7|Quadra Sport R-7|l|seats_fl_01,seats_fl_02|ncc_seat_seats_fl_01_sport_r7|2|suburban_01");
        ArrayPush(r, "sport_r7|Quadra Sport R-7|r|seats_fr_01,seats_fr_02|ncc_seat_seats_fr_01_sport_r7|3|suburban_01");
        break;
      case "v_standard3_mahir_supron":

        ArrayPush(r, "sport_r7|Quadra Sport R-7|l|seat_fl_kurtz_01|ncc_seat_seat_fl_kurtz_01_sport_r7|2|suburban_01");
        ArrayPush(r, "sport_r7|Quadra Sport R-7|r|seat_fr_kurtz|ncc_seat_seat_fr_kurtz_sport_r7|3|suburban_01");
        break;
      case "v_standard3_militech_hellhound":

        ArrayPush(r, "sport_r7|Quadra Sport R-7|l|seat_front_l_01|ncc_seat_seat_front_l_01_sport_r7|2|suburban_01");
        ArrayPush(r, "sport_r7|Quadra Sport R-7|r|seat_front_r_01|ncc_seat_seat_front_r_01_sport_r7|3|suburban_01");
        ArrayPush(r, "centurion|Chevalier Centurion|l|seat_front_l_01|ncc_seat_seat_front_l_01_centurion|4|suburban_01");
        ArrayPush(r, "centurion|Chevalier Centurion|r|seat_front_r_01|ncc_seat_seat_front_r_01_centurion|5|suburban_01");
        break;
      case "v_utilty4_chevalier_centurion":

        ArrayPush(r, "sport_r7|Quadra Sport R-7|l|seats_fl_01|ncc_seat_seats_fl_01_sport_r7|2|suburban_01");
        ArrayPush(r, "sport_r7|Quadra Sport R-7|r|seats_fr_01|ncc_seat_seats_fr_01_sport_r7|3|suburban_01");
        break;
      default: break;
    }
    return r;
  }
}
