// Generated from the stock TweakDB indexes by tools/roster.py.
module Garage2NCC

// Update only these exact records. YAML changes also propagate to quest variants.
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class GarageVanillaPlayerTemplates extends ScriptableTweak {
  private func UseSlots(record: TweakDBID, path: ResRef) -> Void {
    if !IsDefined(TweakDBInterface.GetVehicleRecord(record)) { return; }
    if TweakDBManager.SetFlat(record + t".entityTemplatePath", ToVariant(path)) {
      TweakDBManager.UpdateRecord(record);
    }
  }
  protected cb func OnApply() -> Void {
    this.UseSlots(t"Vehicle.v_sport1_herrera_outlaw_heist_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sport\\v_sport1_herrera_outlaw_heist_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_herrera_outlaw_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_herrera_outlaw_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_herrera_riptide_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sport\\v_sport1_herrera_riptide_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_quadra_sport_r7_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_quadra_sport_r7_player_02", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_quadra_turbo_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_quadra_turbo__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_quadra_turbo_r_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_quadra_turbo__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_rayfield_aerondight_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_rayfield_aerondight__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_rayfield_caliburn_02_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_rayfield_caliburn__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_rayfield_caliburn_mordred_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_rayfield_caliburn__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_rayfield_caliburn_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_rayfield_caliburn__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport1_yaiba_semimaru_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport1_yaiba_semimaru__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_mizutani_shion_base_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_mizutani_shion__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_mizutani_shion_nomad_02_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_mizutani_shion_nomad_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_mizutani_shion_nomad_player_missiles", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_mizutani_shion_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_mizutani_shion__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_mizutani_shion_targa_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_mizutani_shion__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_porsche_911turbo_cabrio_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_porsche_911turbo__cabrio_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_porsche_911turbo_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_porsche_911turbo__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_02_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_avenger_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_base_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_gt_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_nomad_ncu_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_nomad_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66_nomad__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_nomad_player_03", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66_nomad__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_quadra_type66_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_quadra_type66__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_villefort_alvarado_hearse_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sport\\v_sport2_villefort_alvarado__hearse_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_villefort_alvarado_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_villefort_alvarado__basic_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_villefort_alvarado_valentinos_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sport\\v_sport2_villefort_alvarado__cabrio_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_villefort_deleon_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sport\\v_sport2_villefort_deleon_01.ent");
    this.UseSlots(t"Vehicle.v_sport2_villefort_deleon_sport_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sport\\v_sport2_villefort_deleon_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike1_yaiba_kusanagi_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike1_yaiba_kusanagi_player_02", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike1_yaiba_kusanagi_player_03", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike1_yaiba_kusanagi_tyger_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike1_yaiba_muramasa_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike1_yaiba_kusanagi_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike2_arch_jackie_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike2_arch_jackie_tuned_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike2_arch_linas_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\sportbike\\v_sportbike2_arch_nemesis_lina_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike2_arch_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike2_arch_player_02", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike2_arch_player_03", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike2_arch_tyger_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike2_arch_nemesis_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike3_brennan_apollo_nomad_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike3_brennan_apollo_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo_basic_01.ent");
    this.UseSlots(t"Vehicle.v_sportbike3_brennan_apollo_player_02", r"ethan\\vanillaslots\\player\\base\\vehicles\\sportbike\\v_sportbike3_brennan_apollo_basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_mahir_supron_gt_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard25_mahir_supron_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_mahir_supron_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard25_mahir_supron_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_thorton_colby_nomad_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard25_thorton_colby_pickup_nomad__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_thorton_colby_nomad_player_missiles", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard25_thorton_colby_pickup_nomad__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_thorton_colby_pickup_02_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard25_thorton_colby_pickup__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_thorton_colby_pickup_kurtz_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard25_thorton_colby_pickup__kurtz_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_thorton_colby_pickup_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard25_thorton_colby_pickup__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_thorton_merrimac_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard25_thorton_merrimac_01_player_01.ent");
    this.UseSlots(t"Vehicle.v_standard25_villefort_columbus_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard25_villefort_columbus_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_archer_bandit_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_archer_bandit_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_archer_hella_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_archer_hella__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_archer_quartz_base_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_archer_quartz__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_archer_quartz_nomad_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_archer_quartz_nomad__01.ent");
    this.UseSlots(t"Vehicle.v_standard2_archer_quartz_nomad_player_02", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_archer_quartz_nomad__01.ent");
    this.UseSlots(t"Vehicle.v_standard2_archer_quartz_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_archer_quartz__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_chevalier_thrax_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_chevalier_thrax__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_makigai_maimai_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_makigai_maimai_01_basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_mizutani_hozuki_gt_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_mizutani_hozuki_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard2_mizutani_hozuki__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_thorton_colby_gt_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_thorton_colby__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_thorton_colby_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_thorton_colby__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_thorton_galena_bobas_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_thorton_galena_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_thorton_galena_gt_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_thorton_galena_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_thorton_galena_nomad_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_thorton_galena_nomad__01.ent");
    this.UseSlots(t"Vehicle.v_standard2_thorton_galena_nomad_player_missiles", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_thorton_galena_nomad__01.ent");
    this.UseSlots(t"Vehicle.v_standard2_thorton_galena_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_thorton_galena_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_villefort_cortes_delamain_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_villefort_cortes_02__delamain_01.ent");
    this.UseSlots(t"Vehicle.v_standard2_villefort_cortes_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard2_villefort_cortes_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_chevalier_emperor_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard3_chevalier_emperor_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_mahir_supron_kurtz_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard3_mahir_supron_kurtz_basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_makigai_tanishi_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard3_makigai_tanishi_player_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_makigai_tanishi_player_mr_hands", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard3_makigai_tanishi_basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_militech_hellhound_player", r"ethan\\vanillaslots\\player\\ep1\\vehicles\\standard\\v_standard3_militech_hellhound__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_thorton_mackinaw_02_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_thorton_mackinaw_ncu_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_standard3_thorton_mackinaw_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\standard\\v_standard3_thorton_mackinaw_01__basic_01.ent");
    this.UseSlots(t"Vehicle.v_utility4_chevalier_legatus_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\utility\\v_utility4_chevalier_legatus_basic_01.ent");
    this.UseSlots(t"Vehicle.v_utility4_thorton_mackinaw_bmf_player", r"ethan\\vanillaslots\\player\\base\\vehicles\\utility\\v_utility4_thorton_mackinaw_bmf_01.ent");
  }
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2c422ba009 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2c422ba009", "Outlaw \"Weiler\"", t"Vehicle.v_sport1_herrera_outlaw_heist_player", n"herrera_outlaw__heist_player_01");
    this.Box(1.050, 2.830, 0.675, new Vector3(0.0, 0.0, 0.305));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_26e3322e0d extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_26e3322e0d", "Outlaw", t"Vehicle.v_sport1_herrera_outlaw_player", n"herrera_outlaw__basic_player_01");
    this.Box(1.050, 2.830, 0.675, new Vector3(0.0, 0.0, 0.305));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_27586963ca extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_27586963ca", "Riptide \"Terrier\"", t"Vehicle.v_sport1_herrera_riptide_player", n"herrera_riptide__basic_player_01");
    this.Box(0.980, 2.230, 0.580, new Vector3(0.0, 0.0, 0.240));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_274288a736 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_274288a736", "Sport R-7 \"Chiaroscuro\"", t"Vehicle.v_sport1_quadra_sport_r7_player", n"quadra_sport_r7_basic_player_01");
    this.Box(1.030, 2.850, 0.650, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2aadf36fb0 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2aadf36fb0", "Sport R-7 \"Vigilante\"", t"Vehicle.v_sport1_quadra_sport_r7_player_02", n"quadra_sport_r7_basic_player_02");
    this.Box(1.030, 2.850, 0.650, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_24205100de extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_24205100de", "Turbo-R 740", t"Vehicle.v_sport1_quadra_turbo_player", n"quadra_turbo_basic_player_02");
    this.Box(1.000, 2.340, 0.615, new Vector3(0.0, 0.0, 0.275));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_26c0f05c05 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_26c0f05c05", "Turbo-R V-Tech", t"Vehicle.v_sport1_quadra_turbo_r_player", n"quadra_turbo_basic_player");
    this.Box(1.000, 2.340, 0.615, new Vector3(0.0, 0.0, 0.275));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2b4a5c7876 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2b4a5c7876", "Aerondight \"Guinevere\"", t"Vehicle.v_sport1_rayfield_aerondight_player", n"rayfield_aerondight__basic_player_01");
    this.Box(1.040, 3.120, 0.680, new Vector3(0.0, 0.0, 0.290));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2c70d92e94 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2c70d92e94", "Caliburn \"Murkmobile\"", t"Vehicle.v_sport1_rayfield_caliburn_02_player", n"rayfield_caliburn__basic_ma_bls_ina_se1_40");
    this.Box(1.040, 2.610, 0.630, new Vector3(0.0, 0.0, 0.250));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_31a9df11a2 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_31a9df11a2", "Caliburn \"Mordred\"", t"Vehicle.v_sport1_rayfield_caliburn_mordred_player", n"rayfield_caliburn__basic_mordred");
    this.Box(1.040, 2.610, 0.630, new Vector3(0.0, 0.0, 0.250));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2999296bfa extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2999296bfa", "Caliburn", t"Vehicle.v_sport1_rayfield_caliburn_player", n"rayfield_caliburn__basic_player_01");
    this.Box(1.040, 2.610, 0.630, new Vector3(0.0, 0.0, 0.250));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2688ec1b03 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2688ec1b03", "ARV-Q340 Semimaru", t"Vehicle.v_sport1_yaiba_semimaru_player", n"yaiba_semimaru_basic_urban_01");
    this.Box(1.020, 2.420, 0.665, new Vector3(0.0, 0.0, 0.295));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2b5d287496 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2b5d287496", "Shion MZ1", t"Vehicle.v_sport2_mizutani_shion_base_player", n"mizutani_shion__basic_suburban_07");
    this.Box(1.030, 2.750, 0.695, new Vector3(0.0, 0.0, 0.315));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2fc5d6671e extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2fc5d6671e", "Shion \"Bonewrecker\"", t"Vehicle.v_sport2_mizutani_shion_nomad_02_player", n"mizutani_shion_nomad_player_02");
    this.Box(1.030, 2.750, 0.695, new Vector3(0.0, 0.0, 0.315));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2cae0bc6b5 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2cae0bc6b5", "Shion \"Blackbird\" MK.2", t"Vehicle.v_sport2_mizutani_shion_nomad_player", n"mizutani_shion_nomad_player_01");
    this.Box(1.030, 2.750, 0.695, new Vector3(0.0, 0.0, 0.315));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_3564a8198a extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_3564a8198a", "Shion \"Samum\"", t"Vehicle.v_sport2_mizutani_shion_nomad_player_missiles", n"mizutani_shion_nomad_player_01_missiles");
    this.Box(1.030, 2.750, 0.695, new Vector3(0.0, 0.0, 0.315));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_267a7e8ac7 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_267a7e8ac7", "Shion MZ2", t"Vehicle.v_sport2_mizutani_shion_player", n"mizutani_shion__basic_player_01");
    this.Box(1.030, 2.750, 0.695, new Vector3(0.0, 0.0, 0.315));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2cf70d45a5 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2cf70d45a5", "Shion Targa MZT", t"Vehicle.v_sport2_mizutani_shion_targa_player", n"mizutani_shion__basic_targa_blue");
    this.Box(1.030, 2.750, 0.695, new Vector3(0.0, 0.0, 0.315));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2f3abb4452 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2f3abb4452", "911 Turbo Cabriolet (930)", t"Vehicle.v_sport2_porsche_911turbo_cabrio_player", n"porsche_911turbo__basic_cabrio_01");
    this.Box(0.910, 2.220, 0.660, new Vector3(0.0, 0.0, 0.330));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_283c959823 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_283c959823", "911 Turbo (930)", t"Vehicle.v_sport2_porsche_911turbo_player", n"porsche_911turbo__basic_johnny");
    this.Box(0.910, 2.220, 0.660, new Vector3(0.0, 0.0, 0.330));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_28b64bac35 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_28b64bac35", "Type-66 \"BULITT\"", t"Vehicle.v_sport2_quadra_type66_02_player", n"quadra_type66__basic_bulleat");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2d38e4d68a extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2d38e4d68a", "Type-66 Avenger", t"Vehicle.v_sport2_quadra_type66_avenger_player", n"quadra_type66_vtech_noralee");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2ac2501fd0 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2ac2501fd0", "Type-66 640 TS", t"Vehicle.v_sport2_quadra_type66_base_player", n"quadra_type66__basic_suburban_06");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_284f8a4be0 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_284f8a4be0", "Type-66 680 TS", t"Vehicle.v_sport2_quadra_type66_gt_player", n"quadra_type66__basic_player_urban_03");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2f9b4d15c9 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2f9b4d15c9", "Type-66 \"Cthulhu\"", t"Vehicle.v_sport2_quadra_type66_nomad_ncu_player", n"quadra_type66__basic_sampson");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2b312b5a7b extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2b312b5a7b", "Type-66 \"Javelina\"", t"Vehicle.v_sport2_quadra_type66_nomad_player", n"quadra_type66_nomad_player_01");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2e4c7b2c64 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2e4c7b2c64", "Type-66 \"Wingate\"", t"Vehicle.v_sport2_quadra_type66_nomad_player_03", n"quadra_type66_nomad_player_03");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_25aab6b15c extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_25aab6b15c", "Type-66 \"Jen Rowley\"", t"Vehicle.v_sport2_quadra_type66_player", n"quadra_type66__basic_jen_rowley");
    this.Box(1.020, 2.640, 0.690, new Vector3(0.0, 0.0, 0.300));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_31966295a0 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_31966295a0", "Alvarado V4FH 570 Herman", t"Vehicle.v_sport2_villefort_alvarado_hearse_player", n"villefort_alvarado_hearse_01_basic_web_01");
    this.Box(1.080, 3.220, 0.740, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2a51619b43 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2a51619b43", "Alvarado V4F 570 Delegate", t"Vehicle.v_sport2_villefort_alvarado_player", n"villefort_alvarado__basic_player_01");
    this.Box(1.080, 3.220, 0.740, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_3560c5ed1c extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_3560c5ed1c", "Alvarado V4FC 580 \"Vato\"", t"Vehicle.v_sport2_villefort_alvarado_valentinos_player", n"villefort_alvarado__basic_valentinos_02");
    this.Box(1.080, 3.220, 0.740, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_28d0f3fb59 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_28d0f3fb59", "Deleon \"Vindicator\"", t"Vehicle.v_sport2_villefort_deleon_player", n"villefort_deleon_basic_player_01");
    this.Box(1.030, 2.660, 0.700, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2ec4b38d14 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2ec4b38d14", "Deleon V410-S Coupe", t"Vehicle.v_sport2_villefort_deleon_sport_player", n"villefort_deleon_basic_urban_01");
    this.Box(1.030, 2.660, 0.700, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2a85117646 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2a85117646", "Kusanagi CT-3X", t"Vehicle.v_sportbike1_yaiba_kusanagi_player", n"yaiba_kusanagi_basic_player_01");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2de8f2d899 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2de8f2d899", "Kusanagi \"Peacekeeper\"", t"Vehicle.v_sportbike1_yaiba_kusanagi_player_02", n"yaiba_kusanagi_basic_player_02");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2d9ff5e80f extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2d9ff5e80f", "Kusanagi \"Akashita\"", t"Vehicle.v_sportbike1_yaiba_kusanagi_player_03", n"yaiba_kusanagi_basic_player_03");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_307b889d50 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_307b889d50", "Kusanagi \"Mizuchi\"", t"Vehicle.v_sportbike1_yaiba_kusanagi_tyger_player", n"yaiba_kusanagi_basic_tyger_01");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2ac15615f8 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2ac15615f8", "ASM-R250 Muramasa", t"Vehicle.v_sportbike1_yaiba_muramasa_player", n"yaiba_kusanagi_basic_asm_r250_regular");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_27538223eb extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_27538223eb", "Jackie's ARCH", t"Vehicle.v_sportbike2_arch_jackie_player", n"arch_nemesis_basic_jackie");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2d44d359b2 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2d44d359b2", "Jackie's Tuned ARCH", t"Vehicle.v_sportbike2_arch_jackie_tuned_player", n"arch_nemesis_basic_jackie_tuned_up");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_263c8d063d extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_263c8d063d", "Malina-mobile", t"Vehicle.v_sportbike2_arch_linas_player", n"arch_nemesis_lina_lina_malina_02");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2039140547 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2039140547", "Nazaré", t"Vehicle.v_sportbike2_arch_player", n"arch_nemesis_basic_player_01");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_239d486ca8 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_239d486ca8", "Nazaré \"Racer\"", t"Vehicle.v_sportbike2_arch_player_02", n"arch_nemesis_basic_player_02");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_23ea4f5c3e extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_23ea4f5c3e", "Nazaré \"Kobold\"", t"Vehicle.v_sportbike2_arch_player_03", n"arch_nemesis_basic_player_03");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_26f53c23ac extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_26f53c23ac", "Nazaré \"Itsumade\"", t"Vehicle.v_sportbike2_arch_tyger_player", n"arch_nemesis_basic_tygerclaws_boss_01");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_30a4e6fb9f extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_30a4e6fb9f", "Scorpion's Apollo", t"Vehicle.v_sportbike3_brennan_apollo_nomad_player", n"brennan_apollo_basic_scorpion");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2ac6b05e29 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2ac6b05e29", "Apollo", t"Vehicle.v_sportbike3_brennan_apollo_player", n"brennan_apollo_basic_player_01");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2d57f56913 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2d57f56913", "Apollo 650-S", t"Vehicle.v_sportbike3_brennan_apollo_player_02", n"brennan_apollo_basic_player_02");
    this.Box(0.370, 1.180, 0.620, new Vector3(0.0, 0.0, 0.280));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2b39825f83 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2b39825f83", "Supron FS3-T", t"Vehicle.v_standard25_mahir_supron_gt_player", n"mahir_supron__basic_urban_02");
    this.Box(0.990, 2.290, 0.970, new Vector3(0.0, 0.0, 0.600));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_286775fe5e extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_286775fe5e", "Supron FS3", t"Vehicle.v_standard25_mahir_supron_player", n"mahir_supron__basic_player_01");
    this.Box(0.990, 2.290, 0.970, new Vector3(0.0, 0.0, 0.600));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2fa5ff94f0 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2fa5ff94f0", "Colby \"Little Mule\"", t"Vehicle.v_standard25_thorton_colby_nomad_player", n"thorton_colby_pickup_nomad_player_01");
    this.Box(0.990, 2.570, 0.775, new Vector3(0.0, 0.0, 0.415));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_381d584570 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_381d584570", "Colby \"Vulture\"", t"Vehicle.v_standard25_thorton_colby_nomad_player_missiles", n"thorton_colby_pickup_nomad_player_01_missiles");
    this.Box(0.990, 2.570, 0.775, new Vector3(0.0, 0.0, 0.415));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_3350e6625d extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_3350e6625d", "Colby CX410 \"Gran Butte\"", t"Vehicle.v_standard25_thorton_colby_pickup_02_player", n"thorton_colby_pickup_ma_bls_ina_se1_44");
    this.Box(0.990, 2.570, 0.775, new Vector3(0.0, 0.0, 0.415));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_3607c8f08d extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_3607c8f08d", "Colby BARGHEST", t"Vehicle.v_standard25_thorton_colby_pickup_kurtz_player", n"thorton_colby_pickup_kurtz_player_01");
    this.Box(0.990, 2.570, 0.775, new Vector3(0.0, 0.0, 0.415));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_309e178e4e extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_309e178e4e", "Colby CX410 Butte", t"Vehicle.v_standard25_thorton_colby_pickup_player", n"thorton_colby_pickup_player_01");
    this.Box(0.990, 2.570, 0.775, new Vector3(0.0, 0.0, 0.415));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2c0ddac35c extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2c0ddac35c", "Merrimac \"Warlock\"", t"Vehicle.v_standard25_thorton_merrimac_player", n"thorton_merrimac_basic_player_01");
    this.Box(1.060, 2.850, 0.940, new Vector3(0.0, 0.0, 0.530));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2eed4dec7a extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2eed4dec7a", "Columbus V340-F Freight", t"Vehicle.v_standard25_villefort_columbus_player", n"villefort_columbus__basic_player_01");
    this.Box(1.090, 2.710, 1.030, new Vector3(0.0, 0.0, 0.630));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_28fa5dd86d extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_28fa5dd86d", "Quartz \"Bandit\"", t"Vehicle.v_standard2_archer_bandit_player", n"archer_bandit_bandit_01");
    this.Box(0.870, 2.230, 0.670, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_277002deb0 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_277002deb0", "Hella EC-D i360", t"Vehicle.v_standard2_archer_hella_player", n"archer_hella__basic_player_01");
    this.Box(1.020, 2.880, 0.760, new Vector3(0.0, 0.0, 0.390));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2d649307b2 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2d649307b2", "Quartz EC-L r275", t"Vehicle.v_standard2_archer_quartz_base_player", n"archer_quartz__basic_suburban_1_1");
    this.Box(0.870, 2.230, 0.670, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2e92319917 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2e92319917", "Quartz \"Sidewinder\"", t"Vehicle.v_standard2_archer_quartz_nomad_player", n"archer_quartz_nomad_player_01_missiles");
    this.Box(0.870, 2.230, 0.670, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_31670453e2 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_31670453e2", "Quartz \"Specter\"", t"Vehicle.v_standard2_archer_quartz_nomad_player_02", n"archer_quartz_nomad_player_02");
    this.Box(0.870, 2.230, 0.670, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_280dc37687 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_280dc37687", "Quartz EC-T2 r660", t"Vehicle.v_standard2_archer_quartz_player", n"archer_quartz__basic_player_01");
    this.Box(0.870, 2.230, 0.670, new Vector3(0.0, 0.0, 0.340));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2a335cbfa4 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2a335cbfa4", "Thrax 388 Jefferson", t"Vehicle.v_standard2_chevalier_thrax_player", n"chevalier_thrax__basic_player_01");
    this.Box(1.080, 3.160, 0.765, new Vector3(0.0, 0.0, 0.375));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_299702dc64 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_299702dc64", "MaiMai P126", t"Vehicle.v_standard2_makigai_maimai_player", n"makigai_maimai__basic_player_01");
    this.Box(0.800, 1.430, 0.735, new Vector3(0.0, 0.0, 0.435));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2d51255c52 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2d51255c52", "Hozuki MH2", t"Vehicle.v_standard2_mizutani_hozuki_gt_player", n"mizutani_hozuki__basic_urban_05");
    this.Box(0.980, 2.240, 0.735, new Vector3(0.0, 0.0, 0.405));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2a74b7a535 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2a74b7a535", "Hozuki \"Hoseki\"", t"Vehicle.v_standard2_mizutani_hozuki_player", n"mizutani_hozuki__basic_player_01");
    this.Box(0.980, 2.240, 0.735, new Vector3(0.0, 0.0, 0.405));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2b47876449 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2b47876449", "Colby CST40", t"Vehicle.v_standard2_thorton_colby_gt_player", n"thorton_colby__basic_urban_01_1");
    this.Box(0.990, 2.570, 0.775, new Vector3(0.0, 0.0, 0.415));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_28c75f5c7f extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_28c75f5c7f", "Colby C125", t"Vehicle.v_standard2_thorton_colby_player", n"thorton_colby__basic_player_01");
    this.Box(0.990, 2.570, 0.775, new Vector3(0.0, 0.0, 0.415));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2f824c5027 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2f824c5027", "Galena \"Rattler\"", t"Vehicle.v_standard2_thorton_galena_bobas_player", n"thorton_galena__basic_q000_galena_bobas");
    this.Box(0.880, 1.990, 0.720, new Vector3(0.0, 0.0, 0.390));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2c5ff59ba0 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2c5ff59ba0", "Galena GA32t", t"Vehicle.v_standard2_thorton_galena_gt_player", n"thorton_galena__basic_gt_02");
    this.Box(0.880, 1.990, 0.720, new Vector3(0.0, 0.0, 0.390));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2f00337e19 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2f00337e19", "Galena \"Gecko\"", t"Vehicle.v_standard2_thorton_galena_nomad_player", n"thorton_galena_nomad_player_01");
    this.Box(0.880, 1.990, 0.720, new Vector3(0.0, 0.0, 0.390));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_38dbb13ecb extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_38dbb13ecb", "Galena \"Locust\"", t"Vehicle.v_standard2_thorton_galena_nomad_player_missiles", n"thorton_galena_nomad_player_01_missiles");
    this.Box(0.880, 1.990, 0.720, new Vector3(0.0, 0.0, 0.390));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_290fa5eebc extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_290fa5eebc", "Galena G240", t"Vehicle.v_standard2_thorton_galena_player", n"thorton_galena__basic_player_01");
    this.Box(0.880, 1.990, 0.720, new Vector3(0.0, 0.0, 0.390));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_34f74c2ea3 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_34f74c2ea3", "Delamain no. 21", t"Vehicle.v_standard2_villefort_cortes_delamain_player", n"custom__delamain_combat_mode");
    this.Box(1.050, 2.780, 0.745, new Vector3(0.0, 0.0, 0.375));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2be7acbedf extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2be7acbedf", "Cortes V5000 Valor", t"Vehicle.v_standard2_villefort_cortes_player", n"villefort_cortes__basic_player_01");
    this.Box(1.050, 2.780, 0.745, new Vector3(0.0, 0.0, 0.375));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2c2a8005f1 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2c2a8005f1", "Emperor 620 Ragnar", t"Vehicle.v_standard3_chevalier_emperor_player", n"chevalier_emperor__basic_player_01");
    this.Box(1.130, 2.850, 1.075, new Vector3(0.0, 0.0, 0.605));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2ddc9b4332 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2ddc9b4332", "Supron \"Trailbruiser\"", t"Vehicle.v_standard3_mahir_supron_kurtz_player", n"mahir_supron_kurtz_basic_player_01");
    this.Box(0.990, 2.290, 0.970, new Vector3(0.0, 0.0, 0.600));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2aec2095bc extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2aec2095bc", "Tanishi \"Kuma\"", t"Vehicle.v_standard3_makigai_tanishi_player", n"makigai_tanishi_basic_player_01");
    this.Box(0.950, 2.220, 0.985, new Vector3(0.0, 0.0, 0.615));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_334124fbdf extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_334124fbdf", "Tanishi T400", t"Vehicle.v_standard3_makigai_tanishi_player_mr_hands", n"makigai_tanishi_basic_player_mr_hands");
    this.Box(0.950, 2.220, 0.985, new Vector3(0.0, 0.0, 0.615));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2dd4312bc7 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2dd4312bc7", "Hellhound", t"Vehicle.v_standard3_militech_hellhound_player", n"militech_hellhound__basic_player_01");
    this.Box(1.140, 2.800, 1.025, new Vector3(0.0, 0.0, 0.515));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2e6a915053 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2e6a915053", "Mackinaw \"Saguaro\"", t"Vehicle.v_standard3_thorton_mackinaw_02_player", n"thorton_mackinaw_nomad_saguaro_01");
    this.Box(1.110, 2.870, 1.020, new Vector3(0.0, 0.0, 0.560));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2f04201d05 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2f04201d05", "Mackinaw \"Beast\"", t"Vehicle.v_standard3_thorton_mackinaw_ncu_player", n"thorton_mackinaw_nomad_deathrace_01");
    this.Box(1.110, 2.870, 1.020, new Vector3(0.0, 0.0, 0.560));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2baa6f05b2 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2baa6f05b2", "Mackinaw MTL1", t"Vehicle.v_standard3_thorton_mackinaw_player", n"thorton_mackinaw__basic_player_01");
    this.Box(1.110, 2.870, 1.020, new Vector3(0.0, 0.0, 0.560));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2b1728ca71 extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2b1728ca71", "Legatus 450 Aquila", t"Vehicle.v_utility4_chevalier_legatus_player", n"chevalier_legatus_basic_legatus_aquila_01");
    this.Box(1.350, 3.670, 1.435, new Vector3(0.0, 0.0, 0.785));
  }
}
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class Car_nccg_2e029eea6b extends NccGarageCar {
  public func Build() -> Void {
    this.Car(n"nccg_2e029eea6b", "Mackinaw \"Demiurge\"", t"Vehicle.v_utility4_thorton_mackinaw_bmf_player", n"thorton_mackinaw_bmf_bmf_01");
    this.Box(1.110, 2.870, 1.020, new Vector3(0.0, 0.0, 0.560));
  }
}
