module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_AxleFit {
  public let wheelSize: Vector3;
  public let tyreSize: Vector3;
  public let spacing: Float;
  public let known: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_CrossData {

  private static func RimMeshChunk0(idx: Int32) -> String {
    switch idx {
      case 0: return "base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis\\entities\\meshes\\v_sportbike2_arch_nemesis__ext01_wheel_f_01.mesh";
      case 1: return "base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis\\entities\\meshes\\v_sportbike2_arch_nemesis__ext01_wheel_b_01.mesh";
      case 2: return "base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis\\entities\\meshes\\v_sportbike2_arch_nemesis__ext01_wheel_b_sticker_01.mesh";
      case 3: return "base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo\\entities\\meshes\\v_sportbike3_brennan_apollo__ext01_wheel_b_01.mesh";
      case 4: return "base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_wheel_bl_a_01.mesh";
      case 5: return "base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo\\entities\\meshes\\v_sportbike3_brennan_apollo__ext01_wheel_f_02.mesh";
      case 6: return "base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo\\entities\\meshes\\v_sportbike3_brennan_apollo__ext01_wheel_b_02.mesh";
      case 7: return "base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo\\entities\\meshes\\v_sportbike3_brennan_apollo__ext01_wheel_f_kurtz_01.mesh";
      case 8: return "base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo\\entities\\meshes\\v_sportbike3_brennan_apollo__ext01_wheel_b_kurtz_01.mesh";
      case 9: return "base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo\\entities\\meshes\\v_sportbike3_brennan_apollo__ext01_wheel_f_01.mesh";
      case 10: return "base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi\\entities\\meshes\\v_sportbike1_yaiba_kusanagi_asm_r250__ext01_wheel_f_01.mesh";
      case 11: return "base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi\\entities\\meshes\\v_sportbike1_yaiba_kusanagi__ext01_wheel_f_01.mesh";
      case 12: return "base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi\\entities\\meshes\\v_sportbike1_yaiba_kusanagi_asm_r250__ext01_wheel_f_02.mesh";
      case 13: return "base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi\\entities\\meshes\\v_sportbike1_yaiba_kusanagi__ext01_wheel_r_01.mesh";
      case 14: return "base\\vehicles\\standard\\v_standard2_makigai_maimai\\entities\\meshes\\v_standard2_makigai_maimai__ext01_wheel_fl_a_01.mesh";
      case 15: return "base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__ext01_wheel_fl_01.mesh";
      case 16: return "base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__ext01_wheel_bl_01.mesh";
      case 17: return "base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__ext01_wheel_bl_02.mesh";
      case 18: return "ep1\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\wheel_type66.mesh";
      case 19: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66_vtech__ext01_wheel_bl_a_01.mesh";
      case 20: return "base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad\\entities\\meshes\\v_standard3_thorton_mackinaw_nomad__ext01_wheel_fl_01.mesh";
      case 21: return "base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad\\entities\\meshes\\v_standard3_thorton_mackinaw_nomad__ext01_wheel_bl_01.mesh";
      case 22: return "base\\vehicles\\standard\\v_standard3_thorton_mackinaw\\entities\\meshes\\v_standard3_thorton_mackinaw__ext01_wheel_bl_01.mesh";
      case 23: return "ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki\\entities\\meshes\\v_standard2_mizutani_hozuki__ext01_wheel_fl_a_01.mesh";
      case 24: return "base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion_targa__ext01_wheel_fl_02.mesh";
      case 25: return "base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion_targa__ext01_wheel_bl_02.mesh";
      case 26: return "base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_wheel_quadra66_b2_fl_01.mesh";
      case 27: return "base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_wheel_bratsk_fl_a_01.mesh";
      case 28: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_type66_fl.mesh";
      case 29: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_type66_bl.mesh";
      case 30: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_aerondight_fl.mesh";
      case 31: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_aerondight_bl.mesh";
      case 32: return "ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki\\entities\\meshes\\v_standard2_mizutani_hozuki__colby_wheel_01.mesh";
      case 33: return "base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_wheel_fl_a_01.mesh";
      case 34: return "base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_wheel_bl_a_01.mesh";
      case 35: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_alvarado_fl.mesh";
      case 36: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_alvarado_bl.mesh";
      case 37: return "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_fl_02.mesh";
      case 38: return "ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__ext01_wheel_cortes_fl_02.mesh";
      case 39: return "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_bl_center_01.mesh";
      case 40: return "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_fl_police_01.mesh";
      case 41: return "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_fl_police_02.mesh";
      case 42: return "ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__ext01_wheel_fl_01.mesh";
      case 43: return "ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__ext01_wheel_bl_01.mesh";
      case 44: return "base\\vehicles\\standard\\v_standard2_archer_bandit\\meshes\\v_standard2_archer_bandit__ext01_wheel_fl_05.mesh";
      case 45: return "base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__ext01_wheel_fl_02.mesh";
      case 46: return "base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__ext01_wheel_bl_02.mesh";
      case 47: return "base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax_quartz__ext01_wheel_bl_03.mesh";
      case 48: return "base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__ext01_wheel_fl_01.mesh";
      case 49: return "base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__ext01_wheel_bl_01.mesh";
      case 50: return "ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_wheel_f_c_01.mesh";
      case 51: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_bl_01.mesh";
      case 52: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_bl_07.mesh";
      case 53: return "base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__ext01_wheel_zeya_fl_01.mesh";
      case 54: return "base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__ext01_wheel_zeya_bl_01.mesh";
      case 55: return "base\\vehicles\\special\\v_mahir_mt28_coach\\entities\\meshes\\v_mahir_mt28_coach__ext01_wheel_fl.mesh";
      case 56: return "base\\vehicles\\special\\v_mahir_mt28_coach\\entities\\meshes\\v_mahir_mt28_coach__ext01_wheel_bl.mesh";
      case 57: return "base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__ext01_wheel_shion_fl.mesh";
      case 58: return "base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__ext01_wheel_shion_bl.mesh";
      case 59: return "base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__ext01_wheel_bl_02.mesh";
      case 60: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_fl_01.mesh";
      case 61: return "base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__ext01_wheel_shion_custom_fl_01.mesh";
      case 62: return "base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__ext01_wheel_shion_custom_bl_01.mesh";
      case 63: return "ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_wheel_f_a_02.mesh";
      case 64: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_fl_04.mesh";
      case 65: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_bl_04.mesh";
      case 66: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_bl_06.mesh";
      case 67: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_bl_05.mesh";
      case 68: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_fl_06.mesh";
      case 69: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_quadra_turbo_fl_01.mesh";
      case 70: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_quadra_turbo_bl_01.mesh";
      case 71: return "base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__ext01_wheel_wide_cortes_b2_fl_01.mesh";
      case 72: return "base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_wheel_cortes_b2_fl.mesh";
      case 73: return "base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_wheel_cortes_b2_bl.mesh";
      case 74: return "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_bl_01.mesh";
      case 75: return "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_fl_01.mesh";
      case 76: return "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_fl_center_01.mesh";
      case 77: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_cortes_b2_fl.mesh";
      case 78: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_cortes_b2_bl.mesh";
      case 79: return "base\\vehicles\\sport\\v_sport1_yaiba_semimaru\\entities\\meshes\\v_sport1_yaiba_semimaru__ext01_wheel_fl_01.mesh";
      case 80: return "base\\vehicles\\sport\\v_sport1_yaiba_semimaru\\entities\\meshes\\v_sport1_yaiba_semimaru__ext01_wheel_bl_01.mesh";
      case 81: return "base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__ext01_wheel_police_01.mesh";
      case 82: return "base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella_police__ext01_wheel_fl_01.mesh";
      case 83: return "base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__ext01_wheel_fl_01.mesh";
      case 84: return "base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__ext01_wheel_bl_01.mesh";
      case 85: return "base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz__ext01_wheel_fl_02.mesh";
      case 86: return "base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz__ext01_wheel_fl_03.mesh";
      case 87: return "base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz__ext01_wheel_fl_04.mesh";
      case 88: return "base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_wheel_quartz_bl.mesh";
      case 89: return "base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz__ext01_wheel_fl_01.mesh";
      case 90: return "base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz_police_hella_wheel_fl_01.mesh";
      case 91: return "base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__ext01_wheel_fl_01.mesh";
      case 92: return "base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax_quartz__ext01_wheel_fl_03.mesh";
      case 93: return "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_wheel_outlaw_fl_05.mesh";
      case 94: return "ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_wheel_f_a_01.mesh";
      case 95: return "ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_wheel_b_b_01.mesh";
      case 96: return "ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_wheel_b_a_01.mesh";
      case 97: return "base\\vehicles\\standard\\v_standard25_mahir_supron\\entities\\meshes\\v_standard25_mahir_supron__ext01_wheel_fl_a_01.mesh";
      case 98: return "base\\vehicles\\standard\\v_standard2_makigai_maimai\\entities\\meshes\\v_standard2_makigai_maimai__ext01_wheel_fl_02.mesh";
      case 99: return "base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__ext01_wheel_fl_01.mesh";
      case 100: return "base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__ext01_wheel_bl_01.mesh";
      case 101: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66_vtech__ext01_wheel_fl_a_01.mesh";
      case 102: return "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_fl_07.mesh";
      case 103: return "base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__ext01_wheel_wide_type66_fl_01.mesh";
      case 104: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_type66_fl.mesh";
      case 105: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_type66_bl.mesh";
      case 106: return "base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__ext01_wheel_01.mesh";
      case 107: return "base\\vehicles\\standard\\v_standard3_thorton_mackinaw\\entities\\meshes\\v_standard3_thorton_mackinaw__ext01_wheel_fl_01.mesh";
      case 108: return "base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__ext01_wheel_fl_03.mesh";
      case 109: return "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_wheel_fl_a_01.mesh";
      case 110: return "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_wheel_bl_a_01.mesh";
      case 111: return "base\\vehicles\\standard\\v_standard2_archer_quartz_nomad\\entities\\meshes\\v_standard2_archer_quartz_nomad__ext01_wheel_fl_01.mesh";
      case 112: return "base\\vehicles\\standard\\v_standard2_archer_quartz_nomad\\entities\\meshes\\v_standard2_archer_quartz_nomad__ext01_wheel_bl_01.mesh";
      case 113: return "ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz\\entities\\meshes\\v_standard25_mahir_supron_kurtz__ext01_wheel_kurtz_01.mesh";
      case 114: return "ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz\\entities\\meshes\\v_standard25_mahir_supron_kurtz__ext01_wheel_kurtz_02.mesh";
      case 115: return "ep1\\vehicles\\utility\\v_utilty4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__ext01_wheel_kurtz_fl_03.mesh";
      case 116: return "ep1\\vehicles\\utility\\v_utilty4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__ext01_wheel_kurtz_fl_04.mesh";
      case 117: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66_deathrace__ext01_wheel_fl_01.mesh";
      case 118: return "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66_deathrace__ext01_wheel_bl_a_02.mesh";
      case 119: return "ep1\\vehicles\\standard\\v_standard2_thorton_colby_kurtz\\entities\\meshes\\v_standard25_thorton_colby_kurtz_wheel_kurtz_fr_01.mesh";
      case 120: return "base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_wheel_fl_a_01.mesh";
      case 121: return "ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz\\entities\\meshes\\v_standard25_mahir_supron_kurtz__ext01_wheel_kurtz_03.mesh";
      case 122: return "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_wheel_bandit_fl_04.mesh";
      case 123: return "base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_wheel_fl_05.mesh";
      case 124: return "base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_wheel_cortes_b2_fl_01.mesh";
      case 125: return "ep1\\vehicles\\standard\\v_standard3_makigai_tanishi\\entities\\meshes\\v_standard3_makigai_tanishi__ext01_wheel_01.mesh";
      case 126: return "ep1\\vehicles\\standard\\v_standard3_makigai_tanishi\\entities\\meshes\\v_standard3_makigai_tanishi__ext01_wheel_03.mesh";
      case 127: return "ep1\\vehicles\\standard\\v_standard3_makigai_tanishi\\entities\\meshes\\v_standard3_makigai_tanishi__ext01_wheel_02.mesh";
      case 128: return "base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__ext01_wheel_fl_a_01.mesh";
      case 129: return "base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__ext01_wheel_bl_01.mesh";
      case 130: return "base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__ext01_wheel_bl_a_01.mesh";
      case 131: return "base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_wheel_fl_03.mesh";
      case 132: return "base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_wheel_bl_03.mesh";
      case 133: return "base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_wheel_fl_01.mesh";
      case 134: return "base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_wheel_bl_01.mesh";
      case 135: return "base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_wheel_fl_03.mesh";
      case 136: return "base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_wheel_fl_02.mesh";
      case 137: return "base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_wheel_bl_02.mesh";
      case 138: return "base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_wheel_fl_01.mesh";
      case 139: return "base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_wheel_fl_02.mesh";
      case 140: return "base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_wheel_fl_04.mesh";
      case 141: return "base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_wheel_fl_06.mesh";
      case 142: return "base\\vehicles\\standard\\v_standard3_thorton_mackinaw_suv\\entities\\meshes\\v_standard3_thorton_mackinaw_suv__ext01_wheel_fl_01.mesh";
      case 143: return "base\\vehicles\\standard\\v_standard3_thorton_mackinaw_suv\\entities\\meshes\\v_standard3_thorton_mackinaw_suv__ext01_wheel_bl_01.mesh";
      case 144: return "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_wheel_fl_02.mesh";
      case 145: return "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_wheel_fl_player_01.mesh";
      case 146: return "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_wheel_fl_03.mesh";
      case 147: return "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_wheel_fl_06.mesh";
      case 148: return "base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_wheel_fl_01.mesh";
      case 149: return "base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_wheel_outlaw_fl.mesh";
      case 150: return "base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__ext01_wheel_outlaw_bl.mesh";
      case 151: return "base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_fl.mesh";
      case 152: return "base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_bl.mesh";
      case 153: return "ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__ext01_wheel_outlaw_fl.mesh";
      case 154: return "ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__ext01_wheel_outlaw_bl.mesh";
      case 155: return "base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_fl.mesh";
      case 156: return "base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_bl.mesh";
      case 157: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_outlaw_fl.mesh";
      case 158: return "base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__ext01_wheel_outlaw_bl.mesh";
      case 159: return "base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_fl_02.mesh";
      case 160: return "base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_bl_02.mesh";
      case 161: return "base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_fl_02.mesh";
      case 162: return "base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_bl_02.mesh";
      case 163: return "ep1\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_f_heist.mesh";
      case 164: return "ep1\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__ext01_wheel_outlaw_b_heist.mesh";
      case 165: return "ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__ext01_wheel_f_b_01.mesh";
      case 166: return "base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__ext01_wheel_fl_01.mesh";
      case 167: return "base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__ext01_wheel_bl_01.mesh";
      case 168: return "base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__ext01_wheel_fl_04.mesh";
      case 169: return "base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__ext01_wheel_bratsk_fl_01.mesh";
      case 170: return "base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__ext01_wheel_bratsk_bl_01.mesh";
      case 171: return "base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_wheel_fl_01.mesh";
      case 172: return "base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor_police__ext01_wheel_fl_police_01.mesh";
      case 173: return "base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor_police__ext01_wheel_fl_police_02.mesh";
      case 174: return "ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__ext01_wheel_fl_01.mesh";
      case 175: return "ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__ext01_wheel_bl_01.mesh";
      case 176: return "base\\vehicles\\utility\\v_utility4_chevalier_legatus\\entities\\meshes\\v_utility4_chevalier_legatus__ext01_wheel_fl_01.mesh";
      case 177: return "base\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__ext01_wheel_fl_a_01.mesh";
      case 178: return "ep1\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__ext01_wheel_fl_a_02.mesh";
      case 179: return "base\\vehicles\\special\\v_kaukaz_z71_aras\\entities\\meshes\\v_kaukaz_z71_aras__ext01_wheel_fl.mesh";
      case 180: return "base\\vehicles\\utility\\v_utility4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__ext01_wheel_fl_03.mesh";
      case 181: return "base\\vehicles\\utility\\v_utility4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__ext01_wheel_fl_01.mesh";
      case 182: return "base\\vehicles\\utility\\v_utility4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__ext01_wheel_fl_04.mesh";
      case 183: return "ep1\\vehicles\\utility\\v_utilty4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth_police__ext01_wheel_fl_police_01.mesh";
      case 184: return "base\\vehicles\\utility\\v_utility4_thorton_bmf\\entities\\meshes\\v_utility4_thorton_mackinaw_monster__ext01_wheel_fl_01.mesh";
      default: return "";
    }
  }

  public static func GetRimMeshPath(idx: Int32) -> String {
    if idx < 0 || idx >= 185 { return ""; }
    switch idx / 200 {
      case 0: return NCC_CrossData.RimMeshChunk0(idx);
      default: return "";
    }
  }

  public static func GetRimRows() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "R001|Arch Nemesis Mesh 230mm|Bike|0,0,1,1|default;black;violet;camo_01;blue_03_neon;chrome_01;orange_01;gray_02;silver_01;green_02_neon;blue_04;red_01;yellow_02;neon_01;green_03;camo_02_dark;black_02;black_03;gray_01;pink_01;red_02;tygerclaws_boss_01;lina_02|230|192|228|233|96|116|1|v_sportbike2_arch_nemesis|0|D001");
    ArrayPush(rows, "R002|Arch Nemesis Mesh 230mm|Bike|0,0,2,2|default;black;violet;camo_01;blue_03_neon;chrome_01;orange_01;gray_02;silver_01;green_02_neon;blue_04;red_01;yellow_02;neon_01;green_03;camo_02_dark;black_02;black_03;gray_01;pink_01;red_02|230|192|222|0|96|50|1|v_sportbike2_arch_nemesis|0|D001");
    ArrayPush(rows, "R003|Brennan Apollo 20-spoke 215mm|Bike|3,3,4,4|black_01;white_yellow_01;black_red_01;orange_01;black_white_01;chrome_red_01;gold_01;cyan_01;cyan_02;carbon_01_dusty;stunt_bike_01;aldecados_01;wraiths_01;deathrace_01;red_01;wraiths_01_dusty;aldecados_01_dusty;aldecados_01_dusty_light;red_01_dusty;deathrace_01_dusty|215|203|235|350|105|310|1|v_sportbike3_brennan_apollo|0|D002");
    ArrayPush(rows, "R004|Brennan Apollo 5-spoke 222mm|Bike|5,5,6,6|default;player_01|222|150|210|194|75|97|1|v_sportbike3_brennan_apollo|0|D003");
    ArrayPush(rows, "R005|Brennan Apollo 5-spoke 222mm|Bike|5,5,5,5|default;player_01|222|150|222|150|75|75|1|v_sportbike3_brennan_apollo|0|D003");
    ArrayPush(rows, "R006|Brennan Apollo Kurtz Mesh 227mm|Bike|7,7,8,8|kurtz_01|227|145|215|212|73|112|1|v_sportbike3_brennan_apollo|0|D004");
    ArrayPush(rows, "R007|Brennan Apollo Kurtz Mesh 227mm|Bike|7,7,7,7|kurtz_01|227|145|227|145|73|73|1|v_sportbike3_brennan_apollo|0|D004");
    ArrayPush(rows, "R008|Brennan Apollo Mesh 227mm|Bike|9,9,3,3|black_01;white_yellow_01;black_red_01;orange_01;black_white_01;chrome_red_01;gold_01;cyan_01;cyan_02;stunt_bike_01;kurtz_01;carbon_01_dusty|227|145|215|203|73|105|1|v_sportbike3_brennan_apollo|0|D005");
    ArrayPush(rows, "R009|Brennan Apollo Mesh 227mm|Bike|9,9,9,9|black_01;white_yellow_01;black_red_01;orange_01;black_white_01;chrome_red_01;gold_01;cyan_01;cyan_02;stunt_bike_01;kurtz_01|227|145|227|145|73|73|1|v_sportbike3_brennan_apollo|0|D005");
    ArrayPush(rows, "R010|Yaiba Kusanagi 16-spoke 231mm|Bike|10,10,10,10|default|231|160|231|160|80|80|1|v_sportbike1_yaiba_kusanagi|0|D006");
    ArrayPush(rows, "R011|Yaiba Kusanagi Mesh A 231mm|Bike|11,11,11,11|default;red;yellow;mox_01;player_02;player_03|231|160|231|160|80|80|1|v_sportbike1_yaiba_kusanagi|0|D007");
    ArrayPush(rows, "R012|Yaiba Kusanagi Mesh B 231mm|Bike|12,12,12,12|default|231|160|231|160|80|80|1|v_sportbike1_yaiba_kusanagi|0|D008");
    ArrayPush(rows, "R013|Yaiba Kusanagi R 8-spoke 263mm|Bike|13,13,13,13|default;blue;red;yellow;mox_01;player_02;player_03|263|254|263|254|127|127|1|v_sportbike1_yaiba_kusanagi|0|D009");
    ArrayPush(rows, "R014|Makigai Maimai Mesh 170mm|Deep dish|14,14,14,14|poor_01;suburban_01;suburban_02;suburban_03;suburban_04;urban_01;urban_02;urban_03|170|243|170|243|147|147|-1|v_standard2_makigai_maimai|0|D010");
    ArrayPush(rows, "R015|Quadra Turbo Mesh A 265mm|Deep dish|15,15,16,16|default;player;tygerclaws_01;tygerclaws_04;tygerclaws_05;tygerclaws_06;turbo_urban05;turbo_urban02;chrome;black_blue;neomilitarism;entropism|265|375|282|644|272|429|-1|v_sport1_quadra_turbo|0|D011");
    ArrayPush(rows, "R016|Quadra Turbo Mesh A 265mm|Deep dish|15,15,17,17|default;player;tygerclaws_01;tygerclaws_04;tygerclaws_05;tygerclaws_06;turbo_urban05;turbo_urban02;chrome;black_blue;neomilitarism;entropism;tygerclaws_03|265|375|282|424|272|348|-1|v_sport1_quadra_turbo|0|D011");
    ArrayPush(rows, "R017|Turbo Mesh C / Square|Deep dish|18,18,18,18|default|280|424|280|424|245|245|-1|v_sport1_herrera_outlaw|120|D012");
    ArrayPush(rows, "R018|Quadra Turbo Mesh B 282mm|Deep dish|16,16,16,16|player;neomilitarism;entropism|282|644|282|644|429|429|-1|v_sport1_quadra_turbo|0|D013");
    ArrayPush(rows, "R019|Quadra Turbo Mesh B 282mm|Deep dish|16,16,17,17|player;neomilitarism;entropism;default;tygerclaws_03;tygerclaws_04;tygerclaws_05;tygerclaws_06;black_blue;chrome;turbo_urban02;turbo_urban05|282|644|282|424|429|348|-1|v_sport1_quadra_turbo|0|D013");
    ArrayPush(rows, "R020|Quadra Type-66 12-spoke C 344mm|Deep dish|19,19,19,19|default;orange|344|572|344|572|446|446|-1|v_sport2_quadra_type66|0|D014");
    ArrayPush(rows, "R021|Thorton Galena 12-spoke B 260mm|Deep dish|20,20,20,20|default;black_dusty_01|260|369|260|369|269|269|-1|v_standard3_thorton_mackinaw|87|D015");
    ArrayPush(rows, "R022|Thorton Mackinaw 12-spoke 260mm|Deep dish|21,21,21,21|default;black_dusty_01|260|628|260|628|573|573|-1|v_standard3_thorton_mackinaw|0|D016");
    ArrayPush(rows, "R023|Thorton Mackinaw Mesh 279mm|Deep dish|22,22,22,22|default;deathrace_01|279|589|279|589|540|540|-1|v_standard3_thorton_mackinaw|0|D017");
    ArrayPush(rows, "R024|Mizutani Hozuki 4-spoke 272mm|Luxury|23,23,23,23|default|272|276|272|276|150|150|1|v_standard2_mizutani_hozuki|112|D018");
    ArrayPush(rows, "R025|Mizutani Shion 15-spoke 320mm|Luxury|24,24,25,25|default;takemura_01|320|362|323|473|315|369|-1|v_sport2_mizutani_shion|0|D019");
    ArrayPush(rows, "R026|Quadra Type-66 12-spoke A 304mm|Luxury|26,26,27,27|default;growl_fm;q_104_holo|304|338|277|296|174|158|1|v_standard25_villefort_columbus|0|D020");
    ArrayPush(rows, "R027|Quadra Type-66 12-spoke A 304mm|Luxury|26,26,26,26|default;growl_fm|304|338|304|338|174|174|1|v_standard25_villefort_columbus|0|D020");
    ArrayPush(rows, "R028|Quadra Type-66 12-spoke A 363mm|Luxury|28,28,29,29|default|363|386|363|432|388|395|-1|v_sport1_rayfield_aerondight|0|D020");
    ArrayPush(rows, "R029|Rayfield Aerondight 16-spoke 353mm|Luxury|30,30,31,31|default;kerry|353|367|353|409|382|382|-1|v_sport1_rayfield_aerondight|0|D021");
    ArrayPush(rows, "R030|Hozuki Colby 20-Spoke|Luxury|32,32,32,32|default;poor_01;poor_02;valentinos_01;orange|262|305|262|305|167|167|-1|v_standard2_mizutani_hozuki|106|D022");
    ArrayPush(rows, "R031|Villefort Alvarado 18-spoke B 319mm|Luxury|33,33,34,34|default;poor_01;poor_02;valentinos_01;valentinos_02;mox_01|319|340|319|484|219|278|-1|v_sport2_villefort_alvarado|0|D023");
    ArrayPush(rows, "R032|Villefort Alvarado 18-spoke A 345mm|Luxury|35,35,36,36|default|345|391|345|426|398|398|-1|v_sport1_rayfield_aerondight|0|D024");
    ArrayPush(rows, "R033|Cortes 20-Spoke|Luxury|37,37,37,37|default;primer_black|277|278|277|278|228|228|-1|v_standard2_villefort_cortes|0|D025");
    ArrayPush(rows, "R034|Deleon Cortes 20-Spoke|Luxury|38,38,38,38|default;primer_black;wheel_beige;wheel_blue;wheel_yellow;wheel_gray|277|278|277|278|228|228|-1|v_sport2_villefort_deleon|90|D025");
    ArrayPush(rows, "R035|Villefort Cortes Center 3-spoke 238mm|Luxury|39,39,39,18|default;delamain;kangtao_01;padre;chrome;copper;gunmetal;red;turquoise|238|120|238|120|196|196|-1|v_standard2_villefort_cortes|0|D026");
    ArrayPush(rows, "R036|Cortes Patrol / Square|Luxury|40,40,40,40|default;police_01|247|303|247|303|277|277|-1|v_standard2_villefort_cortes|0|D027");
    ArrayPush(rows, "R037|Cortes Patrol / Staggered|Luxury|40,40,41,41|default;police_01;suburban_01;wraiths_01;player_01;aldecados_01;aldecados_02;wraiths_02|247|303|247|318|277|293|-1|v_standard2_villefort_cortes|0|D027");
    ArrayPush(rows, "R038|Villefort Deleon 8-spoke 245mm|Luxury|42,42,43,43|default;wheel_02;wheel_03;wheel_04;wheel_01;wheel_05;wheel_06;wheel_07|245|265|245|265|137|137|-1|v_sport2_villefort_deleon|94|D028");
    ArrayPush(rows, "R039|Bandit Mesh|Mesh|44,44,44,44|default|290|317|290|317|302|302|-1|v_standard2_archer_bandit|0|D029");
    ArrayPush(rows, "R040|Thrax Mesh / Standard|Mesh|45,45,46,46|default;maelstrom_red_01|313|339|314|413|223|246|-1|v_standard2_chevalier_thrax|0|D030");
    ArrayPush(rows, "R041|Thrax Mesh / Quartz Rear|Mesh|45,45,47,47|default;maelstrom_red_01;valentinos_01;red;silver_poor;silver;black_poor|313|339|329|432|223|261|-1|v_standard2_chevalier_thrax|0|D030");
    ArrayPush(rows, "R042|Chevalier Thrax Mesh A 328mm|Mesh|48,48,49,49|default;dirty_01;valentinos_01;maelstrom_red_01;maelstrom_green_01;maelstrom_red_01_dusty;valentinos_01_dusty;maelstrom_green_dusty|328|352|328|427|259|228|-1|v_standard2_chevalier_thrax|0|D031");
    ArrayPush(rows, "R043|Herrera Riptide C Mesh 246mm|Mesh|50,50,51,51|default;green_01;yellow_01;dark_01;purple_01;orange_01;pink_01;pink_02;black_01;silver_dark_01|246|108|250|368|193|278|-1|v_sport1_herrera_riptide|0|D032");
    ArrayPush(rows, "R044|Herrera Riptide C Mesh 246mm|Mesh|50,50,52,52|default;green_01;yellow_01;dark_01;purple_01;orange_01;pink_01;pink_02|246|108|353|486|193|282|-1|v_sport1_herrera_riptide|90|D032");
    ArrayPush(rows, "R045|Kaukaz Zeya Mesh 354mm|Mesh|53,53,54,54|default|354|413|365|413|223|223|1|v_standard3_chevalier_emperor|0|D033");
    ArrayPush(rows, "R046|Mahir MT28 Coach Mesh 378mm|Mesh|55,55,56,56|default|378|454|284|568|244|353|-1|v_mahir_mt28_coach|0|D034");
    ArrayPush(rows, "R047|Mizutani Shion Mesh 323mm|Mesh|57,57,58,58|default;clean_01;clean_02;tygerclaws_01;tygerclaws_02;tygerclaws_03;tygerclaws_04|323|341|323|470|263|304|-1|v_sport2_mizutani_shion|0|D035");
    ArrayPush(rows, "R048|Porsche 911 Turbo Mesh 265mm|Mesh|59,59,59,59|default|265|305|265|305|272|272|-1|v_sport2_porsche_911turbo|0|D036");
    ArrayPush(rows, "R049|Quadra Sport Mesh B 236mm|Mesh|60,60,51,51|default;black_01;silver_dark_01|236|250|250|368|240|278|-1|v_sport1_quadra_sport|0|D037");
    ArrayPush(rows, "R050|Shion Custom Mesh|Mesh|61,61,62,62|default;custom_02;custom_03;custom_01;custom_04;custom_05;custom_06;custom_07;custom_08;custom_09;custom_10;custom_11;custom_12|270|308|270|450|231|296|-1|v_sport2_mizutani_shion|0|D038");
    ArrayPush(rows, "R051|Quadra Sport Mesh A 270mm|Mesh|61,24,25,25|default;custom_02;custom_03;custom_01;custom_04;custom_05;custom_06;custom_07;custom_08;custom_09;custom_10;custom_11;custom_12;takemura_01|270|308|323|473|231|369|-1|v_sport2_mizutani_shion|0|D038");
    ArrayPush(rows, "R052|Riptide Mesh / Square|Mesh|63,63,63,63|default;custom_02;custom_03;custom_01;custom_04;custom_05;custom_06;custom_07;custom_08;custom_09;custom_10;custom_11;custom_12|270|308|270|308|231|231|-1|v_sport1_herrera_riptide|0|D038");
    ArrayPush(rows, "R053|Sport R7 Custom Mesh|Mesh|64,64,65,65|default;custom_02;custom_03;custom_01;custom_04;custom_05;custom_06;custom_07;custom_08;custom_09;custom_10;custom_11;custom_12;custom_13|270|308|270|450|231|296|-1|v_sport1_quadra_sport|85|D038");
    ArrayPush(rows, "R054|Sport R7 Mesh / Narrow Rear|Mesh|66,66,67,67|default;poor_01;orange_01|280|336|260|286|208|262|-1|v_sport1_quadra_sport|81|D039");
    ArrayPush(rows, "R055|Sport R7 Mesh / Wide Rear|Mesh|66,66,68,68|default;poor_01|280|336|280|424|208|245|-1|v_sport1_quadra_sport|0|D039");
    ArrayPush(rows, "R056|Sport R7 Mesh / Deleon Rear|Mesh|66,66,43,43|default;poor_01;wheel_02;wheel_03;wheel_04;wheel_01;wheel_05;wheel_06;wheel_07|280|336|245|265|208|137|-1|v_sport1_quadra_sport|0|D039");
    ArrayPush(rows, "R057|Turbo Mesh C / Wide Rear|Mesh|69,69,70,70|default|280|336|280|424|208|245|-1|v_sport2_quadra_type66|0|D012");
    ArrayPush(rows, "R058|Quadra Turbo Mesh C 280mm|Mesh|69,69,19,19|default;orange|280|336|344|572|208|446|-1|v_sport2_quadra_type66|0|D012");
    ArrayPush(rows, "R059|Villefort Cortes Mesh A 261mm|Mesh|71,71,71,71|default|261|328|261|328|277|277|-1|v_standard2_thorton_galena|0|D040");
    ArrayPush(rows, "R060|Villefort Cortes Mesh B 314mm|Mesh|72,72,73,73|default|314|352|314|507|238|270|-1|v_sport2_villefort_alvarado|0|D041");
    ArrayPush(rows, "R061|Villefort Cortes Mesh C 317mm|Mesh|74,74,74,74|default;delamain;kangtao_01;padre;chrome;copper;gunmetal|317|373|317|373|242|242|-1|v_standard2_villefort_cortes|0|D042");
    ArrayPush(rows, "R062|Villefort Cortes Mesh D 317mm|Mesh|75,75,75,75|default;padre;delamain;chrome;copper;gunmetal;red;turquoise|317|379|317|379|248|248|-1|v_standard2_villefort_cortes|0|D043");
    ArrayPush(rows, "R063|Villefort Cortes Mesh D 317mm (staggered)|Mesh|75,75,74,74|default;padre;delamain;chrome;copper;gunmetal;red;turquoise;kangtao_01|317|379|317|373|248|242|-1|v_standard2_villefort_cortes|0|D043");
    ArrayPush(rows, "R064|Villefort Cortes Mesh D 317mm|Mesh|75,76,75,75|default;padre;delamain;chrome;copper;gunmetal;red;turquoise|317|379|317|379|248|248|-1|v_standard2_villefort_cortes|0|D043");
    ArrayPush(rows, "R065|Villefort Cortes Mesh A 320mm|Mesh|77,77,78,78|default|320|354|330|482|212|294|-1|v_sport2_quadra_type66|0|D040");
    ArrayPush(rows, "R066|Yaiba Semimaru Mesh 302mm|Mesh|79,79,80,80|default;chrome_01;chameleon_01;orange_01|302|316|296|463|261|388|-1|v_sport1_yaiba_semimaru|0|D044");
    ArrayPush(rows, "R067|Hella Patrol / Square|Multi-spoke|81,81,81,81|default|244|246|244|246|190|190|-1|v_standard2_thorton_galena|115|D045");
    ArrayPush(rows, "R068|Hella Patrol / Cortes Rear|Multi-spoke|81,81,71,71|default|244|246|261|328|190|277|-1|v_standard2_thorton_galena|0|D045");
    ArrayPush(rows, "R069|Archer Hella 16-spoke 266mm|Multi-spoke|82,82,82,82|default|266|310|266|310|206|206|-1|v_standard2_archer_hella|0|D045");
    ArrayPush(rows, "R070|Archer Hella 20-spoke B 278mm|Multi-spoke|83,83,84,84|default|278|315|286|341|211|243|-1|v_standard2_archer_hella|0|D046");
    ArrayPush(rows, "R071|Archer Quartz 12-spoke B 299mm|Multi-spoke|85,85,85,85|default;silver;silver_poor;black_poor;red;valentinos_01|299|315|299|315|279|279|-1|v_standard2_archer_quartz|0|D047");
    ArrayPush(rows, "R072|Archer Quartz 16-spoke B 299mm|Multi-spoke|86,86,86,86|default;poor_01;poor_02;clean_01;clean_02;clean_04;golden_01;chrome_01;clean_red|299|316|299|316|280|280|-1|v_standard2_archer_quartz|0|D048");
    ArrayPush(rows, "R073|Archer Quartz 16-spoke A 303mm|Multi-spoke|87,87,88,88|clean_04;golden_01;chrome_01;clean_red|303|342|323|438|302|240|-1|v_standard2_archer_quartz|115|D049");
    ArrayPush(rows, "R074|Archer Quartz 8-spoke 278mm|Multi-spoke|89,89,89,89|default;poor_01|278|303|278|303|275|275|-1|v_standard2_archer_quartz|0|D050");
    ArrayPush(rows, "R075|Archer Quartz Police Hella 16-spoke 294mm|Multi-spoke|90,90,90,90|default;tygerclaws_01|294|295|294|295|268|268|-1|v_standard2_archer_quartz|0|D051");
    ArrayPush(rows, "R076|Chevalier Emperor 18-spoke 354mm|Multi-spoke|91,91,91,91|default;deathrace_01;deathrace_02;q305_hologram;q305_hologram_red|354|433|354|433|219|219|-1|v_standard3_chevalier_emperor|0|D052");
    ArrayPush(rows, "R077|Chevalier Thrax 12-spoke 325mm|Multi-spoke|92,92,47,47|default;valentinos_01;red;silver_poor;silver;black_poor|325|354|329|432|224|261|-1|v_standard2_chevalier_thrax|0|D053");
    ArrayPush(rows, "R078|Merrimac Outlaw 7-Spoke|Multi-spoke|93,93,93,93|default|342|359|342|359|197|197|1|v_standard25_thorton_merrimac|95|D054");
    ArrayPush(rows, "R079|Herrera Riptide 16-spoke 217mm|Multi-spoke|94,94,95,95|default;green_01;purple_01;yellow_01;blue_01;black_01|217|98|230|179|114|160|-1|v_sport1_herrera_riptide|94|D055");
    ArrayPush(rows, "R080|Herrera Riptide 16-spoke 217mm|Multi-spoke|94,50,96,96|default;green_01;purple_01;yellow_01;blue_01;black_01|217|98|299|435|114|235|-1|v_sport1_herrera_riptide|0|D055");
    ArrayPush(rows, "R081|Herrera Riptide 16-spoke 217mm|Multi-spoke|94,60,95,51|default;green_01;purple_01;yellow_01;blue_01;black_01|217|98|230|179|114|160|-1|v_sport1_herrera_riptide|0|D055");
    ArrayPush(rows, "R082|Mahir Supron 16-spoke 223mm|Multi-spoke|97,97,97,97|default;tap_tap|223|240|223|240|144|144|-1|v_standard25_mahir_supron|0|D056");
    ArrayPush(rows, "R083|Makigai Maimai 16-spoke 169mm|Multi-spoke|98,98,98,98|default;clean_02;clean_03;dirty_01;dirty_02|169|167|169|167|85|85|1|v_standard2_makigai_maimai|0|D057");
    ArrayPush(rows, "R084|911 Turbo / Classic|Multi-spoke|99,99,100,100|default|260|230|260|286|205|262|-1|v_sport2_porsche_911turbo|0|D058");
    ArrayPush(rows, "R085|911 Turbo / Wide Rear|Multi-spoke|99,99,59,59|default|260|230|265|305|205|272|-1|v_sport2_porsche_911turbo|0|D058");
    ArrayPush(rows, "R086|911 Turbo / R7 Deep Rear|Multi-spoke|99,99,51,51|default;black_01;silver_dark_01|260|230|250|368|205|278|-1|v_sport2_porsche_911turbo|86|D058");
    ArrayPush(rows, "R087|911 Turbo / R7 Rear|Multi-spoke|99,99,67,67|default;orange_01|260|230|260|286|205|262|-1|v_sport2_porsche_911turbo|0|D058");
    ArrayPush(rows, "R088|Quadra Sport 16-spoke 326mm|Multi-spoke|101,101,19,19|default;dark;white_red;gray_yellow;orange|326|393|344|572|339|446|-1|v_sport2_quadra_type66|0|D059");
    ArrayPush(rows, "R089|Quadra Sport 16-spoke 326mm|Multi-spoke|101,101,101,101|default;dark;white_red;gray_yellow|326|393|326|393|339|339|-1|v_sport2_quadra_type66|105|D059");
    ArrayPush(rows, "R090|Quadra Sport 16-spoke 326mm|Multi-spoke|102,102,52,52|default;dark;white_red;gray_yellow|326|393|353|486|339|282|-1|v_sport1_quadra_sport|0|D059");
    ArrayPush(rows, "R091|Quadra Sport 16-spoke 326mm|Multi-spoke|102,102,68,68|default;dark;white_red;gray_yellow;poor_01|326|393|280|424|339|245|-1|v_sport1_quadra_sport|72|D059");
    ArrayPush(rows, "R092|Quadra Type-66 12-spoke A 263mm|Multi-spoke|103,103,103,103|default|263|336|263|336|280|280|-1|v_standard2_thorton_galena|0|D020");
    ArrayPush(rows, "R093|Quadra Type-66 12-spoke B 332mm|Multi-spoke|104,104,105,105|default|332|363|344|496|225|298|-1|v_sport2_quadra_type66|0|D060");
    ArrayPush(rows, "R094|Thorton Galena 18-spoke 250mm|Multi-spoke|106,106,106,106|default;voodoo_01;poor_02|250|235|250|235|185|185|-1|v_standard2_thorton_galena|0|D061");
    ArrayPush(rows, "R095|Thorton Mackinaw 20-spoke A 291mm|Multi-spoke|107,107,107,107|default;clean_01;black_dirt;green_dirt;silver_dusty_01;black_dusty|291|354|291|354|238|238|-1|v_standard3_thorton_mackinaw|83|D062");
    ArrayPush(rows, "R096|Archer Hella 20-spoke A 253mm|Nomad|108,109,110,108|default;white_01;aldecados_02;wraiths_01;aldecados_01;player_01;aldecados_03;wraiths_02;wraiths_03|253|293|315|481|207|388|-1|v_standard2_archer_hella|0|D063");
    ArrayPush(rows, "R097|Archer Hella 20-spoke A 253mm|Nomad|108,108,108,108|default;white_01;aldecados_02;wraiths_01|253|293|253|293|207|207|-1|v_standard2_archer_hella|0|D063");
    ArrayPush(rows, "R098|Archer Quartz 12-spoke A 254mm|Nomad|111,111,112,112|aldecaldos_01;wraiths_01;wraiths_02;aldecaldos_02|254|348|259|463|348|443|-1|v_standard2_archer_quartz|0|D064");
    ArrayPush(rows, "R099|Mahir Supron Kurtz 12-spoke 277mm|Nomad|113,113,113,113|default;militia_01|277|334|277|334|297|297|-1|v_standard3_mahir_supron|0|D065");
    ArrayPush(rows, "R100|Mahir Supron Kurtz Mesh 275mm|Nomad|114,113,114,113|default|275|328|275|328|300|300|-1|v_standard3_mahir_supron|0|D066");
    ArrayPush(rows, "R101|Mahir Supron Kurtz Mesh 275mm|Nomad|114,114,114,114|default|275|328|275|328|300|300|-1|v_standard3_mahir_supron|0|D066");
    ArrayPush(rows, "R102|Militech Behemoth Kurtz 20-spoke 384mm|Nomad|115,115,116,116|default|384|545|389|469|317|239|-1|v_utilty4_militech_behemoth|0|D067");
    ArrayPush(rows, "R103|Quadra Type-66 12-spoke D 278mm|Nomad|117,117,118,118|default|278|353|316|560|231|400|-1|v_sport2_quadra_type66|0|D068");
    ArrayPush(rows, "R104|Thorton Colby 12-spoke A 306mm|Nomad|109,109,110,110|aldecados_01;wraiths_01;white_01;player_01;aldecados_02;aldecados_03;wraiths_02;wraiths_03|306|382|315|481|302|388|-1|v_sport2_quadra_type66|0|D069");
    ArrayPush(rows, "R105|Thorton Colby 12-spoke A 306mm|Nomad|109,109,110,108|aldecados_01;wraiths_01;white_01;player_01;aldecados_02;aldecados_03;wraiths_02;wraiths_03|306|382|315|481|302|388|-1|v_sport2_quadra_type66|0|D069");
    ArrayPush(rows, "R106|Thorton Colby Kurtz 18-spoke 326mm|Nomad|119,119,119,119|default;kurtz_02;kurtz_03;militia_01|326|334|326|334|175|175|1|v_standard2_thorton_colby|0|D070");
    ArrayPush(rows, "R107|Thorton Galena 12-spoke B 235mm|Nomad|4,4,4,4|aldecados_01;wraiths_01;deathrace_01;red_01;wraiths_01_dusty;aldecados_01_dusty;aldecados_01_dusty_light;red_01_dusty;deathrace_01_dusty|235|350|235|350|310|310|-1|v_standard2_thorton_galena|122|D015");
    ArrayPush(rows, "R108|Thorton Galena 12-spoke A 236mm|Nomad|120,120,108,108|default;deathrace_01;silver_01;brown_01;black_dusty;red;cyan;black;silver_dusty;red_dusty;black_dusty_light;white_01;aldecados_02;wraiths_01|236|224|253|293|233|207|-1|v_standard2_thorton_galena|0|D071");
    ArrayPush(rows, "R109|Thorton Galena 12-spoke A 236mm|Nomad|120,120,48,48|default;deathrace_01;silver_01;brown_01;black_dusty;red;cyan;black;silver_dusty;red_dusty;black_dusty_light;dirty_01;valentinos_01;maelstrom_red_01;maelstrom_green_01;maelstrom_red_01_dusty;valentinos_01_dusty;maelstrom_green_dusty|236|224|328|352|233|259|-1|v_standard2_thorton_galena|120|D071");
    ArrayPush(rows, "R110|Thorton Galena 12-spoke A 236mm|Nomad|120,120,48,4|default;deathrace_01;silver_01;brown_01;black_dusty;red;cyan;black;silver_dusty;red_dusty;black_dusty_light;dirty_01;valentinos_01;maelstrom_red_01;maelstrom_green_01;maelstrom_red_01_dusty;valentinos_01_dusty;maelstrom_green_dusty|236|224|328|352|233|259|-1|v_standard2_thorton_galena|0|D071");
    ArrayPush(rows, "R111|Galena 12-Spoke / Wide Rear|Nomad|120,120,4,4|default;deathrace_01;silver_01;brown_01;black_dusty;red;cyan;black;silver_dusty;red_dusty;black_dusty_light;aldecados_01;wraiths_01;red_01;wraiths_01_dusty;aldecados_01_dusty;aldecados_01_dusty_light;red_01_dusty;deathrace_01_dusty|236|224|235|350|233|310|-1|v_standard2_thorton_galena|0|D071");
    ArrayPush(rows, "R112|Galena 12-Spoke / Square|Nomad|120,120,120,120|default;deathrace_01;silver_01;brown_01;black_dusty;red;cyan;black;silver_dusty;red_dusty;black_dusty_light|236|224|236|224|233|233|-1|v_standard2_thorton_galena|122|D071");
    ArrayPush(rows, "R113|Thorton Galena 12-spoke B 260mm|Nomad|20,20,21,21|default;black_dusty_01|260|369|260|628|269|573|-1|v_standard3_thorton_mackinaw|0|D015");
    ArrayPush(rows, "R114|Thorton Galena 12-spoke A 280mm|Nomad|121,121,121,121|default;silver_01|280|338|280|338|295|295|-1|v_standard3_mahir_supron|135|D071");
    ArrayPush(rows, "R115|Thorton Mackinaw 20-spoke A 291mm|Nomad|107,107,48,48|default;clean_01;black_dirt;green_dirt;silver_dusty_01;black_dusty;dirty_01;valentinos_01;maelstrom_red_01;maelstrom_green_01;maelstrom_red_01_dusty;valentinos_01_dusty;maelstrom_green_dusty|291|354|328|352|238|259|-1|v_standard3_thorton_mackinaw|91|D062");
    ArrayPush(rows, "R116|Thorton Mackinaw 20-spoke A 291mm|Nomad|107,107,48,4|default;clean_01;black_dirt;green_dirt;silver_dusty_01;black_dusty;dirty_01;valentinos_01;maelstrom_red_01;maelstrom_green_01;maelstrom_red_01_dusty;valentinos_01_dusty;maelstrom_green_dusty|291|354|328|352|238|259|-1|v_standard3_thorton_mackinaw|0|D062");
    ArrayPush(rows, "R117|Thorton Mackinaw 20-spoke A 291mm|Nomad|107,107,4,4|default;clean_01;black_dirt;green_dirt;silver_dusty_01;black_dusty;aldecados_01;wraiths_01;deathrace_01;red_01;wraiths_01_dusty;aldecados_01_dusty;aldecados_01_dusty_light;red_01_dusty;deathrace_01_dusty|291|354|235|350|238|310|-1|v_standard3_thorton_mackinaw|0|D062");
    ArrayPush(rows, "R118|Thorton Mackinaw 20-spoke A 291mm|Nomad|107,107,22,22|default;clean_01;black_dirt;green_dirt;silver_dusty_01;black_dusty;deathrace_01|291|354|279|589|238|540|-1|v_standard3_thorton_mackinaw|95|D062");
    ArrayPush(rows, "R119|Villefort Cortes Police 5-spoke 247mm|Nomad|41,41,41,41|default;suburban_01;wraiths_01;player_01;aldecados_01;aldecados_02;wraiths_02|247|318|247|318|293|293|-1|v_standard2_villefort_cortes|0|D072");
    ArrayPush(rows, "R120|Merrimac Bandit Mesh|Off-road|122,122,122,122|default|290|317|290|317|302|302|-1|v_standard25_thorton_merrimac|114|D029");
    ArrayPush(rows, "R121|Colby / Hella Rear|Off-road|123,123,84,84|default|254|348|286|341|178|243|1|v_standard2_thorton_colby|0|D046");
    ArrayPush(rows, "R122|Colby / Square|Off-road|123,123,123,123|default|254|348|254|348|178|178|1|v_standard2_thorton_colby|0|D046");
    ArrayPush(rows, "R123|Bratsk Mesh / Square|Off-road|27,27,27,27|default;q_104_holo;growl_fm|277|296|277|296|158|158|1|v_standard25_villefort_columbus|0|D073");
    ArrayPush(rows, "R124|Bratsk Mesh / Cortes Rear|Off-road|27,27,124,124|default;q_104_holo;growl_fm;judys_van|277|296|290|304|158|158|1|v_standard25_villefort_columbus|0|D073");
    ArrayPush(rows, "R125|Tanishi 12-Spoke / Square|Off-road|125,125,125,125|default;wheel_black;wheel_white;wheel_gray;wheel_white_dirty;wheel_black_dirty;wheel_gray_dirty|232|296|232|296|148|148|1|v_standard3_makigai_tanishi|0|D074");
    ArrayPush(rows, "R126|Tanishi 12-Spoke / Wide Rear|Off-road|125,125,126,126|default;wheel_black;wheel_white;wheel_gray;wheel_white_dirty;wheel_black_dirty;wheel_gray_dirty;black;silver|232|296|240|314|148|160|1|v_standard3_makigai_tanishi|0|D074");
    ArrayPush(rows, "R127|Makigai Tanishi Mesh 239mm|Off-road|127,127,127,127|default;wheel_01;wheel_02|239|326|239|326|173|173|-1|v_standard3_makigai_tanishi|0|D075");
    ArrayPush(rows, "R128|Militech Hellhound 12-spoke 301mm|Off-road|128,128,40,40|default;player_01;q305_hologram_red;police_01|301|363|247|303|243|277|-1|v_standard3_militech_hellhound|0|D076");
    ArrayPush(rows, "R129|Militech Hellhound 12-spoke 301mm|Off-road|128,128,129,129|default;player_01;q305_hologram_red;police_01|301|363|266|34|243|268|-1|v_standard3_militech_hellhound|0|D076");
    ArrayPush(rows, "R130|Militech Hellhound 12-spoke 301mm|Off-road|128,128,128,128|default;player_01;q305_hologram_red;police_01|301|363|301|363|243|243|-1|v_standard3_militech_hellhound|86|D076");
    ArrayPush(rows, "R131|Militech Hellhound Mesh 301mm|Off-road|130,130,130,130|default;q305_hologram_red|301|361|301|361|241|241|-1|v_standard3_militech_hellhound|0|D077");
    ArrayPush(rows, "R132|Thorton Colby 12-spoke A 243mm|Off-road|131,131,132,132|default;black|243|341|243|356|209|224|-1|v_standard25_thorton_colby|0|D069");
    ArrayPush(rows, "R133|Thorton Colby 12-spoke B 277mm|Off-road|133,133,134,134|default|277|370|277|396|214|243|-1|v_standard25_thorton_colby|0|D078");
    ArrayPush(rows, "R134|Thorton Colby 16-spoke 262mm|Off-road|135,135,135,135|default;chrome_01;golden_01;poor_01;poor_02;clean_04;clean_01;clean_02;clean_red|262|316|262|316|168|168|1|v_standard2_thorton_colby|0|D079");
    ArrayPush(rows, "R135|Thorton Colby 20-spoke A 238mm|Off-road|136,136,137,137|default;poor_01;black;black_poor|238|337|238|337|210|220|-1|v_standard25_thorton_colby|0|D080");
    ArrayPush(rows, "R136|Colby 20-Spoke|Off-road|138,138,138,138|default;poor_01;poor_02;valentinos_01|262|305|262|305|167|167|-1|v_standard2_thorton_colby|0|D022");
    ArrayPush(rows, "R137|Thorton Colby 20-spoke C 262mm|Off-road|139,139,139,139|wheel_02_black;wheel_02_green;wheel_02_gray|262|294|262|294|155|155|-1|v_standard2_thorton_colby|106|D081");
    ArrayPush(rows, "R138|Thorton Colby 6-spoke 271mm|Off-road|140,140,140,140|default;black_poor;red;silver;silver_poor;valentinos_01|271|315|271|315|175|175|1|v_standard2_thorton_colby|0|D082");
    ArrayPush(rows, "R139|Thorton Colby Mesh 257mm|Off-road|141,141,141,141|default|257|351|257|351|176|176|1|v_standard2_thorton_colby|0|D083");
    ArrayPush(rows, "R140|Thorton Galena 12-spoke A 240mm|Off-road|126,126,126,126|default;black;silver|240|314|240|314|160|160|1|v_standard3_makigai_tanishi|0|D071");
    ArrayPush(rows, "R141|Thorton Mackinaw 20-spoke B 320mm|Off-road|142,142,143,143|default|320|389|300|356|256|265|-1|v_standard3_thorton_mackinaw|0|D084");
    ArrayPush(rows, "R142|Thorton Merrimac 18-spoke A 263mm|Off-road|144,144,144,144|default;poor_01|263|368|263|368|320|320|-1|v_standard25_thorton_merrimac|0|D085");
    ArrayPush(rows, "R143|Thorton Merrimac 18-spoke B 270mm|Off-road|145,145,145,145|default|270|379|270|379|372|372|-1|v_standard25_thorton_merrimac|0|D086");
    ArrayPush(rows, "R144|Thorton Merrimac 20-spoke 270mm|Off-road|146,146,146,146|default;police_01|270|394|270|394|327|327|-1|v_standard25_thorton_merrimac|0|D087");
    ArrayPush(rows, "R145|Merrimac 6-Spoke / Staggered|Off-road|147,147,146,146|default;police_01|269|428|270|394|358|327|-1|v_standard25_thorton_merrimac|0|D088");
    ArrayPush(rows, "R146|Merrimac 6-Spoke / Square|Off-road|147,147,147,147|default|269|428|269|428|358|358|-1|v_standard25_thorton_merrimac|0|D088");
    ArrayPush(rows, "R147|Columbus Mesh / Cortes Rear|Off-road|148,148,124,124|default;tygerclaws_01;q_104_holo;judys_van|276|310|290|304|159|158|-1|v_standard25_villefort_columbus|0|D089");
    ArrayPush(rows, "R148|Columbus Mesh / Square|Off-road|148,148,148,148|default;tygerclaws_01;q_104_holo|276|310|276|310|159|159|-1|v_standard25_villefort_columbus|0|D089");
    ArrayPush(rows, "R149|Villefort Cortes Mesh A 290mm|Off-road|124,124,124,124|default;judys_van|290|304|290|304|158|158|1|v_standard25_villefort_columbus|0|D040");
    ArrayPush(rows, "R150|Outlaw 5-Spoke D / Wide Rear|Racing|149,149,150,150|default|308|343|308|487|220|280|-1|v_sport2_villefort_alvarado|0|D090");
    ArrayPush(rows, "R151|Outlaw 5-Spoke D / Square|Racing|149,149,149,149|default|308|343|308|343|220|220|-1|v_sport2_villefort_alvarado|0|D090");
    ArrayPush(rows, "R152|Outlaw 5-Spoke A|Racing|151,151,152,152|default|354|385|354|494|200|284|1|v_sport1_herrera_outlaw|0|D091");
    ArrayPush(rows, "R153|Deleon Outlaw 5-Spoke A|Racing|153,153,154,154|default;wheel_blue;wheel_green;wheel_bronze|354|385|354|494|200|284|1|v_sport2_villefort_deleon|0|D091");
    ArrayPush(rows, "R154|Herrera Outlaw 5-spoke C 356mm|Racing|155,155,156,156|default|356|378|348|501|305|380|-1|v_sport1_rayfield_caliburn|0|D092");
    ArrayPush(rows, "R155|Herrera Outlaw 5-spoke B 366mm|Racing|157,157,158,158|default|366|407|366|448|410|410|-1|v_sport1_rayfield_aerondight|0|D093");
    ArrayPush(rows, "R156|Outlaw 7-Spoke / Wide Rear|Racing|159,159,160,160|default|342|359|343|480|197|283|1|v_sport1_herrera_outlaw|0|D054");
    ArrayPush(rows, "R157|Herrera Outlaw 7-spoke B 358mm|Racing|161,161,162,162|default|358|345|346|474|280|361|-1|v_sport1_rayfield_caliburn|0|D094");
    ArrayPush(rows, "R158|Herrera Outlaw Heist 5-spoke 318mm|Racing|163,163,164,164|default|318|385|316|494|200|284|1|v_sport1_herrera_outlaw|0|D095");
    ArrayPush(rows, "R159|Herrera Riptide 4-spoke 273mm|Racing|165,165,96,96|default;green_01;purple_01;yellow_01;blue_01|273|352|299|435|189|235|-1|v_sport1_herrera_riptide|0|D096");
    ArrayPush(rows, "R160|Rayfield Caliburn 6-spoke 358mm|Racing|166,166,167,167|default|358|346|352|477|282|359|-1|v_sport1_rayfield_caliburn|0|D097");
    ArrayPush(rows, "R161|Caliburn / Type-66 Rear|Racing|168,168,101,101|default;dark;white_red;gray_yellow|316|368|326|393|296|339|-1|v_sport1_rayfield_caliburn|0|D098");
    ArrayPush(rows, "R162|Kaukaz Bratsk 4-spoke A 348mm|Street|169,169,170,170|default|348|429|356|429|216|215|1|v_standard3_chevalier_emperor|0|D099");
    ArrayPush(rows, "R163|Thorton Merrimac 6-spoke A 322mm|Street|171,171,171,171|black_01;black_02;black_03;silver_01;black_poor_01;silver_poor_01;black_04|322|361|322|361|313|313|-1|v_standard25_thorton_merrimac|0|D100");
    ArrayPush(rows, "R164|Emperor Patrol / Square|Street|172,172,172,172|default|247|303|247|303|277|277|-1|v_standard3_chevalier_emperor|0|D027");
    ArrayPush(rows, "R165|Emperor Patrol / Staggered|Street|172,172,173,173|default;suburban_01;wraiths_01|247|303|247|318|277|293|-1|v_standard3_chevalier_emperor|140|D027");
    ArrayPush(rows, "R166|Centurion Mesh / Wide Rear|Truck|174,174,175,175|default;wheel_02;wheel_03;wheel_01;wheel_04;wheel_05;wheel_06|354|454|354|704|543|599|-1|v_utilty4_chevalier_centurion|0|D101");
    ArrayPush(rows, "R167|Centurion Mesh / Square|Truck|174,174,174,174|default;wheel_02;wheel_03;wheel_01;wheel_04;wheel_05;wheel_06|354|454|354|454|543|543|-1|v_utilty4_chevalier_centurion|80|D101");
    ArrayPush(rows, "R168|Chevalier Legatus 4-spoke 362mm|Truck|176,176,176,176|default|362|502|362|502|570|570|-1|v_utility4_chevalier_legatus|0|D102");
    ArrayPush(rows, "R169|Kaukaz Bratsk 4-spoke B 449mm|Truck|177,177,177,177|default|449|468|449|468|410|410|-1|v_utility4_kaukaz_bratsk|0|D103");
    ArrayPush(rows, "R170|Kaukaz Bratsk 4-spoke B 449mm|Truck|178,178,178,178|default;corpbud|449|468|449|468|410|410|-1|v_utility4_kaukaz_bratsk|0|D103");
    ArrayPush(rows, "R171|Kaukaz Z71 Aras Mesh 511mm|Truck|179,179,179,179|default|511|558|511|558|449|449|-1|v_kaukaz_z71_aras|0|D104");
    ArrayPush(rows, "R172|Militech Behemoth 20-spoke 384mm|Truck|180,180,180,180|default|384|545|384|545|317|317|-1|v_utility4_militech_behemoth|0|D105");
    ArrayPush(rows, "R173|Militech Behemoth 4-spoke 385mm|Truck|181,181,181,181|default|385|452|385|452|229|229|-1|v_utility4_militech_behemoth|0|D106");
    ArrayPush(rows, "R174|Militech Behemoth Mesh 389mm|Truck|182,182,182,182|default|389|469|389|469|239|239|-1|v_utility4_militech_behemoth|0|D107");
    ArrayPush(rows, "R175|Militech Behemoth Police Mesh 387mm|Truck|183,183,183,183|default;camo_01;police;brown_01;border_patrol_01;maxtac_crashed;netwatch;maxtac;kurtz;q305_hologram;q305_hologram_red|387|511|387|511|287|287|-1|v_utilty4_militech_behemoth|0|D108");
    ArrayPush(rows, "R176|Thorton BMF Mesh 352mm|Truck|184,184,184,184|default|352|557|352|557|474|474|-1|v_utility4_thorton_bmf|0|D109");
    return rows;
  }

  public static func GetCarWheelRows() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "v_kaukaz_z71_aras|Kaukaz Z71 Aras|special|R171|511|558|449|511|558|449|-1|0|0|0|0|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_mahir_mt28_coach|Mahir MT28 Coach|special|R046|378|454|244|284|568|353|-1|462|434|462|568|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_herrera_outlaw|Herrera Outlaw|sport|R152|354|385|200|354|494|284|1|0|0|0|0|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_herrera_riptide|Herrera Riptide|sport|R159|273|352|189|299|435|235|-1|367|361|412|439|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_quadra_sport|Quadra Sport R7|sport|R049|236|250|240|250|368|278|-1|364|287|364|417|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_quadra_turbo|Quadra Turbo|sport|R015|265|375|272|282|644|429|-1|348|338|383|639|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_rayfield_aerondight|Rayfield Aerondight|sport|R029|353|367|382|353|409|382|-1|420|370|420|405|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_rayfield_caliburn|Rayfield Caliburn|sport|R160|358|346|282|352|477|359|-1|379|347|399|466|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_villefort_alvarado|Villefort Alvarado|sport|R073|303|342|302|323|438|240|-1|357|281|357|281|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport1_yaiba_semimaru|Yaiba Semimaru|sport|R066|302|316|261|296|463|388|-1|379|318|410|450|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport2_mizutani_shion|Mizutani Shion|sport|R047|323|341|263|323|470|304|-1|395|307|395|435|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport2_porsche_911turbo|Porsche 911 Turbo|sport|R084|260|230|205|260|286|262|-1|0|0|0|0|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport2_quadra_type66|Quadra Type-66|sport|R093|332|363|225|344|496|298|-1|404|351|415|486|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport2_villefort_alvarado|Villefort Alvarado|sport|R031|319|340|219|319|484|278|-1|413|317|413|462|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sport2_villefort_deleon|Villefort Deleon|sport|R038|245|265|137|245|265|137|-1|362|274|362|274|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_sportbike1_yaiba_kusanagi|Yaiba Kusanagi|sportbike|R011|231|160|80|231|160|80|1|310|162|310|162|0|fl:wheel_front,bl:wheel_back");
    ArrayPush(rows, "v_sportbike1_yaiba_muramasa|Yaiba Muramasa|sportbike|R012|231|160|80|231|160|80|1|310|162|310|162|0|fl:wheel_front,bl:wheel_back");
    ArrayPush(rows, "v_sportbike2_arch_jackie|Arch Jackie|sportbike|R001|230|192|96|228|233|116|1|301|133|336|251|0|fl:wheel_front,bl:wheel_back");
    ArrayPush(rows, "v_sportbike2_arch_nemesis|Arch Nemesis|sportbike|R002|230|192|96|222|0|50|1|301|133|336|251|0|fl:wheel_front,bl:wheel_back");
    ArrayPush(rows, "v_sportbike2_arch_player|Arch Player|sportbike|R001|230|192|96|228|233|116|1|301|133|336|251|0|fl:wheel_front,bl:wheel_back");
    ArrayPush(rows, "v_sportbike2_arch_tyger|Arch Tyger|sportbike|R001|230|192|96|228|233|116|1|301|133|336|251|0|fl:wheel_front,bl:wheel_back");
    ArrayPush(rows, "v_sportbike3_brennan_apollo|Brennan Apollo|sportbike|R007|227|145|73|227|145|73|1|317|163|317|163|0|fl:wheel_front,bl:wheel_back");
    ArrayPush(rows, "v_standard25_mahir_supron|Mahir Supron|standard|R082|223|240|144|223|240|144|-1|322|250|322|250|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard25_thorton_colby|Thorton Colby Pickup|standard|R133|277|370|214|277|396|243|-1|394|360|394|369|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard25_thorton_merrimac|Thorton Merrimac|standard|R163|322|361|313|322|361|313|-1|408|354|408|354|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard25_villefort_columbus|Villefort Columbus|standard|R148|276|310|159|276|310|159|-1|391|305|391|305|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_archer_bandit|Archer Bandit|standard|R039|290|317|302|290|317|302|-1|358|318|358|318|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_archer_hella|Archer Hella|standard|R070|278|315|211|286|341|243|-1|372|302|372|324|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_archer_quartz|Archer Quartz|standard|R074|278|303|275|278|303|275|-1|357|281|357|281|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_chevalier_thrax|Chevalier Thrax|standard|R042|328|352|259|328|427|228|-1|424|328|424|415|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_makigai_maimai|Makigai Maimai|standard|R083|169|167|85|169|167|85|1|236|195|236|195|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_mizutani_hozuki|Mizutani Hozuki|standard|R024|272|276|150|272|276|150|1|355|250|355|250|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_thorton_colby|Thorton Colby|standard|R136|262|305|167|262|305|167|-1|357|306|357|306|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_thorton_galena|Thorton Galena Nomad|standard|R111|236|224|233|235|350|310|-1|323|210|323|342|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard2_villefort_cortes|Villefort Cortes|standard|R061|317|373|242|317|373|242|-1|393|393|393|393|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard3_chevalier_emperor|Chevalier Emperor|standard|R162|348|429|216|356|429|215|1|496|426|507|425|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard3_mahir_supron|Mahir Supron Kurtz|standard|R099|277|334|297|277|334|297|-1|529|389|529|389|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard3_makigai_tanishi|Makigai Tanishi|standard|R125|232|296|148|232|296|148|1|443|373|443|373|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard3_militech_hellhound|Militech Hellhound|standard|R131|301|361|241|301|361|241|-1|508|359|508|359|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_standard3_thorton_mackinaw|Thorton Mackinaw|standard|R118|291|354|238|279|589|540|-1|389|319|389|584|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_utility4_chevalier_legatus|Chevalier Legatus|utility|R168|362|502|570|362|502|570|-1|607|514|607|1001|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_utility4_kaukaz_bratsk|Kaukaz Bratsk|utility|R169|449|468|410|449|468|410|-1|805|482|805|482|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_utility4_militech_behemoth|Militech Behemoth|utility|R173|385|452|229|385|452|229|-1|686|464|686|464|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_utility4_thorton_bmf|Thorton BMF|utility|R176|352|557|474|352|557|474|-1|690|673|690|673|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_utility4_thorton_mackinaw|Thorton Mackinaw|utility|R176|352|557|474|352|557|474|-1|690|673|690|673|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_utilty4_chevalier_centurion|Chevalier Centurion|utility|R166|354|454|543|354|704|599|-1|605|448|605|705|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    ArrayPush(rows, "v_utilty4_militech_behemoth|Militech Behemoth|utility|R175|387|511|287|387|511|287|-1|686|464|686|464|0|fl:wheel_front_left,fr:wheel_front_right,bl:wheel_back_left,br:wheel_back_right");
    return rows;
  }

  public static func GetCarWheelRow(modelKey: String) -> String {
    let rows: array<String> = NCC_CrossData.GetCarWheelRows();
    let pre: String = modelKey + "|";
    for r in rows { if StrBeginsWith(r, pre) { return r; } }
    return "";
  }

  private static func RimFit_0() -> String {
    return "";
  }
  private static func RimFit_1() -> String {
    return "";
  }
  private static func RimFit_2() -> String {
    return "R153:A;R156:A;R093:B;R042:B;R166:C;R167:C;R076:C;R029:C;R176:C;R160:C;R162:C;R154:C;R168:C;R157:C;R032:C;R028:C;R020:C;R045:C;R155:C;R078:C;R088:C;R089:C;R090:C;R106:C";
  }
  private static func RimFit_3() -> String {
    return "R070:B;R017:B;R057:B;R055:B;R095:B;R121:B;R033:B;R034:B;R133:B;R124:C;R147:C;R103:C;R015:C;R016:C;R018:C;R019:C;R039:C;R120:C;R149:C;R114:C;R023:C;R118:C;R074:C;R123:C;R099:C;R148:C;R075:C;R101:C";
  }
  private static func RimFit_4() -> String {
    return "R132:B;R068:B;R043:B;R135:B;R036:B;R037:B;R119:B;R164:B;R165:B;R112:B;R111:B;R108:C;R067:C;R038:C;R126:C;R140:C;R127:C;R094:C;R107:C;R097:C;R125:C;R122:C;R098:C";
  }
  private static func RimFit_5() -> String {
    return "R016:C;R101:C;R024:C;R138:C;R147:C;R148:C;R050:C;R052:C;R053:C;R133:C;R121:C;R143:C;R144:C;R145:C;R033:C;R034:C;R099:C;R123:C;R124:C;R146:C;R074:C;R070:C;R023:C;R114:C;R069:C;R055:C;R017:C;R057:C;R159:C;R048:C;R085:C;R018:C;R019:C;R092:C;R142:C;R137:C;R134:C;R030:C;R136:C;R059:C;R021:C;R054:C;R084:C;R087:C;R022:C;R113:C";
  }
  private static func RimFit_6() -> String {
    return "R032:A;R028:A;R155:A;R089:B;R176:C;R152:C;R153:C;R166:C;R167:C;R076:C;R162:C;R154:C;R160:C;R157:C;R020:C;R168:C;R156:C;R078:C;R045:C;R093:C;R042:C;R088:C;R090:C;R106:C;R077:C";
  }
  private static func RimFit_7() -> String {
    return "R154:A;R157:A;R076:C;R166:C;R167:C;R152:C;R153:C;R029:C;R176:C;R162:C;R168:C;R028:C;R032:C;R045:C;R020:C;R155:C;R078:C;R156:C;R093:C";
  }
  private static func RimFit_8() -> String {
    return "R061:B;R062:B;R063:B;R130:B;R141:B;R071:B;R072:B;R104:C;R040:C;R041:C;R060:C;R161:C;R115:C;R150:C;R151:C;R158:C;R031:C;R025:C;R065:C;R027:C;R163:C;R047:C;R131:C;R077:C;R106:C;R058:C;R088:C;R089:C";
  }
  private static func RimFit_9() -> String {
    return "R025:B;R071:C;R072:C;R130:C;R131:C;R075:C;R027:C;R095:C;R149:C;R039:C;R120:C;R150:C;R151:C;R118:C;R141:C;R060:C;R040:C;R026:C;R018:C;R019:C;R158:C;R061:C;R062:C;R063:C;R017:C;R057:C;R055:C;R114:C;R023:C;R070:C;R074:C;R031:C";
  }
  private static func RimFit_10() -> String {
    return "R163:B;R031:B;R077:B;R065:B;R062:B;R161:B;R060:B;R040:B;R041:B;R150:B;R093:B;R141:B;R071:B;R072:B;R106:C;R089:C;R025:C;R042:C;R061:C;R063:C;R158:C;R151:C;R104:C;R078:C;R027:C;R156:C;R073:C;R020:C;R088:C;R032:C;R130:C;R131:C";
  }
  private static func RimFit_11() -> String {
    return "R087:A;R085:A;R086:A;R069:B;R097:B;R050:B;R052:B;R053:B;R043:B;R133:B;R033:B;R034:B;R068:B;R132:B;R054:B;R055:B;R017:B;R057:B;R021:C;R059:C;R022:C;R113:C;R030:C;R136:C;R134:C;R137:C;R142:C;R092:C;R139:C;R048:C;R098:C;R122:C;R146:C;R144:C;R145:C;R143:C;R138:C;R094:C;R024:C;R036:C;R037:C;R119:C;R164:C;R165:C;R101:C;R148:C;R038:C;R067:C;R099:C;R123:C;R074:C;R023:C;R114:C;R056:C;R140:C";
  }
  private static func RimFit_12() -> String {
    return "R156:A;R065:B;R077:B;R041:B;R047:B;R152:B;R153:B;R031:B;R061:B;R062:B;R063:B;R088:C;R090:C;R078:C;R020:C;R032:C;R042:C;R162:C;R089:C;R161:C;R106:C;R176:C;R025:C;R163:C;R029:C;R045:C;R166:C;R167:C;R076:C;R154:C;R160:C";
  }
  private static func RimFit_13() -> String {
    return "R062:A;R158:A;R060:A;R041:A;R077:A;R065:A;R150:A;R061:B;R063:B;R047:B;R040:B;R042:B;R151:B;R130:B;R131:B;R141:B;R071:B;R156:B;R093:B;R075:B;R163:C;R025:C;R106:C;R089:C;R161:C;R104:C;R027:C;R073:C;R072:C;R078:C;R066:C;R020:C;R088:C";
  }
  private static func RimFit_14() -> String {
    return "R140:A;R067:B;R094:B;R127:B;R122:B;R125:B;R126:B;R139:B;R030:B;R136:B;R134:B;R137:B;R132:C;R036:C;R037:C;R119:C;R164:C;R165:C;R043:C;R135:C;R097:C;R108:C;R112:C;R049:C;R107:C;R111:C;R098:C;R022:C;R084:C;R086:C;R087:C;R021:C;R113:C;R059:C;R068:C;R142:C;R092:C";
  }
  private static func RimFit_15() -> String {
    return "R010:A;R012:A;R009:A;R007:A;R005:A;R001:B;R002:B;R006:B;R008:B;R003:C";
  }
  private static func RimFit_16() -> String {
    return "R010:A;R011:A;R009:A;R007:A;R005:A;R001:B;R002:B;R006:B;R008:B;R003:C";
  }
  private static func RimFit_17() -> String {
    return "R009:B;R007:B;R010:B;R011:B;R012:B;R005:B;R006:B;R008:B;R004:B;R002:C;R003:C";
  }
  private static func RimFit_18() -> String {
    return "R007:A;R009:A;R005:A;R008:B;R010:B;R011:B;R012:B;R004:B;R001:C;R006:C;R003:C";
  }
  private static func RimFit_19() -> String {
    return "R009:B;R007:B;R010:B;R011:B;R012:B;R005:B;R006:B;R008:B;R004:B;R002:C;R003:C";
  }
  private static func RimFit_20() -> String {
    return "R009:B;R007:B;R010:B;R011:B;R012:B;R005:B;R006:B;R008:B;R004:B;R002:C;R003:C";
  }
  private static func RimFit_21() -> String {
    return "R009:A;R010:A;R011:A;R012:A;R005:A;R002:A;R001:B;R006:B;R008:B;R004:B;R003:C";
  }
  private static func RimFit_22() -> String {
    return "R079:B;R125:B;R127:B;R126:B;R140:B;R107:C;R111:C;R112:C;R135:C";
  }
  private static func RimFit_23() -> String {
    return "R033:A;R034:A;R055:A;R057:A;R052:A;R070:A;R017:B;R050:B;R053:B;R069:B;R048:B;R095:B;R021:B;R054:B;R084:B;R085:B;R087:B;R075:B;R148:C;R099:C;R123:C;R101:C;R074:C;R023:C;R114:C;R024:C;R138:C;R018:C;R019:C;R143:C;R144:C;R145:C;R146:C;R015:C;R016:C;R039:C;R120:C;R124:C;R147:C;R149:C;R092:C;R142:C;R118:C;R137:C;R134:C;R030:C;R136:C;R059:C;R022:C;R113:C;R139:C;R098:C";
  }
  private static func RimFit_24() -> String {
    return "R089:A;R161:A;R047:B;R025:B;R141:B;R071:B;R072:B;R031:C;R106:C;R042:C;R061:C;R062:C;R063:C;R158:C;R077:C;R065:C;R060:C;R040:C;R041:C;R150:C;R151:C;R104:C;R027:C;R073:C;R078:C;R156:C;R130:C;R131:C;R020:C;R088:C;R093:C;R032:C";
  }
  private static func RimFit_25() -> String {
    return "R123:A;R024:A;R138:A;R069:B;R124:B;R147:B;R149:B;R137:B;R134:B;R030:B;R136:B;R139:B;R133:C;R101:C;R033:C;R034:C;R099:C;R074:C;R023:C;R114:C;R055:C;R017:C;R057:C;R050:C;R052:C;R053:C;R143:C;R018:C;R019:C;R144:C;R145:C;R146:C;R070:C;R015:C;R016:C;R048:C;R092:C;R142:C;R039:C;R120:C;R095:C;R118:C;R059:C;R021:C;R054:C;R084:C;R085:C;R087:C;R022:C;R113:C;R075:C;R098:C";
  }
  private static func RimFit_26() -> String {
    return "R120:A;R114:A;R071:A;R072:A;R074:A;R075:B;R017:B;R130:B;R099:B;R101:B;R144:B;R145:B;R146:B;R149:C;R095:C;R018:C;R019:C;R057:C;R055:C;R023:C;R118:C;R070:C;R131:C;R123:C;R124:C;R066:C;R033:C;R034:C;R133:C;R147:C;R148:C;R026:C;R027:C;R159:C;R024:C;R138:C;R150:C;R151:C;R050:C;R052:C;R053:C;R143:C;R069:C";
  }
  private static func RimFit_27() -> String {
    return "R057:A;R055:A;R033:A;R034:A;R133:A;R017:B;R095:B;R159:B;R050:B;R052:B;R053:B;R075:B;R069:B;R085:B;R124:C;R147:C;R018:C;R019:C;R114:C;R023:C;R074:C;R123:C;R099:C;R148:C;R101:C;R039:C;R120:C;R149:C;R118:C;R015:C;R016:C;R024:C;R138:C;R143:C;R144:C;R145:C;R146:C;R048:C;R071:C;R072:C";
  }
  private static func RimFit_28() -> String {
    return "R099:A;R114:A;R101:A;R039:A;R120:A;R033:B;R034:B;R017:B;R050:B;R052:B;R053:B;R144:B;R095:B;R048:B;R092:B;R142:B;R075:B;R059:B;R021:B;R071:B;R072:B;R023:C;R123:C;R133:C;R055:C;R057:C;R148:C;R018:C;R019:C;R024:C;R138:C;R070:C;R143:C;R145:C;R146:C;R124:C;R147:C;R149:C;R069:C;R118:C;R015:C;R016:C;R137:C;R134:C;R030:C;R136:C;R054:C;R084:C;R085:C;R087:C;R022:C;R113:C;R159:C;R139:C";
  }
  private static func RimFit_29() -> String {
    return "R061:A;R062:A;R063:A;R077:B;R031:B;R158:B;R060:B;R040:B;R041:B;R150:B;R151:B;R073:B;R152:B;R153:B;R089:C;R106:C;R047:C;R163:C;R065:C;R025:C;R161:C;R078:C;R156:C;R020:C;R088:C;R093:C;R032:C;R104:C;R176:C;R027:C;R029:C;R090:C;R166:C;R167:C";
  }
  private static func RimFit_30() -> String {
    return "R014:C";
  }
  private static func RimFit_31() -> String {
    return "R138:A;R148:A;R123:A;R137:A;R134:A;R030:A;R136:A;R069:B;R139:B;R122:B;R124:B;R147:B;R149:B;R097:B;R050:C;R052:C;R053:C;R143:C;R144:C;R145:C;R146:C;R101:C;R133:C;R033:C;R034:C;R099:C;R048:C;R074:C;R023:C;R092:C;R114:C;R055:C;R142:C;R017:C;R057:C;R015:C;R016:C;R018:C;R019:C;R059:C;R021:C;R054:C;R084:C;R085:C;R087:C;R022:C;R113:C;R070:C;R098:C;R121:C;R039:C;R120:C;R095:C;R118:C;R086:C";
  }
  private static func RimFit_32() -> String {
    return "R030:A;R134:A;R137:A;R139:A;R122:A;R138:A;R024:A;R069:B;R097:B;R094:B;R148:B;R123:B;R038:B;R067:B;R056:B;R132:B;R142:C;R059:C;R092:C;R021:C;R084:C;R087:C;R022:C;R113:C;R048:C;R085:C;R146:C;R098:C;R144:C;R145:C;R143:C;R050:C;R052:C;R053:C;R086:C;R101:C;R036:C;R037:C;R119:C;R164:C;R165:C;R133:C;R033:C;R034:C;R099:C;R043:C;R074:C;R023:C;R114:C;R068:C;R054:C;R055:C;R017:C;R057:C;R015:C;R016:C;R018:C;R019:C";
  }
  private static func RimFit_33() -> String {
    return "R036:B;R037:B;R164:B;R165:B;R043:B;R049:B;R107:C;R112:C;R135:C;R125:C;R127:C;R126:C;R140:C;R132:C;R067:C;R038:C;R119:C;R082:C;R094:C;R097:C;R108:C";
  }
  private static func RimFit_34() -> String {
    return "R062:A;R063:A;R060:A;R040:A;R151:A;R042:A;R041:A;R077:A;R158:B;R031:B;R150:B;R065:B;R073:B;R130:B;R131:B;R141:B;R071:B;R072:B;R075:B;R163:C;R025:C;R047:C;R106:C;R089:C;R161:C;R104:C;R027:C;R066:C";
  }
  private static func RimFit_35() -> String {
    return "R076:A;R045:A;R078:A;R077:B;R042:B;R029:C;R176:C;R152:C;R153:C;R166:C;R167:C;R154:C;R160:C;R157:C;R032:C;R020:C;R156:C;R168:C;R028:C;R093:C;R155:C;R088:C;R090:C;R065:C";
  }
  private static func RimFit_36() -> String {
    return "R074:A;R101:A;R114:A;R017:B;R144:B;R016:B;R048:B;R039:B;R120:B;R095:B;R092:B;R142:B;R059:B;R021:B;R075:B;R071:B;R072:B;R123:C;R033:C;R034:C;R133:C;R148:C;R023:C;R055:C;R057:C;R018:C;R019:C;R024:C;R138:C;R050:C;R052:C;R053:C;R143:C;R145:C;R146:C;R070:C;R069:C;R015:C;R124:C;R147:C;R149:C;R118:C;R137:C;R134:C;R030:C;R136:C;R054:C;R084:C;R085:C;R087:C;R022:C;R113:C;R139:C;R159:C";
  }
  private static func RimFit_37() -> String {
    return "R127:A;R126:A;R140:A;R082:B;R067:B;R038:B;R079:B;R094:B;R107:C;R111:C;R112:C;R135:C;R132:C;R036:C;R037:C;R119:C;R164:C;R165:C;R043:C;R049:C";
  }
  private static func RimFit_38() -> String {
    return "R130:A;R075:A;R151:A;R095:A;R071:B;R072:B;R150:B;R060:B;R040:B;R061:B;R062:B;R063:B;R158:B;R031:B;R141:B;R017:B;R057:B;R055:B;R114:B;R070:B;R074:B;R099:B;R027:C;R066:C;R149:C;R039:C;R120:C;R104:C;R018:C;R019:C;R163:C;R025:C;R073:C;R023:C;R118:C;R047:C;R103:C;R026:C;R123:C;R124:C";
  }
  private static func RimFit_39() -> String {
    return "R018:C;R019:C;R017:C;R057:C;R055:C;R114:C;R039:C;R120:C;R149:C;R023:C;R095:C;R070:C;R074:C;R026:C;R123:C;R124:C;R099:C;R033:C;R034:C;R133:C;R129:C;R147:C;R148:C;R101:C;R075:C;R066:C;R024:C;R138:C;R054:C;R050:C;R052:C;R053:C;R143:C;R159:C;R144:C;R071:C;R072:C;R145:C;R146:C;R130:C;R131:C";
  }
  private static func RimFit_40() -> String {
    return "R166:A;R167:A;R028:C;R155:C;R076:C;R152:C;R153:C;R045:C;R029:C;R160:C;R176:C;R162:C;R154:C;R157:C;R032:C;R020:C;R078:C;R156:C;R172:C;R173:C;R175:C;R102:C;R174:C";
  }
  private static func RimFit_41() -> String {
    return "R170:A";
  }
  private static func RimFit_42() -> String {
    return "R174:A;R175:B;R172:C;R102:C;R155:C;R028:C;R168:C";
  }
  private static func RimFit_43() -> String {
    return "R020:A;R029:C;R152:C;R153:C;R166:C;R167:C;R076:C;R154:C;R162:C;R160:C;R032:C;R157:C;R078:C;R156:C;R168:C;R028:C;R045:C;R155:C;R093:C;R042:C;R088:C;R089:C;R090:C;R106:C;R077:C";
  }
  private static func RimFit_44() -> String {
    return "R020:A;R029:C;R152:C;R153:C;R166:C;R167:C;R076:C;R154:C;R162:C;R160:C;R032:C;R157:C;R078:C;R156:C;R168:C;R028:C;R045:C;R155:C;R093:C;R042:C;R088:C;R089:C;R090:C;R106:C;R077:C";
  }
  private static func RimFit_45() -> String {
    return "R168:A;R167:B;R152:C;R153:C;R076:C;R029:C;R176:C;R160:C;R162:C;R154:C;R157:C;R032:C;R028:C;R020:C;R045:C;R155:C;R078:C;R156:C;R093:C;R042:C;R088:C;R089:C;R090:C";
  }
  private static func RimFit_46() -> String {
    return "R173:B;R172:B;R102:B;R174:B;R155:C;R028:C;R168:C";
  }
  public static func GetRimFitIds(modelKey: String) -> String {
    switch modelKey {
      case "v_kaukaz_z71_aras": return NCC_CrossData.RimFit_0();
      case "v_mahir_mt28_coach": return NCC_CrossData.RimFit_1();
      case "v_sport1_herrera_outlaw": return NCC_CrossData.RimFit_2();
      case "v_sport1_herrera_riptide": return NCC_CrossData.RimFit_3();
      case "v_sport1_quadra_sport": return NCC_CrossData.RimFit_4();
      case "v_sport1_quadra_turbo": return NCC_CrossData.RimFit_5();
      case "v_sport1_rayfield_aerondight": return NCC_CrossData.RimFit_6();
      case "v_sport1_rayfield_caliburn": return NCC_CrossData.RimFit_7();
      case "v_sport1_villefort_alvarado": return NCC_CrossData.RimFit_8();
      case "v_sport1_yaiba_semimaru": return NCC_CrossData.RimFit_9();
      case "v_sport2_mizutani_shion": return NCC_CrossData.RimFit_10();
      case "v_sport2_porsche_911turbo": return NCC_CrossData.RimFit_11();
      case "v_sport2_quadra_type66": return NCC_CrossData.RimFit_12();
      case "v_sport2_villefort_alvarado": return NCC_CrossData.RimFit_13();
      case "v_sport2_villefort_deleon": return NCC_CrossData.RimFit_14();
      case "v_sportbike1_yaiba_kusanagi": return NCC_CrossData.RimFit_15();
      case "v_sportbike1_yaiba_muramasa": return NCC_CrossData.RimFit_16();
      case "v_sportbike2_arch_jackie": return NCC_CrossData.RimFit_17();
      case "v_sportbike2_arch_nemesis": return NCC_CrossData.RimFit_18();
      case "v_sportbike2_arch_player": return NCC_CrossData.RimFit_19();
      case "v_sportbike2_arch_tyger": return NCC_CrossData.RimFit_20();
      case "v_sportbike3_brennan_apollo": return NCC_CrossData.RimFit_21();
      case "v_standard25_mahir_supron": return NCC_CrossData.RimFit_22();
      case "v_standard25_thorton_colby": return NCC_CrossData.RimFit_23();
      case "v_standard25_thorton_merrimac": return NCC_CrossData.RimFit_24();
      case "v_standard25_villefort_columbus": return NCC_CrossData.RimFit_25();
      case "v_standard2_archer_bandit": return NCC_CrossData.RimFit_26();
      case "v_standard2_archer_hella": return NCC_CrossData.RimFit_27();
      case "v_standard2_archer_quartz": return NCC_CrossData.RimFit_28();
      case "v_standard2_chevalier_thrax": return NCC_CrossData.RimFit_29();
      case "v_standard2_makigai_maimai": return NCC_CrossData.RimFit_30();
      case "v_standard2_mizutani_hozuki": return NCC_CrossData.RimFit_31();
      case "v_standard2_thorton_colby": return NCC_CrossData.RimFit_32();
      case "v_standard2_thorton_galena": return NCC_CrossData.RimFit_33();
      case "v_standard2_villefort_cortes": return NCC_CrossData.RimFit_34();
      case "v_standard3_chevalier_emperor": return NCC_CrossData.RimFit_35();
      case "v_standard3_mahir_supron": return NCC_CrossData.RimFit_36();
      case "v_standard3_makigai_tanishi": return NCC_CrossData.RimFit_37();
      case "v_standard3_militech_hellhound": return NCC_CrossData.RimFit_38();
      case "v_standard3_thorton_mackinaw": return NCC_CrossData.RimFit_39();
      case "v_utility4_chevalier_legatus": return NCC_CrossData.RimFit_40();
      case "v_utility4_kaukaz_bratsk": return NCC_CrossData.RimFit_41();
      case "v_utility4_militech_behemoth": return NCC_CrossData.RimFit_42();
      case "v_utility4_thorton_bmf": return NCC_CrossData.RimFit_43();
      case "v_utility4_thorton_mackinaw": return NCC_CrossData.RimFit_44();
      case "v_utilty4_chevalier_centurion": return NCC_CrossData.RimFit_45();
      case "v_utilty4_militech_behemoth": return NCC_CrossData.RimFit_46();
      default: return "";
    }
  }

  public static func GetSteeringRows() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "S001|Herrera Outlaw steering wheel 01|Sport|base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__int01_stwheel_01.mesh|default;int_brown_black;int_anthracite;int_beige;int_white_black;mafia_01;int_red_black|204|228|227|0,1,-39|v_sport1_herrera_outlaw");
    ArrayPush(rows, "S002|Herrera Riptide steering wheel 01|Sport|ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__int01_stwheel_01.mesh|default;player_01;suburban_02;suburban_03;suburban_01;suburban_04;suburban_05;urban_01;urban_02;urban_03;urban_04;urban_05|194|139|244|1,56,10|v_sport1_herrera_riptide");
    ArrayPush(rows, "S003|Quadra Sport steering wheel 01|Sport|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_stwheel_01.mesh|mr_hands_01;default;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_01;urban_03;urban_02;suburban_06;suburban_07;urban_06|202|362|207|0,0,0|v_sport1_quadra_sport");
    ArrayPush(rows, "S004|Quadra Turbo steering wheel 01|Sport|base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__int01_strwheel_01.mesh|player;poor_01;poor_03;poor_02;urban_10;urban_04;urban_01;urban_03;urban_02;tygerclaws_01;tygerclaws_02;tygerclaws_03;tygerclaws_06|192|256|187|0,10,-51|v_sport1_quadra_turbo");
    ArrayPush(rows, "S005|Rayfield Aerondight steering wheel 01|Sport|base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__int01_stwheel_01.mesh|default;kerry;urban_1;urban_2;urban_3;urban_4;urban_5;urban_6|194|156|113|0,-2,5|v_sport1_rayfield_aerondight");
    ArrayPush(rows, "S006|Rayfield Caliburn steering wheel 01|Sport|base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__int01_stwheel_01.mesh|default;premium_01;premium_02;premium_03;premium_04;premium_05;premium_06;premium_07;orbital_air_01|203|157|167|0,-3,-32|v_sport1_rayfield_caliburn");
    ArrayPush(rows, "S007|Villefort Alvarado steering wheel 01|Sport|ep1\\vehicles\\sport\\v_sport1_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado_hearse__int01_stwheel_01.mesh|default;poor_10;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_08|205|366|209|0,4,6|v_sport1_villefort_alvarado");
    ArrayPush(rows, "S008|Yaiba Semimaru steering wheel 01|Sport|base\\vehicles\\sport\\v_sport1_yaiba_semimaru\\entities\\meshes\\v_sport1_yaiba_semimaru__int01_stwheel_01.mesh|default;int_02;int_03|211|203|211|0,13,-41|v_sport1_yaiba_semimaru");
    ArrayPush(rows, "S009|Mizutani Shion steering wheel 01|Sport|base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__int01_stwheel_01.mesh|default;poor_01;targa;tygerclaws_01;tygerclaws_02;poor_02;poor_03;tygerclaws_04;targa_02;suburban_04;suburban_03;suburban_02;suburban_01;urban_01;urban_02|202|180|163|2,12,-26|v_sport2_mizutani_shion");
    ArrayPush(rows, "S010|Mizutani Shion steering wheel 01|Sport|base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad\\entities\\meshes\\v_sport2_mizutani_shion_nomad__int01_stwheel_01.mesh|default;deathrace_01;aldecados_01;wraiths_01|199|210|146|0,-18,11|v_sport2_mizutani_shion");
    ArrayPush(rows, "S011|Porsche 911 Turbo steering wheel 01|Sport|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__int01_stwheel_01.mesh|default|199|355|249|0,2,-16|v_sport2_porsche_911turbo");
    ArrayPush(rows, "S012|Porsche 911 Turbo steering wheel 02|Sport|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__int01_stwheel_02.mesh|default|198|354|247|0,2,-17|v_sport2_porsche_911turbo");
    ArrayPush(rows, "S013|Quadra Type-66 steering wheel 01|Sport|base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__int01_stwheel_01.mesh|default;suburban_01;poor_02;poor_11;suburban_03;suburban_02;avenger_01|201|190|176|2,1,-40|v_sport2_quadra_type66");
    ArrayPush(rows, "S014|Quadra Type-66 steering wheel 01|Sport|base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__int01_stwheel_01.mesh|default;aldecados_01;wraiths_01;kb_01|201|214|142|0,-34,21|v_sport2_quadra_type66");
    ArrayPush(rows, "S015|Villefort Alvarado steering wheel 01|Sport|base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__int01_stwheel_01.mesh|default;poor_01;valentinos_01;valentinos_02;rich_01;mox_01;interior_black_01;interior_red_01;interior_grey_01;interior_blue_01;interior_pink_01;poor_02|205|366|209|0,4,6|v_sport2_villefort_alvarado");
    ArrayPush(rows, "S016|Villefort Deleon steering wheel 01|Sport|ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__int01_stwheel_01.mesh|default;player_01;poor_14;poor_15;poor_12;poor_13;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08|198|282|184|0,44,-28|v_sport2_villefort_deleon");
    ArrayPush(rows, "S017|Mahir Supron steering wheel 01|Street|base\\vehicles\\standard\\v_standard25_mahir_supron\\entities\\meshes\\v_standard25_mahir_supron__int01_stwheel_01.mesh|default;mox_01;poor_01;poor_03;poor_02;poor_05;poor_04;tap_tap;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02|190|343|194|0,1,0|v_standard25_mahir_supron");
    ArrayPush(rows, "S018|Thorton Colby steering wheel 01|Street|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__int01_stwheel_01.mesh|default;poor_primer_black;suburban_04a;suburban_04b;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_06;suburban_05;suburban_03;suburban_02;suburban_01;jake_estevez|204|355|210|0,9,-24|v_standard25_thorton_colby");
    ArrayPush(rows, "S019|Thorton Colby steering wheel 01|Street|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup_nomad\\entities\\meshes\\v_standard25_thorton_colby_pickup_nomad__int01_stwheel_01.mesh|aldecados_01;deathrace_01;wraiths_01|201|214|142|1,-20,18|v_standard25_thorton_colby");
    ArrayPush(rows, "S020|Thorton Merrimac steering wheel 01|Street|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_stwheel_01.mesh|default;player_01;poor_12;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08;max_tac_01;police_01|204|330|203|0,23,-9|v_standard25_thorton_merrimac");
    ArrayPush(rows, "S021|Thorton Merrimac steering wheel 02|Street|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_stwheel_02.mesh|interior_07;interior_01;interior_02;interior_03;interior_04;interior_08;interior_09;interior_poor_02;interior_poor_03;interior_poor_04;interior_poor_05;interior_poor_06;interior_poor_07|206|333|205|0,23,-9|v_standard25_thorton_merrimac");
    ArrayPush(rows, "S022|Villefort Columbus steering wheel 01|Street|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__int01_stwheel_01.mesh|default;6th_street;judys_van;kangtao_01;poor_01;poor_02;poor_03;poor_04;poor_05;poor_primer_black;poor_primer_gray;tygerclaws_01;arasaka_01|208|375|210|0,0,0|v_standard25_villefort_columbus");
    ArrayPush(rows, "S023|Archer Hella steering wheel v standard2 archer hella  int01 stweel 01|Street|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_stweel_01.mesh|default;6th_street_01;combat_cab_01;police_kit;poor_01;suburban_01;suburban_02;suburban_03;suburban_04;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;player_01|200|334|193|1,10,-7|v_standard2_archer_hella");
    ArrayPush(rows, "S024|Archer Quartz steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz__int01_stwheel_01.mesh|default;poor_01;suburban_01;urban_01;urban_03;urban_02;junk_01;kerry_01|199|346|202|0,-1,-11|v_standard2_archer_quartz");
    ArrayPush(rows, "S025|Archer Quartz steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_archer_quartz_nomad\\entities\\meshes\\v_standard2_archer_quartz_nomad__int01_stwheel_01.mesh|default|211|224|148|0,-14,-13|v_standard2_archer_quartz");
    ArrayPush(rows, "S026|Chevalier Thrax steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__int01_stwheel_01.mesh|default;combat_cab_01;valentinos_01;valentinos_02|201|361|205|0,0,0|v_standard2_chevalier_thrax");
    ArrayPush(rows, "S027|Makigai Maimai steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_makigai_maimai\\entities\\meshes\\v_standard2_makigai_maimai__int01_stwheel_01.mesh|default;poor_01;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02|199|309|248|0,14,-51|v_standard2_makigai_maimai");
    ArrayPush(rows, "S028|Mizutani Hozuki steering wheel 01|Street|ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki\\entities\\meshes\\v_standard2_mizutani_hozuki__int01_stwheel_01.mesh|default;poor_14;poor_15;poor_12;poor_13;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08|199|233|202|0,23,-8|v_standard2_mizutani_hozuki");
    ArrayPush(rows, "S029|Thorton Colby steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__int01_stwheel_01.mesh|default;poor_01;family_car;valentinos_01;poor_02;poor_03;suburban_01;suburban_02;suburban_03;suburban_04|204|355|210|0,-16,10|v_standard2_thorton_colby");
    ArrayPush(rows, "S030|Thorton Colby steering wheel 02|Street|ep1\\vehicles\\standard\\v_standard2_thorton_colby_kurtz\\entities\\meshes\\v_standard25_thorton_colby_kurtz__int01_stwheel_02.mesh|default|200|254|223|3,0,-55|v_standard2_thorton_colby");
    ArrayPush(rows, "S031|Thorton Galena steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__int01_stwheel_01.mesh|default;galena_gt_02;industrial_02;industrial_03;industrial_01;industrial_06;industrial_04;industrial_05;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;voodoo_01;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;q000;deathrace_01|201|359|208|0,-1,1|v_standard2_thorton_galena");
    ArrayPush(rows, "S032|Thorton Galena steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena_q000__int01_stwheel_01.mesh|default|202|359|208|-1,-1,1|v_standard2_thorton_galena");
    ArrayPush(rows, "S033|Thorton Galena steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__int01_stwheel_01.mesh|aldecados_01;wraiths_01|203|216|144|1,-24,16|v_standard2_thorton_galena");
    ArrayPush(rows, "S034|Villefort Cortes steering wheel 01|Street|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__int01_swheel_01.mesh|default;delamain;poor_01;poor_02;padre;suburban_04;suburban_02;suburban_01;urban_05;urban_04;urban_06;urban_01;urban_03;urban_02;kangtao_01;arasaka_01|208|375|210|0,0,0|v_standard2_villefort_cortes");
    ArrayPush(rows, "S035|Chevalier Emperor steering wheel 01|Street|base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__int01_stwheel_01.mesh|default;brown;black;deathrace_01;arasaka_01;player_01;suburban_1;suburban_1_2;suburban_1_3;urban_1;urban_1_3;urban_1_4;urban_1_5;q305_hologram_red;q305_hologram|203|366|211|0,0,0|v_standard3_chevalier_emperor");
    ArrayPush(rows, "S036|Mahir Supron steering wheel kurtz 01|Street|ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz\\entities\\meshes\\v_standard25_mahir_supron_kurtz__int01_stwheel_kurtz_01.mesh|default|201|225|253|-5,0,-32|v_standard3_mahir_supron");
    ArrayPush(rows, "S037|Makigai Tanishi steering wheel 01|Street|ep1\\vehicles\\standard\\v_standard3_makigai_tanishi\\entities\\meshes\\v_standard3_makigai_tanishi__ext01_stwheel_01.mesh|default;poor_01;suburban_01;urban_01|211|602|820|1,-104,-316|v_standard3_makigai_tanishi");
    ArrayPush(rows, "S038|Militech Hellhound steering wheel 01|Street|base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__int01_stwheel_01.mesh|default;q305_hologram_red;player_01|208|375|223|0,0,-7|v_standard3_militech_hellhound");
    ArrayPush(rows, "S039|Thorton Mackinaw steering wheel 01|Street|base\\vehicles\\standard\\v_standard3_thorton_mackinaw\\entities\\meshes\\v_standard3_thorton_mackinaw__int01_swheel_01.mesh|default;valentinos_01;poor_01;poor_03;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02|204|356|211|0,-4,1|v_standard3_thorton_mackinaw");
    ArrayPush(rows, "S040|Thorton Mackinaw steering wheel 01|Street|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad\\entities\\meshes\\v_standard3_thorton_mackinaw_nomad__int01_swheel_01.mesh|default|204|350|206|0,-7,-27|v_standard3_thorton_mackinaw");
    ArrayPush(rows, "S041|Thorton Mackinaw steering wheel 01|Street|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_suv\\entities\\meshes\\v_standard3_thorton_mackinaw_suv__int01_swheel_01.mesh|default;valentinos_01;poor_01;poor_03;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02|204|356|211|0,-4,1|v_standard3_thorton_mackinaw");
    ArrayPush(rows, "S042|Chevalier Legatus steering wheel 01|Truck|base\\vehicles\\utility\\v_utility4_chevalier_legatus\\entities\\meshes\\v_utility4_chevalier_centurion__int01_stwheel_01.mesh|default;aquila_01|203|333|193|0,12,-15|v_utility4_chevalier_legatus");
    ArrayPush(rows, "S043|Kaukaz Bratsk steering wheel 01|Truck|base\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__int01_stwheel_01.mesh|default;poor_01_red;poor_02_grey;poor_03_yellow;poor_04_black;poor_05_blue;clean_01_red;clean_02_yellow;clean_03_grey;clean_04_black;clean_05_blue|208|375|210|0,0,0|v_utility4_kaukaz_bratsk");
    ArrayPush(rows, "S044|Kaukaz Bratsk steering wheel 02|Truck|ep1\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__int01_stwheel_02.mesh|default;poor_01_red;poor_02_grey;poor_03_yellow;poor_04_black;poor_05_blue;clean_01_red;clean_02_yellow;clean_03_grey;clean_04_black;clean_05_blue|208|375|210|0,0,0|v_utility4_kaukaz_bratsk");
    ArrayPush(rows, "S045|Kaukaz Zeya steering wheel 01|Truck|base\\vehicles\\utility\\v_utility4_kaukaz_zeya\\entities\\meshes\\v_utility4_kakauz_zeya__int01_stwheel_01.mesh|default|200|350|225|0,0,5|v_utility4_kaukaz_zeya");
    ArrayPush(rows, "S046|Militech Behemoth steering wheel 01|Truck|base\\vehicles\\utility\\v_utility4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__int01_stwheel_01.mesh|default|199|358|205|4,-9,-18|v_utility4_militech_behemoth");
    ArrayPush(rows, "S047|Thorton BMF steering wheel 01|Truck|base\\vehicles\\utility\\v_utility4_thorton_bmf\\entities\\meshes\\v_utility4_thorton_mackinaw_monster__int01_swheel_01.mesh|default|204|356|211|0,3,3|v_utility4_thorton_bmf");
    ArrayPush(rows, "S048|Chevalier Centurion steering wheel 01|Truck|ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_stwheel_01.mesh|default;poor_01;poor_03;poor_02;poor_05;poor_04;poor_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01|203|333|193|0,12,-15|v_utilty4_chevalier_centurion");
    return rows;
  }

  private static func Uph_0() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\special\\av_rayfield_excalibur\\entities\\meshes\\av_rayfield_excalibur__int01_interior_01.mesh|default;arasaka_01;delamain_01;saburo_01");
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\special\\av_rayfield_excalibur\\entities\\meshes\\av_rayfield_excalibur_nusa__int01_interior_01.mesh|default;arasaka_01;delamain_01;saburo_01");
    return rows;
  }
  private static func Uph_1() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "seat|seat_a_01|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_a_02|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_a_03|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_a_04|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_b_01|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_b_02|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_b_03|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_b_04|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_c_01|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_c_014|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_c_02|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_c_03|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_d_01|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_d_02|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_d_03|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_d_04|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_e_01|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_e_02|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_e_03|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    ArrayPush(rows, "seat|seat_e_04|base\\vehicles\\special\\av_zetatech_surveyor\\entities\\meshes\\av_zetatech_surveyor__int01_jumpseat_01.mesh|default;arasaka_01");
    return rows;
  }
  private static func Uph_2() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\special\\v_mahir_mt28_coach\\entities\\meshes\\v_mahir_mt28_coach__int01_interior_01.mesh|default;deco_no_poster");
    return rows;
  }
  private static func Uph_3() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__int01_interior_01.mesh|default;mafia_01;int_beige;int_anthracite;int_brown_black;int_red_black;int_white_black");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport1_herrera_outlaw\\entities\\meshes\\v_sport1_herrera_outlaw__int01_stwheel_01.mesh|default;int_brown_black;int_anthracite;int_beige;int_white_black;mafia_01;int_red_black");
    return rows;
  }
  private static func Uph_4() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__int01_interior_01.mesh|default;suburban_02;player_01;suburban_04;suburban_03;suburban_01;suburban_05;urban_01;urban_02;urban_03;urban_04;urban_05");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\sport\\v_sport1_herrera_riptide\\entities\\meshes\\v_sport1_herrera_riptide__int01_stwheel_01.mesh|default;player_01;suburban_02;suburban_03;suburban_01;suburban_04;suburban_05;urban_01;urban_02;urban_03;urban_04;urban_05");
    return rows;
  }
  private static func Uph_5() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_interior_01.mesh|default;mr_hands_01;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_01;urban_03;urban_02;suburban_06;suburban_07;urban_06");
    ArrayPush(rows, "seat|seat_fl_01|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_seat_fl_01.mesh|default;mr_hands_01;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_01;urban_03;urban_02;suburban_06;suburban_07;urban_06");
    ArrayPush(rows, "seat|seat_fr_01|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_seat_fr_01.mesh|mr_hands_01;default;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_01;urban_03;urban_02;suburban_06;suburban_07;urban_06");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_int01_stwheel_01.mesh|mr_hands_01;default;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_01;urban_03;urban_02;suburban_06;suburban_07;urban_06");
    return rows;
  }
  private static func Uph_6() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__int01_interior_01.mesh|poor_01;poor_03;poor_02;urban_10;urban_04;urban_01;urban_03;urban_02;player;tygerclaws_01;tygerclaws_02;tygerclaws_03;tygerclaws_06");
    ArrayPush(rows, "cabin|interior_02|base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__int01_interior_01.mesh|poor_01;poor_03;poor_02;urban_10;urban_04;urban_01;urban_03;urban_02;player;tygerclaws_01;tygerclaws_02;tygerclaws_03;tygerclaws_06");
    ArrayPush(rows, "trim|console_a|base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__int01_concole_a_01.mesh|player;poor_01;poor_03;poor_02;urban_10;urban_04;urban_01;urban_03;urban_02;tygerclaws_01;tygerclaws_02;tygerclaws_03;tygerclaws_06");
    ArrayPush(rows, "trim|console_b|base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__int01_concole_b_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport1_quadra_turbo\\entities\\meshes\\v_sport1_quadra_turbo__int01_strwheel_01.mesh|player;poor_01;poor_03;poor_02;urban_10;urban_04;urban_01;urban_03;urban_02;tygerclaws_01;tygerclaws_02;tygerclaws_03;tygerclaws_06");
    return rows;
  }
  private static func Uph_7() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__int01_interior_01.mesh|default;kerry;urban_1;urban_2;urban_3;urban_4;urban_5;urban_6");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport1_rayfield_aerondight\\entities\\meshes\\v_sport1_rayfield_aerondight__int01_stwheel_01.mesh|default;kerry;urban_1;urban_2;urban_3;urban_4;urban_5;urban_6");
    return rows;
  }
  private static func Uph_8() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__int01_interior_01.mesh|default;premium_01;premium_02;premium_03;premium_04;premium_05;premium_06;premium_07;orbital_air_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport1_rayfield_caliburn\\entities\\meshes\\v_sport1_rayfield_caliburn__int01_stwheel_01.mesh|default;premium_01;premium_02;premium_03;premium_04;premium_05;premium_06;premium_07;orbital_air_01");
    return rows;
  }
  private static func Uph_9() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\sport\\v_sport1_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado_hearse__int01_interior_01.mesh|default;player_01;poor_10;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_08");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\sport\\v_sport1_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado_hearse__int01_stwheel_01.mesh|default;poor_10;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_08");
    return rows;
  }
  private static func Uph_10() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport1_yaiba_semimaru\\entities\\meshes\\v_sport1_yaiba_semimaru__int01_stwheel_01.mesh|default;int_02;int_03");
    return rows;
  }
  private static func Uph_11() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__int01_interior_01.mesh|default;tygerclaws_01;poor_01;poor_02;poor_03;tygerclaws_04;tygerclaws_02;suburban_01;suburban_02;suburban_03;suburban_04;urban_01;urban_02");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion_targa__int01_interior_01.mesh|targa_01;targa_02");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad\\entities\\meshes\\v_sport2_mizutani_shion_nomad__int01_interior_01.mesh|default;wraiths_01;deathrace_01;aldecados_01");
    ArrayPush(rows, "cabin|interior_02|base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad\\entities\\meshes\\v_sport2_mizutani_shion_nomad__int01_interior_02.mesh|default;wraiths_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport2_mizutani_shion\\entities\\meshes\\v_sport2_mizutani_shion__int01_stwheel_01.mesh|default;poor_01;targa;tygerclaws_01;tygerclaws_02;poor_02;poor_03;tygerclaws_04;targa_02;suburban_04;suburban_03;suburban_02;suburban_01;urban_01;urban_02");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad\\entities\\meshes\\v_sport2_mizutani_shion_nomad__int01_stwheel_01.mesh|default;deathrace_01;aldecados_01;wraiths_01");
    return rows;
  }
  private static func Uph_12() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__int01_interior_01.mesh|default");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__int01_interior_03.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__int01_stwheel_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport2_porsche_911turbo\\entities\\meshes\\v_sport2_porsche_911turbo__int01_stwheel_02.mesh|default");
    return rows;
  }
  private static func Uph_13() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__int01_interior_01.mesh|default;suburban_01;poor_02;poor_11;suburban_02;suburban_03;avenger_01");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__int01_interior_01.mesh|default;wraiths_01;aldecados_01;player_01;kb_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__int01_stwheel_01.mesh|default;suburban_01;poor_02;poor_11;suburban_03;suburban_02;avenger_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__int01_stwheel_01.mesh|default;aldecados_01;wraiths_01;kb_01");
    return rows;
  }
  private static func Uph_14() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__int01_interior_01.mesh|default;valentinos_01;valentinos_02;poor_01;rich_01;mox_01;interior_black_01;interior_blue_01;interior_grey_01;interior_pink_01;interior_red_01;poor_02");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\sport\\v_sport2_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado__int01_stwheel_01.mesh|default;poor_01;valentinos_01;valentinos_02;rich_01;mox_01;interior_black_01;interior_red_01;interior_grey_01;interior_blue_01;interior_pink_01;poor_02");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\sport\\v_sport1_villefort_alvarado\\entities\\meshes\\v_sport2_villefort_alvarado_hearse__int01_stwheel_01.mesh|default;poor_10;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_08");
    return rows;
  }
  private static func Uph_15() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__int01_interior_01.mesh|default;player_01;poor_14;poor_15;poor_12;poor_13;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\sport\\v_sport2_villefort_deleon\\entities\\meshes\\v_sport2_villefort_deleon__int01_stwheel_01.mesh|default;player_01;poor_14;poor_15;poor_12;poor_13;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08");
    return rows;
  }
  private static func Uph_16() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard25_mahir_supron\\entities\\meshes\\v_standard25_mahir_supron__int01_interior_01.mesh|default;mox_01;poor_01;poor_03;poor_02;poor_05;poor_04;tap_tap;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard25_mahir_supron\\entities\\meshes\\v_standard25_mahir_supron__int01_stwheel_01.mesh|default;mox_01;poor_01;poor_03;poor_02;poor_05;poor_04;tap_tap;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02");
    return rows;
  }
  private static func Uph_17() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__int01_interior_01.mesh|default;poor_primer_black;suburban_04a;suburban_04b;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_06;suburban_05;suburban_03;suburban_02;suburban_01;jake_estevez");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup_nomad\\entities\\meshes\\v_standard25_thorton_colby_pickup_nomad__int01_interior_01.mesh|aldecados_01;wraiths_01;deathrace_01;player_01");
    ArrayPush(rows, "cabin|interior_02_frame|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup_nomad\\entities\\meshes\\v_standard25_thorton_colby_pickup_nomad__int01_interior_02.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__int01_stwheel_01.mesh|default;poor_primer_black;suburban_04a;suburban_04b;poor_01;poor_03;poor_02;poor_05;poor_04;suburban_06;suburban_05;suburban_03;suburban_02;suburban_01;jake_estevez");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard25_thorton_colby_pickup_nomad\\entities\\meshes\\v_standard25_thorton_colby_pickup_nomad__int01_stwheel_01.mesh|aldecados_01;deathrace_01;wraiths_01");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\standard\\v_standard2_thorton_colby_kurtz\\entities\\meshes\\v_standard25_thorton_colby_kurtz__int01_stwheel_02.mesh|default");
    return rows;
  }
  private static func Uph_18() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "armrest|armrest_fl|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_armrest_fl_01.mesh|interior_01;interior_02;interior_03;interior_04;interior_07;interior_08;interior_09;interior_poor_02;interior_poor_03;interior_poor_04;interior_poor_05;interior_poor_06;interior_poor_07");
    ArrayPush(rows, "armrest|armrest_fr|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_armrest_fr_01.mesh|interior_02;interior_01;interior_03;interior_04;interior_07;interior_08;interior_09;interior_poor_02;interior_poor_03;interior_poor_04;interior_poor_05;interior_poor_06;interior_poor_07");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_interior_01.mesh|default;player_01;poor_12;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08;max_tac_01;police_01");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_interior_player_01.mesh|default");
    ArrayPush(rows, "seat|seats_b_01|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_b_01.mesh|default;player_01;poor_12;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08;max_tac_01");
    ArrayPush(rows, "seat|seats_b_02|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_b_02.mesh|interior_07;interior_02;interior_01;interior_03;interior_04;interior_08;interior_09;interior_poor_02;interior_poor_03;interior_poor_04;interior_poor_05;interior_poor_06;interior_poor_07;interior_police_01");
    ArrayPush(rows, "seat|seats_fl_01|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_fl_01.mesh|default;player_01;poor_12;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08;max_tac_01;police_01");
    ArrayPush(rows, "seat|seats_fl_02|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_fl_02.mesh|interior_07;interior_04;interior_01;interior_03;interior_08;interior_09;interior_poor_02;interior_poor_03;interior_poor_04;interior_poor_05;interior_poor_06;interior_02;interior_poor_07");
    ArrayPush(rows, "seat|seats_fr_01|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_fr_01.mesh|default;player_01;poor_12;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08;max_tac_01;police_01");
    ArrayPush(rows, "seat|seats_fr_02|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_seats_fr_02.mesh|interior_07;interior_01;interior_02;interior_03;interior_04;interior_08;interior_09;interior_poor_02;interior_poor_03;interior_poor_04;interior_poor_05;interior_poor_06;interior_poor_07");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_stwheel_01.mesh|default;player_01;poor_12;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08;max_tac_01;police_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__int01_stwheel_02.mesh|interior_07;interior_01;interior_02;interior_03;interior_04;interior_08;interior_09;interior_poor_02;interior_poor_03;interior_poor_04;interior_poor_05;interior_poor_06;interior_poor_07");
    return rows;
  }
  private static func Uph_19() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__int01_interior_01.mesh|default;6th_street;judys_van;kangtao_01;poor_01;poor_02;poor_03;poor_04;poor_05;poor_primer_black;poor_primer_gray;tygerclaws_01;arasaka_01;suburban_02;suburban_01;suburban_03;suburban_04;suburban_05;suburban_06;suburban_07;suburban_08");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__int01_stwheel_01.mesh|default;6th_street;judys_van;kangtao_01;poor_01;poor_02;poor_03;poor_04;poor_05;poor_primer_black;poor_primer_gray;tygerclaws_01;arasaka_01");
    return rows;
  }
  private static func Uph_20() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_interior_01.mesh|default;6th_street_01;combat_cab_01;police_kit;poor_01;suburban_01;suburban_02;suburban_03;suburban_04;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;player_01");
    ArrayPush(rows, "cabin|interior_02|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_interior_02.mesh|default;6th_street_01;combat_cab_01;player_01;police_kit;poor_01;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;suburban_01;suburban_02;suburban_03;suburban_04");
    ArrayPush(rows, "seat|seat_fl_a|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_seat_fl_a_01.mesh|default;6th_street_01;poor_01;combat_cab_01;player_01;police_kit;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;suburban_01;suburban_02;suburban_03;suburban_04");
    ArrayPush(rows, "seat|seat_fl_b|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_seat_fl_b_01.mesh|default;6th_street_01;combat_cab_01;player_01;police_kit;poor_01;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;suburban_01;suburban_02;suburban_03;suburban_04");
    ArrayPush(rows, "seat|seat_fr_a|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_seat_fr_a_01.mesh|default;6th_street_01;combat_cab_01;player_01;police_kit;poor_01;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;suburban_01;suburban_02;suburban_03;suburban_04");
    ArrayPush(rows, "seat|seat_fr_b|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_seat_fr_b_01.mesh|default;6th_street_01;combat_cab_01;player_01;police_kit;poor_01;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;suburban_01;suburban_02;suburban_03;suburban_04");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_archer_hella\\entities\\meshes\\v_standard2_archer_hella__int01_stweel_01.mesh|default;6th_street_01;combat_cab_01;police_kit;poor_01;suburban_01;suburban_02;suburban_03;suburban_04;poor_02;poor_03;poor_04;poor_05;poor_06;poor_07;player_01");
    return rows;
  }
  private static func Uph_21() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz__int01_interior_01.mesh|default;poor_01;suburban_01;urban_01;urban_02;urban_03;junk_01;kerry_01");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_archer_quartz_nomad\\entities\\meshes\\v_standard2_archer_quartz_nomad__int01_interior_01.mesh|default;wraiths_01;wraiths_02");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_archer_quartz\\entities\\meshes\\v_standard2_archer_quartz__int01_stwheel_01.mesh|default;poor_01;suburban_01;urban_01;urban_03;urban_02;junk_01;kerry_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_archer_quartz_nomad\\entities\\meshes\\v_standard2_archer_quartz_nomad__int01_stwheel_01.mesh|default");
    return rows;
  }
  private static func Uph_22() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__int01_interior_01.mesh|default;combat_cab_01;valentinos_01;valentinos_02");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__int01_interior_dex_01.mesh|default;combat_cab_01;valentinos_01;valentinos_02");
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__int01_interior_01.mesh|default;combat_cab_01;valentinos_01;valentinos_02");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__int01_stwheel_01.mesh|default;combat_cab_01;valentinos_01;valentinos_02");
    return rows;
  }
  private static func Uph_23() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_makigai_maimai\\entities\\meshes\\v_standard2_makigai_maimai__int01_interior_01.mesh|poor_01;poor_02;suburban_01;suburban_02;suburban_03;urban_01;urban_02;urban_03;default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_makigai_maimai\\entities\\meshes\\v_standard2_makigai_maimai__int01_stwheel_01.mesh|default;poor_01;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02");
    return rows;
  }
  private static func Uph_24() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki\\entities\\meshes\\v_standard2_mizutani_hozuki__int01_interior_01.mesh|default;poor_14;poor_15;poor_12;poor_13;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08");
    ArrayPush(rows, "cabin|interior_02|ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki\\entities\\meshes\\v_standard2_mizutani_hozuki__int01_interior_player_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki\\entities\\meshes\\v_standard2_mizutani_hozuki__int01_stwheel_01.mesh|default;poor_14;poor_15;poor_12;poor_13;poor_10;poor_11;poor_09;poor_08;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;suburban_10;suburban_09;suburban_08;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_10;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;urban_09;urban_08");
    return rows;
  }
  private static func Uph_25() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__int01_interior_01.mesh|default;family_car;poor_01;poor_02;poor_03;suburban_01;suburban_02;suburban_03;suburban_04;valentinos_01");
    ArrayPush(rows, "cabin|interior_02|ep1\\vehicles\\standard\\v_standard2_thorton_colby_kurtz\\entities\\meshes\\v_standard25_thorton_colby_kurtz__int01_interior_02.mesh|kurtz_01;kurtz_02;player_01;kurtz_03;kurtz_04;militia_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__int01_stwheel_01.mesh|default;poor_01;family_car;valentinos_01;poor_02;poor_03;suburban_01;suburban_02;suburban_03;suburban_04");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\standard\\v_standard2_thorton_colby_kurtz\\entities\\meshes\\v_standard25_thorton_colby_kurtz__int01_stwheel_02.mesh|default");
    return rows;
  }
  private static func Uph_26() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__int01_interior_01.mesh|default;galena_gt_02;industrial_02;industrial_03;industrial_01;industrial_06;industrial_04;industrial_05;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;voodoo_01;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;q000;deathrace_01");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena_q000__int01_interior_01.mesh|default");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__int01_interior_01.mesh|aldecados_01;wraiths_01;scorpion_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__int01_stwheel_01.mesh|default;galena_gt_02;industrial_02;industrial_03;industrial_01;industrial_06;industrial_04;industrial_05;poor_01;poor_03;poor_02;poor_05;poor_04;poor_07;poor_06;voodoo_01;suburban_07;suburban_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01;urban_05;urban_04;urban_07;urban_06;urban_01;urban_03;urban_02;q000;deathrace_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena_q000__int01_stwheel_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__int01_stwheel_01.mesh|aldecados_01;wraiths_01");
    return rows;
  }
  private static func Uph_27() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "armrest|armrest_01|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__int01_armrest_01.mesh|default;delamain;poor_01;poor_02;padre;suburban_04;suburban_02;suburban_01;urban_05;urban_04;urban_06;urban_01;urban_03;urban_02;kangtao_01;arasaka_01");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__int01_interior_01.mesh|default;delamain;poor_01;poor_02;padre;suburban_04;suburban_02;suburban_01;urban_05;urban_04;urban_06;urban_01;urban_03;urban_02;kangtao_01;arasaka_01");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__int01_interior_q000_padre.mesh|default;delamain;poor_01;poor_02;padre;suburban_04;suburban_02;suburban_01;urban_05;urban_04;urban_06;urban_01;urban_03;urban_02;kangtao_01;arasaka_01");
    ArrayPush(rows, "seat|headrest_delamain|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__int01_seats_b_01.mesh|default;delamain");
    ArrayPush(rows, "seat|headrest_standard|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__int01_seats_a_01.mesh|default;delamain;poor_01;poor_02;padre;suburban_04;suburban_02;suburban_01;urban_05;urban_04;urban_06;urban_01;urban_03;urban_02;kangtao_01;arasaka_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__int01_swheel_01.mesh|default;delamain;poor_01;poor_02;padre;suburban_04;suburban_02;suburban_01;urban_05;urban_04;urban_06;urban_01;urban_03;urban_02;kangtao_01;arasaka_01");
    return rows;
  }
  private static func Uph_28() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__int01_interior_01.mesh|default;brown;deathrace_01;black;player_01;urban_1_4;urban_1_3;urban_1_5;suburban_1_3;suburban_1_2;suburban_1;arasaka_01;q305_hologram_red;q305_hologram");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard3_chevalier_emperor\\entities\\meshes\\v_standard3_chevalier_emperor__int01_stwheel_01.mesh|default;brown;black;deathrace_01;arasaka_01;player_01;suburban_1;suburban_1_2;suburban_1_3;urban_1;urban_1_3;urban_1_4;urban_1_5;q305_hologram_red;q305_hologram");
    return rows;
  }
  private static func Uph_29() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "seat|seat_fl_kurtz_01|ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz\\entities\\meshes\\v_standard25_mahir_supron_kurtz__int01_seat_fl_kurtz_01.mesh|default");
    ArrayPush(rows, "seat|seat_fr_kurtz|ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz\\entities\\meshes\\v_standard25_mahir_supron_kurtz__int01_seat_fl_kurtz_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz\\entities\\meshes\\v_standard25_mahir_supron_kurtz__int01_stwheel_kurtz_01.mesh|default");
    return rows;
  }
  private static func Uph_30() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\standard\\v_standard3_makigai_tanishi\\entities\\meshes\\v_standard3_makigai_tanishi__ext01_stwheel_01.mesh|default;poor_01;suburban_01;urban_01");
    return rows;
  }
  private static func Uph_31() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__int01_interior_01.mesh|default;max_tac_01;q305_hologram_red;player_01");
    ArrayPush(rows, "seat|seat_front_l_01|base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__int01_seat_front_01.mesh|default;q305_hologram_red;player_01");
    ArrayPush(rows, "seat|seat_front_r_01|base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__int01_seat_front_01.mesh|default;q305_hologram_red;player_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard3_militech_hellhound\\entities\\meshes\\v_standard3_militech_hellhound__int01_stwheel_01.mesh|default;q305_hologram_red;player_01");
    return rows;
  }
  private static func Uph_32() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard3_thorton_mackinaw\\entities\\meshes\\v_standard3_thorton_mackinaw__int01_interior_01.mesh|default;valentinos_01;poor_01;poor_03;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02");
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_suv\\entities\\meshes\\v_standard3_thorton_mackinaw_suv__int01_interior_01.mesh|default;valentinos_01;poor_01;poor_03;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02");
    ArrayPush(rows, "seat|dseat_a_01|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad\\entities\\meshes\\v_standard3_thorton_mackinaw_nomad__int01_dseat_a_01.mesh|default");
    ArrayPush(rows, "seat|dseat_b|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad\\entities\\meshes\\v_standard3_thorton_mackinaw_nomad__int01_dseat_b_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard3_thorton_mackinaw\\entities\\meshes\\v_standard3_thorton_mackinaw__int01_swheel_01.mesh|default;valentinos_01;poor_01;poor_03;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad\\entities\\meshes\\v_standard3_thorton_mackinaw_nomad__int01_swheel_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_suv\\entities\\meshes\\v_standard3_thorton_mackinaw_suv__int01_swheel_01.mesh|default;valentinos_01;poor_01;poor_03;poor_02;suburban_03;suburban_02;suburban_01;urban_01;urban_03;urban_02");
    return rows;
  }
  private static func Uph_33() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\utility\\v_utility4_chevalier_legatus\\entities\\meshes\\v_utility4_chevalier_centurion__int01_stwheel_01.mesh|default;aquila_01");
    return rows;
  }
  private static func Uph_34() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__int01_interior_01.mesh|default;nomad_camp;poor_01");
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__int01_interior_01_damaged.mesh|default");
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__int01_interior_02.mesh|default;nomad_camp;poor_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__int01_stwheel_01.mesh|default;poor_01_red;poor_02_grey;poor_03_yellow;poor_04_black;poor_05_blue;clean_01_red;clean_02_yellow;clean_03_grey;clean_04_black;clean_05_blue");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\utility\\v_utility4_kaukaz_bratsk\\entities\\meshes\\v_utility4_kaukaz_bratsk__int01_stwheel_02.mesh|default;poor_01_red;poor_02_grey;poor_03_yellow;poor_04_black;poor_05_blue;clean_01_red;clean_02_yellow;clean_03_grey;clean_04_black;clean_05_blue");
    return rows;
  }
  private static func Uph_35() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\utility\\v_utility4_kaukaz_zeya\\entities\\meshes\\v_utility4_kakauz_zeya__int01_interior_01.mesh|default;hazmat_01");
    ArrayPush(rows, "cabin|interior_01_decals|base\\vehicles\\utility\\v_utility4_kaukaz_zeya\\entities\\meshes\\v_utility4_kakauz_zeya__int01_interior_01_decals.mesh|default");
    ArrayPush(rows, "cabin|interior_01_emissive_buttons|base\\vehicles\\utility\\v_utility4_kaukaz_zeya\\entities\\meshes\\v_utility4_kakauz_zeya__int01_interior_01_emissive_buttons.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\utility\\v_utility4_kaukaz_zeya\\entities\\meshes\\v_utility4_kakauz_zeya__int01_stwheel_01.mesh|default");
    return rows;
  }
  private static func Uph_36() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\utility\\v_utility4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__int01_interior_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\utility\\v_utility4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__int01_stwheel_01.mesh|default");
    return rows;
  }
  private static func Uph_37() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|base\\vehicles\\utility\\v_utility4_thorton_bmf\\entities\\meshes\\v_utility4_thorton_mackinaw_monster__int01_interior_01.mesh|default");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\utility\\v_utility4_thorton_bmf\\entities\\meshes\\v_utility4_thorton_mackinaw_monster__int01_swheel_01.mesh|default");
    return rows;
  }
  private static func Uph_38() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\utility\\v_utility4_thorton_bmf\\entities\\meshes\\v_utility4_thorton_mackinaw_monster__int01_swheel_01.mesh|default");
    return rows;
  }
  private static func Uph_39() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_interior_01.mesh|default;poor_01;poor_03;poor_02;poor_05;poor_04;poor_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01");
    ArrayPush(rows, "seat|seats_b_01|ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_seats_b_01.mesh|default;poor_01;poor_03;poor_02;poor_05;poor_04;poor_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01");
    ArrayPush(rows, "seat|seats_fl_01|ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_seats_fl_01.mesh|default;poor_01;poor_03;poor_02;poor_05;poor_04;poor_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01");
    ArrayPush(rows, "seat|seats_fr_01|ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_seats_fr_01.mesh|default;poor_01;poor_03;poor_02;poor_05;poor_04;poor_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01");
    ArrayPush(rows, "wheel|steering_wheel|ep1\\vehicles\\utility\\v_utilty4_chevalier_centurion\\entities\\meshes\\v_utility4_chevalier_centurion__int01_stwheel_01.mesh|default;poor_01;poor_03;poor_02;poor_05;poor_04;poor_06;suburban_05;suburban_04;suburban_03;suburban_02;suburban_01");
    return rows;
  }
  private static func Uph_40() -> array<String> {
    let rows: array<String>;
    ArrayPush(rows, "cabin|interior_01|ep1\\vehicles\\utility\\v_utilty4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__int01_kurtz_interior_01.mesh|default;kurtz_01");
    ArrayPush(rows, "wheel|steering_wheel|base\\vehicles\\utility\\v_utility4_militech_behemoth\\entities\\meshes\\v_utility4_militech_behemoth__int01_stwheel_01.mesh|default");
    return rows;
  }
  public static func GetUpholstery(modelKey: String) -> array<String> {
    switch modelKey {
      case "av_rayfield_excalibur": return NCC_CrossData.Uph_0();
      case "av_zetatech_surveyor": return NCC_CrossData.Uph_1();
      case "v_mahir_mt28_coach": return NCC_CrossData.Uph_2();
      case "v_sport1_herrera_outlaw": return NCC_CrossData.Uph_3();
      case "v_sport1_herrera_riptide": return NCC_CrossData.Uph_4();
      case "v_sport1_quadra_sport": return NCC_CrossData.Uph_5();
      case "v_sport1_quadra_turbo": return NCC_CrossData.Uph_6();
      case "v_sport1_rayfield_aerondight": return NCC_CrossData.Uph_7();
      case "v_sport1_rayfield_caliburn": return NCC_CrossData.Uph_8();
      case "v_sport1_villefort_alvarado": return NCC_CrossData.Uph_9();
      case "v_sport1_yaiba_semimaru": return NCC_CrossData.Uph_10();
      case "v_sport2_mizutani_shion": return NCC_CrossData.Uph_11();
      case "v_sport2_porsche_911turbo": return NCC_CrossData.Uph_12();
      case "v_sport2_quadra_type66": return NCC_CrossData.Uph_13();
      case "v_sport2_villefort_alvarado": return NCC_CrossData.Uph_14();
      case "v_sport2_villefort_deleon": return NCC_CrossData.Uph_15();
      case "v_standard25_mahir_supron": return NCC_CrossData.Uph_16();
      case "v_standard25_thorton_colby": return NCC_CrossData.Uph_17();
      case "v_standard25_thorton_merrimac": return NCC_CrossData.Uph_18();
      case "v_standard25_villefort_columbus": return NCC_CrossData.Uph_19();
      case "v_standard2_archer_hella": return NCC_CrossData.Uph_20();
      case "v_standard2_archer_quartz": return NCC_CrossData.Uph_21();
      case "v_standard2_chevalier_thrax": return NCC_CrossData.Uph_22();
      case "v_standard2_makigai_maimai": return NCC_CrossData.Uph_23();
      case "v_standard2_mizutani_hozuki": return NCC_CrossData.Uph_24();
      case "v_standard2_thorton_colby": return NCC_CrossData.Uph_25();
      case "v_standard2_thorton_galena": return NCC_CrossData.Uph_26();
      case "v_standard2_villefort_cortes": return NCC_CrossData.Uph_27();
      case "v_standard3_chevalier_emperor": return NCC_CrossData.Uph_28();
      case "v_standard3_mahir_supron": return NCC_CrossData.Uph_29();
      case "v_standard3_makigai_tanishi": return NCC_CrossData.Uph_30();
      case "v_standard3_militech_hellhound": return NCC_CrossData.Uph_31();
      case "v_standard3_thorton_mackinaw": return NCC_CrossData.Uph_32();
      case "v_utility4_chevalier_legatus": return NCC_CrossData.Uph_33();
      case "v_utility4_kaukaz_bratsk": return NCC_CrossData.Uph_34();
      case "v_utility4_kaukaz_zeya": return NCC_CrossData.Uph_35();
      case "v_utility4_militech_behemoth": return NCC_CrossData.Uph_36();
      case "v_utility4_thorton_bmf": return NCC_CrossData.Uph_37();
      case "v_utility4_thorton_mackinaw": return NCC_CrossData.Uph_38();
      case "v_utilty4_chevalier_centurion": return NCC_CrossData.Uph_39();
      case "v_utilty4_militech_behemoth": return NCC_CrossData.Uph_40();
      default:
        let empty: array<String>;
        return empty;
    }
  }

}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_WheelEdges {
  public static func Edge(hash: Uint64, positive: Bool) -> Vector3 {
    if positive { return NCC_WheelEdges.PositiveEdge(hash); }
    return NCC_WheelEdges.NegativeEdge(hash);
  }

  private static func PositiveEdge(hash: Uint64) -> Vector3 {
    switch hash {
      case 10001812449229124020ul: return new Vector3(210.0, 255.0, 1.0);
      case 10034106765669083409ul: return new Vector3(92.0, 274.0, 1.0);
      case 10055254356778459319ul: return new Vector3(275.0, 354.0, 1.0);
      case 10147584751942324502ul: return new Vector3(194.0, 322.0, 1.0);
      case 10173651381563784589ul: return new Vector3(283.0, 345.0, 1.0);
      case 10207674647558203458ul: return new Vector3(15.0, 247.0, 1.0);
      case 10246954564406480819ul: return new Vector3(69.0, 223.0, 1.0);
      case 10324186999824952155ul: return new Vector3(118.0, 331.0, 1.0);
      case 10477462907355136928ul: return new Vector3(208.0, 270.0, 1.0);
      case 10608481838458727803ul: return new Vector3(20.0, 260.0, 1.0);
      case 1067089945066969348ul: return new Vector3(131.0, 243.0, 1.0);
      case 10689261562026995092ul: return new Vector3(189.0, 344.0, 1.0);
      case 10768800032301004059ul: return new Vector3(169.0, 226.0, 1.0);
      case 10872552919928731630ul: return new Vector3(86.0, 253.0, 1.0);
      case 10883660606199165145ul: return new Vector3(189.0, 330.0, 1.0);
      case 10897671393322084442ul: return new Vector3(80.0, 228.0, 1.0);
      case 10909057856033296930ul: return new Vector3(133.0, 249.0, 1.0);
      case 10914400187295628492ul: return new Vector3(215.0, 356.0, 1.0);
      case 10914808133686397541ul: return new Vector3(191.0, 318.0, 1.0);
      case 10918014732888020097ul: return new Vector3(149.0, 229.0, 1.0);
      case 11056683448365995586ul: return new Vector3(-114.0, 70.0, 1.0);
      case 11077850248553499671ul: return new Vector3(110.0, 226.0, 1.0);
      case 11122674299439333044ul: return new Vector3(48.0, 327.0, 1.0);
      case 11129409162821157327ul: return new Vector3(15.0, 304.0, 1.0);
      case 11168455191309506037ul: return new Vector3(197.0, 343.0, 1.0);
      case 11226398438274303785ul: return new Vector3(139.0, 259.0, 1.0);
      case 11239844166305234181ul: return new Vector3(51.0, 430.0, 1.0);
      case 11359913537786823184ul: return new Vector3(191.0, 315.0, 1.0);
      case 1149913855011219850ul: return new Vector3(135.0, 314.0, 1.0);
      case 11543855069040980738ul: return new Vector3(198.0, 353.0, 1.0);
      case 11615763111883117592ul: return new Vector3(154.0, 269.0, 1.0);
      case 11664229672323559178ul: return new Vector3(0.0, 255.0, 1.0);
      case 11788185744923525087ul: return new Vector3(50.0, 278.0, 1.0);
      case 11794252604438129461ul: return new Vector3(230.0, 388.0, 1.0);
      case 11867068659304610473ul: return new Vector3(93.0, 315.0, 1.0);
      case 11893069473032203186ul: return new Vector3(116.0, 246.0, 1.0);
      case 11945919297355692938ul: return new Vector3(137.0, 259.0, 1.0);
      case 12261012794333970957ul: return new Vector3(145.0, 272.0, 1.0);
      case 12299883261871789871ul: return new Vector3(108.0, 265.0, 1.0);
      case 12422917210575594283ul: return new Vector3(64.0, 360.0, 1.0);
      case 12517096831140864072ul: return new Vector3(10.0, 242.0, 1.0);
      case 12632314121590711144ul: return new Vector3(145.0, 316.0, 1.0);
      case 12643488207373887021ul: return new Vector3(11.0, 302.0, 1.0);
      case 12722351030552677371ul: return new Vector3(102.0, 225.0, 1.0);
      case 12747783347965183895ul: return new Vector3(18.0, 260.0, 1.0);
      case 12769309581332990113ul: return new Vector3(84.0, 279.0, 1.0);
      case 12781543276370135490ul: return new Vector3(45.0, 511.0, 1.0);
      case 12897270561190262444ul: return new Vector3(-15.0, 218.0, 1.0);
      case 13024284038383051225ul: return new Vector3(10.0, 284.0, 1.0);
      case 13094073881073738565ul: return new Vector3(111.0, 239.0, 1.0);
      case 13171686771852094620ul: return new Vector3(99.0, 262.0, 1.0);
      case 13200215290060911303ul: return new Vector3(195.0, 289.0, 1.0);
      case 13211355913072287531ul: return new Vector3(154.0, 269.0, 1.0);
      case 13239511389826619434ul: return new Vector3(179.0, 280.0, 1.0);
      case 13250555886798090504ul: return new Vector3(79.0, 231.0, 1.0);
      case 13275836641457225026ul: return new Vector3(93.0, 300.0, 1.0);
      case 13533777146273981525ul: return new Vector3(112.0, 348.0, 1.0);
      case 13586910269525439884ul: return new Vector3(32.0, 388.0, 1.0);
      case 13599610422620898898ul: return new Vector3(143.0, 269.0, 1.0);
      case 13640353892497668066ul: return new Vector3(191.0, 354.0, 1.0);
      case 13726948908123520900ul: return new Vector3(158.0, 290.0, 1.0);
      case 13801078378826760416ul: return new Vector3(173.0, 323.0, 1.0);
      case 13904843055538422481ul: return new Vector3(275.0, 316.0, 1.0);
      case 14000255593048248875ul: return new Vector3(-15.0, 350.0, 1.0);
      case 14100076615225201549ul: return new Vector3(275.0, 307.0, 1.0);
      case 14125985182428394571ul: return new Vector3(203.0, 248.0, 1.0);
      case 14359263056416517416ul: return new Vector3(348.0, 285.0, 1.0);
      case 14384064387990515237ul: return new Vector3(87.0, 274.0, 1.0);
      case 14478686983943512374ul: return new Vector3(14.0, 247.0, 1.0);
      case 14513136867498914606ul: return new Vector3(150.0, 229.0, 1.0);
      case 14561804273394535191ul: return new Vector3(75.0, 229.0, 1.0);
      case 14569443186491834098ul: return new Vector3(10.0, 290.0, 1.0);
      case 14625230667734983894ul: return new Vector3(216.0, 372.0, 1.0);
      case 14633738454579776898ul: return new Vector3(272.0, 308.0, 1.0);
      case 1465433850438506788ul: return new Vector3(98.0, 260.0, 1.0);
      case 14673567859158299024ul: return new Vector3(93.0, 279.0, 1.0);
      case 14747454711481219135ul: return new Vector3(94.0, 252.0, 1.0);
      case 14800145232051432844ul: return new Vector3(27.0, 363.0, 1.0);
      case 14826307602551770783ul: return new Vector3(-22.0, 229.0, 1.0);
      case 1482667682530542783ul: return new Vector3(-90.0, 334.0, 1.0);
      case 14943211673785663091ul: return new Vector3(179.0, 280.0, 1.0);
      case 15003290078992425312ul: return new Vector3(88.0, 215.0, 1.0);
      case 15050667633736830489ul: return new Vector3(197.0, 343.0, 1.0);
      case 15098973805682947945ul: return new Vector3(19.0, 230.0, 1.0);
      case 15113451455531046284ul: return new Vector3(230.0, 388.0, 1.0);
      case 15133996916725298145ul: return new Vector3(139.0, 323.0, 1.0);
      case 15149564785865765053ul: return new Vector3(169.0, 258.0, 1.0);
      case 1516104190096943278ul: return new Vector3(51.0, 261.0, 1.0);
      case 15211600836668278920ul: return new Vector3(-13.0, 366.0, 1.0);
      case 15227519118654720544ul: return new Vector3(22.0, 339.0, 1.0);
      case 15270998649619541839ul: return new Vector3(215.0, 283.0, 1.0);
      case 15325785404280016157ul: return new Vector3(78.0, 251.0, 1.0);
      case 15352323441829547824ul: return new Vector3(262.0, 292.0, 1.0);
      case 15358504036395073343ul: return new Vector3(403.0, 347.0, 1.0);
      case 15412539790759741524ul: return new Vector3(-100.0, 327.0, 1.0);
      case 15466333116412563916ul: return new Vector3(-13.0, 339.0, 1.0);
      case 15549159103288130560ul: return new Vector3(203.0, 354.0, 1.0);
      case 15571917981870951105ul: return new Vector3(48.0, 309.0, 1.0);
      case 15622246782771353823ul: return new Vector3(48.0, 225.0, 1.0);
      case 1570677413744542188ul: return new Vector3(11.0, 242.0, 1.0);
      case 15760022270807262730ul: return new Vector3(169.0, 255.0, 1.0);
      case 1585942629157313548ul: return new Vector3(13.0, 270.0, 1.0);
      case 15878094585497454200ul: return new Vector3(41.0, 344.0, 1.0);
      case 15894034032681743047ul: return new Vector3(116.0, 233.0, 1.0);
      case 1591965685964522892ul: return new Vector3(91.0, 297.0, 1.0);
      case 16079688973094123254ul: return new Vector3(125.0, 261.0, 1.0);
      case 16155456264093240040ul: return new Vector3(132.0, 308.0, 1.0);
      case 16171750969688394176ul: return new Vector3(80.0, 228.0, 1.0);
      case 16174074469785746144ul: return new Vector3(131.0, 243.0, 1.0);
      case 16211498828589946418ul: return new Vector3(-10.0, 236.0, 1.0);
      case 16226172186112651957ul: return new Vector3(14.0, 247.0, 1.0);
      case 16399880632741080169ul: return new Vector3(219.0, 382.0, 1.0);
      case 16419457414120704156ul: return new Vector3(131.0, 288.0, 1.0);
      case 16515567617171545612ul: return new Vector3(57.0, 316.0, 1.0);
      case 16592684960632534733ul: return new Vector3(171.0, 183.0, 1.0);
      case 16630633536660100120ul: return new Vector3(175.0, 299.0, 1.0);
      case 16806585699509773339ul: return new Vector3(124.0, 257.0, 1.0);
      case 16906705641906448108ul: return new Vector3(64.0, 227.0, 1.0);
      case 16932518932871515752ul: return new Vector3(75.0, 231.0, 1.0);
      case 16965916659714718735ul: return new Vector3(55.0, 302.0, 1.0);
      case 17206232859684603457ul: return new Vector3(239.0, 314.0, 1.0);
      case 1726086463904481262ul: return new Vector3(228.0, 300.0, 1.0);
      case 17281765119744383664ul: return new Vector3(65.0, 359.0, 1.0);
      case 17313992442303667465ul: return new Vector3(18.0, 260.0, 1.0);
      case 1734816125089341944ul: return new Vector3(158.0, 246.0, 1.0);
      case 17469194470871390700ul: return new Vector3(11.0, 302.0, 1.0);
      case 17476240306456527972ul: return new Vector3(84.0, 167.0, 1.0);
      case 17547884690856604042ul: return new Vector3(208.0, 355.0, 1.0);
      case 17596100382235566166ul: return new Vector3(36.0, 324.0, 1.0);
      case 17613671477808994213ul: return new Vector3(175.0, 326.0, 1.0);
      case 17692638363169997675ul: return new Vector3(100.0, 267.0, 1.0);
      case 17766667003563810614ul: return new Vector3(77.0, 352.0, 1.0);
      case 17842208744799237262ul: return new Vector3(17.0, 244.0, 1.0);
      case 17896270260621226615ul: return new Vector3(118.0, 325.0, 1.0);
      case 17984508878242556630ul: return new Vector3(92.0, 217.0, 1.0);
      case 1801749408558964735ul: return new Vector3(125.0, 226.0, 1.0);
      case 18058135908409487032ul: return new Vector3(155.0, 265.0, 1.0);
      case 18066233092412870259ul: return new Vector3(77.0, 269.0, 1.0);
      case 18067930207988032970ul: return new Vector3(115.0, 280.0, 1.0);
      case 18082267164345532292ul: return new Vector3(203.0, 365.0, 1.0);
      case 18114800025642505750ul: return new Vector3(235.0, 329.0, 1.0);
      case 18164638479803494195ul: return new Vector3(53.0, 223.0, 1.0);
      case 18228353004232030399ul: return new Vector3(27.0, 350.0, 1.0);
      case 18239669433502308272ul: return new Vector3(-5.0, 271.0, 1.0);
      case 18305771141827829560ul: return new Vector3(-101.0, 329.0, 1.0);
      case 1834503147716808618ul: return new Vector3(100.0, 349.0, 1.0);
      case 18345615142312851038ul: return new Vector3(20.0, 336.0, 1.0);
      case 18404436615954677239ul: return new Vector3(49.0, 263.0, 1.0);
      case 1861121838251858772ul: return new Vector3(276.0, 346.0, 1.0);
      case 1866934203526360198ul: return new Vector3(275.0, 354.0, 1.0);
      case 1871559638535608356ul: return new Vector3(126.0, 263.0, 1.0);
      case 1913789466236406243ul: return new Vector3(191.0, 354.0, 1.0);
      case 1917512591980778035ul: return new Vector3(103.0, 265.0, 1.0);
      case 1929897649969744271ul: return new Vector3(271.0, 313.0, 1.0);
      case 2172887631179584420ul: return new Vector3(51.0, 430.0, 1.0);
      case 2192003652387642536ul: return new Vector3(121.0, 311.0, 1.0);
      case 2215156495545112214ul: return new Vector3(20.0, 260.0, 1.0);
      case 2217128535171104540ul: return new Vector3(77.0, 269.0, 1.0);
      case 2259801796663563965ul: return new Vector3(141.0, 320.0, 1.0);
      case 2371927288520662517ul: return new Vector3(80.0, 162.0, 1.0);
      case 257029107535006365ul: return new Vector3(88.0, 291.0, 1.0);
      case 2589755578787170312ul: return new Vector3(130.0, 332.0, 1.0);
      case 260544448495084849ul: return new Vector3(64.0, 356.0, 1.0);
      case 2615154060844934694ul: return new Vector3(115.0, 308.0, 1.0);
      case 2670557529972220312ul: return new Vector3(49.0, 258.0, 1.0);
      case 2898741702592823525ul: return new Vector3(209.0, 341.0, 1.0);
      case 3010921067785522321ul: return new Vector3(120.0, 239.0, 1.0);
      case 3061563735226969121ul: return new Vector3(59.0, 445.0, 1.0);
      case 3079989787360094361ul: return new Vector3(213.0, 326.0, 1.0);
      case 3103021856815105971ul: return new Vector3(62.0, 220.0, 1.0);
      case 3112101997787762307ul: return new Vector3(114.0, 305.0, 1.0);
      case 3189132507219488167ul: return new Vector3(125.0, 261.0, 1.0);
      case 3237786074684601811ul: return new Vector3(62.0, 266.0, 1.0);
      case 3251596940690502315ul: return new Vector3(115.0, 313.0, 1.0);
      case 3252022722555051565ul: return new Vector3(92.0, 292.0, 1.0);
      case 3334955825042187252ul: return new Vector3(-239.0, 267.0, 1.0);
      case 3361259592446611317ul: return new Vector3(37.0, 309.0, 1.0);
      case 3380890310423193109ul: return new Vector3(109.0, 285.0, 1.0);
      case 3391007211031469161ul: return new Vector3(15.0, 247.0, 1.0);
      case 3403928310389662980ul: return new Vector3(-480.0, 665.0, 1.0);
      case 3411059569990868574ul: return new Vector3(45.0, 247.0, 1.0);
      case 3419231025981354156ul: return new Vector3(69.0, 288.0, 1.0);
      case 3498803091069411298ul: return new Vector3(120.0, 245.0, 1.0);
      case 3581321078522074376ul: return new Vector3(45.0, 299.0, 1.0);
      case 3679329168547247174ul: return new Vector3(166.0, 270.0, 1.0);
      case 3772510137851634260ul: return new Vector3(148.0, 232.0, 1.0);
      case 3837295558244667440ul: return new Vector3(32.0, 388.0, 1.0);
      case 3887268349018786636ul: return new Vector3(121.0, 300.0, 1.0);
      case 4032421617429814370ul: return new Vector3(154.0, 240.0, 1.0);
      case 4044635588743773178ul: return new Vector3(122.0, 273.0, 1.0);
      case 419764079615037177ul: return new Vector3(223.0, 381.0, 1.0);
      case 428695987534478246ul: return new Vector3(32.0, 245.0, 1.0);
      case 4312854419989697044ul: return new Vector3(113.0, 347.0, 1.0);
      case 4313800134232920406ul: return new Vector3(49.0, 270.0, 1.0);
      case 4347376636436357573ul: return new Vector3(37.0, 277.0, 1.0);
      case 4348979066261730223ul: return new Vector3(96.0, 215.0, 1.0);
      case 4422575804292541032ul: return new Vector3(76.0, 283.0, 1.0);
      case 4470339013968538851ul: return new Vector3(48.0, 327.0, 1.0);
      case 4520213571299871645ul: return new Vector3(70.0, 269.0, 1.0);
      case 4630021510797747768ul: return new Vector3(94.0, 210.0, 1.0);
      case 4638690903959760985ul: return new Vector3(127.0, 285.0, 1.0);
      case 4664133971544469747ul: return new Vector3(75.0, 290.0, 1.0);
      case 4720714473645197386ul: return new Vector3(179.0, 280.0, 1.0);
      case 4732036261480970332ul: return new Vector3(42.0, 253.0, 1.0);
      case 4770837773503300895ul: return new Vector3(19.0, 265.0, 1.0);
      case 48090008446457187ul: return new Vector3(50.0, 244.0, 1.0);
      case 4828715812497715737ul: return new Vector3(225.0, 292.0, 1.0);
      case 4845748204137818955ul: return new Vector3(33.0, 280.0, 1.0);
      case 4852913177983517906ul: return new Vector3(20.0, 276.0, 1.0);
      case 4864362746198552084ul: return new Vector3(29.0, 366.0, 1.0);
      case 4907409586620548499ul: return new Vector3(38.0, 258.0, 1.0);
      case 4913634403855507198ul: return new Vector3(72.0, 314.0, 1.0);
      case 495970875181998203ul: return new Vector3(34.0, 227.0, 1.0);
      case 4972699633481467942ul: return new Vector3(50.0, 278.0, 1.0);
      case 5028224595206216078ul: return new Vector3(228.0, 382.0, 1.0);
      case 5033992893208160335ul: return new Vector3(141.0, 266.0, 1.0);
      case 5110947140881924717ul: return new Vector3(127.0, 285.0, 1.0);
      case 5128187587920827101ul: return new Vector3(78.0, 306.0, 1.0);
      case 5158175316371906010ul: return new Vector3(100.0, 261.0, 1.0);
      case 516192664801688034ul: return new Vector3(39.0, 235.0, 1.0);
      case 5174776159623334612ul: return new Vector3(88.0, 279.0, 1.0);
      case 5230047053205332451ul: return new Vector3(105.0, 351.0, 1.0);
      case 5233150506051915857ul: return new Vector3(45.0, 246.0, 1.0);
      case 5358478056587568158ul: return new Vector3(159.0, 316.0, 1.0);
      case 5379638303815953670ul: return new Vector3(166.0, 304.0, 1.0);
      case 5691161113910565315ul: return new Vector3(165.0, 249.0, 1.0);
      case 5691817225480665180ul: return new Vector3(56.0, 324.0, 1.0);
      case 5771585643731394583ul: return new Vector3(51.0, 430.0, 1.0);
      case 5834876687832130257ul: return new Vector3(202.0, 349.0, 1.0);
      case 5837379804640800061ul: return new Vector3(63.0, 329.0, 1.0);
      case 5845530328104285017ul: return new Vector3(189.0, 307.0, 1.0);
      case 5924474986346542375ul: return new Vector3(88.0, 210.0, 1.0);
      case 6013459689531972703ul: return new Vector3(114.0, 227.0, 1.0);
      case 6063774179730210784ul: return new Vector3(114.0, 227.0, 1.0);
      case 6342785193301315435ul: return new Vector3(123.0, 233.0, 1.0);
      case 63683642816265795ul: return new Vector3(64.0, 227.0, 1.0);
      case 6458005252363157101ul: return new Vector3(117.0, 243.0, 1.0);
      case 6464587416585154320ul: return new Vector3(384.0, 344.0, 1.0);
      case 6482696057126237606ul: return new Vector3(-6.0, 217.0, 1.0);
      case 6508420609323522953ul: return new Vector3(38.0, 264.0, 1.0);
      case 6567225584640834784ul: return new Vector3(-12.0, 363.0, 1.0);
      case 659139333360311395ul: return new Vector3(-104.0, 363.0, 1.0);
      case 6620696232695484100ul: return new Vector3(-6.0, 217.0, 1.0);
      case 6655194079400768652ul: return new Vector3(106.0, 292.0, 1.0);
      case 6677125016556141054ul: return new Vector3(146.0, 269.0, 1.0);
      case 6711738899934486999ul: return new Vector3(270.0, 305.0, 1.0);
      case 6770533689653135327ul: return new Vector3(344.0, 271.0, 1.0);
      case 6846488743170364195ul: return new Vector3(42.0, 317.0, 1.0);
      case 6869780248176102619ul: return new Vector3(157.0, 265.0, 1.0);
      case 6871279365901434384ul: return new Vector3(33.0, 265.0, 1.0);
      case 6948756115040258746ul: return new Vector3(22.0, 266.0, 1.0);
      case 6990849894949182147ul: return new Vector3(152.0, 274.0, 1.0);
      case 7019620115468136760ul: return new Vector3(131.0, 289.0, 1.0);
      case 7270052656623179741ul: return new Vector3(10.0, 290.0, 1.0);
      case 7311592602472658994ul: return new Vector3(-14.0, 336.0, 1.0);
      case 7340357935470779722ul: return new Vector3(104.0, 328.0, 1.0);
      case 7407993883847656214ul: return new Vector3(52.0, 236.0, 1.0);
      case 743199980176059174ul: return new Vector3(54.0, 260.0, 1.0);
      case 7450300536906659547ul: return new Vector3(154.0, 239.0, 1.0);
      case 7506199395957738422ul: return new Vector3(-90.0, 236.0, 1.0);
      case 7616755317003548916ul: return new Vector3(-50.0, 266.0, 1.0);
      case 7694264021412718583ul: return new Vector3(75.0, 229.0, 1.0);
      case 7697796097740445176ul: return new Vector3(112.0, 329.0, 1.0);
      case 769841883050966887ul: return new Vector3(74.0, 270.0, 1.0);
      case 7779947895185204878ul: return new Vector3(-16.0, 236.0, 1.0);
      case 7849673054719976888ul: return new Vector3(136.0, 281.0, 1.0);
      case 785149369539731743ul: return new Vector3(108.0, 265.0, 1.0);
      case 7967189742644233580ul: return new Vector3(59.0, 230.0, 1.0);
      case 810191278902973080ul: return new Vector3(64.0, 265.0, 1.0);
      case 8157123310286487468ul: return new Vector3(91.0, 322.0, 1.0);
      case 830764875674742789ul: return new Vector3(46.0, 323.0, 1.0);
      case 8315207682171841159ul: return new Vector3(112.0, 354.0, 1.0);
      case 8382168075855088654ul: return new Vector3(120.0, 245.0, 1.0);
      case 8407615309216376249ul: return new Vector3(152.0, 297.0, 1.0);
      case 847590106302121909ul: return new Vector3(108.0, 313.0, 1.0);
      case 8528956332997187318ul: return new Vector3(23.0, 281.0, 1.0);
      case 8678758274408536024ul: return new Vector3(10.0, 284.0, 1.0);
      case 8705887557293660489ul: return new Vector3(-2.0, 237.0, 1.0);
      case 8773666147480812911ul: return new Vector3(228.0, 382.0, 1.0);
      case 8787722331041329196ul: return new Vector3(100.0, 313.0, 1.0);
      case 8798250288246360463ul: return new Vector3(128.0, 280.0, 1.0);
      case 883329195820602691ul: return new Vector3(38.0, 258.0, 1.0);
      case 8880731614924708013ul: return new Vector3(144.0, 273.0, 1.0);
      case 8905276930683498279ul: return new Vector3(-13.0, 260.0, 1.0);
      case 8920970973294326915ul: return new Vector3(81.0, 244.0, 1.0);
      case 8938548739047043579ul: return new Vector3(110.0, 226.0, 1.0);
      case 8949812383582049416ul: return new Vector3(41.0, 309.0, 1.0);
      case 9054929295693479172ul: return new Vector3(56.0, 447.0, 1.0);
      case 9103646384668534407ul: return new Vector3(77.0, 269.0, 1.0);
      case 9173862377918406824ul: return new Vector3(34.0, 319.0, 1.0);
      case 9219135490664484392ul: return new Vector3(216.0, 344.0, 1.0);
      case 9220075763486846723ul: return new Vector3(67.0, 329.0, 1.0);
      case 9221046239147102307ul: return new Vector3(82.0, 169.0, 1.0);
      case 9232853705367994586ul: return new Vector3(89.0, 194.0, 1.0);
      case 9334197704488964943ul: return new Vector3(75.0, 231.0, 1.0);
      case 9398587140253136095ul: return new Vector3(86.0, 210.0, 1.0);
      case 9739862558432180091ul: return new Vector3(59.0, 445.0, 1.0);
      case 9762772934315073260ul: return new Vector3(67.0, 220.0, 1.0);
      case 9838745536526400319ul: return new Vector3(273.0, 353.0, 1.0);
      case 9954928141506159062ul: return new Vector3(128.0, 280.0, 1.0);
      default: return new Vector3(0.0, 0.0, 0.0);
    }
  }

  private static func NegativeEdge(hash: Uint64) -> Vector3 {
    switch hash {
      case 10001812449229124020ul: return new Vector3(209.0, 378.0, -1.0);
      case 10034106765669083409ul: return new Vector3(208.0, 274.0, -1.0);
      case 10055254356778459319ul: return new Vector3(181.0, 348.0, -1.0);
      case 10147584751942324502ul: return new Vector3(287.0, 322.0, -1.0);
      case 10173651381563784589ul: return new Vector3(187.0, 343.0, -1.0);
      case 10207674647558203458ul: return new Vector3(229.0, 248.0, -1.0);
      case 10246954564406480819ul: return new Vector3(69.0, 222.0, -1.0);
      case 10324186999824952155ul: return new Vector3(272.0, 331.0, -1.0);
      case 10477462907355136928ul: return new Vector3(427.0, 268.0, -1.0);
      case 10608481838458727803ul: return new Vector3(195.0, 256.0, -1.0);
      case 1067089945066969348ul: return new Vector3(214.0, 238.0, -1.0);
      case 10689261562026995092ul: return new Vector3(284.0, 338.0, -1.0);
      case 10768800032301004059ul: return new Vector3(185.0, 235.0, -1.0);
      case 10872552919928731630ul: return new Vector3(194.0, 250.0, -1.0);
      case 10883660606199165145ul: return new Vector3(287.0, 326.0, -1.0);
      case 10897671393322084442ul: return new Vector3(274.0, 228.0, -1.0);
      case 10909057856033296930ul: return new Vector3(97.0, 265.0, -1.0);
      case 10914400187295628492ul: return new Vector3(172.0, 351.0, -1.0);
      case 10914808133686397541ul: return new Vector3(156.0, 312.0, -1.0);
      case 10918014732888020097ul: return new Vector3(149.0, 229.0, -1.0);
      case 11056683448365995586ul: return new Vector3(188.0, 246.0, -1.0);
      case 11077850248553499671ul: return new Vector3(121.0, 235.0, -1.0);
      case 11122674299439333044ul: return new Vector3(312.0, 321.0, -1.0);
      case 11129409162821157327ul: return new Vector3(263.0, 275.0, -1.0);
      case 11168455191309506037ul: return new Vector3(157.0, 340.0, -1.0);
      case 11226398438274303785ul: return new Vector3(151.0, 262.0, -1.0);
      case 11239844166305234181ul: return new Vector3(395.0, 436.0, -1.0);
      case 11359913537786823184ul: return new Vector3(148.0, 328.0, -1.0);
      case 1149913855011219850ul: return new Vector3(212.0, 314.0, -1.0);
      case 11543855069040980738ul: return new Vector3(156.0, 347.0, -1.0);
      case 11615763111883117592ul: return new Vector3(296.0, 271.0, -1.0);
      case 11664229672323559178ul: return new Vector3(345.0, 250.0, -1.0);
      case 11788185744923525087ul: return new Vector3(228.0, 276.0, -1.0);
      case 11794252604438129461ul: return new Vector3(230.0, 390.0, -1.0);
      case 11867068659304610473ul: return new Vector3(377.0, 309.0, -1.0);
      case 11893069473032203186ul: return new Vector3(133.0, 269.0, -1.0);
      case 11945919297355692938ul: return new Vector3(137.0, 276.0, -1.0);
      case 12261012794333970957ul: return new Vector3(105.0, 269.0, -1.0);
      case 12299883261871789871ul: return new Vector3(200.0, 259.0, -1.0);
      case 12422917210575594283ul: return new Vector3(268.0, 348.0, -1.0);
      case 12517096831140864072ul: return new Vector3(243.0, 244.0, -1.0);
      case 12632314121590711144ul: return new Vector3(277.0, 316.0, -1.0);
      case 12643488207373887021ul: return new Vector3(260.0, 278.0, -1.0);
      case 12722351030552677371ul: return new Vector3(102.0, 225.0, -1.0);
      case 12747783347965183895ul: return new Vector3(253.0, 256.0, -1.0);
      case 12769309581332990113ul: return new Vector3(221.0, 269.0, -1.0);
      case 12781543276370135490ul: return new Vector3(279.0, 477.0, -1.0);
      case 12897270561190262444ul: return new Vector3(86.0, 169.0, -1.0);
      case 13024284038383051225ul: return new Vector3(299.0, 279.0, -1.0);
      case 13094073881073738565ul: return new Vector3(206.0, 236.0, -1.0);
      case 13171686771852094620ul: return new Vector3(198.0, 261.0, -1.0);
      case 13200215290060911303ul: return new Vector3(213.0, 290.0, -1.0);
      case 13211355913072287531ul: return new Vector3(296.0, 271.0, -1.0);
      case 13239511389826619434ul: return new Vector3(245.0, 276.0, -1.0);
      case 13250555886798090504ul: return new Vector3(79.0, 231.0, -1.0);
      case 13275836641457225026ul: return new Vector3(202.0, 328.0, -1.0);
      case 13533777146273981525ul: return new Vector3(351.0, 341.0, -1.0);
      case 13586910269525439884ul: return new Vector3(215.0, 303.0, -1.0);
      case 13599610422620898898ul: return new Vector3(223.0, 279.0, -1.0);
      case 13640353892497668066ul: return new Vector3(156.0, 348.0, -1.0);
      case 13726948908123520900ul: return new Vector3(140.0, 286.0, -1.0);
      case 13801078378826760416ul: return new Vector3(152.0, 317.0, -1.0);
      case 13904843055538422481ul: return new Vector3(181.0, 310.0, -1.0);
      case 14000255593048248875ul: return new Vector3(378.0, 353.0, -1.0);
      case 14100076615225201549ul: return new Vector3(180.0, 307.0, -1.0);
      case 14125985182428394571ul: return new Vector3(207.0, 273.0, -1.0);
      case 14359263056416517416ul: return new Vector3(215.0, 285.0, -1.0);
      case 14384064387990515237ul: return new Vector3(232.0, 274.0, -1.0);
      case 14478686983943512374ul: return new Vector3(230.0, 248.0, -1.0);
      case 14513136867498914606ul: return new Vector3(307.0, 229.0, -1.0);
      case 14561804273394535191ul: return new Vector3(75.0, 229.0, -1.0);
      case 14569443186491834098ul: return new Vector3(299.0, 290.0, -1.0);
      case 14625230667734983894ul: return new Vector3(216.0, 372.0, -1.0);
      case 14633738454579776898ul: return new Vector3(182.0, 303.0, -1.0);
      case 1465433850438506788ul: return new Vector3(237.0, 256.0, -1.0);
      case 14673567859158299024ul: return new Vector3(205.0, 275.0, -1.0);
      case 14747454711481219135ul: return new Vector3(254.0, 248.0, -1.0);
      case 14800145232051432844ul: return new Vector3(379.0, 357.0, -1.0);
      case 14826307602551770783ul: return new Vector3(226.0, 225.0, -1.0);
      case 1482667682530542783ul: return new Vector3(505.0, 354.0, -1.0);
      case 14943211673785663091ul: return new Vector3(245.0, 275.0, -1.0);
      case 15003290078992425312ul: return new Vector3(88.0, 215.0, -1.0);
      case 15050667633736830489ul: return new Vector3(157.0, 340.0, -1.0);
      case 15098973805682947945ul: return new Vector3(113.0, 188.0, -1.0);
      case 15113451455531046284ul: return new Vector3(230.0, 390.0, -1.0);
      case 15133996916725298145ul: return new Vector3(277.0, 317.0, -1.0);
      case 15149564785865765053ul: return new Vector3(139.0, 255.0, -1.0);
      case 1516104190096943278ul: return new Vector3(271.0, 258.0, -1.0);
      case 15211600836668278920ul: return new Vector3(380.0, 359.0, -1.0);
      case 15227519118654720544ul: return new Vector3(378.0, 345.0, -1.0);
      case 15270998649619541839ul: return new Vector3(429.0, 278.0, -1.0);
      case 15325785404280016157ul: return new Vector3(262.0, 234.0, -1.0);
      case 15352323441829547824ul: return new Vector3(176.0, 291.0, -1.0);
      case 15358504036395073343ul: return new Vector3(525.0, 350.0, -1.0);
      case 15412539790759741524ul: return new Vector3(554.0, 326.0, -1.0);
      case 15466333116412563916ul: return new Vector3(378.0, 345.0, -1.0);
      case 15549159103288130560ul: return new Vector3(152.0, 344.0, -1.0);
      case 15571917981870951105ul: return new Vector3(314.0, 313.0, -1.0);
      case 15622246782771353823ul: return new Vector3(182.0, 235.0, -1.0);
      case 1570677413744542188ul: return new Vector3(192.0, 244.0, -1.0);
      case 15760022270807262730ul: return new Vector3(142.0, 251.0, -1.0);
      case 1585942629157313548ul: return new Vector3(290.0, 270.0, -1.0);
      case 15878094585497454200ul: return new Vector3(432.0, 338.0, -1.0);
      case 15894034032681743047ul: return new Vector3(219.0, 232.0, -1.0);
      case 1591965685964522892ul: return new Vector3(254.0, 300.0, -1.0);
      case 16079688973094123254ul: return new Vector3(132.0, 262.0, -1.0);
      case 16155456264093240040ul: return new Vector3(224.0, 320.0, -1.0);
      case 16171750969688394176ul: return new Vector3(274.0, 228.0, -1.0);
      case 16174074469785746144ul: return new Vector3(200.0, 238.0, -1.0);
      case 16211498828589946418ul: return new Vector3(79.0, 232.0, -1.0);
      case 16226172186112651957ul: return new Vector3(230.0, 248.0, -1.0);
      case 16399880632741080169ul: return new Vector3(215.0, 387.0, -1.0);
      case 16419457414120704156ul: return new Vector3(235.0, 317.0, -1.0);
      case 16515567617171545612ul: return new Vector3(237.0, 316.0, -1.0);
      case 16592684960632534733ul: return new Vector3(248.0, 185.0, -1.0);
      case 16630633536660100120ul: return new Vector3(235.0, 299.0, -1.0);
      case 16806585699509773339ul: return new Vector3(124.0, 257.0, -1.0);
      case 16906705641906448108ul: return new Vector3(64.0, 227.0, -1.0);
      case 16932518932871515752ul: return new Vector3(75.0, 231.0, -1.0);
      case 16965916659714718735ul: return new Vector3(212.0, 302.0, -1.0);
      case 17206232859684603457ul: return new Vector3(154.0, 311.0, -1.0);
      case 1726086463904481262ul: return new Vector3(142.0, 328.0, -1.0);
      case 17281765119744383664ul: return new Vector3(275.0, 341.0, -1.0);
      case 17313992442303667465ul: return new Vector3(253.0, 256.0, -1.0);
      case 1734816125089341944ul: return new Vector3(134.0, 277.0, -1.0);
      case 17469194470871390700ul: return new Vector3(260.0, 276.0, -1.0);
      case 17476240306456527972ul: return new Vector3(84.0, 170.0, -1.0);
      case 17547884690856604042ul: return new Vector3(163.0, 355.0, -1.0);
      case 17596100382235566166ul: return new Vector3(296.0, 322.0, -1.0);
      case 17613671477808994213ul: return new Vector3(159.0, 326.0, -1.0);
      case 17692638363169997675ul: return new Vector3(194.0, 264.0, -1.0);
      case 17766667003563810614ul: return new Vector3(472.0, 339.0, -1.0);
      case 17842208744799237262ul: return new Vector3(228.0, 244.0, -1.0);
      case 17896270260621226615ul: return new Vector3(273.0, 325.0, -1.0);
      case 17984508878242556630ul: return new Vector3(141.0, 223.0, -1.0);
      case 1801749408558964735ul: return new Vector3(138.0, 235.0, -1.0);
      case 18058135908409487032ul: return new Vector3(131.0, 256.0, -1.0);
      case 18066233092412870259ul: return new Vector3(231.0, 271.0, -1.0);
      case 18067930207988032970ul: return new Vector3(209.0, 291.0, -1.0);
      case 18082267164345532292ul: return new Vector3(152.0, 355.0, -1.0);
      case 18114800025642505750ul: return new Vector3(151.0, 305.0, -1.0);
      case 18164638479803494195ul: return new Vector3(53.0, 223.0, -1.0);
      case 18228353004232030399ul: return new Vector3(378.0, 353.0, -1.0);
      case 18239669433502308272ul: return new Vector3(367.0, 269.0, -1.0);
      case 18305771141827829560ul: return new Vector3(496.0, 349.0, -1.0);
      case 1834503147716808618ul: return new Vector3(552.0, 349.0, -1.0);
      case 18345615142312851038ul: return new Vector3(367.0, 336.0, -1.0);
      case 18404436615954677239ul: return new Vector3(268.0, 259.0, -1.0);
      case 1861121838251858772ul: return new Vector3(189.0, 330.0, -1.0);
      case 1866934203526360198ul: return new Vector3(181.0, 348.0, -1.0);
      case 1871559638535608356ul: return new Vector3(126.0, 263.0, -1.0);
      case 1913789466236406243ul: return new Vector3(156.0, 348.0, -1.0);
      case 1917512591980778035ul: return new Vector3(240.0, 261.0, -1.0);
      case 1929897649969744271ul: return new Vector3(186.0, 319.0, -1.0);
      case 2172887631179584420ul: return new Vector3(394.0, 436.0, -1.0);
      case 2192003652387642536ul: return new Vector3(260.0, 311.0, -1.0);
      case 2215156495545112214ul: return new Vector3(435.0, 255.0, -1.0);
      case 2217128535171104540ul: return new Vector3(231.0, 271.0, -1.0);
      case 2259801796663563965ul: return new Vector3(206.0, 317.0, -1.0);
      case 2371927288520662517ul: return new Vector3(79.0, 162.0, -1.0);
      case 257029107535006365ul: return new Vector3(252.0, 285.0, -1.0);
      case 2589755578787170312ul: return new Vector3(210.0, 326.0, -1.0);
      case 260544448495084849ul: return new Vector3(276.0, 341.0, -1.0);
      case 2615154060844934694ul: return new Vector3(194.0, 303.0, -1.0);
      case 2670557529972220312ul: return new Vector3(269.0, 253.0, -1.0);
      case 2898741702592823525ul: return new Vector3(154.0, 341.0, -1.0);
      case 3010921067785522321ul: return new Vector3(196.0, 236.0, -1.0);
      case 3061563735226969121ul: return new Vector3(395.0, 450.0, -1.0);
      case 3079989787360094361ul: return new Vector3(174.0, 297.0, -1.0);
      case 3103021856815105971ul: return new Vector3(62.0, 221.0, -1.0);
      case 3112101997787762307ul: return new Vector3(188.0, 314.0, -1.0);
      case 3189132507219488167ul: return new Vector3(132.0, 262.0, -1.0);
      case 3237786074684601811ul: return new Vector3(227.0, 265.0, -1.0);
      case 3251596940690502315ul: return new Vector3(199.0, 319.0, -1.0);
      case 3252022722555051565ul: return new Vector3(187.0, 292.0, -1.0);
      case 3334955825042187252ul: return new Vector3(266.0, 251.0, -1.0);
      case 3361259592446611317ul: return new Vector3(437.0, 314.0, -1.0);
      case 3380890310423193109ul: return new Vector3(235.0, 276.0, -1.0);
      case 3391007211031469161ul: return new Vector3(229.0, 248.0, -1.0);
      case 3403928310389662980ul: return new Vector3(557.0, 487.0, -1.0);
      case 3411059569990868574ul: return new Vector3(182.0, 253.0, -1.0);
      case 3419231025981354156ul: return new Vector3(373.0, 292.0, -1.0);
      case 3498803091069411298ul: return new Vector3(125.0, 237.0, -1.0);
      case 3581321078522074376ul: return new Vector3(247.0, 277.0, -1.0);
      case 3679329168547247174ul: return new Vector3(233.0, 257.0, -1.0);
      case 3772510137851634260ul: return new Vector3(148.0, 232.0, -1.0);
      case 3837295558244667440ul: return new Vector3(215.0, 303.0, -1.0);
      case 3887268349018786636ul: return new Vector3(260.0, 300.0, -1.0);
      case 4032421617429814370ul: return new Vector3(145.0, 237.0, -1.0);
      case 4044635588743773178ul: return new Vector3(202.0, 263.0, -1.0);
      case 419764079615037177ul: return new Vector3(223.0, 385.0, -1.0);
      case 428695987534478246ul: return new Vector3(222.0, 272.0, -1.0);
      case 4312854419989697044ul: return new Vector3(352.0, 340.0, -1.0);
      case 4313800134232920406ul: return new Vector3(530.0, 273.0, -1.0);
      case 4347376636436357573ul: return new Vector3(290.0, 277.0, -1.0);
      case 4348979066261730223ul: return new Vector3(96.0, 215.0, -1.0);
      case 4422575804292541032ul: return new Vector3(348.0, 278.0, -1.0);
      case 4470339013968538851ul: return new Vector3(312.0, 321.0, -1.0);
      case 4520213571299871645ul: return new Vector3(318.0, 269.0, -1.0);
      case 4630021510797747768ul: return new Vector3(92.0, 210.0, -1.0);
      case 4638690903959760985ul: return new Vector3(234.0, 305.0, -1.0);
      case 4664133971544469747ul: return new Vector3(383.0, 296.0, -1.0);
      case 4720714473645197386ul: return new Vector3(245.0, 275.0, -1.0);
      case 4732036261480970332ul: return new Vector3(320.0, 260.0, -1.0);
      case 4770837773503300895ul: return new Vector3(259.0, 273.0, -1.0);
      case 48090008446457187ul: return new Vector3(564.0, 238.0, -1.0);
      case 4828715812497715737ul: return new Vector3(127.0, 292.0, -1.0);
      case 4845748204137818955ul: return new Vector3(282.0, 275.0, -1.0);
      case 4852913177983517906ul: return new Vector3(284.0, 273.0, -1.0);
      case 4864362746198552084ul: return new Vector3(380.0, 359.0, -1.0);
      case 4907409586620548499ul: return new Vector3(525.0, 259.0, -1.0);
      case 4913634403855507198ul: return new Vector3(291.0, 316.0, -1.0);
      case 495970875181998203ul: return new Vector3(306.0, 225.0, -1.0);
      case 4972699633481467942ul: return new Vector3(228.0, 276.0, -1.0);
      case 5028224595206216078ul: return new Vector3(225.0, 384.0, -1.0);
      case 5033992893208160335ul: return new Vector3(283.0, 256.0, -1.0);
      case 5110947140881924717ul: return new Vector3(234.0, 305.0, -1.0);
      case 5128187587920827101ul: return new Vector3(292.0, 300.0, -1.0);
      case 5158175316371906010ul: return new Vector3(260.0, 256.0, -1.0);
      case 516192664801688034ul: return new Vector3(301.0, 230.0, -1.0);
      case 5174776159623334612ul: return new Vector3(236.0, 286.0, -1.0);
      case 5230047053205332451ul: return new Vector3(560.0, 354.0, -1.0);
      case 5233150506051915857ul: return new Vector3(182.0, 250.0, -1.0);
      case 5358478056587568158ul: return new Vector3(387.0, 310.0, -1.0);
      case 5379638303815953670ul: return new Vector3(150.0, 298.0, -1.0);
      case 5691161113910565315ul: return new Vector3(135.0, 251.0, -1.0);
      case 5691817225480665180ul: return new Vector3(267.0, 326.0, -1.0);
      case 5771585643731394583ul: return new Vector3(395.0, 436.0, -1.0);
      case 5834876687832130257ul: return new Vector3(158.0, 349.0, -1.0);
      case 5837379804640800061ul: return new Vector3(463.0, 329.0, -1.0);
      case 5845530328104285017ul: return new Vector3(147.0, 307.0, -1.0);
      case 5924474986346542375ul: return new Vector3(96.0, 210.0, -1.0);
      case 6013459689531972703ul: return new Vector3(114.0, 227.0, -1.0);
      case 6063774179730210784ul: return new Vector3(114.0, 227.0, -1.0);
      case 6342785193301315435ul: return new Vector3(203.0, 232.0, -1.0);
      case 63683642816265795ul: return new Vector3(64.0, 227.0, -1.0);
      case 6458005252363157101ul: return new Vector3(225.0, 263.0, -1.0);
      case 6464587416585154320ul: return new Vector3(531.0, 343.0, -1.0);
      case 6482696057126237606ul: return new Vector3(235.0, 217.0, -1.0);
      case 6508420609323522953ul: return new Vector3(315.0, 262.0, -1.0);
      case 6567225584640834784ul: return new Vector3(372.0, 357.0, -1.0);
      case 659139333360311395ul: return new Vector3(570.0, 338.0, -1.0);
      case 6620696232695484100ul: return new Vector3(235.0, 217.0, -1.0);
      case 6655194079400768652ul: return new Vector3(187.0, 291.0, -1.0);
      case 6677125016556141054ul: return new Vector3(195.0, 279.0, -1.0);
      case 6711738899934486999ul: return new Vector3(188.0, 314.0, -1.0);
      case 6770533689653135327ul: return new Vector3(200.0, 273.0, -1.0);
      case 6846488743170364195ul: return new Vector3(286.0, 317.0, -1.0);
      case 6869780248176102619ul: return new Vector3(188.0, 271.0, -1.0);
      case 6871279365901434384ul: return new Vector3(243.0, 256.0, -1.0);
      case 6948756115040258746ul: return new Vector3(259.0, 279.0, -1.0);
      case 6990849894949182147ul: return new Vector3(139.0, 252.0, -1.0);
      case 7019620115468136760ul: return new Vector3(235.0, 317.0, -1.0);
      case 7270052656623179741ul: return new Vector3(299.0, 290.0, -1.0);
      case 7311592602472658994ul: return new Vector3(368.0, 336.0, -1.0);
      case 7340357935470779722ul: return new Vector3(205.0, 302.0, -1.0);
      case 7407993883847656214ul: return new Vector3(179.0, 244.0, -1.0);
      case 743199980176059174ul: return new Vector3(564.0, 255.0, -1.0);
      case 7450300536906659547ul: return new Vector3(148.0, 236.0, -1.0);
      case 7506199395957738422ul: return new Vector3(159.0, 231.0, -1.0);
      case 7616755317003548916ul: return new Vector3(50.0, 266.0, -1.0);
      case 7694264021412718583ul: return new Vector3(75.0, 229.0, -1.0);
      case 7697796097740445176ul: return new Vector3(353.0, 326.0, -1.0);
      case 769841883050966887ul: return new Vector3(345.0, 268.0, -1.0);
      case 7779947895185204878ul: return new Vector3(224.0, 232.0, -1.0);
      case 7849673054719976888ul: return new Vector3(131.0, 293.0, -1.0);
      case 785149369539731743ul: return new Vector3(200.0, 259.0, -1.0);
      case 7967189742644233580ul: return new Vector3(59.0, 230.0, -1.0);
      case 810191278902973080ul: return new Vector3(323.0, 270.0, -1.0);
      case 8157123310286487468ul: return new Vector3(354.0, 323.0, -1.0);
      case 830764875674742789ul: return new Vector3(235.0, 317.0, -1.0);
      case 8315207682171841159ul: return new Vector3(345.0, 342.0, -1.0);
      case 8382168075855088654ul: return new Vector3(125.0, 237.0, -1.0);
      case 8407615309216376249ul: return new Vector3(394.0, 306.0, -1.0);
      case 847590106302121909ul: return new Vector3(211.0, 309.0, -1.0);
      case 8528956332997187318ul: return new Vector3(256.0, 294.0, -1.0);
      case 8678758274408536024ul: return new Vector3(299.0, 279.0, -1.0);
      case 8705887557293660489ul: return new Vector3(225.0, 221.0, -1.0);
      case 8773666147480812911ul: return new Vector3(225.0, 384.0, -1.0);
      case 8787722331041329196ul: return new Vector3(358.0, 315.0, -1.0);
      case 8798250288246360463ul: return new Vector3(208.0, 275.0, -1.0);
      case 883329195820602691ul: return new Vector3(525.0, 259.0, -1.0);
      case 8880731614924708013ul: return new Vector3(189.0, 273.0, -1.0);
      case 8905276930683498279ul: return new Vector3(385.0, 267.0, -1.0);
      case 8920970973294326915ul: return new Vector3(201.0, 235.0, -1.0);
      case 8938548739047043579ul: return new Vector3(121.0, 235.0, -1.0);
      case 8949812383582049416ul: return new Vector3(299.0, 311.0, -1.0);
      case 9054929295693479172ul: return new Vector3(395.0, 451.0, -1.0);
      case 9103646384668534407ul: return new Vector3(231.0, 271.0, -1.0);
      case 9173862377918406824ul: return new Vector3(299.0, 319.0, -1.0);
      case 9219135490664484392ul: return new Vector3(172.0, 348.0, -1.0);
      case 9220075763486846723ul: return new Vector3(459.0, 329.0, -1.0);
      case 9221046239147102307ul: return new Vector3(80.0, 165.0, -1.0);
      case 9232853705367994586ul: return new Vector3(141.0, 219.0, -1.0);
      case 9334197704488964943ul: return new Vector3(79.0, 231.0, -1.0);
      case 9398587140253136095ul: return new Vector3(86.0, 210.0, -1.0);
      case 9739862558432180091ul: return new Vector3(395.0, 450.0, -1.0);
      case 9762772934315073260ul: return new Vector3(69.0, 221.0, -1.0);
      case 9838745536526400319ul: return new Vector3(189.0, 347.0, -1.0);
      case 9954928141506159062ul: return new Vector3(208.0, 275.0, -1.0);
      default: return new Vector3(0.0, 0.0, 0.0);
    }
  }

  public static func Assembly(model: CName, rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let none: NCC_AxleFit;
    switch model {
      case n"v_mahir_mt28_coach": return NCC_WheelEdges.Axle0(rim, tyre, front, left);
      case n"v_sport1_herrera_outlaw": return NCC_WheelEdges.Axle1(rim, tyre, front, left);
      case n"v_sport1_herrera_riptide": return NCC_WheelEdges.Axle2(rim, tyre, front, left);
      case n"v_sport1_quadra_sport": return NCC_WheelEdges.Axle3(rim, tyre, front, left);
      case n"v_sport1_quadra_turbo": return NCC_WheelEdges.Axle4(rim, tyre, front, left);
      case n"v_sport1_rayfield_aerondight": return NCC_WheelEdges.Axle5(rim, tyre, front, left);
      case n"v_sport1_rayfield_caliburn": return NCC_WheelEdges.Axle6(rim, tyre, front, left);
      case n"v_sport1_villefort_alvarado": return NCC_WheelEdges.Axle7(rim, tyre, front, left);
      case n"v_sport2_mizutani_shion": return NCC_WheelEdges.Axle8(rim, tyre, front, left);
      case n"v_sport2_quadra_type66": return NCC_WheelEdges.Axle9(rim, tyre, front, left);
      case n"v_sport2_villefort_alvarado": return NCC_WheelEdges.Axle10(rim, tyre, front, left);
      case n"v_sport2_villefort_deleon": return NCC_WheelEdges.Axle11(rim, tyre, front, left);
      case n"v_standard25_mahir_supron": return NCC_WheelEdges.Axle12(rim, tyre, front, left);
      case n"v_standard25_thorton_colby": return NCC_WheelEdges.Axle13(rim, tyre, front, left);
      case n"v_standard25_thorton_merrimac": return NCC_WheelEdges.Axle14(rim, tyre, front, left);
      case n"v_standard25_villefort_columbus": return NCC_WheelEdges.Axle15(rim, tyre, front, left);
      case n"v_standard2_archer_hella": return NCC_WheelEdges.Axle16(rim, tyre, front, left);
      case n"v_standard2_archer_quartz": return NCC_WheelEdges.Axle17(rim, tyre, front, left);
      case n"v_standard2_chevalier_thrax": return NCC_WheelEdges.Axle18(rim, tyre, front, left);
      case n"v_standard2_makigai_maimai": return NCC_WheelEdges.Axle19(rim, tyre, front, left);
      case n"v_standard2_mizutani_hozuki": return NCC_WheelEdges.Axle20(rim, tyre, front, left);
      case n"v_standard2_thorton_colby": return NCC_WheelEdges.Axle21(rim, tyre, front, left);
      case n"v_standard2_thorton_galena": return NCC_WheelEdges.Axle22(rim, tyre, front, left);
      case n"v_standard2_villefort_cortes": return NCC_WheelEdges.Axle23(rim, tyre, front, left);
      case n"v_standard3_chevalier_emperor": return NCC_WheelEdges.Axle24(rim, tyre, front, left);
      case n"v_standard3_mahir_supron": return NCC_WheelEdges.Axle25(rim, tyre, front, left);
      case n"v_standard3_makigai_tanishi": return NCC_WheelEdges.Axle26(rim, tyre, front, left);
      case n"v_standard3_militech_hellhound": return NCC_WheelEdges.Axle27(rim, tyre, front, left);
      case n"v_standard3_thorton_mackinaw": return NCC_WheelEdges.Axle28(rim, tyre, front, left);
      case n"v_utility4_kaukaz_bratsk": return NCC_WheelEdges.Axle29(rim, tyre, front, left);
      case n"v_utility4_kaukaz_zeya": return NCC_WheelEdges.Axle30(rim, tyre, front, left);
      case n"v_utility4_militech_behemoth": return NCC_WheelEdges.Axle31(rim, tyre, front, left);
      case n"v_utility4_thorton_bmf": return NCC_WheelEdges.Axle32(rim, tyre, front, left);
      case n"v_utilty4_chevalier_centurion": return NCC_WheelEdges.Axle33(rim, tyre, front, left);
      case n"v_utilty4_militech_behemoth": return NCC_WheelEdges.Axle34(rim, tyre, front, left);
    }
    return none;
  }

  private static func Axle0(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 10001812449229124020ul && tyre == 14125985182428394571ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14359263056416517416ul && tyre == 6770533689653135327ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle1(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 4720714473645197386ul && tyre == 5845530328104285017ul && front {
      fit.wheelSize = new Vector3(0.85, 1.2, 1.2);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.0496;
      fit.known = true;
      return fit;
    }
    if rim == 4720714473645197386ul && tyre == 14100076615225201549ul && !front {
      fit.wheelSize = new Vector3(1.15, 1.2, 1.2);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.0853;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle2(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 8880731614924708013ul && tyre == 6869780248176102619ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16630633536660100120ul && tyre == 13200215290060911303ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle3(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 2217128535171104540ul && tyre == 6482696057126237606ul && front {
      fit.wheelSize = new Vector3(0.82, 0.85, 0.85);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0583;
      fit.known = true;
      return fit;
    }
    if rim == 2217128535171104540ul && tyre == 6620696232695484100ul && front {
      fit.wheelSize = new Vector3(0.82, 0.85, 0.85);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0668;
      fit.known = true;
      return fit;
    }
    if rim == 3498803091069411298ul && tyre == 10897671393322084442ul && !front {
      fit.wheelSize = new Vector3(1.5, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0866;
      fit.known = true;
      return fit;
    }
    if rim == 3498803091069411298ul && tyre == 16171750969688394176ul && !front {
      fit.wheelSize = new Vector3(1.5, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0866;
      fit.known = true;
      return fit;
    }
    if rim == 4470339013968538851ul && tyre == 6482696057126237606ul && front {
      fit.wheelSize = new Vector3(0.72, 0.72, 0.72);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.027;
      fit.known = true;
      return fit;
    }
    if rim == 4470339013968538851ul && tyre == 6620696232695484100ul && front {
      fit.wheelSize = new Vector3(0.72, 0.72, 0.72);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.027;
      fit.known = true;
      return fit;
    }
    if rim == 8382168075855088654ul && tyre == 6482696057126237606ul && front {
      fit.wheelSize = new Vector3(1.0, 0.94, 0.94);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.1125;
      fit.known = true;
      return fit;
    }
    if rim == 8382168075855088654ul && tyre == 6620696232695484100ul && front {
      fit.wheelSize = new Vector3(1.0, 0.94, 0.94);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.1125;
      fit.known = true;
      return fit;
    }
    if rim == 8705887557293660489ul && tyre == 6482696057126237606ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 8705887557293660489ul && tyre == 6620696232695484100ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 9838745536526400319ul && tyre == 10897671393322084442ul && !front {
      fit.wheelSize = new Vector3(0.8, 0.72, 0.72);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.1297;
      fit.known = true;
      return fit;
    }
    if rim == 9838745536526400319ul && tyre == 16171750969688394176ul && !front {
      fit.wheelSize = new Vector3(0.8, 0.72, 0.72);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.1342;
      fit.known = true;
      return fit;
    }
    if rim == 9954928141506159062ul && tyre == 6482696057126237606ul && front {
      fit.wheelSize = new Vector3(0.8, 0.81, 0.81);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0709;
      fit.known = true;
      return fit;
    }
    if rim == 9954928141506159062ul && tyre == 6620696232695484100ul && front {
      fit.wheelSize = new Vector3(0.8, 0.81, 0.81);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0709;
      fit.known = true;
      return fit;
    }
    if rim == 10608481838458727803ul && tyre == 6482696057126237606ul && front {
      fit.wheelSize = new Vector3(1.1, 0.86, 0.86);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0185;
      fit.known = true;
      return fit;
    }
    if rim == 10608481838458727803ul && tyre == 6620696232695484100ul && front {
      fit.wheelSize = new Vector3(1.1, 0.86, 0.86);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0185;
      fit.known = true;
      return fit;
    }
    if rim == 11615763111883117592ul && tyre == 10897671393322084442ul && !front {
      fit.wheelSize = new Vector3(0.87, 0.85, 0.85);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0232;
      fit.known = true;
      return fit;
    }
    if rim == 11615763111883117592ul && tyre == 16171750969688394176ul && !front {
      fit.wheelSize = new Vector3(0.87, 0.85, 0.85);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0232;
      fit.known = true;
      return fit;
    }
    if rim == 13239511389826619434ul && tyre == 10897671393322084442ul && !front {
      fit.wheelSize = new Vector3(0.9, 0.85, 0.85);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0604;
      fit.known = true;
      return fit;
    }
    if rim == 13239511389826619434ul && tyre == 16171750969688394176ul && !front {
      fit.wheelSize = new Vector3(0.9, 0.85, 0.85);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0604;
      fit.known = true;
      return fit;
    }
    if rim == 15325785404280016157ul && tyre == 10897671393322084442ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15325785404280016157ul && tyre == 16171750969688394176ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15325785404280016157ul && tyre == 16592684960632534733ul && !front {
      fit.wheelSize = new Vector3(1.2, 0.85, 0.85);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.068;
      fit.known = true;
      return fit;
    }
    if rim == 17313992442303667465ul && tyre == 10897671393322084442ul && !front {
      fit.wheelSize = new Vector3(1.35, 0.9, 0.9);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.0553;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle4(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 1917512591980778035ul && tyre == 1465433850438506788ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4422575804292541032ul && tyre == 769841883050966887ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15270998649619541839ul && tyre == 10477462907355136928ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15270998649619541839ul && tyre == 10477462907355136928ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle5(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 4864362746198552084ul && tyre == 18345615142312851038ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6567225584640834784ul && tyre == 7311592602472658994ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14000255593048248875ul && tyre == 7311592602472658994ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14800145232051432844ul && tyre == 18345615142312851038ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15211600836668278920ul && tyre == 7311592602472658994ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15227519118654720544ul && tyre == 18345615142312851038ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15466333116412563916ul && tyre == 7311592602472658994ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18228353004232030399ul && tyre == 18345615142312851038ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle6(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 260544448495084849ul && tyre == 5691817225480665180ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4312854419989697044ul && tyre == 7697796097740445176ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 8315207682171841159ul && tyre == 7697796097740445176ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11122674299439333044ul && tyre == 5691817225480665180ul && front {
      fit.wheelSize = new Vector3(0.91, 1.05, 1.05);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.0137;
      fit.known = true;
      return fit;
    }
    if rim == 11122674299439333044ul && tyre == 7697796097740445176ul && !front {
      fit.wheelSize = new Vector3(1.26, 1.05, 1.05);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.0498;
      fit.known = true;
      return fit;
    }
    if rim == 12422917210575594283ul && tyre == 5691817225480665180ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 13533777146273981525ul && tyre == 7697796097740445176ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17281765119744383664ul && tyre == 5691817225480665180ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle7(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 1929897649969744271ul && tyre == 15352323441829547824ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 2615154060844934694ul && tyre == 6655194079400768652ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 2615154060844934694ul && tyre == 6655194079400768652ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3079989787360094361ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.15, 1.15);
      fit.tyreSize = new Vector3(1.5, 1.15, 1.15);
      fit.spacing = 0.21;
      fit.known = true;
      return fit;
    }
    if rim == 3112101997787762307ul && tyre == 6655194079400768652ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(0.97, 1.0, 1.0);
      fit.spacing = left ? 0.01 : 1.0;
      fit.known = true;
      return fit;
    }
    if rim == 3251596940690502315ul && tyre == 6655194079400768652ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6711738899934486999ul && tyre == 15352323441829547824ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11129409162821157327ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.15, 1.15);
      fit.tyreSize = new Vector3(1.0, 1.15, 1.15);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 12261012794333970957ul && tyre == 10909057856033296930ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 12261012794333970957ul && tyre == 10909057856033296930ul && front {
      fit.wheelSize = new Vector3(1.122, 1.122, 1.122);
      fit.tyreSize = new Vector3(1.12, 1.12, 1.12);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17469194470871390700ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.15, 1.15);
      fit.tyreSize = new Vector3(1.0, 1.15, 1.15);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle8(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 830764875674742789ul && tyre == 16515567617171545612ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7779947895185204878ul && tyre == 14826307602551770783ul && front {
      fit.wheelSize = new Vector3(1.65, 1.2, 1.2);
      fit.tyreSize = new Vector3(1.7, 1.2, 1.2);
      fit.spacing = 0.0071;
      fit.known = true;
      return fit;
    }
    if rim == 8157123310286487468ul && tyre == 8787722331041329196ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 9103646384668534407ul && tyre == 3237786074684601811ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 9173862377918406824ul && tyre == 8949812383582049416ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 13211355913072287531ul && tyre == 5033992893208160335ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15133996916725298145ul && tyre == 12632314121590711144ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle9(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 2259801796663563965ul && tyre == 1149913855011219850ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 2589755578787170312ul && tyre == 1149913855011219850ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 5128187587920827101ul && tyre == 14826307602551770783ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.83, 1.3, 1.3);
      fit.spacing = 0.1186;
      fit.known = true;
      return fit;
    }
    if rim == 5358478056587568158ul && tyre == 8407615309216376249ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 8798250288246360463ul && tyre == 4044635588743773178ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 10689261562026995092ul && tyre == 10147584751942324502ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 10883660606199165145ul && tyre == 10147584751942324502ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11122674299439333044ul && tyre == 15571917981870951105ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11867068659304610473ul && tyre == 495970875181998203ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.4, 1.3, 1.3);
      fit.spacing = 0.0426;
      fit.known = true;
      return fit;
    }
    if rim == 12769309581332990113ul && tyre == 6458005252363157101ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14943211673785663091ul && tyre == 3679329168547247174ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15878094585497454200ul && tyre == 3361259592446611317ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15878094585497454200ul && tyre == 3361259592446611317ul && front {
      fit.wheelSize = new Vector3(0.75, 1.0, 1.0);
      fit.tyreSize = new Vector3(0.75, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle10(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 1929897649969744271ul && tyre == 15352323441829547824ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 2615154060844934694ul && tyre == 6655194079400768652ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3112101997787762307ul && tyre == 6655194079400768652ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3251596940690502315ul && tyre == 6655194079400768652ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6711738899934486999ul && tyre == 15352323441829547824ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14633738454579776898ul && tyre == 15352323441829547824ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle11(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 1913789466236406243ul && tyre == 11359913537786823184ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3498803091069411298ul && tyre == 11077850248553499671ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4972699633481467942ul && tyre == 428695987534478246ul && !front {
      fit.wheelSize = new Vector3(1.0, 0.9, 0.9);
      fit.tyreSize = new Vector3(1.0, 0.9, 0.9);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4972699633481467942ul && tyre == 428695987534478246ul && front {
      fit.wheelSize = new Vector3(1.0, 0.9, 0.9);
      fit.tyreSize = new Vector3(1.0, 0.9, 0.9);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 8382168075855088654ul && tyre == 8938548739047043579ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 10055254356778459319ul && tyre == 1861121838251858772ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 10608481838458727803ul && tyre == 1801749408558964735ul && front {
      fit.wheelSize = new Vector3(1.4, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = left ? -0.1209 : -0.122;
      fit.known = true;
      return fit;
    }
    if rim == 12643488207373887021ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 12643488207373887021ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 12747783347965183895ul && tyre == 10768800032301004059ul && !front {
      fit.wheelSize = new Vector3(1.45, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = left ? -0.1612 : -0.1669;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle12(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 7407993883847656214ul && tyre == 15622246782771353823ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7407993883847656214ul && tyre == 15622246782771353823ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17984508878242556630ul && tyre == 9232853705367994586ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17984508878242556630ul && tyre == 9232853705367994586ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18404436615954677239ul && tyre == 2670557529972220312ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18404436615954677239ul && tyre == 2670557529972220312ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle13(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 516192664801688034ul && tyre == 14826307602551770783ul && front {
      fit.wheelSize = new Vector3(0.77, 1.22, 1.22);
      fit.tyreSize = new Vector3(1.3, 1.22, 1.22);
      fit.spacing = left ? 0.0546 : 0.0565;
      fit.known = true;
      return fit;
    }
    if rim == 1067089945066969348ul && tyre == 15894034032681743047ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3010921067785522321ul && tyre == 6342785193301315435ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6677125016556141054ul && tyre == 6342785193301315435ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7779947895185204878ul && tyre == 495970875181998203ul && !front {
      fit.wheelSize = new Vector3(1.9, 1.2, 1.2);
      fit.tyreSize = new Vector3(1.2, 1.22, 1.22);
      fit.spacing = left ? -0.0733 : -0.0679;
      fit.known = true;
      return fit;
    }
    if rim == 7779947895185204878ul && tyre == 14826307602551770783ul && front {
      fit.wheelSize = new Vector3(1.35, 1.22, 1.22);
      fit.tyreSize = new Vector3(1.4, 1.22, 1.22);
      fit.spacing = left ? 0.0089 : 0.0078;
      fit.known = true;
      return fit;
    }
    if rim == 13094073881073738565ul && tyre == 15894034032681743047ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 13599610422620898898ul && tyre == 15894034032681743047ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16174074469785746144ul && tyre == 6342785193301315435ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle14(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 810191278902973080ul && tyre == 4732036261480970332ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 810191278902973080ul && tyre == 4732036261480970332ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 1482667682530542783ul && tyre == 4732036261480970332ul && !front {
      fit.wheelSize = new Vector3(0.91, 0.8, 0.8);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.13;
      fit.known = true;
      return fit;
    }
    if rim == 1482667682530542783ul && tyre == 4732036261480970332ul && front {
      fit.wheelSize = new Vector3(0.91, 0.8, 0.8);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.13;
      fit.known = true;
      return fit;
    }
    if rim == 4520213571299871645ul && tyre == 4732036261480970332ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6508420609323522953ul && tyre == 4732036261480970332ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6508420609323522953ul && tyre == 4732036261480970332ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11168455191309506037ul && tyre == 6846488743170364195ul && !front {
      fit.wheelSize = new Vector3(0.95, 0.95, 0.95);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.14;
      fit.known = true;
      return fit;
    }
    if rim == 11168455191309506037ul && tyre == 6846488743170364195ul && front {
      fit.wheelSize = new Vector3(0.95, 0.95, 0.95);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.14;
      fit.known = true;
      return fit;
    }
    if rim == 14569443186491834098ul && tyre == 6846488743170364195ul && !front {
      fit.wheelSize = new Vector3(1.16, 1.14, 1.14);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.04;
      fit.known = true;
      return fit;
    }
    if rim == 14569443186491834098ul && tyre == 6846488743170364195ul && front {
      fit.wheelSize = new Vector3(1.16, 1.14, 1.14);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.04;
      fit.known = true;
      return fit;
    }
    if rim == 17596100382235566166ul && tyre == 6846488743170364195ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17596100382235566166ul && tyre == 6846488743170364195ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18239669433502308272ul && tyre == 8905276930683498279ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.019;
      fit.known = true;
      return fit;
    }
    if rim == 18239669433502308272ul && tyre == 8905276930683498279ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.019;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle15(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 516192664801688034ul && tyre == 495970875181998203ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 1734816125089341944ul && tyre == 11893069473032203186ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 1734816125089341944ul && tyre == 11893069473032203186ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 5379638303815953670ul && tyre == 11893069473032203186ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 5379638303815953670ul && tyre == 11893069473032203186ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11945919297355692938ul && tyre == 11893069473032203186ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11945919297355692938ul && tyre == 11893069473032203186ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 13726948908123520900ul && tyre == 11893069473032203186ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 13726948908123520900ul && tyre == 11893069473032203186ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18067930207988032970ul && tyre == 495970875181998203ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(0.9, 1.2, 1.2);
      fit.spacing = left ? 0.0758 : 0.0757;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle16(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 5174776159623334612ul && tyre == 14384064387990515237ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 10872552919928731630ul && tyre == 8920970973294326915ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 10872552919928731630ul && tyre == 8920970973294326915ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14673567859158299024ul && tyre == 10034106765669083409ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17692638363169997675ul && tyre == 13171686771852094620ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.0001;
      fit.known = true;
      return fit;
    }
    if rim == 17692638363169997675ul && tyre == 13171686771852094620ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.0001;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle17(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 2215156495545112214ul && tyre == 495970875181998203ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.33, 1.1, 1.1);
      fit.spacing = left ? -0.0257 : -0.0275;
      fit.known = true;
      return fit;
    }
    if rim == 3079989787360094361ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.5, 1.0, 1.0);
      fit.spacing = 0.21;
      fit.known = true;
      return fit;
    }
    if rim == 6948756115040258746ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6948756115040258746ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 8528956332997187318ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 8528956332997187318ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11129409162821157327ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11664229672323559178ul && tyre == 495970875181998203ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.1, 1.1);
      fit.spacing = left ? -0.0377 : -0.034;
      fit.known = true;
      return fit;
    }
    if rim == 12643488207373887021ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 12643488207373887021ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17469194470871390700ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17469194470871390700ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18067930207988032970ul && tyre == 495970875181998203ul && front {
      fit.wheelSize = new Vector3(1.07, 0.91, 0.91);
      fit.tyreSize = new Vector3(1.0, 1.1, 1.1);
      fit.spacing = left ? 0.0858 : 0.0854;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle18(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 847590106302121909ul && tyre == 3252022722555051565ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 1726086463904481262ul && tyre == 4828715812497715737ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7340357935470779722ul && tyre == 3252022722555051565ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 13275836641457225026ul && tyre == 3252022722555051565ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17206232859684603457ul && tyre == 4828715812497715737ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18114800025642505750ul && tyre == 4828715812497715737ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle19(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 9221046239147102307ul && tyre == 2371927288520662517ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 9221046239147102307ul && tyre == 2371927288520662517ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17476240306456527972ul && tyre == 2371927288520662517ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17476240306456527972ul && tyre == 2371927288520662517ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle20(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 3189132507219488167ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.06, 1.06, 1.06);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.12;
      fit.known = true;
      return fit;
    }
    if rim == 3189132507219488167ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.06, 1.06, 1.06);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = left ? 0.12 : 0.11;
      fit.known = true;
      return fit;
    }
    if rim == 6948756115040258746ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6948756115040258746ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7407993883847656214ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.2, 1.15, 1.15);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.04;
      fit.known = true;
      return fit;
    }
    if rim == 7407993883847656214ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.2, 1.15, 1.15);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.04;
      fit.known = true;
      return fit;
    }
    if rim == 11122674299439333044ul && tyre == 8678758274408536024ul && !front {
      fit.wheelSize = new Vector3(0.8, 0.9, 0.9);
      fit.tyreSize = new Vector3(0.92, 1.0, 1.0);
      fit.spacing = 0.0234;
      fit.known = true;
      return fit;
    }
    if rim == 11122674299439333044ul && tyre == 8678758274408536024ul && front {
      fit.wheelSize = new Vector3(0.67, 0.9, 0.9);
      fit.tyreSize = new Vector3(0.8, 1.0, 1.0);
      fit.spacing = 0.0241;
      fit.known = true;
      return fit;
    }
    if rim == 11226398438274303785ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.06, 1.06, 1.06);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.12;
      fit.known = true;
      return fit;
    }
    if rim == 11226398438274303785ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.06, 1.06, 1.06);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = left ? 0.12 : 0.11;
      fit.known = true;
      return fit;
    }
    if rim == 12261012794333970957ul && tyre == 10909057856033296930ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 12261012794333970957ul && tyre == 10909057856033296930ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17469194470871390700ul && tyre == 4770837773503300895ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17469194470871390700ul && tyre == 4770837773503300895ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle21(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 6990849894949182147ul && tyre == 5691161113910565315ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 6990849894949182147ul && tyre == 5691161113910565315ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11226398438274303785ul && tyre == 5691161113910565315ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11226398438274303785ul && tyre == 5691161113910565315ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15149564785865765053ul && tyre == 5691161113910565315ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15149564785865765053ul && tyre == 5691161113910565315ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15760022270807262730ul && tyre == 5691161113910565315ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15760022270807262730ul && tyre == 5691161113910565315ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16079688973094123254ul && tyre == 5691161113910565315ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16079688973094123254ul && tyre == 5691161113910565315ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17613671477808994213ul && tyre == 13801078378826760416ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17613671477808994213ul && tyre == 13801078378826760416ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18058135908409487032ul && tyre == 5691161113910565315ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18058135908409487032ul && tyre == 5691161113910565315ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle22(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 516192664801688034ul && tyre == 495970875181998203ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = left ? 1.0 : 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 1516104190096943278ul && tyre == 2670557529972220312ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 1516104190096943278ul && tyre == 2670557529972220312ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 5233150506051915857ul && tyre == 15622246782771353823ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 5233150506051915857ul && tyre == 15622246782771353823ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7407993883847656214ul && tyre == 15622246782771353823ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7407993883847656214ul && tyre == 15622246782771353823ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7779947895185204878ul && tyre == 14826307602551770783ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18067930207988032970ul && tyre == 14826307602551770783ul && front {
      fit.wheelSize = new Vector3(0.75, 0.82, 0.82);
      fit.tyreSize = new Vector3(1.15, 1.0, 1.0);
      fit.spacing = left ? 0.1046 : 0.1055;
      fit.known = true;
      return fit;
    }
    if rim == 18404436615954677239ul && tyre == 2670557529972220312ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18404436615954677239ul && tyre == 2670557529972220312ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle23(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 3391007211031469161ul && tyre == 17842208744799237262ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3391007211031469161ul && tyre == 17842208744799237262ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7019620115468136760ul && tyre == 4638690903959760985ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7019620115468136760ul && tyre == 5110947140881924717ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11788185744923525087ul && tyre == 428695987534478246ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11788185744923525087ul && tyre == 428695987534478246ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14478686983943512374ul && tyre == 17842208744799237262ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 14478686983943512374ul && tyre == 17842208744799237262ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16419457414120704156ul && tyre == 4638690903959760985ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16419457414120704156ul && tyre == 5110947140881924717ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle24(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 9219135490664484392ul && tyre == 2898741702592823525ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 10207674647558203458ul && tyre == 2898741702592823525ul && front {
      fit.wheelSize = new Vector3(1.45, 1.4, 1.4);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.183;
      fit.known = true;
      return fit;
    }
    if rim == 10914400187295628492ul && tyre == 5834876687832130257ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15549159103288130560ul && tyre == 2898741702592823525ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16226172186112651957ul && tyre == 5834876687832130257ul && !front {
      fit.wheelSize = new Vector3(1.5, 1.45, 1.45);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = -0.183;
      fit.known = true;
      return fit;
    }
    if rim == 17547884690856604042ul && tyre == 2898741702592823525ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17547884690856604042ul && tyre == 5834876687832130257ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18082267164345532292ul && tyre == 5834876687832130257ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle25(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 4347376636436357573ul && tyre == 1585942629157313548ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4347376636436357573ul && tyre == 1585942629157313548ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4845748204137818955ul && tyre == 785149369539731743ul && front {
      fit.wheelSize = new Vector3(1.15, 1.35, 1.35);
      fit.tyreSize = new Vector3(1.2, 1.35, 1.35);
      fit.spacing = left ? -0.0904 : -0.0882;
      fit.known = true;
      return fit;
    }
    if rim == 4845748204137818955ul && tyre == 883329195820602691ul && !front {
      fit.wheelSize = new Vector3(1.57, 1.35, 1.35);
      fit.tyreSize = new Vector3(0.9, 1.35, 1.35);
      fit.spacing = left ? 0.0206 : 0.0155;
      fit.known = true;
      return fit;
    }
    if rim == 4852913177983517906ul && tyre == 1585942629157313548ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4852913177983517906ul && tyre == 1585942629157313548ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle26(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 3772510137851634260ul && tyre == 10918014732888020097ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3772510137851634260ul && tyre == 10918014732888020097ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3837295558244667440ul && tyre == 3380890310423193109ul && !front {
      fit.wheelSize = new Vector3(0.87, 0.86, 0.86);
      fit.tyreSize = new Vector3(0.87, 0.86, 0.86);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3837295558244667440ul && tyre == 3380890310423193109ul && front {
      fit.wheelSize = new Vector3(0.87, 0.86, 0.86);
      fit.tyreSize = new Vector3(0.87, 0.86, 0.86);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4032421617429814370ul && tyre == 10918014732888020097ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4032421617429814370ul && tyre == 10918014732888020097ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7450300536906659547ul && tyre == 10918014732888020097ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 7450300536906659547ul && tyre == 10918014732888020097ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle27(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 3391007211031469161ul && tyre == 14625230667734983894ul && !front {
      fit.wheelSize = new Vector3(1.35, 1.22, 1.22);
      fit.tyreSize = new Vector3(0.8, 0.74, 0.74);
      fit.spacing = left ? -0.1437 : -0.1423;
      fit.known = true;
      return fit;
    }
    if rim == 3837295558244667440ul && tyre == 3380890310423193109ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3837295558244667440ul && tyre == 14625230667734983894ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(0.8, 0.74, 0.74);
      fit.spacing = 1.0;
      fit.known = true;
      return fit;
    }
    if rim == 13586910269525439884ul && tyre == 3380890310423193109ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle28(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 743199980176059174ul && tyre == 48090008446457187ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 1591965685964522892ul && tyre == 257029107535006365ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4313800134232920406ul && tyre == 48090008446457187ul && !front {
      fit.wheelSize = new Vector3(0.9, 0.93, 0.93);
      fit.tyreSize = new Vector3(0.8, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 4313800134232920406ul && tyre == 4907409586620548499ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 5158175316371906010ul && tyre == 14747454711481219135ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16155456264093240040ul && tyre == 257029107535006365ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = left ? 0.037 : 0.0337;
      fit.known = true;
      return fit;
    }
    if rim == 18067930207988032970ul && tyre == 12299883261871789871ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 18067930207988032970ul && tyre == 14747454711481219135ul && front {
      fit.wheelSize = new Vector3(1.0, 0.95, 0.95);
      fit.tyreSize = new Vector3(0.85, 1.0, 1.0);
      fit.spacing = 0.03;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle29(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 3061563735226969121ul && tyre == 11239844166305234181ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 3061563735226969121ul && tyre == 11239844166305234181ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 9739862558432180091ul && tyre == 5771585643731394583ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 9739862558432180091ul && tyre == 5771585643731394583ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle30(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 10324186999824952155ul && tyre == 3887268349018786636ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17896270260621226615ul && tyre == 2192003652387642536ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle31(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 419764079615037177ul && tyre == 14625230667734983894ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 419764079615037177ul && tyre == 14625230667734983894ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 8773666147480812911ul && tyre == 14625230667734983894ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15113451455531046284ul && tyre == 14625230667734983894ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 15113451455531046284ul && tyre == 14625230667734983894ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle32(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 17766667003563810614ul && tyre == 5837379804640800061ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17766667003563810614ul && tyre == 5837379804640800061ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17766667003563810614ul && tyre == 9220075763486846723ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 17766667003563810614ul && tyre == 9220075763486846723ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle33(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 1482667682530542783ul && tyre == 18305771141827829560ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 5230047053205332451ul && tyre == 1834503147716808618ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }

  private static func Axle34(rim: Uint64, tyre: Uint64, front: Bool, left: Bool) -> NCC_AxleFit {
    let fit: NCC_AxleFit;
    if rim == 5028224595206216078ul && tyre == 14625230667734983894ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 11794252604438129461ul && tyre == 14625230667734983894ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16399880632741080169ul && tyre == 14625230667734983894ul && !front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    if rim == 16399880632741080169ul && tyre == 14625230667734983894ul && front {
      fit.wheelSize = new Vector3(1.0, 1.0, 1.0);
      fit.tyreSize = new Vector3(1.0, 1.0, 1.0);
      fit.spacing = 0.0;
      fit.known = true;
      return fit;
    }
    return fit;
  }
}
