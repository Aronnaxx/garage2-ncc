module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_FitData {

  public static func Cars() -> array<String> {
    return ["quadra_type66__basic", "quadra_turbo_basic", "porsche_911turbo__basic", "mizutani_shion__basic", "rayfield_caliburn__basic", "herrera_outlaw__basic", "archer_hella__basic", "thorton_galena__basic", "thorton_colby_pickup", "rayfield_aerondight__basic", "quadra_sport_r7_basic", "chevalier_emperor__basic", "villefort_alvarado__basic", "mahir_supron__basic", "quadra_type66_vtech", "quadra_type66_nomad", "archer_quartz__basic", "thorton_mackinaw__basic", "villefort_cortes__basic", "yaiba_kusanagi_basic", "arch_nemesis_basic", "archer_bandit", "archer_quartz_nomad", "brennan_apollo_basic", "chevalier_legatus_basic", "chevalier_thrax__basic", "herrera_outlaw__heist", "herrera_riptide__basic", "mahir_supron_kurtz_basic", "makigai_maimai__basic", "makigai_tanishi_basic", "militech_hellhound__basic", "mizutani_hozuki__basic", "mizutani_shion_nomad", "thorton_colby__basic", "thorton_colby_pickup_kurtz", "thorton_colby_pickup_nomad", "thorton_galena_nomad", "thorton_mackinaw_bmf", "thorton_mackinaw_nomad", "thorton_merrimac_basic", "villefort_alvarado_hearse_01_basic", "villefort_columbus__basic", "villefort_deleon_basic", "yaiba_semimaru_basic"];
  }

  public static func Looks() -> array<String> {
    return [
      "quadra_type66__basic|urban_01",
      "quadra_turbo_basic|poor_01",
      "porsche_911turbo__basic|johnny",
      "mizutani_shion__basic|suburban_05",
      "rayfield_caliburn__basic|player_01",
      "herrera_outlaw__basic|player_01",
      "archer_hella__basic|combatcab_01",
      "thorton_galena__basic|steves_car",
      "thorton_colby_pickup|jake_estevez_01",
      "rayfield_aerondight__basic|urban_06",
      "quadra_sport_r7_basic|player_01",
      "chevalier_emperor__basic|suburban_1_4",
      "villefort_alvarado__basic|mafia_01",
      "mahir_supron__basic|urban_01",
      "quadra_type66_vtech|avenger_04",
      "quadra_type66_nomad|player_01",
      "archer_quartz__basic|suburban_1",
      "thorton_mackinaw__basic|urban_1_3",
      "villefort_cortes__basic|kangtao_01",
      "yaiba_kusanagi_basic|mox_01",
      "arch_nemesis_basic|sport_blue_01",
      "archer_bandit|bandit_01",
      "archer_quartz_nomad|wraiths_01",
      "brennan_apollo_basic|aldecados_01",
      "chevalier_legatus_basic|burnt_aquila_01",
      "chevalier_thrax__basic|poor_01",
      "herrera_outlaw__heist|burnt_01",
      "herrera_riptide__basic|urban_01",
      "mahir_supron_kurtz_basic|base_01",
      "makigai_maimai__basic|suburban_01",
      "makigai_tanishi_basic|poor_01",
      "militech_hellhound__basic|police_01",
      "mizutani_hozuki__basic|suburban_01",
      "mizutani_shion_nomad|player_01",
      "thorton_colby__basic|suburban_1_4",
      "thorton_colby_pickup_kurtz|kurtz_01",
      "thorton_colby_pickup_nomad|player_01",
      "thorton_galena_nomad|wraiths_02",
      "thorton_mackinaw_bmf|bmf_01",
      "thorton_mackinaw_nomad|deathrace_01",
      "thorton_merrimac_basic|urban_01",
      "villefort_alvarado_hearse_01_basic|suburban_01",
      "villefort_columbus__basic|jammer_truck",
      "villefort_deleon_basic|suburban_01",
      "yaiba_semimaru_basic|urban_04"
    ];
  }

  public static func Misfits(car: String) -> array<String> {
    let none: array<String>;
    switch car {
      case "arch_nemesis_basic":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "archer_bandit":
        return ["*|bolt|lip", "*|uni|ncc_u_scoop_kurtz", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "archer_hella__basic":
        return ["*|bolt|duck", "*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "archer_quartz__basic":
        return ["*|uni|ncc_u_skirt_jammer", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "archer_quartz_nomad":
        return ["*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_roof_rack", "*|uni|ncc_u_skirt_jammer", "*|uni|ncc_u_wing_deathrace", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "brennan_apollo_basic":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "chevalier_emperor__basic":
        return ["*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_roof_hatch", "*|uni|ncc_u_roof_rack", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_e", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "chevalier_legatus_basic":
        return ["*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_wing_deathrace", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_d", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "chevalier_thrax__basic":
        return ["*|bolt|flares_box", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "herrera_outlaw__basic":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "herrera_outlaw__heist":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "herrera_riptide__basic":
        return ["*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_wing_r7_c", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "mahir_supron__basic":
        return ["*|uni|ncc_u_roof_merrimac", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "mahir_supron_kurtz_basic":
        return ["*|uni|ncc_u_wing_deathrace", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "makigai_tanishi_basic":
        return ["*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_roof_rack", "*|uni|ncc_u_skirt_jammer", "*|uni|ncc_u_wing_deathrace", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_d", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "militech_hellhound__basic":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "mizutani_hozuki__basic":
        return ["*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_wing_deathrace", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "mizutani_shion__basic":
        return ["*|uni|ncc_u_roof_kurtz_dev", "*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_roof_rack", "*|uni|ncc_u_wing_deathrace", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_r7_d", "*|uni|ncc_u_wing_r7_e", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "mizutani_shion_nomad":
        return ["*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_roof_rack", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "porsche_911turbo__basic":
        return ["*|bolt|flares", "*|bolt|flares_box", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_r7_d", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "quadra_sport_r7_basic":
        return ["*|bolt|duck", "*|mirror|16", "*|uni|ncc_u_scoop_kurtz", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "quadra_turbo_basic":
        return ["*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_b", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "quadra_type66__basic":
        return ["*|bolt|lip", "*|uni|ncc_u_scoop_kurtz", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "quadra_type66_nomad":
        return ["*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "quadra_type66_vtech":
        return ["*|bolt|duck", "*|uni|ncc_u_scoop_kurtz", "*|uni|ncc_u_skirt_jammer", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "rayfield_aerondight__basic":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "rayfield_caliburn__basic":
        return ["*|uni|ncc_u_roof_merrimac", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_colby__basic":
        return ["*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_colby_pickup":
        return ["*|uni|ncc_u_scoop_kurtz", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_colby_pickup_kurtz":
        return ["*|uni|ncc_u_roof_hatch", "*|uni|ncc_u_roof_rack", "*|uni|ncc_u_scoop_kurtz", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_r7_d", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_colby_pickup_nomad":
        return ["*|uni|ncc_u_roof_rack", "*|uni|ncc_u_skirt_jammer", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_galena__basic":
        return ["*|uni|ncc_u_roof_rack", "*|uni|ncc_u_scoop_kurtz", "*|uni|ncc_u_wing_deathrace", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_galena_nomad":
        return ["*|uni|ncc_u_roof_hatch", "*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_mackinaw__basic":
        return ["*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_shion", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_mackinaw_bmf":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_mackinaw_nomad":
        return ["*|uni|ncc_u_skirt_jammer", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "thorton_merrimac_basic":
        return ["*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_roof_hatch", "*|uni|ncc_u_roof_rack", "*|uni|ncc_u_skirt_jammer", "*|uni|ncc_u_wing_galena", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_r7_d", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "villefort_alvarado__basic":
        return ["*|uni|ncc_u_roof_hatch", "*|uni|ncc_u_skirt_jammer", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_r7_e", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "villefort_alvarado_hearse_01_basic":
        return ["*|uni|ncc_u_cage_thrax", "*|uni|ncc_u_roof_hatch", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_c", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "villefort_columbus__basic":
        return ["*|bolt|lip", "*|uni|ncc_u_roof_kurtz_dev", "*|uni|ncc_u_roof_merrimac", "*|uni|ncc_u_roof_rack", "*|uni|ncc_u_wing_r7_c", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "villefort_cortes__basic":
        return ["*|uni|ncc_u_roof_rack", "*|uni|ncc_u_wing_nomad", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_e", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "villefort_deleon_basic":
        return ["*|uni|ncc_u_scoop_kurtz", "*|uni|ncc_u_skirt_jammer", "*|uni|ncc_u_wing_gt", "*|uni|ncc_u_wing_r7_a", "*|uni|ncc_u_wing_r7_b", "*|uni|ncc_u_wing_r7_e", "*|uni|ncc_u_wing_shion", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "yaiba_kusanagi_basic":
        return ["*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      case "yaiba_semimaru_basic":
        return ["*|uni|ncc_u_roof_merrimac", "*|weap|guns_a", "*|weap|guns_ab", "*|weap|guns_b", "*|weap|msl_a", "*|weap|msl_ab"];
      default:
        return none;
    }
  }

  private static func Tokens(s: String) -> array<String> {
    let out: array<String>;
    let norm: String = StrReplaceAll(StrReplaceAll(StrLower(s), ".", "_"), "-", "_");
    for t in StrSplit(norm, "_") {
      if NotEquals(t, "") && NotEquals(t, "basic") && !ArrayContains(out, t) { ArrayPush(out, t); }
    }
    return out;
  }

  public static func CarOf(recordId: String, appName: String) -> String {
    let hay: array<String> = NCC_FitData.Tokens(recordId + "_" + appName);
    let best: String = "";
    let bestN: Int32 = 0;
    for c in NCC_FitData.Cars() {
      let toks: array<String> = NCC_FitData.Tokens(c);
      let ok: Bool = ArraySize(toks) > 0;
      for t in toks {
        if !ArrayContains(hay, t) { ok = false; }
      }
      if ok && ArraySize(toks) > bestN { best = c; bestN = ArraySize(toks); }
    }
    return best;
  }

  public static func LookOf(car: String, appName: String) -> String {
    let app: String = StrLower(appName);
    let best: String = "";
    for row in NCC_FitData.Looks() {
      let f: array<String> = StrSplit(row, "|");
      if ArraySize(f) >= 2 && Equals(f[0], car) {
        for l in StrSplit(f[1], ",") {
          if (Equals(app, l) || StrEndsWith(app, "_" + l)) && StrLen(l) > StrLen(best) { best = l; }
        }
      }
    }
    return best;
  }

  public static func Blocked(recordId: String, appName: String, itemKey: String) -> Bool {
    let car: String = NCC_FitData.CarOf(recordId, appName);
    if Equals(car, "") { return false; }
    let look: String = NCC_FitData.LookOf(car, appName);
    let any: String = "*|" + itemKey;
    let one: String = look + "|" + itemKey;
    for r in NCC_FitData.Misfits(car) {
      if Equals(r, any) { return true; }
      if NotEquals(look, "") && Equals(r, one) { return true; }
    }
    return false;
  }
}
