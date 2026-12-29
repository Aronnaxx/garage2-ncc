module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Type66Data {
  public static func Parts(slot: CName, nomad: Bool, crossing: Bool) -> array<ref<NCC_Type66Part>> {
    let parts: array<ref<NCC_Type66Part>>;
    switch slot {
      case n"t66_cabin":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("interior_01", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__int01_interior_01.mesh", "player_01", StringToUint64("72031204953538559"), new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("pedals_01", "base\\vehicles\\common\\parts\\v_common__int01_pedals\\entities\\meshes\\v_common__int01_pedal_sport_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(-0.4625092, 0.6051407, -0.5049973)));
          ArrayPush(parts, NCC_Type66Part.Fit("steering_wheel", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__int01_stwheel_01.mesh", "wraiths_01", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Hide("stwheel_01_shadow"));
          ArrayPush(parts, NCC_Type66Part.Hide("v_common__int01_pedal_standard_01"));
          ArrayPush(parts, NCC_Type66Part.Fit("fuse_box_large_a", "base\\vehicles\\common\\parts\\placeables\\fuse_box_large_a.mesh", "black", 18446744073709551615ul, new Vector3(0.18, 0.1, 0.18), new Vector3(0.0, -0.7485504, 0.5218048)));
          ArrayPush(parts, NCC_Type66Part.Fit("neo_milit_medical_device_b", "base\\vehicles\\common\\parts\\placeables\\neo_milit_medical_device_b.mesh", "default", 18446744073709551615ul, new Vector3(0.3, 0.4, 0.4), new Vector3(0.6970901, 0.4268036, -0.1059647)));
          ArrayPush(parts, NCC_Type66Part.Fit("neo_milit_medical_device_c", "base\\vehicles\\common\\parts\\placeables\\neo_milit_medical_device_c.mesh", "default", 18446744073709551615ul, new Vector3(0.2, 0.2, 0.2), new Vector3(0.6549911, 0.4272461, 0.1013107)));
          ArrayPush(parts, NCC_Type66Part.Fit("neo_milit_medical_device_e", "base\\vehicles\\common\\parts\\placeables\\neo_milit_medical_device_e.mesh", "default", 18446744073709551615ul, new Vector3(0.1, 0.1, 0.1), new Vector3(0.0270157, 0.2407074, 0.1753235)));
          ArrayPush(parts, NCC_Type66Part.Fit("neo_milit_medical_device_f6688", "base\\vehicles\\common\\parts\\placeables\\neo_milit_medical_device_f.mesh", "default", 18446744073709551615ul, new Vector3(0.3, 0.3, 0.5), new Vector3(0.7757874, -1.0343475, 0.327507)));
          ArrayPush(parts, NCC_Type66Part.Fit("t0_002_mm_armor__adam_smasher_pipe_l", "base\\vehicles\\common\\parts\\placeables\\t0_002_mm_armor__adam_smasher_pipe_l.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(1.0839386, -0.4329529, -1.3425446)));
        } else {
          ArrayPush(parts, NCC_Type66Part.Fit("interior_01", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__int01_interior_01.mesh", "suburban_01", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Hide("pedals_01"));
          ArrayPush(parts, NCC_Type66Part.Fit("steering_wheel", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__int01_stwheel_01.mesh", "suburban_01", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("stwheel_01_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__int01_stwheel_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("v_common__int01_pedal_standard_01", "base\\vehicles\\common\\parts\\v_common__int01_pedals\\entities\\meshes\\v_common__int01_pedal_standard_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(-0.5471268, 0.6294327, -0.5049973)));
          ArrayPush(parts, NCC_Type66Part.Hide("fuse_box_large_a"));
          ArrayPush(parts, NCC_Type66Part.Hide("neo_milit_medical_device_b"));
          ArrayPush(parts, NCC_Type66Part.Hide("neo_milit_medical_device_c"));
          ArrayPush(parts, NCC_Type66Part.Hide("neo_milit_medical_device_e"));
          ArrayPush(parts, NCC_Type66Part.Hide("neo_milit_medical_device_f6688"));
          ArrayPush(parts, NCC_Type66Part.Hide("t0_002_mm_armor__adam_smasher_pipe_l"));
        }
        break;
      case n"t66_deck":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("trunk_a", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_trunk_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(0.0, -1.26258, -0.29674) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("trunk_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_trunk_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Hide("trunk_lights_l_01"));
        } else {
          ArrayPush(parts, NCC_Type66Part.Fit("trunk_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_trunk_01.mesh", "suburban_06", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(0.0, 1.26258, 0.29674) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("trunk_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_trunk_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("trunk_lights_l_01", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_trunk_lights_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
        }
        break;
      case n"t66_engine":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("engine", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_engine_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
        } else {
          ArrayPush(parts, NCC_Type66Part.Fit("engine", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_engine_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
        }
        break;
      case n"t66_front":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_f_01", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_bumper_f_01.mesh", "player_01", StringToUint64("47004922008042491"), new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(0.27751, 0.13784, 0.09685) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Hide("bumper_f_02"));
          ArrayPush(parts, NCC_Type66Part.Hide("bumper_f_02_shadow"));
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_f_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_bumper_f_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
        } else {
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_f_01", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_bumper_f_01.mesh", "suburban_06", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(-0.27751, -0.13784, -0.09685) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_f_02", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_bumper_f_02.mesh", "suburban_06", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(-0.27751, -0.13784, -0.09685) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_f_02_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_bumper_f_02_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_f_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_bumper_f_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
        }
        break;
      case n"t66_guns":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__barrel_01_a", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__barrel_01.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__barrel_01_a_sh", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__barrel_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__barrel_01_b", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__barrel_01.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__barrel_01_b_sh", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__barrel_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__base_01_a", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__base_01.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(-1.0668106, 1.0679169, 0.1180878)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__base_01_a_sh", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__base_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__base_01_b", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__base_01.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(1.0669785, 1.0679169, 0.1180878)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__base_01_b_sh", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__base_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 0.8), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__stand_01_a", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__stand_01.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("w_turret__crystal_dome__stand_01_b", "base\\weapons\\turrets\\crystal_dome\\entities\\meshes\\w_turret__crystal_dome__stand_01.mesh", "default", 18446744073709551615ul, new Vector3(0.8, 0.7, 1.0), new Vector3(0.0, 0.0, 0.0)));
        } else {
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__barrel_01_a"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__barrel_01_a_sh"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__barrel_01_b"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__barrel_01_b_sh"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__base_01_a"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__base_01_a_sh"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__base_01_b"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__base_01_b_sh"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__stand_01_a"));
          ArrayPush(parts, NCC_Type66Part.Hide("w_turret__crystal_dome__stand_01_b"));
        }
        break;
      case n"t66_hood":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("hood_a", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_hood_01.mesh", "player_01", StringToUint64("47004923090427323"), new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(0.76624, 0.29926, -0.1034) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("hood_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_hood_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
        } else {
          ArrayPush(parts, NCC_Type66Part.Fit("hood_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_hood_01.mesh", "suburban_06", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(-0.76624, -0.29926, 0.1034) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("hood_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_hood_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
        }
        break;
      case n"t66_rear":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_b_01", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_bumper_b_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(0.53178, -0.20118, -0.27386) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_b_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_bumper_b_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Hide("license_plate"));
        } else {
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_b_01", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_bumper_b_01.mesh", "suburban_06", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(-0.53178, 0.20118, 0.27386) : new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("bumper_b_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_bumper_b_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("license_plate", "base\\vehicles\\common\\parts\\v_common_licenseplate\\entities\\meshes\\license_plate.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), crossing ? new Vector3(0.2097056, -0.4454112, 0.2143049) : new Vector3(0.7414856, -0.6465912, -0.0595551)));
        }
        break;
      case n"t66_wheels":
        if nomad {
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_bl_a", "base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_tire_bl_a_01.mesh", "default", 18446744073709551615ul, new Vector3(1.4, 1.2999999, 1.2999999), new Vector3(0.0426254, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_bl_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_tire_bl_a_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_br_a", "base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_tire_bl_a_01.mesh", "default", 18446744073709551615ul, new Vector3(1.4, 1.2999999, 1.2999999), new Vector3(0.0426254, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_br_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_tire_bl_a_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fl_a", "base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_tire_fl_a_01.mesh", "default", 18446744073709551615ul, new Vector3(1.83, 1.2999999, 1.2999999), new Vector3(0.1185608, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fl_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_tire_fl_a_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fr_a", "base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_tire_fl_a_01.mesh", "default", 18446744073709551615ul, new Vector3(1.83, 1.2999999, 1.2999999), new Vector3(0.1185608, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fr_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_tire_fl_a_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_bl_a", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_wheel_bl_a_01.mesh", "player_01", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_br_a", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_wheel_bl_a_01.mesh", "player_01", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_fl_a", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_wheel_fl_a_01.mesh", "aldecados_01", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_fl_b", "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_fl_police_02.mesh", "player_01", 18446744073709551615ul, new Vector3(0.5, 1.12, 1.12), new Vector3(-0.160759, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_fr_a", "base\\vehicles\\sport\\v_sport2_quadra_type66_nomad\\entities\\meshes\\v_sport2_quadra_type66_nomad__ext01_wheel_fl_a_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_fr_b", "base\\vehicles\\standard\\v_standard2_villefort_cortes\\entities\\meshes\\v_standard2_villefort_cortes__ext01_wheel_fl_police_02.mesh", "player_01", 18446744073709551615ul, new Vector3(0.5, 1.12, 1.12), new Vector3(-0.1562729, 0.0, 0.0)));
        } else {
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_bl_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_bl_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_bl_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_bl_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_br_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_bl_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_br_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_bl_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fl_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_fl_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fl_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_fl_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fr_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_fl_01.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("tire_01_fr_a_shadow", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_tire_fl_01_shadow.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_bl_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_type66_bl.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_br_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_type66_bl.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_fl_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_type66_fl.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Hide("wheel_01_fl_b"));
          ArrayPush(parts, NCC_Type66Part.Fit("wheel_01_fr_a", "base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66__ext01_wheel_type66_fl.mesh", "default", 18446744073709551615ul, new Vector3(1.0, 1.0, 1.0), new Vector3(0.0, 0.0, 0.0)));
          ArrayPush(parts, NCC_Type66Part.Hide("wheel_01_fr_b"));
        }
        break;
    }
    return parts;
  }

}
