module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_MirrorData {

  public static func Donors() -> array<String> {
    return [
      "0|Outlaw|base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_mirror_fl_a_01.mesh|base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_mirror_fr_a_01.mesh|default|default|23,-350,168|-23,-350,168",
      "1|Aerondight|base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_mirror_fl_a_01.mesh|base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_mirror_fr_a_01.mesh|default|default|109,-354,308|-109,-354,308",
      "2|Caliburn|base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__ext01_door_fl_mirror_01.mesh|base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__ext01_door_fr_mirror_01.mesh|default|default|-47,-231,536|57,-231,536",
      "3|Semimaru|base\\vehicles\\sport\\v_sport1_yaiba_semimaru\\entities\\meshes\\v_sport1_yaiba_semimaru__ext01_door_mirror_fl_01.mesh|base\\vehicles\\sport\\v_sport1_yaiba_semimaru\\entities\\meshes\\v_sport1_yaiba_semimaru__ext01_door_mirror_fr_01.mesh|default|default|98,-98,174|-98,-98,174",
      "4|Shion|base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__ext01_door_mirror_fl_01.mesh|base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__ext01_door_mirror_fr_01.mesh|default|default|156,-152,222|-156,-152,222",
      "5|911 Turbo|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__ext01_mirror_fl_01.mesh|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__ext01_mirror_fr_01.mesh|default|cabrio_01|39,-204,144|-39,-204,144",
      "6|Type-66|base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_mirror_l_01.mesh|base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_mirror_r_01.mesh|default|default|24,1178,393|-24,1178,393",
      "7|Alvarado|base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_door_mirror_fl_01.mesh|base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_door_mirror_fr_01.mesh|default|default|127,-204,311|-127,-204,311",
      "8|Supron|base\\vehicles\\standard\\v_standard25_mahir_supron\\entities\\meshes\\v_standard25_mahir_supron__ext01_door_fl_mirror_01.mesh|base\\vehicles\\standard\\v_standard25_mahir_supron\\entities\\meshes\\v_standard25_mahir_supron__ext01_door_fr_mirror_01.mesh|default|default|38,-102,183|-38,-102,183",
      "9|Colby Pickup|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_door_mirror_fl_01.mesh|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_door_mirror_fr_01.mesh|default|default|137,-236,285|-137,-236,285",
      "10|Merrimac|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_door_mirror_fl_01.mesh|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_door_mirror_fr_01.mesh|silver_01|silver_01|91,-219,169|-91,-219,169",
      "11|Columbus|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_door_fl_mirror_01.mesh|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_door_fr_mirror_01.mesh|default|default|-8,-182,236|8,-182,236",
      "12|Bandit|base\\vehicles\\standard\\v_standard2_archer_bandit\\meshes\\v_standard2_archer_bandit__ext01_door_mirror_fl_01.mesh|base\\vehicles\\standard\\v_standard2_archer_bandit\\meshes\\v_standard2_archer_bandit__ext01_door_mirror_fr_01.mesh|default|default|128,-232,438|-128,-232,438",
      "13|Hella|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__ext01_door_mirror_fl_01.mesh|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__ext01_door_mirror_fr_01.mesh|default|default|93,-287,366|-93,-287,366",
      "14|Colby|base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_door_mirror_fl_01.mesh|base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_door_mirror_fr_01.mesh|default|default|101,-192,177|-101,-192,177",
      "15|Galena|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__ext01_door_fl_mirror_02.mesh|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__ext01_door_fr_mirror_02.mesh|default|default|114,-113,286|-114,-113,286",
      "16|Cortes|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_door_fl_mirror_01.mesh|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_door_fr_mirror_01.mesh|default|default|-14,-357,160|14,-357,160",
      "17|Mackinaw|base\\vehicles\\standard\\v_standard3_thorton_mackinaw\\entities\\meshes\\v_standard3_thorton_mackinaw__ext01_door_mirror_fl_01.mesh|base\\vehicles\\standard\\v_standard3_thorton_mackinaw\\entities\\meshes\\v_standard3_thorton_mackinaw__ext01_door_mirror_fr_01.mesh|default|default|67,-182,89|-70,-182,89",
      "18|Mackinaw SUV|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_suv\\entities\\meshes\\v_standard3_thorton_mackinaw_suv__ext01_door_mirror_fl_01.mesh|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_suv\\entities\\meshes\\v_standard3_thorton_mackinaw_suv__ext01_door_mirror_fr_01.mesh|default|default|67,-182,96|-67,-182,96",
      "19|Legatus|base\\vehicles\\utility\\v_utility4_chevalier_legatus\\entities\\meshes\\v_utility4_chevalier_legatus__ext01_mirror_fl_01.mesh|base\\vehicles\\utility\\v_utility4_chevalier_legatus\\entities\\meshes\\v_utility4_chevalier_legatus__ext01_mirror_fr_01.mesh|default|default|30,-221,189|-30,-221,189",
      "20|Riptide|ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_mirror_fl_01.mesh|ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_mirror_fr_01.mesh|default|default|42,1227,94|-42,1227,94",
      "21|Sport R-7|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_door_mirror_fl_01.mesh|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_door_mirror_fr_01.mesh|default|default|49,-188,125|-49,-188,125",
      "22|DeLeon|ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__ext01_door_mirror_fl_01.mesh|ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__ext01_door_mirror_fr_01.mesh|player_01|default|108,-119,357|-108,-119,357"
    ];
  }

  public static func OwnRows(modelKey: String) -> String {
    switch modelKey {
      case "v_sport1_herrera_outlaw": return "mirror_fl|L|23,-350,168|0,0,0;mirror_fr|R|-23,-350,168|0,0,0";
      case "v_sport1_herrera_riptide": return "mirror_fl|R|-42,1227,94|0,0,0;mirror_fl_01|L|42,1227,94|0,0,0";
      case "v_sport1_quadra_sport": return "mirror_fl_01|L|49,-188,125|0,0,0;mirror_fr|R|-49,-188,125|0,0,0";
      case "v_sport1_rayfield_aerondight": return "mirror_fl|L|109,-354,308|0,0,0;v_sport1_rayfield_aerondight__ext01_mirror_fr_a_01|R|-109,-354,308|0,0,0";
      case "v_sport1_rayfield_caliburn": return "v_sport1_rayfield_caliburn__ext01_door_fl_mirror_01|L|-47,-231,536|0,0,0;v_sport1_rayfield_caliburn__ext01_door_fr_mirror_01|R|57,-231,536|0,0,0";
      case "v_sport1_yaiba_semimaru": return "door_mirror_fl|L|98,-98,174|0,0,0;door_mirror_fr|R|-98,-98,174|0,0,0";
      case "v_sport2_mizutani_shion": return "mirror_fl_01|L|156,-152,222|0,0,0;mirror_fr_01|R|-156,-152,222|0,0,0;v_sport2_mizutani_shion__ext01_door_mirror_fl_01|L|156,-152,222|0,0,0";
      case "v_sport2_porsche_911turbo": return "mirror_fl_01|L|39,-204,144|0,0,0;mirror_fr_01|R|-39,-204,144|0,0,0";
      case "v_sport2_quadra_type66": return "mirror_fl|L|24,1178,393|0,0,0;mirror_fr|R|-24,1178,393|0,0,0";
      case "v_sport2_villefort_alvarado": return "mirror_fl|L|127,-204,311|0,0,0;mirror_fr|R|-127,-204,311|0,0,0";
      case "v_sport2_villefort_deleon": return "mirror_fl_01|L|108,-119,357|0,-4,0;mirror_fr_01|R|-108,-119,357|0,4,8";
      case "v_standard25_mahir_supron": return "mirror_fl_01|L|38,-102,183|0,0,0;mirror_fr|R|-38,-102,183|0,0,0";
      case "v_standard25_thorton_colby": return "door_mirror_fl_01|L|137,-236,285|0,0,0;door_mirror_fl_a|L|137,-236,285|0,0,0;door_mirror_fr_01|R|-137,-236,285|0,0,0";
      case "v_standard25_thorton_merrimac": return "mirror_fl_01|L|91,-219,169|0,0,0;mirror_fr_01|R|-91,-219,169|0,0,0";
      case "v_standard25_villefort_columbus": return "mirror_fl_01|L|-8,-182,236|0,0,0;mirror_fr_01|R|8,-182,236|0,0,0";
      case "v_standard2_archer_bandit": return "mirror_fl|L|128,-232,438|0,0,0;mirror_fr|R|-128,-232,438|0,0,0";
      case "v_standard2_archer_hella": return "door_mirror_fl_01|L|93,-287,366|0,0,0;door_mirror_fr_01|R|-93,-287,366|0,0,0";
      case "v_standard2_archer_quartz": return "mirror_fl|L|128,-232,438|0,0,0;mirror_fr|R|-128,-232,438|0,0,0";
      case "v_standard2_thorton_colby": return "mirror_fl|L|101,-192,177|0,0,0;mirror_fr|R|-101,-192,177|0,0,0";
      case "v_standard2_thorton_galena": return "mirror_fl_01|L|114,-113,286|0,0,0;mirror_fr_01|R|-114,-113,286|0,0,0";
      case "v_standard2_villefort_cortes": return "mirror_fl|L|-14,-357,160|0,0,0;mirror_fr|R|14,-357,160|0,0,0";
      case "v_standard3_thorton_mackinaw": return "door_fl_mirror|L|67,-182,89|0,0,0;door_fr_mirror|R|-70,-182,89|0,0,0";
      case "v_utility4_chevalier_legatus": return "mirror_fr|R|-30,-221,189|0,0,0;mirror_l|L|30,-221,189|0,0,0";
      case "v_utility4_thorton_mackinaw": return "mirror_fl_01|L|67,-182,89|0,0,0;mirror_fr_01|R|-70,-182,89|0,0,0";
      default: return "";
    }
  }

  public static func FitIds(modelKey: String) -> String {
    switch modelKey {
      case "v_sport1_herrera_outlaw": return "0,21,1,7,13,6,22,5,9,3,11,20,8,10,12,4,15,16,17,18";
      case "v_sport1_herrera_riptide": return "20,8,10,12,11,4,15,3,16,14,5,22,6,13,2,7,1,0,21";
      case "v_sport1_quadra_sport": return "21,0,1,7,13,6,9,22,5,3,11,20,8,10,12,4,15,16,17,18";
      case "v_sport1_rayfield_aerondight": return "1,7,13,0,6,22,21,5,3,11,20,8,10,12,4,9,15,16,14";
      case "v_sport1_rayfield_caliburn": return "2,14,16,15,4,12,10,8,20,11,3,5,22";
      case "v_sport1_yaiba_semimaru": return "3,11,5,20,22,8,10,6,12,4,13,7,15,16,14,1,0,2,21,9";
      case "v_sport2_mizutani_shion": return "4,12,10,8,20,11,15,16,14,3,2,5,22,6,13,7,1,0,21";
      case "v_sport2_porsche_911turbo": return "5,22,6,13,7,3,1,11,20,8,10,12,4,0,21,15,16,14,2,9";
      case "v_sport2_quadra_type66": return "6,22,13,5,7,1,3,11,0,20,8,21,10,12,4,15,16,14,9";
      case "v_sport2_villefort_alvarado": return "7,13,6,22,5,1,3,0,21,11,20,8,10,12,4,15,16,14,9";
      case "v_sport2_villefort_deleon": return "22,5,6,13,7,3,1,11,20,8,0,10,12,4,21,15,16,14,2,9";
      case "v_standard25_mahir_supron": return "8,10,20,12,4,11,15,16,3,14,5,22,6,2,13,7,1,0,21";
      case "v_standard25_thorton_colby": return "9,21,0,1,7,13,17,6,22,18,5,3";
      case "v_standard25_thorton_merrimac": return "10,12,4,8,20,11,15,16,14,3,5,2,22,6,13,7,1,0,21";
      case "v_standard25_villefort_columbus": return "11,20,8,10,12,4,3,15,16,5,14,22,6,13,7,2,1,0,21";
      case "v_standard2_archer_bandit": return "12,10,4,8,20,11,15,16,14,3,5,2,22,6,13,7,1,0,21";
      case "v_standard2_archer_hella": return "13,7,6,22,5,1,3,0,21,11,20,8,10,12,4,15,16,14,9";
      case "v_standard2_archer_quartz": return "12,10,4,8,20,11,15,16,14,3,5,2,22,6,13,7,1,0,21";
      case "v_standard2_thorton_colby": return "14,16,15,4,12,10,8,2,20,11,3,5,22,6,13,7,1";
      case "v_standard2_thorton_galena": return "15,16,14,4,12,10,8,20,11,2,3,5,22,6,13,7,1,0,21";
      case "v_standard2_villefort_cortes": return "16,15,14,4,12,10,8,20,11,2,3,5,22,6,13,7,1,0";
      case "v_standard3_thorton_mackinaw": return "17,18,9,21,0";
      case "v_utility4_chevalier_legatus": return "19,18,17";
      case "v_utility4_thorton_mackinaw": return "17,18,9,21,0";
      default: return "";
    }
  }
}
