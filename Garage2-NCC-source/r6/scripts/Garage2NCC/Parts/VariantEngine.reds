module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_VarInfo {
  public let id: String;
  public let label: String;
  public let flags: String;
  public let upgrades: String;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_VarPaint {
  public let compName: String;
  public let meshApp: String;
  public let chunkMask: Uint64;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_VarPart {
  public let compName: String;
  public let cat: String;
  public let meshIdx: Int32;
  public let meshApp: String;
  public let chunkMask: Uint64;
  public let scaleX: Float;
  public let scaleY: Float;
  public let scaleZ: Float;
  public let slotKey: String;
  public let childLights: array<String>;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_VariantEngine {

  public static func ChassisKeyOf(recordId: String) -> String {
    return NCC_VariantData.ChassisKey(NCC_PartsEngine.ModelKey(recordId));
  }

  public static func ParseVariants(chassisKey: String) -> array<NCC_VarInfo> {
    let out: array<NCC_VarInfo>;
    let rows: array<String> = NCC_VariantData.VariantList(chassisKey);
    let i: Int32 = 0;
    while i < ArraySize(rows) {
      let f: array<String> = StrSplit(rows[i], "|");
      if ArraySize(f) >= 2 {
        let info: NCC_VarInfo;
        info.id = f[0];
        info.label = f[1];
        info.flags = ArraySize(f) >= 3 ? f[2] : "";
        info.upgrades = ArraySize(f) >= 4 ? f[3] : "";
        ArrayPush(out, info);
      }
      i += 1;
    }
    return out;
  }

  public static func ParseParts(chassisKey: String, varId: String) -> array<NCC_VarPart> {
    let out: array<NCC_VarPart>;
    let rows: array<String> = NCC_VariantData.VariantParts(chassisKey, varId);
    let i: Int32 = 0;
    while i < ArraySize(rows) {
      let f: array<String> = StrSplit(rows[i], "|");
      if ArraySize(f) >= 6 {
        let p: NCC_VarPart;
        p.compName = f[0];
        p.cat = f[1];
        p.meshIdx = StringToInt(f[2], -1);
        p.meshApp = f[3];
        p.chunkMask = StringToUint64(f[4], 0ul);
        let sc: array<String> = StrSplit(f[5], ",");
        p.scaleX = ArraySize(sc) >= 3 ? StringToFloat(sc[0], 1.0) : 1.0;
        p.scaleY = ArraySize(sc) >= 3 ? StringToFloat(sc[1], 1.0) : 1.0;
        p.scaleZ = ArraySize(sc) >= 3 ? StringToFloat(sc[2], 1.0) : 1.0;
        p.slotKey = ArraySize(f) >= 7 ? f[6] : "";
        if ArraySize(f) >= 8 && NotEquals(f[7], "") {
          let cls: array<String> = StrSplit(f[7], ",");
          for cl in cls {
            if NotEquals(cl, "") { ArrayPush(p.childLights, cl); }
          }
        }
        ArrayPush(out, p);
      }
      i += 1;
    }
    return out;
  }

  public static func ParsePaints(chassisKey: String, varId: String) -> array<NCC_VarPaint> {
    let out: array<NCC_VarPaint>;
    let rows: array<String> = NCC_VariantData.VariantPaints(chassisKey, varId);
    let i: Int32 = 0;
    while i < ArraySize(rows) {
      let f: array<String> = StrSplit(rows[i], "|");
      if ArraySize(f) >= 3 {
        let pt: NCC_VarPaint;
        pt.compName = f[0];
        pt.meshApp = f[1];
        pt.chunkMask = StringToUint64(f[2], 0ul);
        ArrayPush(out, pt);
      }
      i += 1;
    }
    return out;
  }

  public static func LiveWheelComp(veh: wref<VehicleObject>, slotKey: String) -> String {
    if !IsDefined(veh) || Equals(slotKey, "") { return ""; }
    let isTire: Bool = StrBeginsWith(slotKey, "t");
    let corner: String = isTire ? StrRight(slotKey, StrLen(slotKey) - 1) : slotKey;
    let cands: array<String>;
    if isTire {
      ArrayPush(cands, "tire_01_" + corner + "_a");
      ArrayPush(cands, "tire_02_" + corner + "_a");
      ArrayPush(cands, "tire_03_" + corner + "_a");
      ArrayPush(cands, "tire_03_" + corner);
      ArrayPush(cands, "tire_01_" + corner);
      ArrayPush(cands, "tire_" + corner + "_01");
    } else {
      ArrayPush(cands, "wheel_01_" + corner + "_a");
      ArrayPush(cands, "wheel_02_" + corner + "_a");
      ArrayPush(cands, "wheel_03_" + corner + "_a");
      ArrayPush(cands, "wheel_03_" + corner);
      ArrayPush(cands, "wheel_01_" + corner);
      ArrayPush(cands, "wheel_" + corner + "_01");
      ArrayPush(cands, "wheel_" + corner + "_03");
    }
    for cand in cands {
      let mc: ref<IComponent> = veh.FindComponentByName(StringToName(cand));
      if NCC_PartsEngine.IsMeshComp(mc) { return cand; }
    }
    return "";
  }

  private static func IsWheelSlot(slotKey: String) -> Bool {
    return Equals(slotKey, "fl") || Equals(slotKey, "fr") || Equals(slotKey, "bl") || Equals(slotKey, "br")
      || Equals(slotKey, "tfl") || Equals(slotKey, "tfr") || Equals(slotKey, "tbl") || Equals(slotKey, "tbr");
  }

  private static func IsWindowSlot(slotKey: String) -> Bool {
    return StrBeginsWith(slotKey, "w_");
  }

  private static func WindowPairName(slotKey: String) -> String {
    switch slotKey {
      case "w_bl": return "window_bl";
      case "w_br": return "window_br";
      case "w_fl": return "window_fl";
      case "w_fr": return "window_fr";
      case "w_f":  return "window_f";
      case "w_b":  return "window_b";
      default:     return "";
    }
  }

  private static func HasLiveComp(veh: wref<VehicleObject>, compName: String) -> Bool {
    if !IsDefined(veh) || Equals(compName, "") { return false; }
    return IsDefined(veh.FindComponentByName(StringToName(compName)));
  }

  private static func HasScaleDiff(vp: NCC_VarPart) -> Bool {
    return AbsF(vp.scaleX - 1.0) > 0.005 || AbsF(vp.scaleY - 1.0) > 0.005 || AbsF(vp.scaleZ - 1.0) > 0.005;
  }

  private static func ToPatch(targetComp: String, vp: NCC_VarPart) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = targetComp;
    p.meshIdx = vp.meshIdx;
    p.meshPath = NCC_PartsEngine.MeshPathOf(vp.meshIdx);
    p.meshApp = NotEquals(vp.meshApp, "") ? vp.meshApp : "default";
    p.chunkMask = vp.chunkMask;
    p.hideComp = false;
    if NCC_VariantEngine.HasScaleDiff(vp) || NCC_VariantEngine.IsWheelSlot(vp.slotKey) {
      p.hasScale = true;
      p.scaleX = vp.scaleX > 0.01 ? vp.scaleX : 1.0;
      p.scaleY = vp.scaleY > 0.01 ? vp.scaleY : 1.0;
      p.scaleZ = vp.scaleZ > 0.01 ? vp.scaleZ : 1.0;
    }
    return p;
  }

  private static func LightPatch(lightName: String, enable: Bool) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = lightName;
    p.meshIdx = -1;
    p.toggleLight = true;
    p.hideComp = !enable;
    return p;
  }

  private static func HidePatch(compName: String) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = compName;
    p.meshIdx = -1;
    p.meshPath = "";
    p.hideComp = true;
    return p;
  }

  private static func PaintPatch(compName: String, appName: String, mask: Uint64) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = compName;
    p.meshIdx = -1;
    p.meshApp = appName;
    p.chunkMask = mask;
    p.paintOnly = true;
    return p;
  }

  private static func OrigOf(const origs: script_ref<array<NCC_OrigCompState>>, compName: String, out st: NCC_OrigCompState) -> Bool {
    let arr: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(arr) {
      let o: NCC_OrigCompState = arr[i];
      if Equals(o.compName, compName) {
        st = o;
        return true;
      }
      i += 1;
    }
    return false;
  }

  private static func IsStructuralBase(compName: String) -> Bool {
    let n: String = StrLower(compName);
    return Equals(n, "body_01") || Equals(n, "chasis") || Equals(n, "chassis")
      || Equals(n, "engine") || Equals(n, "interior_01") || Equals(n, "steering_wheel")
      || Equals(n, "door_fl_a") || Equals(n, "door_fr_a") || Equals(n, "door_bl_a") || Equals(n, "door_br_a")
      || Equals(n, "hood_a") || Equals(n, "trunk_a")
      || Equals(n, "bumper_f_01") || Equals(n, "bumper_b_01")
      || Equals(n, "window_f") || Equals(n, "window_b")
      || Equals(n, "window_fl") || Equals(n, "window_fr")
      || Equals(n, "vehicle_lights_01") || Equals(n, "position_lights_01")
      || Equals(n, "mirror_fl_01") || Equals(n, "mirror_fr_01")
      || StrBeginsWith(n, "wheel_") || StrBeginsWith(n, "tire_") || StrBeginsWith(n, "tyre_")
      || StrBeginsWith(n, "ncc_");
  }

  private static func PrettyPartName(compName: String, varLabel: String) -> String {
    let s: String = StrLower(compName);
    let lbl: String = Equals(varLabel, "NCPD Police") ? "Police" : (Equals(varLabel, "Combat Cab") ? "Cab" : varLabel);
    if StrContains(s, "vehicle_lights_01") && StrContains(s, "police") { return lbl + " Lightbar"; }
    if StrContains(s, "light_device_medium_02") { return lbl + " Strobes"; }
    if StrContains(s, "light_device_medium_03") { return lbl + " Spotlight"; }
    if StrContains(s, "window_bl_01_armored") { return lbl + " RL Grating"; }
    if StrContains(s, "window_br_01_armored") { return lbl + " RR Grating"; }
    if StrContains(s, "sensor_medium_03") { return lbl + " Roof Sensor"; }
    if StrContains(s, "int01_interior_01") && StrContains(s, "police") { return lbl + " Cage & MDT"; }
    if StrContains(s, "int01_v_console_01") { return "V's Console Display"; }
    if StrContains(s, "bobble_head_01_vdog_head") { return "V's Bobblehead (Head)"; }
    if StrContains(s, "bobble_head_01_vdog") { return "V's Bobblehead"; }
    if StrContains(s, "attachment_antenna_1_n_roof_radar_cables") { return "Roof Radar Cables"; }
    if StrContains(s, "body_player_stripe") { return "Base Body Stripe"; }
    if StrContains(s, "door_fl_player_stripe") { return "Base FL Door Stripe"; }
    if StrContains(s, "door_fr_player_stripe") { return "Base FR Door Stripe"; }
    if StrContains(s, "door_bl_player_stripe") { return "Base RL Door Stripe"; }
    if StrContains(s, "door_br_player_stripe") { return "Base RR Door Stripe"; }
    if StrContains(s, "body_player_01") { return "Base Body Overlay"; }
    if StrContains(s, "bumper_f_player_01") { return "Base Front Add-on"; }
    if StrContains(s, "trunk_player_01") { return "Base Trunk Overlay"; }
    if StrContains(s, "junk_fuelcell") { return "Trunk Fuel Cell"; }
    if StrContains(s, "license_plate") { return "License Plate"; }
    if StrContains(s, "door_fl_01_decal_police") { return "NCPD FL Decal"; }
    if StrContains(s, "door_fr_01_decal_police") { return "NCPD FR Decal"; }
    if StrContains(s, "hood_01_decal_police") { return "NCPD Hood Decal"; }
    if StrContains(s, "trunk_01_decal_police") { return "NCPD Trunk Decal"; }
    if StrContains(s, "police__ext01_door_fl_01") { return "NCPD FL Door Armor"; }
    if StrContains(s, "police__ext01_door_fr_01") { return "NCPD FR Door Armor"; }
    if StrContains(s, "police__ext01_door_bl__01") { return "NCPD RL Door Armor"; }
    if StrContains(s, "police__ext01_door_br_01") { return "NCPD RR Door Armor"; }
    if StrContains(s, "police__ext01_body_01") { return "NCPD Body Armor"; }
    if StrContains(s, "police__ext01_bumper_f_01") { return "NCPD Pushbar"; }
    if StrContains(s, "police__ext01_bumper_b_01") { return "NCPD Rear Guard"; }
    if StrContains(s, "police__ext01_hood_01") { return "NCPD Hood Overlay"; }
    if StrContains(s, "police__ext01_trunk_01") { return "NCPD Trunk Overlay"; }
    return NCC_PartsEngine.HumanizeCompName(compName);
  }

  private static func MatchesSection(vp: NCC_VarPart, sec: String) -> Bool {
    let n: String = StrLower(vp.compName);
    if Equals(sec, "lights_bars") {
      return (Equals(vp.cat, "lights") || StrContains(n, "light_device") || StrContains(n, "beacon") || StrContains(n, "siren") || StrContains(n, "strobe") || StrContains(n, "sign"))
        && !Equals(n, "vehicle_lights_01") && !Equals(n, "position_lights_01");
    }
    if Equals(sec, "windows_grating") {
      return Equals(vp.cat, "windows") && (StrContains(n, "armored") || StrContains(n, "grate") || StrContains(n, "bars") || StrContains(n, "cage") || StrContains(n, "mesh") || StrContains(n, "shield") || StrContains(n, "slat"));
    }
    if Equals(sec, "decals") {
      return Equals(vp.cat, "stickers");
    }
    if Equals(sec, "interior_hw") {
      return Equals(vp.cat, "interior") && !Equals(n, "interior_01") && !Equals(n, "steering_wheel") && !StrContains(n, "sticker");
    }
    if Equals(sec, "body_trim") {
      return (Equals(vp.cat, "body") || Equals(vp.cat, "doors") || Equals(vp.cat, "bumpers") || Equals(vp.cat, "bonnet") || Equals(vp.cat, "boot") || Equals(vp.cat, "roof") || Equals(vp.cat, "other") || Equals(vp.cat, "fuel"))
        && !NCC_VariantEngine.IsStructuralBase(vp.compName);
    }
    if Equals(sec, "plates") {
      return Equals(vp.cat, "plates");
    }
    return false;
  }

  public static func FormatUpgrades(upgrades: String) -> String {
    if Equals(upgrades, "") { return ""; }
    let out: String = "";
    for entry in StrSplit(upgrades, ";") {
      let kv: array<String> = StrSplit(entry, "=");
      if ArraySize(kv) == 2 {
        let lbl: String = "";
        if Equals(kv[0], "armor") { lbl = "Armor L" + kv[1]; }
        else if Equals(kv[0], "engine") { lbl = "Engine L" + kv[1]; }
        else if Equals(kv[0], "brakes") { lbl = "Brakes L" + kv[1]; }
        else if Equals(kv[0], "susp") { lbl = "Susp L" + kv[1]; }
        else if Equals(kv[0], "tyres") { lbl = "Tyres L" + kv[1]; }
        else if Equals(kv[0], "siren") { lbl = "Siren"; }
        if NotEquals(lbl, "") {
          out += (StrLen(out) > 0 ? " + " : "") + lbl;
        }
      }
    }
    return out;
  }

  public static func BuildVariantProItem(
    veh: wref<VehicleObject>, recordId: String, chassisKey: String,
    info: NCC_VarInfo, const origs: script_ref<array<NCC_OrigCompState>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let vparts: array<NCC_VarPart> = NCC_VariantEngine.ParseParts(chassisKey, info.id);
    if ArraySize(vparts) == 0 { return null; }

    let it: ref<NCC_MenuItem> = new NCC_MenuItem();
    it.id = "varpro_" + info.id;
    it.label = info.label;
    it.kind = NCC_ItemKind.PartSwap;
    it.camPreset = NCC_CamPreset.Overview;
    it.isProBuild = true;
    it.proUpgrades = info.upgrades;
    it.ownedKey = "varpro|" + chassisKey + "|" + info.id;
    it.price = NCC_Pricing.Round50(2400.0 * NCC_Pricing.VehicleTierMult(recordId));
    if StrContains(info.flags, "police") { it.price = NCC_Pricing.Round50(4500.0 * NCC_Pricing.VehicleTierMult(recordId)); }
    else if StrContains(info.flags, "armed") { it.price = NCC_Pricing.Round50(5200.0 * NCC_Pricing.VehicleTierMult(recordId)); }

    let keepComps: array<String>;
    let replacedWindows: array<String>;
    let enableLights: array<String>;
    let partCount: Int32 = 0;

    let i: Int32 = 0;
    while i < ArraySize(vparts) {
      let vp: NCC_VarPart = vparts[i];
      let target: String = vp.compName;
      if NCC_VariantEngine.IsWheelSlot(vp.slotKey) {
        let mapped: String = NCC_VariantEngine.LiveWheelComp(veh, vp.slotKey);
        if NotEquals(mapped, "") { target = mapped; }
      }
      if NCC_VariantEngine.HasLiveComp(veh, target) {
        ArrayPush(keepComps, target);
        if NotEquals(target, vp.compName) { ArrayPush(keepComps, vp.compName); }
        let patch: NCC_PartPatch = NCC_VariantEngine.ToPatch(target, vp);
        ArrayPush(it.patches, patch);
        partCount += 1;

        if NCC_VariantEngine.IsWindowSlot(vp.slotKey) {
          let pair: String = NCC_VariantEngine.WindowPairName(vp.slotKey);
          if NotEquals(pair, "") && NotEquals(pair, target) && !NCC_PartsEngine.ArrayContainsStr(replacedWindows, pair) {
            ArrayPush(replacedWindows, pair);
          }
        }

        for ln in vp.childLights {
          if NCC_VariantEngine.HasLiveComp(veh, ln) && !NCC_PartsEngine.ArrayContainsStr(enableLights, ln) {
            ArrayPush(enableLights, ln);
          }
        }
      }
      i += 1;
    }

    let vpaints: array<NCC_VarPaint> = NCC_VariantEngine.ParsePaints(chassisKey, info.id);
    let paintCount: Int32 = 0;
    let pi: Int32 = 0;
    while pi < ArraySize(vpaints) {
      let vpt: NCC_VarPaint = vpaints[pi];
      if NCC_VariantEngine.HasLiveComp(veh, vpt.compName) && !NCC_PartsEngine.ArrayContainsStr(keepComps, vpt.compName) {
        ArrayPush(it.patches, NCC_VariantEngine.PaintPatch(vpt.compName, vpt.meshApp, vpt.chunkMask));
        paintCount += 1;
      }
      pi += 1;
    }

    let hiddenComps: array<String>;
    let oArr: array<NCC_OrigCompState> = Deref(origs);
    let oi: Int32 = 0;
    while oi < ArraySize(oArr) {
      let oc: NCC_OrigCompState = oArr[oi];
      if !oc.wasEmpty && oc.wasEnabled {
        let nm: String = oc.compName;
        let forceHideWin: Bool = NCC_PartsEngine.ArrayContainsStr(replacedWindows, nm);
        if (forceHideWin || (!NCC_PartsEngine.ArrayContainsStr(keepComps, nm) && !NCC_VariantEngine.IsStructuralBase(nm)))
          && !NCC_PartsEngine.ArrayContainsStr(hiddenComps, nm) {
          ArrayPush(hiddenComps, nm);
          ArrayPush(it.patches, NCC_VariantEngine.HidePatch(nm));
        }
      }
      oi += 1;
    }

    for el in enableLights {
      ArrayPush(it.patches, NCC_VariantEngine.LightPatch(el, true));
    }
    let allVars: array<NCC_VarInfo> = NCC_VariantEngine.ParseVariants(chassisKey);
    let disabledLights: array<String>;
    for otherV in allVars {
      let oparts: array<NCC_VarPart> = NCC_VariantEngine.ParseParts(chassisKey, otherV.id);
      for op in oparts {
        if NotEquals(op.compName, "")
          && !NCC_PartsEngine.ArrayContainsStr(keepComps, op.compName)
          && !NCC_VariantEngine.IsStructuralBase(op.compName)
          && !NCC_PartsEngine.ArrayContainsStr(hiddenComps, op.compName)
          && NCC_VariantEngine.HasLiveComp(veh, op.compName) {
          ArrayPush(hiddenComps, op.compName);
          ArrayPush(it.patches, NCC_VariantEngine.HidePatch(op.compName));
        }
        for ln2 in op.childLights {
          if NCC_VariantEngine.HasLiveComp(veh, ln2)
            && !NCC_PartsEngine.ArrayContainsStr(enableLights, ln2)
            && !NCC_PartsEngine.ArrayContainsStr(disabledLights, ln2) {
            ArrayPush(disabledLights, ln2);
            ArrayPush(it.patches, NCC_VariantEngine.LightPatch(ln2, false));
          }
        }
      }
    }

    let upStr: String = NCC_VariantEngine.FormatUpgrades(info.upgrades);
    it.sub = IntToString(partCount) + " parts + paint" + (NotEquals(upStr, "") ? ("  //  " + upStr) : "");
    it.desc = "Full identical conversion to " + info.label + " spec: paint job, decals, lights, grating, interior, wheels"
      + (NotEquals(upStr, "") ? (", plus " + upStr) : "") + ".";
    it.installed = false;
    return it;
  }

  public static func BuildProBuildsMenu(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>,
    const saved: script_ref<NCC_SavedCar>,
    existingKits: ref<NCC_MenuItem>
  ) -> ref<NCC_MenuItem> {
    let ck: String = NCC_VariantEngine.ChassisKeyOf(recordId);
    let vars: array<NCC_VarInfo> = NCC_VariantEngine.ParseVariants(ck);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "pro_builds";
    root.label = "Pro Builds";
    root.sub = "Complete variant conversions + custom builds with paint & upgrades";
    root.desc = "One-click complete builds for every variant of this chassis, including full paint job, decals, lights, grating, interior, wheels, and required upgrades.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;

    let i: Int32 = 0;
    while i < ArraySize(vars) {
      let info: NCC_VarInfo = vars[i];
      let built: ref<NCC_MenuItem> = NCC_VariantEngine.BuildVariantProItem(veh, recordId, ck, info, origs, saved);
      if IsDefined(built) {
        ArrayPush(root.children, built);
      }
      i += 1;
    }

    if IsDefined(existingKits) {
      let oArr: array<NCC_OrigCompState> = Deref(origs);
      let k: Int32 = 0;
      while k < ArraySize(existingKits.children) {
        let kit: ref<NCC_MenuItem> = existingKits.children[k];
        if IsDefined(kit) {
          kit.isProBuild = true;
          kit.camPreset = NCC_CamPreset.Overview;
          if Equals(kit.proUpgrades, "") && !Equals(kit.id, "pro_stripped") {
            kit.proUpgrades = "engine=1;brakes=1";
          }

          let hasPaint: Bool = false;
          let patchedComps: array<String>;
          let kp: Int32 = 0;
          while kp < ArraySize(kit.patches) {
            let kpatch: NCC_PartPatch = kit.patches[kp];
            if kpatch.paintOnly { hasPaint = true; }
            if NotEquals(kpatch.compName, "") { ArrayPush(patchedComps, kpatch.compName); }
            kp += 1;
          }
          if !hasPaint {
            let matchedVarPaints: array<NCC_VarPaint>;
            let lowLabel: String = StrLower(kit.label);
            let vi: Int32 = 0;
            while vi < ArraySize(vars) {
              let vinfo: NCC_VarInfo = vars[vi];
              if StrContains(lowLabel, StrLower(vinfo.label)) {
                matchedVarPaints = NCC_VariantEngine.ParsePaints(ck, vinfo.id);
                break;
              }
              vi += 1;
            }
            if ArraySize(matchedVarPaints) > 0 {
              let mp: Int32 = 0;
              while mp < ArraySize(matchedVarPaints) {
                let mvp: NCC_VarPaint = matchedVarPaints[mp];
                if NCC_VariantEngine.HasLiveComp(veh, mvp.compName) && !NCC_PartsEngine.ArrayContainsStr(patchedComps, mvp.compName) {
                  ArrayPush(kit.patches, NCC_VariantEngine.PaintPatch(mvp.compName, mvp.meshApp, mvp.chunkMask));
                  hasPaint = true;
                }
                mp += 1;
              }
            }
            if !hasPaint {
              let fallbackApp: String = Equals(kit.id, "pro_stripped") ? "ncc_matte_black" : "ncc_metal_gunmetal";
              let oi: Int32 = 0;
              while oi < ArraySize(oArr) {
                let oc: NCC_OrigCompState = oArr[oi];
                if !oc.wasEmpty && oc.wasEnabled && !NCC_PartsEngine.ArrayContainsStr(patchedComps, oc.compName) {
                  let cat: String = NCC_PartsEngine.Categorise(oc.compName);
                  if Equals(cat, "body") || Equals(cat, "doors") || Equals(cat, "bonnet") || Equals(cat, "boot") || Equals(cat, "bumpers") {
                    if NCC_Bodywork.MeshHasApp(veh, recordId, oc.compName, fallbackApp) {
                      ArrayPush(kit.patches, NCC_VariantEngine.PaintPatch(oc.compName, fallbackApp, 0ul));
                      hasPaint = true;
                    }
                  }
                }
                oi += 1;
              }
            }
          }
          let kitUp: String = NCC_VariantEngine.FormatUpgrades(kit.proUpgrades);
          let tag: String = hasPaint ? "paint" : "";
          if NotEquals(kitUp, "") { tag = NotEquals(tag, "") ? (tag + " + " + kitUp) : kitUp; }
          if NotEquals(tag, "") && !StrContains(StrLower(kit.sub), "paint") {
            kit.sub = (NotEquals(kit.sub, "") ? (kit.sub + "  //  ") : "") + tag;
          }
          ArrayPush(root.children, kit);
        }
        k += 1;
      }
    }

    return root;
  }

  public static func BuildSectionMenu(
    veh: wref<VehicleObject>, recordId: String, sec: String,
    id: String, label: String, sub: String, desc: String, cam: NCC_CamPreset,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let ck: String = NCC_VariantEngine.ChassisKeyOf(recordId);
    let vars: array<NCC_VarInfo> = NCC_VariantEngine.ParseVariants(ck);
    if ArraySize(vars) == 0 { return null; }

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = id;
    root.label = label;
    root.sub = sub;
    root.desc = desc;
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = cam;

    let seenSig: array<String>;
    let seenRemove: array<String>;

    for info in vars {
      let vparts: array<NCC_VarPart> = NCC_VariantEngine.ParseParts(ck, info.id);

      if Equals(sec, "windows_grating") {
        let pairPatches: array<NCC_PartPatch>;
        let pairCount: Int32 = 0;
        for vp in vparts {
          if NCC_VariantEngine.MatchesSection(vp, sec) && NCC_VariantEngine.HasLiveComp(veh, vp.compName) {
            ArrayPush(pairPatches, NCC_VariantEngine.ToPatch(vp.compName, vp));
            let baseWin: String = NCC_VariantEngine.WindowPairName(vp.slotKey);
            if NotEquals(baseWin, "") && NCC_VariantEngine.HasLiveComp(veh, baseWin) {
              ArrayPush(pairPatches, NCC_VariantEngine.HidePatch(baseWin));
            }
            pairCount += 1;
          }
        }
        if pairCount >= 2 {
          let pSig: String = "pair|" + info.id;
          if !NCC_PartsEngine.ArrayContainsStr(seenSig, pSig) {
            ArrayPush(seenSig, pSig);
            let pit: ref<NCC_MenuItem> = new NCC_MenuItem();
            pit.id = "vwinpair_" + info.id;
            pit.label = info.label + " Full Window Grating";
            pit.sub = IntToString(pairCount) + " armored windows";
            pit.desc = "Fit all " + info.label + " armored window grating pieces and remove standard glass.";
            pit.kind = NCC_ItemKind.PartSwap;
            pit.camPreset = cam;
            pit.patches = pairPatches;
            pit.price = NCC_Pricing.Round50(650.0 * NCC_Pricing.VehicleTierMult(recordId));
            pit.ownedKey = "vwinpair|" + ck + "|" + info.id;
            ArrayPush(root.children, pit);
          }
        }
      }

      if Equals(sec, "decals") {
        let decPatches: array<NCC_PartPatch>;
        let decCount: Int32 = 0;
        for vp in vparts {
          if NCC_VariantEngine.MatchesSection(vp, sec) && NCC_VariantEngine.HasLiveComp(veh, vp.compName) {
            ArrayPush(decPatches, NCC_VariantEngine.ToPatch(vp.compName, vp));
            decCount += 1;
          }
        }
        if decCount >= 2 {
          let dSig: String = "dset|" + info.id;
          if !NCC_PartsEngine.ArrayContainsStr(seenSig, dSig) {
            ArrayPush(seenSig, dSig);
            let dit: ref<NCC_MenuItem> = new NCC_MenuItem();
            dit.id = "vdecset_" + info.id;
            dit.label = info.label + " Decal & Signage Set";
            dit.sub = IntToString(decCount) + " decals / signage";
            dit.desc = "Apply the complete " + info.label + " decal and custom signage package.";
            dit.kind = NCC_ItemKind.PartSwap;
            dit.camPreset = cam;
            dit.patches = decPatches;
            dit.price = NCC_Pricing.Round50(450.0 * NCC_Pricing.VehicleTierMult(recordId));
            dit.ownedKey = "vdecset|" + ck + "|" + info.id;
            ArrayPush(root.children, dit);
          }
        }
      }

      for vp in vparts {
        if NCC_VariantEngine.MatchesSection(vp, sec) && NCC_VariantEngine.HasLiveComp(veh, vp.compName) {
          let sig: String = vp.compName + "|" + IntToString(vp.meshIdx) + "|" + vp.meshApp + "|" + ToString(vp.chunkMask);
          if !NCC_PartsEngine.ArrayContainsStr(seenSig, sig) {
            ArrayPush(seenSig, sig);
            let pretty: String = NCC_VariantEngine.PrettyPartName(vp.compName, info.label);
            let it: ref<NCC_MenuItem> = new NCC_MenuItem();
            it.id = "vp_" + sec + "_" + IntToString(ArraySize(root.children));
            it.label = "Fit: " + pretty;
            it.sub = info.label + (ArraySize(vp.childLights) > 0 ? "  //  with lights" : "");
            it.desc = "Install " + pretty + " from " + info.label + ".";
            it.kind = NCC_ItemKind.PartSwap;
            it.camPreset = cam;
            ArrayPush(it.patches, NCC_VariantEngine.ToPatch(vp.compName, vp));
            if NCC_VariantEngine.IsWindowSlot(vp.slotKey) {
              let bw: String = NCC_VariantEngine.WindowPairName(vp.slotKey);
              if NotEquals(bw, "") && NotEquals(bw, vp.compName) && NCC_VariantEngine.HasLiveComp(veh, bw) {
                ArrayPush(it.patches, NCC_VariantEngine.HidePatch(bw));
              }
            }
            for ln in vp.childLights {
              if NCC_VariantEngine.HasLiveComp(veh, ln) {
                ArrayPush(it.patches, NCC_VariantEngine.LightPatch(ln, true));
              }
            }
            it.price = NCC_Pricing.Round50(300.0 * NCC_Pricing.VehicleTierMult(recordId));
            it.ownedKey = "vpart|" + ck + "|" + sig;
            ArrayPush(root.children, it);

            if !NCC_PartsEngine.ArrayContainsStr(seenRemove, vp.compName) {
              ArrayPush(seenRemove, vp.compName);
              let rm: ref<NCC_MenuItem> = new NCC_MenuItem();
              rm.id = "vpr_" + sec + "_" + IntToString(ArraySize(root.children));
              rm.label = "Remove: " + pretty;
              rm.sub = "Take off " + pretty;
              rm.desc = "Remove " + pretty + (ArraySize(vp.childLights) > 0 ? " and turn off its lights." : ".");
              rm.kind = NCC_ItemKind.PartSwap;
              rm.camPreset = cam;
              let rmOrig: NCC_OrigCompState;
              let wasFactoryOn: Bool = NCC_VariantEngine.OrigOf(origs, vp.compName, rmOrig) && !rmOrig.wasEmpty && rmOrig.wasEnabled;
              rm.isStock = !wasFactoryOn;
              ArrayPush(rm.patches, NCC_VariantEngine.HidePatch(vp.compName));
              if NCC_VariantEngine.IsWindowSlot(vp.slotKey) {
                let bw2: String = NCC_VariantEngine.WindowPairName(vp.slotKey);
                if NotEquals(bw2, "") && NotEquals(bw2, vp.compName) {
                  let st: NCC_OrigCompState;
                  if NCC_VariantEngine.OrigOf(origs, bw2, st) && !st.wasEmpty {
                    let restoreP: NCC_PartPatch;
                    restoreP.compName = bw2;
                    restoreP.restoreFactory = true;
                    restoreP.meshIdx = -1;
                    ArrayPush(rm.patches, restoreP);
                  }
                }
              }
              for ln2 in vp.childLights {
                if NCC_VariantEngine.HasLiveComp(veh, ln2) {
                  ArrayPush(rm.patches, NCC_VariantEngine.LightPatch(ln2, false));
                }
              }
              rm.price = 0;
              ArrayPush(root.children, rm);
            }
          }
        }
      }
    }

    let oArr: array<NCC_OrigCompState> = Deref(origs);
    let oi: Int32 = 0;
    while oi < ArraySize(oArr) {
      let oc: NCC_OrigCompState = oArr[oi];
      if !oc.wasEmpty && oc.wasEnabled && !NCC_VariantEngine.IsStructuralBase(oc.compName)
        && !NCC_PartsEngine.ArrayContainsStr(seenRemove, oc.compName) {
        let dummy: NCC_VarPart;
        dummy.compName = oc.compName;
        dummy.cat = NCC_PartsEngine.Categorise(oc.compName);
        if NCC_VariantEngine.MatchesSection(dummy, sec) {
          ArrayPush(seenRemove, oc.compName);
          let prettyB: String = NCC_VariantEngine.PrettyPartName(oc.compName, "Base");
          let rmb: ref<NCC_MenuItem> = new NCC_MenuItem();
          rmb.id = "vpb_rm_" + sec + "_" + IntToString(ArraySize(root.children));
          rmb.label = "Remove: " + prettyB;
          rmb.sub = "Base car piece";
          rmb.desc = "Remove " + prettyB + " from this vehicle.";
          rmb.kind = NCC_ItemKind.PartSwap;
          rmb.camPreset = cam;
          rmb.isStock = false;
          ArrayPush(rmb.patches, NCC_VariantEngine.HidePatch(oc.compName));
          rmb.price = 0;
          rmb.ownedKey = "";
          ArrayPush(root.children, rmb);
        }
      }
      oi += 1;
    }

    if ArraySize(root.children) == 0 { return null; }
    return root;
  }

  public static func BuildVariantPaintsMenu(
    veh: wref<VehicleObject>, recordId: String,
    const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let ck: String = NCC_VariantEngine.ChassisKeyOf(recordId);
    let vars: array<NCC_VarInfo> = NCC_VariantEngine.ParseVariants(ck);
    if ArraySize(vars) == 0 { return null; }

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "variant_paints";
    root.label = "Variant Paint Jobs";
    root.sub = "Factory paint finishes from every chassis variant";
    root.desc = "Apply the complete panel paint finish and trim mask of any variant of this chassis.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;

    for info in vars {
      let vpaints: array<NCC_VarPaint> = NCC_VariantEngine.ParsePaints(ck, info.id);
      let patches: array<NCC_PartPatch>;
      for vpt in vpaints {
        if NCC_VariantEngine.HasLiveComp(veh, vpt.compName) {
          ArrayPush(patches, NCC_VariantEngine.PaintPatch(vpt.compName, vpt.meshApp, vpt.chunkMask));
        }
      }
      if ArraySize(patches) > 0 {
        let it: ref<NCC_MenuItem> = new NCC_MenuItem();
        it.id = "vpaint_" + info.id;
        it.label = info.label + " Paint Job";
        it.sub = IntToString(ArraySize(patches)) + " panels painted";
        it.desc = "Apply " + info.label + " factory paint across all matching panels.";
        it.kind = NCC_ItemKind.PartPaint;
        it.camPreset = NCC_CamPreset.Overview;
        it.patches = patches;
        it.price = NCC_Pricing.Round50(500.0 * NCC_Pricing.VehicleTierMult(recordId));
        it.ownedKey = "vpaint|" + ck + "|" + info.id;
        ArrayPush(root.children, it);
      }
    }
    if ArraySize(root.children) == 0 { return null; }
    return root;
  }

  public static func BuildVariantWheelsMenu(
    veh: wref<VehicleObject>, recordId: String,
    const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let ck: String = NCC_VariantEngine.ChassisKeyOf(recordId);
    let vars: array<NCC_VarInfo> = NCC_VariantEngine.ParseVariants(ck);
    if ArraySize(vars) == 0 { return null; }

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "variant_wheels";
    root.label = "Variant Wheel Sets";
    root.sub = "Complete wheels + tyres from every chassis variant";
    root.desc = "Fit matched rims and tyres from any variant of this chassis with exact factory scaling.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Wheels;

    let seenSig: array<String>;
    for info in vars {
      let vparts: array<NCC_VarPart> = NCC_VariantEngine.ParseParts(ck, info.id);
      let patches: array<NCC_PartPatch>;
      let sig: String = "";
      for vp in vparts {
        if NCC_VariantEngine.IsWheelSlot(vp.slotKey) {
          let target: String = NCC_VariantEngine.LiveWheelComp(veh, vp.slotKey);
          if NotEquals(target, "") {
            ArrayPush(patches, NCC_VariantEngine.ToPatch(target, vp));
            sig += target + "=" + IntToString(vp.meshIdx) + "@" + FloatToStringPrec(vp.scaleX, 2) + ";";
          }
        }
      }
      if ArraySize(patches) >= 2 && !NCC_PartsEngine.ArrayContainsStr(seenSig, sig) {
        ArrayPush(seenSig, sig);
        let it: ref<NCC_MenuItem> = new NCC_MenuItem();
        it.id = "vwhl_" + info.id;
        it.label = info.label + " Wheels & Tyres";
        it.sub = IntToString(ArraySize(patches)) + " corner assemblies";
        it.desc = "Install the " + info.label + " matched wheel and tyre set with factory scaling.";
        it.kind = NCC_ItemKind.WheelSet;
        it.camPreset = NCC_CamPreset.Wheels;
        it.patches = patches;
        it.price = NCC_Pricing.Round50(900.0 * NCC_Pricing.VehicleTierMult(recordId));
        it.ownedKey = "vwhl|" + ck + "|" + sig;
        ArrayPush(root.children, it);
      }
    }
    if ArraySize(root.children) == 0 { return null; }
    return root;
  }

  public static func BuildVariantPartsBrowser(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let ck: String = NCC_VariantEngine.ChassisKeyOf(recordId);
    let vars: array<NCC_VarInfo> = NCC_VariantEngine.ParseVariants(ck);
    if ArraySize(vars) == 0 { return null; }

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "variant_parts_browser";
    root.label = "Variant Parts (By Spec)";
    root.sub = "Pick any single part from any variant of this chassis";
    root.desc = "Convert piece-by-piece by choosing any individual lightbar, decal, grating, door armor, interior cage, plate, or panel from another variant.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;

    for info in vars {
      let vsub: ref<NCC_MenuItem> = new NCC_MenuItem();
      vsub.id = "vspec_" + info.id;
      vsub.label = info.label + " Parts";
      vsub.sub = "Individual pieces from " + info.label;
      vsub.desc = "Install individual parts from " + info.label + " one piece at a time.";
      vsub.kind = NCC_ItemKind.Submenu;
      vsub.camPreset = NCC_CamPreset.Overview;

      let vparts: array<NCC_VarPart> = NCC_VariantEngine.ParseParts(ck, info.id);
      for vp in vparts {
        let target: String = vp.compName;
        if NCC_VariantEngine.IsWheelSlot(vp.slotKey) {
          let m: String = NCC_VariantEngine.LiveWheelComp(veh, vp.slotKey);
          if NotEquals(m, "") { target = m; }
        }
        if NCC_VariantEngine.HasLiveComp(veh, target) && !NCC_VariantEngine.IsStructuralBase(target) {
          let pretty: String = NCC_VariantEngine.PrettyPartName(vp.compName, info.label);
          let it: ref<NCC_MenuItem> = new NCC_MenuItem();
          it.id = "vsp_" + info.id + "_" + IntToString(ArraySize(vsub.children));
          it.label = pretty;
          it.sub = vp.cat + (ArraySize(vp.childLights) > 0 ? "  //  with lights" : "");
          it.desc = "Fit " + pretty + " (" + info.label + ").";
          it.kind = NCC_ItemKind.PartSwap;
          it.camPreset = NCC_CamPreset.Overview;
          ArrayPush(it.patches, NCC_VariantEngine.ToPatch(target, vp));
          if NCC_VariantEngine.IsWindowSlot(vp.slotKey) {
            let bw: String = NCC_VariantEngine.WindowPairName(vp.slotKey);
            if NotEquals(bw, "") && NotEquals(bw, target) && NCC_VariantEngine.HasLiveComp(veh, bw) {
              ArrayPush(it.patches, NCC_VariantEngine.HidePatch(bw));
            }
          }
          for ln in vp.childLights {
            if NCC_VariantEngine.HasLiveComp(veh, ln) {
              ArrayPush(it.patches, NCC_VariantEngine.LightPatch(ln, true));
            }
          }
          it.price = NCC_Pricing.Round50(250.0 * NCC_Pricing.VehicleTierMult(recordId));
          it.ownedKey = "vsp|" + ck + "|" + vp.compName + "|" + IntToString(vp.meshIdx) + "|" + vp.meshApp;
          ArrayPush(vsub.children, it);
        }
      }
      if ArraySize(vsub.children) > 0 {
        ArrayPush(root.children, vsub);
      }
    }
    if ArraySize(root.children) == 0 { return null; }
    return root;
  }
}
