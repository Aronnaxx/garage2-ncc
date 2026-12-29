module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_Universal {

  public static func Options() -> array<String> {
    return [
      "wing|ncc_u_wing_deathrace|Deathrace Blade|base\\vehicles\\sport\\v_sport2_quadra_type66\\entities\\meshes\\v_sport2_quadra_type66_deathrace__ext01_spoiler_01.mesh|default",
      "wing|ncc_u_wing_gt|Makigai GT Wing|base\\vehicles\\standard\\v_standard2_makigai_maimai\\entities\\meshes\\v_standard2_makigai_maimai__ext01_spoiler_gt_01.mesh|default",
      "wing|ncc_u_wing_nomad|Nomad Ram Wing|base\\vehicles\\standard\\v_standard2_thorton_galena_nomad\\entities\\meshes\\v_standard2_thorton_galena_nomad__ext01_spoiler_01.mesh|scorpion_01",
      "wing|ncc_u_wing_galena|Gecko Lip Wing|base\\vehicles\\standard\\v_standard2_thorton_galena\\entities\\meshes\\v_standard2_thorton_galena__ext01_trunk_spoiler_01.mesh|default",
      "wing|ncc_u_wing_shion|Shion Nomad Wing|base\\vehicles\\sport\\v_sport2_mizutani_shion_nomad\\entities\\meshes\\v_sport2_mizutani_shion_nomad__ext01_spoiler_b_01.mesh|aldecados_01",
      "wing|ncc_u_wing_r7_a|Sport R-7 Club Wing|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_spoiler_01.mesh|default",
      "wing|ncc_u_wing_r7_b|Sport R-7 Twin Plane|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_spoiler_02.mesh|default",
      "wing|ncc_u_wing_r7_c|Sport R-7 Race Wing|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_spoiler_03.mesh|default",
      "wing|ncc_u_wing_r7_d|Sport R-7 Chimera Wing|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_spoiler_04.mesh|default",
      "wing|ncc_u_wing_r7_e|Sport R-7 Time Attack|ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_spoiler_05.mesh|suburban_08",
      "roof|ncc_u_roof_rack|Utility Roof Rack|base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_common_roof_rack_01.mesh|default",
      "roof|ncc_u_roof_merrimac|Merrimac Cargo Rack|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_rack_01.mesh|default",
      "roof|ncc_u_roof_kurtz_dev|Kurtz Comms Array|ep1\\vehicles\\standard\\v_standard2_thorton_colby_kurtz\\entities\\meshes\\v_standard2_thorton_colby_kurtz_roof_devices_01.mesh|default",
      "roof|ncc_u_roof_hatch|Nomad Roof Hatch|base\\vehicles\\standard\\v_standard3_thorton_mackinaw_nomad\\entities\\meshes\\v_standard3_thorton_mackinaw_nomad__ext01_roofhatch_01.mesh|default",
      "scoop|ncc_u_scoop_kurtz|Kurtz Ram Scoop|ep1\\vehicles\\standard\\v_standard2_thorton_colby_kurtz\\entities\\meshes\\v_standard2_thorton_colby_kurtz_hood_scoop_01.mesh|default",
      "skirt|ncc_u_skirt_jammer|Jammer Side Skirts|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_jammer_skirts_01.mesh|default",
      "cage|ncc_u_cage_thrax|Thrax Window Cage|base\\vehicles\\standard\\v_standard2_chevalier_thrax\\entities\\meshes\\v_standard2_chevalier_thrax__ext01_cage_01.mesh|default",
      "roof2|ncc_u_roof2_jam_mount|Jammer Antenna Mount|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_jammer_antenna_mount_01.mesh|default",
      "roof2|ncc_u_roof2_jam_gear|Jammer Top Gear|base\\vehicles\\standard\\v_standard25_villefort_columbus\\entities\\meshes\\v_standard25_villefort_columbus__ext01_jammer_top_gear_01.mesh|default",
      "roof2|ncc_u_roof2_mer_sensor_a|Merrimac Sensor Pod A|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_sensor_medium_01.mesh|default",
      "roof2|ncc_u_roof2_mer_sensor_b|Merrimac Sensor Pod B|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_sensor_medium_02.mesh|default",
      "roof2|ncc_u_roof2_mer_antenna|Merrimac Antenna Mast|base\\vehicles\\standard\\v_standard25_thorton_merrimac\\entities\\meshes\\v_standard25_thorton_merrimac__ext01_antenna_01.mesh|default"
    ];
  }

  public static func Types() -> array<String> {
    return ["wing|Rear Wing|Spoiler|4200", "roof|Roof Racks & Hatches|Roof|3600", "scoop|Hood Scoop|Hood|2400", "skirt|Side Skirts|Side|3000", "cage|Window Cage|Front|2600", "roof2|Roof Sensors & Antennas|Roof|2200"];
  }

  public static func PathOf(idx: Int32) -> String {
    if idx < 0 { return ""; }
    let o: array<String> = NCC_Universal.Options();
    let i: Int32 = idx % 1000;
    if i >= ArraySize(o) { return ""; }
    let f: array<String> = StrSplit(o[i], "|");
    if ArraySize(f) <= 3 { return ""; }
    let model: Int32 = idx / 1000;
    if model > 0 {
      for r in NCC_UniversalFit.Rows() {
        let q: array<String> = StrSplit(r, "|");
        if ArraySize(q) >= 4 && Equals(q[1], f[1]) && StringToInt(q[2]) == model { return q[3]; }
      }
    }
    return f[3];
  }

  private static func Tokens(s: String) -> array<String> {
    let out: array<String>;
    let norm: String = StrReplaceAll(StrReplaceAll(StrLower(s), ".", "_"), "-", "_");
    for t in StrSplit(norm, "_") {
      if NotEquals(t, "") && !ArrayContains(out, t) { ArrayPush(out, t); }
    }
    return out;
  }

  public static func FitModel(recordId: String, appName: String, comp: String) -> Int32 {
    let hay: array<String> = NCC_Universal.Tokens(recordId + "_" + appName);
    let bestCar: String = "";
    let bestN: Int32 = 0;
    for c in NCC_UniversalFit.Cars() {
      let n: Int32 = 0;
      let ok: Bool = true;
      for t in NCC_Universal.Tokens(c) {
        if NotEquals(t, "basic") {
          n += 1;
          if !ArrayContains(hay, t) { ok = false; }
        }
      }
      if ok && n > bestN { bestCar = c; bestN = n; }
    }
    if Equals(bestCar, "") { return 0; }
    for r in NCC_UniversalFit.Rows() {
      let q: array<String> = StrSplit(r, "|");
      if ArraySize(q) >= 4 && Equals(q[0], bestCar) && Equals(q[1], comp) { return StringToInt(q[2]); }
    }
    return 0;
  }

  private static func Cam(name: String) -> NCC_CamPreset {
    switch name {
      case "Spoiler": return NCC_CamPreset.Spoiler;
      case "Roof": return NCC_CamPreset.Roof;
      case "Hood": return NCC_CamPreset.Hood;
      case "Side": return NCC_CamPreset.Side;
      case "Front": return NCC_CamPreset.Front;
      case "Rear": return NCC_CamPreset.Rear;
      default: return NCC_CamPreset.Overview;
    }
  }

  private static func HasComp(veh: wref<VehicleObject>, comp: String) -> Bool {
    return IsDefined(veh) && IsDefined(veh.FindComponentByName(StringToName(comp)) as MeshComponent);
  }
  private static func HasMesh(veh: wref<VehicleObject>, comp: String) -> Bool {
    if !IsDefined(veh) { return false; }
    let mc: ref<MeshComponent> = veh.FindComponentByName(StringToName(comp)) as MeshComponent;
    return IsDefined(mc) && mc.IsEnabled() && ResourceAsyncRef.GetHash(mc.mesh) != 0ul;
  }

  private static func FactorySpoilers(veh: wref<VehicleObject>) -> array<String> {
    let out: array<String>;
    let cands: array<String> = ["spoiler", "spoiler_01", "spoiler_02", "spoiler_03", "spoiler_04", "spoiler_05", "spoiler_b",
                                "trunk_spoiler", "deathrace_spoiler_01", "spoiler_player_01", "body_spoiler_01", "spoiler_gt_01"];
    for c in cands {
      if NCC_Universal.HasMesh(veh, c) { ArrayPush(out, c); }
    }
    return out;
  }

  private static func Hide(comp: String) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = comp;
    p.meshIdx = -1;
    p.meshPath = "";
    p.hideComp = true;
    return p;
  }
  private static func Show(comp: String) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = comp;
    p.meshIdx = -2;
    p.showOnly = true;
    return p;
  }

  public static func BuildType(veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>, opts: array<String>,
                                tf: array<String>, tier: Float) -> ref<NCC_MenuItem> {
    if ArraySize(tf) < 4 { return null; }
    let t: String = tf[0];
    let cam: NCC_CamPreset = NCC_Universal.Cam(tf[2]);
    let base: Float = StringToFloat(tf[3]);
    let idxs: array<Int32>;
    let comps: array<String>;
    let i: Int32 = 0;
    while i < ArraySize(opts) {
      let f: array<String> = StrSplit(opts[i], "|");

      let fitOk: Bool = true;
      if ArraySize(f) >= 5 && Equals(f[0], t) {
        let fComp: String = f[1];
        fitOk = NCC_Universal.HasMesh(veh, fComp)
             || !NCC_FitData.Blocked(recordId, NameToString(veh.GetCurrentAppearanceName()), "uni|" + fComp);
      }
      if ArraySize(f) >= 5 && Equals(f[0], t) && NCC_Universal.HasComp(veh, f[1]) && fitOk {
        ArrayPush(idxs, i);
        ArrayPush(comps, f[1]);
      }
      i += 1;
    }
    if ArraySize(idxs) == 0 { return null; }
    let factory: array<String>;
    if Equals(t, "wing") { factory = NCC_Universal.FactorySpoilers(veh); }
    let sub: ref<NCC_MenuItem> = new NCC_MenuItem();
    sub.id = "uni_" + t;
    sub.label = tf[1];
    sub.kind = NCC_ItemKind.Submenu;
    sub.camPreset = cam;
    let none: ref<NCC_MenuItem> = new NCC_MenuItem();
    none.id = "uni_" + t + "_none";
    none.label = "None";
    none.sub = "As the car came";
    none.kind = NCC_ItemKind.PartSwap;
    none.camPreset = cam;
    none.isStock = true;
    for c0 in comps { ArrayPush(none.patches, NCC_Universal.Hide(c0)); }
    for fs in factory { ArrayPush(none.patches, NCC_Universal.Show(fs)); }
    ArrayPush(sub.children, none);
    let fitted: String = "";
    let j: Int32 = 0;
    while j < ArraySize(idxs) {
      let g: array<String> = StrSplit(opts[idxs[j]], "|");

      let gComp: String = g[1];
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      let idTmp: String = gComp;
      it.id = "uni_" + t + "_" + StrReplace(idTmp, "ncc_u_" + t + "_", "");
      it.label = g[2];
      it.sub = "Donor part, refit to this body";
      it.desc = Equals(t, "wing") && ArraySize(factory) > 0 ? "Replaces the factory spoiler while fitted." : "";
      it.kind = NCC_ItemKind.PartSwap;
      it.camPreset = cam;
      it.price = NCC_Pricing.Round50(base * tier);
      it.ownedKey = "uni|" + gComp;
      let p: NCC_PartPatch;
      p.compName = gComp;
      let model: Int32 = NCC_Universal.FitModel(recordId, NameToString(veh.GetCurrentAppearanceName()), gComp);
      p.meshIdx = 600000 + model * 1000 + idxs[j];
      p.meshPath = NCC_Universal.PathOf(idxs[j] + model * 1000);
      p.meshApp = g[4];
      ArrayPush(it.patches, p);
      for c1 in comps { if NotEquals(c1, gComp) { ArrayPush(it.patches, NCC_Universal.Hide(c1)); } }
      for fs2 in factory { ArrayPush(it.patches, NCC_Universal.Hide(fs2)); }
      let hid: Bool = false;
      it.installed = Equals(NCC_PartsEngine.GetSavedPartPath(saved, gComp, hid), p.meshPath) && !hid;
      if it.installed { fitted = g[2]; }
      ArrayPush(sub.children, it);
      j += 1;
    }
    none.installed = Equals(fitted, "");
    sub.sub = Equals(fitted, "") ? IntToString(ArraySize(idxs)) + " options" : "Fitted: " + fitted;
    return sub;
  }

  public static func BuildMenu(veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if !IsDefined(veh) { return null; }
    let opts: array<String> = NCC_Universal.Options();
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "universal";
    root.label = "Aero & Utility";
    root.desc = "Wings, roof racks, scoops, skirts and cages pulled from other Night City rides and fitted to this body.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);
    let types: array<String> = NCC_Universal.Types();
    let ti: Int32 = 0;
    while ti < ArraySize(types) {
      let sub: ref<NCC_MenuItem> = NCC_Universal.BuildType(veh, recordId, saved, opts, StrSplit(types[ti], "|"), tier);
      if IsDefined(sub) { ArrayPush(root.children, sub); }
      ti += 1;
    }
    if ArraySize(root.children) == 0 { return null; }
    root.sub = IntToString(ArraySize(root.children)) + " part types";
    return root;
  }
}
