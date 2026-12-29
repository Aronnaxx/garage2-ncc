module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_CrossParts {

  private static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }

  public static func RimComps(recordId: String, const origs: script_ref<array<NCC_OrigCompState>>, out comps: array<String>,
                              out states: array<NCC_OrigCompState>) -> Bool {
    ArrayClear(comps);
    ArrayClear(states);
    let corners: array<String> = ["fl", "fr", "bl", "br"];
    for c in corners { ArrayPush(comps, ""); }
    let blank: NCC_OrigCompState;
    for c in corners { ArrayPush(states, blank); }
    let found: Int32 = 0;
    let targa: Bool = false;
    let nomadShion: Bool = false;
    for part in Deref(origs) {
      if Equals(part.compName, "wheel_02_fl") && !part.wasEmpty { targa = true; }
      if Equals(part.compName, "wheel_bl_a_01") && !part.wasEmpty && StrContains(part.meshPath, "galena_nomad") { nomadShion = true; }
    }
    for o in Deref(origs) {
      let n: String = StrLower(o.compName);
      let skip: Bool = NCC_RimFit.NomadCover(recordId, n) || !StrBeginsWith(n, "wheel_") || o.wasEmpty || !NCC_RimFit.IsRimCompName(n)
         || (StrEndsWith(n, "_a_02") && StrContains(o.meshPath, "herrera_riptide"))
         || (targa && Equals(n, "wheel_custom_fl_01"))
         || (nomadShion && (Equals(n, "wheel_bl_02") || Equals(n, "wheel_br_02")))
         || StrContains(n, "tire") || StrContains(n, "center") || StrContains(n, "cover") || StrContains(n, "caliper")
         || StrContains(n, "brake") || StrContains(n, "shadow") || StrContains(n, "flat");
      let k: Int32 = skip ? 4 : 0;
      while k < 4 {
        if StrContains(n, "_" + corners[k]) && Equals(comps[k], "") {
          comps[k] = o.compName;
          states[k] = o;
          found += 1;
        }
        k += 1;
      }
    }

    if found == 3 {
      let miss: Int32 = -1;
      let mk: Int32 = 0;
      while mk < 4 {
        if Equals(comps[mk], "") { miss = mk; }
        mk += 1;
      }
      let leftC: String = "";
      let leftN: Int32 = 0;
      let leftS: NCC_OrigCompState;
      for lo in Deref(origs) {
        let ln: String = StrLower(lo.compName);
        let lskip: Bool = StrBeginsWith(ln, "wheel_") || lo.wasEmpty || !StrContains(ln, "__ext01_wheel_")
           || StrContains(ln, "tire") || StrContains(ln, "tyre") || StrContains(ln, "center") || StrContains(ln, "cover")
           || StrContains(ln, "caliper") || StrContains(ln, "brake") || StrContains(ln, "shadow") || StrContains(ln, "flat")
           || StrContains(ln, "sticker") || StrContains(ln, "holo") || StrContains(ln, "stwheel") || StrContains(ln, "steering");
        if !lskip {
          leftN += 1;
          leftC = lo.compName;
          leftS = lo;
        }
      }
      if miss >= 0 && leftN == 1 {
        comps[miss] = leftC;
        states[miss] = leftS;
        found = 4;
      }
    }
    if found == 4 { return true; }

    let bfC: String = "";
    let brC: String = "";
    let bfS: NCC_OrigCompState;
    let brS: NCC_OrigCompState;
    for bo in Deref(origs) {
      let bn: String = StrLower(bo.compName);
      let bskip: Bool = bo.wasEmpty || StrContains(bn, "tire") || StrContains(bn, "tyre") || StrContains(bn, "shadow")
         || StrContains(bn, "caliper") || StrContains(bn, "brake") || StrContains(bn, "flat") || StrContains(bn, "center") || StrContains(bn, "cover");
      if !bskip && StrContains(bn, "wheel_") {
        if (StrContains(bn, "wheel_f_") || StrEndsWith(bn, "wheel_f")) && Equals(bfC, "") { bfC = bo.compName; bfS = bo; }
        if (StrContains(bn, "wheel_r_") || StrContains(bn, "wheel_b_") || StrEndsWith(bn, "wheel_r") || StrEndsWith(bn, "wheel_b")) && Equals(brC, "") { brC = bo.compName; brS = bo; }
      }
    }
    if NotEquals(bfC, "") && NotEquals(brC, "") && found == 0 {
      comps[0] = bfC;
      states[0] = bfS;
      comps[2] = brC;
      states[2] = brS;
      return true;
    }
    return false;
  }

  private static func RimFamilyPrice(family: String) -> Float {
    switch family {
      case "Luxury": return 9500.0;
      case "Racing": return 8500.0;
      case "Deep dish": return 7000.0;
      case "Mesh": return 6500.0;
      case "Multi-spoke": return 6000.0;
      case "Off-road": return 5500.0;
      case "Nomad": return 4500.0;
      case "Truck": return 5000.0;
      default: return 5000.0;
    }
  }

  public static func RimTypeOrder() -> array<String> {
    return ["Street", "Sport", "Luxury", "Muscle", "Off-Road", "Beadlock & Nomad", "Heavy Duty", "Bike"];
  }
  public static func RimType(origin: String, family: String) -> String {
    let o: String = StrLower(origin);
    if Equals(family, "Bike") { return "Bike"; }
    if Equals(family, "Nomad") { return "Beadlock & Nomad"; }
    if Equals(family, "Truck") || StrContains(o, "utility4") || StrContains(o, "utilty4") { return "Heavy Duty"; }
    if Equals(family, "Off-road") { return "Off-Road"; }
    if Equals(family, "Luxury") { return "Luxury"; }
    if Equals(family, "Deep dish") { return "Muscle"; }
    if StrContains(o, "type66") || StrContains(o, "alvarado") || StrContains(o, "quadra_turbo") || StrContains(o, "mackinaw") { return "Muscle"; }
    if StrContains(o, "aerondight") || StrContains(o, "deleon") || StrContains(o, "thrax") || StrContains(o, "emperor")
       || StrContains(o, "hozuki") || StrContains(o, "cortes") { return "Luxury"; }
    if StrContains(o, "v_sport") { return "Sport"; }
    return "Street";
  }

  private static func Humanize(s: String) -> String {
    let t: String = StrReplaceAll(s, "_", " ");
    if StrLen(t) == 0 { return t; }
    return StrUpper(StrMid(t, 0, 1)) + StrMid(t, 1);
  }

  public static func BuildRimsMenu(recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                                   const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let comps: array<String>;
    let states: array<NCC_OrigCompState>;
    if !NCC_CrossParts.RimComps(recordId, origs, comps, states) { return null; }

    if StrContains(StrLower(recordId), "villefort_alvarado") || StrContains(StrLower(recordId), "militech_hellhound") {
      let pairs: array<String> = ["wheel_01_fl_", "wheel_01_fr_"];

      let numbered: array<String> = ["wheel_fl_", "wheel_fr_"];
      let side: Int32 = 0;
      while side < 2 {
        for other in Deref(origs) {
          let nm: String = StrLower(other.compName);
          if ArraySize(comps) == 4 + side && other.wasEnabled && !other.wasEmpty
            && !ArrayContains(comps, other.compName)
            && (Equals(nm, pairs[side] + "a") || Equals(nm, pairs[side] + "b")
              || Equals(nm, numbered[side] + "b_03") || Equals(nm, numbered[side] + "03")
              || Equals(nm, numbered[side] + "04") || Equals(nm, numbered[side] + "a_01")
              || Equals(nm, numbered[side] + "b_01")) {
            ArrayPush(comps, other.compName);
            ArrayPush(states, other);
          }
        }
        side += 1;
      }
      if ArraySize(comps) != 6 { return null; }
    }

    if StrContains(StrLower(recordId), "makigai_tanishi") {
      for twin in Deref(origs) {
        if twin.wasEnabled && !twin.wasEmpty && !ArrayContains(comps, twin.compName)
          && (Equals(twin.compName, "wheel_01_bl_b") || Equals(twin.compName, "wheel_01_br_b")
            || Equals(twin.compName, "wheel_01_bl_a") || Equals(twin.compName, "wheel_01_br_a")) {
          ArrayPush(comps, twin.compName);
          ArrayPush(states, twin);
        }
      }
      if ArraySize(comps) == 5 { return null; }
    }

    if StrContains(StrLower(recordId), "thorton_merrimac") {
      let rearSides: array<String> = ["_bl_", "_br_"];
      for rearSide in rearSides {
        for extra in Deref(origs) {
          if extra.wasEnabled && !extra.wasEmpty && !ArrayContains(comps, extra.compName)
            && (Equals(extra.compName, "wheel_01" + rearSide + "a") || Equals(extra.compName, "wheel_02" + rearSide + "b")) {
            ArrayPush(comps, extra.compName);
            ArrayPush(states, extra);
            break;
          }
        }
      }
      if ArraySize(comps) != 6 { return null; }
    }
    let sti: Int32 = 0;
    while sti < ArraySize(comps) {
      if NotEquals(comps[sti], "") && Equals(states[sti].meshPath, "") { return null; }
      sti += 1;
    }
    let mkey: String = NCC_PartsEngine.ModelKey(recordId);
    let carRow: String = NCC_CrossData.GetCarWheelRow(mkey);
    if Equals(carRow, "") { return null; }
    let carDir: String = NCC_CrossParts.Field(carRow, 10);
    let fits: array<String> = StrSplit(NCC_CrossData.GetRimFitIds(mkey), ";");

    if StrContains(recordId, "villefort_deleon_sport") {
      carDir = "1";

      fits = StrSplit("R156:A;R027:B", ";");
    }
    if StrContains(recordId, "thorton_colby_pickup_kurtz") {
      carDir = "1";
      fits = StrSplit("R027:B;R162:B", ";");
    }
    if ArraySize(fits) == 0 { return null; }
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);

    let rows: array<String> = NCC_CrossData.GetRimRows();
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "xrims";
    root.label = "Aftermarket Rims";
    root.desc = "Rims from every maker in Night City by type: street, sport, luxury, muscle, off-road, beadlock & Nomad, heavy duty. Fitted to this car's hubs; the tyres stay.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Wheels;

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "xrim_factory";
    fac.label = "Factory Rims";
    fac.sub = "As the car came";
    fac.kind = NCC_ItemKind.WheelSet;
    fac.camPreset = NCC_CamPreset.Wheels;
    fac.isStock = true;
    let anyMod: Bool = false;
    let k: Int32 = 0;
    while k < ArraySize(comps) {
      if NotEquals(comps[k], "") {
        let p: NCC_PartPatch;
        p.compName = comps[k];
        p.meshIdx = -1;
        p.meshPath = states[k].meshPath;
        p.meshApp = NameToString(states[k].meshApp);
        p.restoreFactory = true;
        ArrayPush(fac.patches, p);
        let hid: Bool = false;
        if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, comps[k], hid), "") { anyMod = true; }
      }
      k += 1;
    }

    let centres: array<String>;
    let carKey: String = StrLower(recordId);
    if StrContains(carKey, "villefort_cortes") || StrContains(carKey, "quadra_sport_r7") || StrContains(carKey, "herrera_riptide")
      || StrContains(carKey, "militech_hellhound") || StrContains(carKey, "herrera_outlaw") || StrContains(carKey, "shion_")
      || StrContains(carKey, "quadra_type66_nomad") || StrContains(carKey, "colby_pickup_kurtz") || StrContains(carKey, "archer_quartz") {
      for cap in Deref(origs) {
        let capName: String = StrLower(cap.compName);
        if !cap.wasEmpty && (NCC_RimFit.NomadCover(carKey, capName) || StrBeginsWith(capName, "wheel_stickers_kurtz_")
          || Equals(capName, "wheel_01_fl_center") || Equals(capName, "wheel_01_fr_center")
          || Equals(capName, "wheel_01_fr_a6437") || Equals(capName, "wheel_01_bl_center") || Equals(capName, "wheel_01_br_center")
          || Equals(capName, "wheel_fl_c_01") || Equals(capName, "wheel_fr_c_01")
          || Equals(capName, "wheel_01_bl_a4088") || Equals(capName, "wheel_01_br_a1880")
          || (StrContains(carKey, "herrera_riptide") && StrBeginsWith(capName, "wheel_") && StrEndsWith(capName, "_a_02"))
          || Equals(capName, "wheel_br_a_b") || Equals(capName, "wheel_bl_a_b")
          || (StrContains(carKey, "shion_targa") && Equals(capName, "wheel_custom_fl_01"))
          || (StrContains(carKey, "shion_nomad") && (Equals(capName, "wheel_bl_02") || Equals(capName, "wheel_br_02")
              || StrContains(capName, "__ext01_wheel_bl_01") || StrContains(capName, "__ext01_wheel_br_01")))
          || StrBeginsWith(capName, "wheel_cortes_") || StrBeginsWith(capName, "wheel_riptide_") || StrBeginsWith(capName, "wheel_hellhound_")) {
          ArrayPush(centres, cap.compName);
          let cp: NCC_PartPatch;
          cp.compName = cap.compName;
          cp.meshIdx = -1;
          cp.meshPath = cap.meshPath;
          cp.restoreFactory = true;
          cp.hideComp = !cap.wasEnabled;
          ArrayPush(fac.patches, cp);
        }
      }
    }
    fac.installed = !anyMod;

    let families: array<String>;
    let famItems: array<ref<NCC_MenuItem>>;
    let fac2: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac2.id = "xrim_tab_factory";
    fac2.label = "Factory";
    fac2.kind = NCC_ItemKind.Submenu;
    fac2.camPreset = NCC_CamPreset.Wheels;
    ArrayPush(fac2.children, fac);
    ArrayPush(root.children, fac2);

    for fit in fits {
      NCC_CrossParts.AddRimFit(fit, rows, carDir, carRow, comps, states, centres, tier, saved, families, famItems);
    }
    if ArraySize(famItems) == 0 { return null; }
    let total: Int32 = 0;
    for tn in NCC_CrossParts.RimTypeOrder() {
      let fk: Int32 = 0;
      while fk < ArraySize(families) {
        if Equals(families[fk], tn) {
          NCC_PartsEngine.WheelSetPictures(famItems[fk].children, states);
          ArrayPush(root.children, famItems[fk]);
          total += ArraySize(famItems[fk].children);
        }
        fk += 1;
      }
    }
    root.sub = IntToString(total) + " rims  //  " + IntToString(ArraySize(famItems)) + " types";
    return root;
  }

  public static func RimWidthOk(rimRow: String, carRow: String) -> Bool {
    let rwF: Float = StringToFloat(NCC_CrossParts.Field(rimRow, 6), 0.0);
    let rwB: Float = StringToFloat(NCC_CrossParts.Field(rimRow, 8), 0.0);
    let cwF: Float = StringToFloat(NCC_CrossParts.Field(carRow, 5), 0.0);
    let cwB: Float = StringToFloat(NCC_CrossParts.Field(carRow, 8), 0.0);
    if rwF > 1.0 && cwF > 1.0 && rwF / cwF < 0.6 { return false; }
    if rwB > 1.0 && cwB > 1.0 && rwB / cwB < 0.6 { return false; }
    return true;
  }

  private static func RimPeer(id: String) -> String {
    switch id {
      case "xrim_R030": return "xrim_R136";
      case "xrim_R136": return "xrim_R030";
      case "xrim_R033": return "xrim_R034";
      case "xrim_R034": return "xrim_R033";
      case "xrim_R039": return "xrim_R120";
      case "xrim_R120": return "xrim_R039";
      case "xrim_R050": return "xrim_R053";
      case "xrim_R053": return "xrim_R050";
      case "xrim_R084": return "xrim_R087";
      case "xrim_R087": return "xrim_R084";
    }
    return "";
  }

  private static func AddRimFit(fit: String, const rows: script_ref<array<String>>, carDir: String, carRow: String,
                                const comps: script_ref<array<String>>, const states: script_ref<array<NCC_OrigCompState>>,
                                const centres: script_ref<array<String>>, tier: Float, const saved: script_ref<NCC_SavedCar>,
                                out families: array<String>, out famItems: array<ref<NCC_MenuItem>>) -> Void {

      let kv: array<String> = StrSplit(fit, ":");
      if ArraySize(kv) < 2 { return; }
      let grade: String = kv[1];
      if NotEquals(grade, "A") && NotEquals(grade, "B") { return; }
      let row: String = "";
      for r in Deref(rows) { if Equals(row, "") && StrBeginsWith(r, kv[0] + "|") { row = r; } }
      if Equals(row, "") { return; }

      if NotEquals(NCC_CrossParts.Field(row, 11), carDir) { return; }
      let idxs: array<String> = StrSplit(NCC_CrossParts.Field(row, 3), ",");
      if ArraySize(idxs) < 4 { return; }
      let split: Bool = ArrayContains(idxs, "74") || ArrayContains(idxs, "75");
      if split && (ArraySize(Deref(centres)) != 4 || !StrBeginsWith(carRow, "v_standard2_villefort_cortes|")) { return; }

      if !NCC_CrossParts.RimWidthOk(row, carRow) { return; }
      let family: String = NCC_CrossParts.Field(row, 2);
      let finishes: array<String> = StrSplit(NCC_CrossParts.Field(row, 4), ";");
      let app: String = ArraySize(finishes) > 0 ? finishes[0] : "default";
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "xrim_" + kv[0];
      it.label = NCC_CrossParts.Field(row, 1);
      let rtype: String = NCC_CrossParts.RimType(NCC_CrossParts.Field(row, 12), family);
      it.sub = rtype + "  //  " + family + "  //  fit " + grade + "  //  " + IntToString(ArraySize(finishes)) + " finish" + (ArraySize(finishes) == 1 ? "" : "es");
      it.desc = "Aftermarket " + StrLower(family) + " rims, machined to this car's hubs and sized to its tyres.";
      it.kind = NCC_ItemKind.WheelSet;
      it.camPreset = NCC_CamPreset.Wheels;
      it.price = NCC_Pricing.Round50(NCC_CrossParts.RimFamilyPrice(family) * tier);
      it.ownedKey = "xrim|" + NCC_CrossParts.Field(row, 14);
      let allOn: Bool = true;
      let sameRim: Bool = true;
      let c: Int32 = 0;
      while c < ArraySize(Deref(comps)) {
        if NotEquals(Deref(comps)[c], "") {
          let p2: NCC_PartPatch;
          p2.compName = Deref(comps)[c];
          let pos: Int32 = c % 4;
          if c >= 4 && (StrContains(p2.compName, "_bl_") || StrContains(p2.compName, "_br_")) { pos += 2; }
          let rimIdx: Int32 = StringToInt(idxs[pos], -1);
          p2.meshIdx = 100000 + rimIdx;
          p2.meshPath = NCC_CrossData.GetRimMeshPath(rimIdx);
          p2.meshApp = NCC_BareAppData.Fix(p2.meshPath, app);
          let original: NCC_OrigCompState = Deref(states)[c];
          if !original.wasEnabled || !NCC_PartsEngine.SameFactoryMesh(original, p2.meshPath)
            || NotEquals(NameToString(original.meshApp), p2.meshApp) { sameRim = false; }
          ArrayPush(it.patches, p2);
          let hid2: Bool = false;
          if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, Deref(comps)[c], hid2), p2.meshPath) { allOn = false; }
        }
        c += 1;
      }

      if sameRim { return; }
      for centre in Deref(centres) {
        let capPatch: NCC_PartPatch;
        capPatch.compName = centre;
        capPatch.meshIdx = -2;
        capPatch.showOnly = split;
        capPatch.hideComp = !split;
        if !split { capPatch.meshIdx = -1; }
        ArrayPush(it.patches, capPatch);
      }
      it.installed = allOn;
      let peer: String = NCC_CrossParts.RimPeer(it.id);
      if NotEquals(peer, "") {
        for group in famItems {
          for prior in group.children {
            if Equals(prior.id, peer) && Equals(prior.ownedKey, it.ownedKey) {

              if allOn {
                prior.installed = true;
                prior.patches = it.patches;
              }
              return;
            }
          }
        }
      }

      let fi: Int32 = -1;
      let j: Int32 = 0;
      while j < ArraySize(families) { if Equals(families[j], rtype) { fi = j; } j += 1; }
      if fi < 0 {
        let tab: ref<NCC_MenuItem> = new NCC_MenuItem();
        let tidTmp: String = StrLower(rtype);
        let tid1: String = StrReplaceAll(tidTmp, " & ", "_");
        let tid2: String = StrReplaceAll(tid1, " ", "_");
        let tid3: String = StrReplaceAll(tid2, "-", "_");
        tab.id = "xrim_tab_" + tid3;
        tab.label = rtype;
        tab.kind = NCC_ItemKind.Submenu;
        tab.camPreset = NCC_CamPreset.Wheels;
        ArrayPush(families, rtype);
        ArrayPush(famItems, tab);
        fi = ArraySize(famItems) - 1;
      }
      ArrayPush(famItems[fi].children, it);
      }

  public static func BuildSteeringMenu(recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                                       const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let stock: NCC_OrigCompState;
    let has: Bool = false;
    for o in Deref(origs) {

      let ln: String = StrLower(o.compName);
      let isWheel: Bool = Equals(ln, "steering_wheel");
      let isAlt: Bool = !isWheel && !StrContains(ln, "shadow") && !StrContains(ln, "sticker")
        && (StrBeginsWith(ln, "steering_wheel_") || StrBeginsWith(ln, "stwheel_") || StrEndsWith(ln, "__ext01_stwheel_01"));
      if (isWheel || (isAlt && !has)) && !o.wasEmpty { stock = o; has = true; }
    }
    if !has { return null; }
    let facFitId: String = NCC_SteerFit.IdOfStock(stock);
    if Equals(facFitId, "") { return null; }
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "xsteer";
    root.label = "Steering Wheel";
    root.desc = "Every steering wheel in Night City fits this column. Pick the one you want to hold.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Interior;

    let hid0: Bool = false;
    let cur: String = NCC_PartsEngine.GetSavedPartPath(saved, stock.compName, hid0);
    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "xsteer_factory";
    fac.label = "Factory Wheel";
    fac.sub = "As the car came";
    fac.kind = NCC_ItemKind.PartSwap;
    fac.camPreset = NCC_CamPreset.Interior;
    fac.isStock = true;
    let fp: NCC_PartPatch;
    fp.compName = stock.compName;
    fp.meshIdx = -1;
    fp.meshPath = stock.meshPath;
    fp.meshApp = NameToString(stock.meshApp);
    fp.restoreFactory = true;
    ArrayPush(fac.patches, fp);
    fac.installed = Equals(cur, "");

    let tabs: array<ref<NCC_MenuItem>>;
    let names: array<String>;
    let ftab: ref<NCC_MenuItem> = new NCC_MenuItem();
    ftab.id = "xsteer_tab_factory";
    ftab.label = "Factory";
    ftab.kind = NCC_ItemKind.Submenu;
    ftab.camPreset = NCC_CamPreset.Interior;
    ArrayPush(ftab.children, fac);
    ArrayPush(root.children, ftab);

    let srows: array<String> = NCC_CrossData.GetSteeringRows();
    let ri: Int32 = -1;
    for row in srows {
      ri += 1;
      let path: String = NCC_CrossParts.Field(row, 3);

      if NotEquals(path, "") && !NCC_PartsEngine.SameFactoryMesh(stock, path) && !NCC_SteerFit.IsBlockedId(facFitId, path) {
      let family: String = NCC_CrossParts.Field(row, 2);
      let finishes: array<String> = StrSplit(NCC_CrossParts.Field(row, 4), ";");
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "xsteer_" + NCC_CrossParts.Field(row, 0);
      it.label = NCC_CrossParts.Field(row, 1);
      it.sub = family + " wheel";
      it.desc = "A " + StrLower(family) + " wheel, set on this column where your hands rest (rim depth, rake and size matched).";
      it.kind = NCC_ItemKind.PartSwap;
      it.camPreset = NCC_CamPreset.Interior;
      it.price = NCC_Pricing.Round50(1800.0 * tier);
      it.ownedKey = "xsteer|" + path;
      let p: NCC_PartPatch;
      p.compName = stock.compName;
      p.meshIdx = 200000 + ri;
      p.meshPath = path;
      p.meshApp = ArraySize(finishes) > 0 ? finishes[0] : "default";

      if Equals(NCC_CrossParts.Field(row, 0), "S048") { p.chunkMask = 18446744073709551615ul; }
      ArrayPush(it.patches, p);
      it.installed = Equals(cur, path);
      let fi: Int32 = -1;
      let j: Int32 = 0;
      while j < ArraySize(names) { if Equals(names[j], family) { fi = j; } j += 1; }
      if fi < 0 {
        let tab: ref<NCC_MenuItem> = new NCC_MenuItem();
        tab.id = "xsteer_tab_" + StrLower(StrReplaceAll(family, " ", "_"));
        tab.label = family;
        tab.kind = NCC_ItemKind.Submenu;
        tab.camPreset = NCC_CamPreset.Interior;
        ArrayPush(names, family);
        ArrayPush(tabs, tab);
        fi = ArraySize(tabs) - 1;
      }
      ArrayPush(tabs[fi].children, it);
      }
    }
    if ArraySize(tabs) == 0 { return null; }
    for t in tabs { ArrayPush(root.children, t); }
    let nOffered: Int32 = 0;
    for ct in tabs { nOffered += ArraySize(ct.children); }
    root.sub = IntToString(nOffered) + " wheels";
    return root;
  }

  private static func OrigApp(const origs: script_ref<array<NCC_OrigCompState>>, comp: String) -> String {
    for o in Deref(origs) { if Equals(o.compName, comp) { return NameToString(o.meshApp); } }
    return "";
  }

  private static func UphRowFits(veh: wref<VehicleObject>, row: String) -> Bool {
    let path: String = NCC_CrossParts.Field(row, 2);
    if Equals(path, "") { return true; }
    let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, NCC_CrossParts.Field(row, 1));
    if h == 0ul { return false; }
    return h == ResRef.GetHash(ResRef.FromString(path));
  }

  private static func TrimKey(h: Uint64, app: String) -> String {
    switch h {
      case 5393375268994781681ul:
        if Equals(app, "targa_02") { return "default"; }
        break;
      case 10465487313677541489ul:
        if Equals(app, "default") { return "aldecados_01"; }
        break;
      case 13470794055856352899ul:
        if Equals(app, "default") { return "aldecados_01"; }
        break;
      case 12940046584009736755ul:
        if Equals(app, "poor_01") { return "default"; }
        break;
      case 18210200672961854058ul:
        if Equals(app, "poor_02") || Equals(app, "poor_03") || Equals(app, "suburban_02") || Equals(app, "suburban_06") || Equals(app, "tap_tap") { return "default"; }
        if Equals(app, "poor_04") || Equals(app, "suburban_04") || Equals(app, "suburban_07") || Equals(app, "urban_04") { return "poor_01"; }
        if Equals(app, "urban_03") { return "suburban_01"; }
        if Equals(app, "urban_05") || Equals(app, "urban_06") { return "urban_01"; }
        break;
      case 153435883537075298ul:
        if Equals(app, "poor_02") { return "default"; }
        if Equals(app, "poor_04") || Equals(app, "suburban_04") || Equals(app, "suburban_07") || Equals(app, "urban_04") { return "poor_01"; }
        if Equals(app, "urban_03") { return "suburban_01"; }
        if Equals(app, "suburban_06") || Equals(app, "tap_tap") { return "suburban_02"; }
        if Equals(app, "urban_05") || Equals(app, "urban_06") { return "urban_01"; }
        break;
      case 534013370903107518ul:
        if Equals(app, "poor_05") || Equals(app, "poor_primer_black") { return "jake_estevez"; }
        if Equals(app, "poor_04") { return "poor_01"; }
        if Equals(app, "suburban_04a") || Equals(app, "suburban_04b") || Equals(app, "suburban_05") || Equals(app, "suburban_06") { return "suburban_01"; }
        if Equals(app, "suburban_03") { return "suburban_02"; }
        break;
      case 15192299373708717990ul:
        if Equals(app, "poor_05") || Equals(app, "poor_primer_black") { return "jake_estevez"; }
        if Equals(app, "poor_04") { return "poor_01"; }
        if Equals(app, "suburban_04a") || Equals(app, "suburban_04b") || Equals(app, "suburban_05") || Equals(app, "suburban_06") { return "suburban_01"; }
        if Equals(app, "suburban_03") { return "suburban_02"; }
        break;
      case 451146155055563430ul:
        if Equals(app, "poor_02") { return "poor_01"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_10") { return "urban_09"; }
        break;
      case 6324474246850004023ul:
        if Equals(app, "poor_02") { return "poor_01"; }
        if Equals(app, "poor_08") { return "poor_07"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_10") { return "urban_09"; }
        break;
      case 10757531069387690947ul:
        if Equals(app, "poor_02") { return "poor_01"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_10") { return "urban_09"; }
        break;
      case 6998513009248432893ul:
        if Equals(app, "poor_02") { return "poor_01"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_10") { return "urban_09"; }
        break;
      case 12672597866476443614ul:
        if Equals(app, "poor_02") { return "poor_01"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_10") { return "urban_09"; }
        break;
      case 9452634622791286482ul:
        if Equals(app, "galena_gt_02") || Equals(app, "q000") || Equals(app, "suburban_01") || Equals(app, "suburban_02") || Equals(app, "suburban_03") || Equals(app, "suburban_04") || Equals(app, "suburban_05") || Equals(app, "suburban_06") || Equals(app, "suburban_07") || Equals(app, "urban_01") || Equals(app, "urban_03") || Equals(app, "urban_05") || Equals(app, "voodoo_01") { return "deathrace_01"; }
        if Equals(app, "industrial_02") || Equals(app, "industrial_04") || Equals(app, "industrial_05") || Equals(app, "industrial_06") || Equals(app, "poor_06") || Equals(app, "poor_07") { return "industrial_01"; }
        if Equals(app, "poor_01") || Equals(app, "poor_02") || Equals(app, "poor_03") || Equals(app, "poor_05") { return "industrial_03"; }
        if Equals(app, "urban_04") || Equals(app, "urban_06") || Equals(app, "urban_07") { return "urban_02"; }
        break;
      case 17701198038108268762ul:
        if Equals(app, "galena_gt_02") || Equals(app, "q000") || Equals(app, "suburban_01") || Equals(app, "suburban_02") || Equals(app, "suburban_03") || Equals(app, "suburban_04") || Equals(app, "suburban_05") || Equals(app, "suburban_06") || Equals(app, "suburban_07") || Equals(app, "urban_01") || Equals(app, "urban_03") || Equals(app, "urban_05") || Equals(app, "voodoo_01") { return "deathrace_01"; }
        if Equals(app, "industrial_02") || Equals(app, "industrial_04") || Equals(app, "industrial_05") || Equals(app, "industrial_06") || Equals(app, "poor_06") || Equals(app, "poor_07") { return "industrial_01"; }
        if Equals(app, "poor_01") || Equals(app, "poor_02") || Equals(app, "poor_03") || Equals(app, "poor_05") { return "industrial_03"; }
        if Equals(app, "urban_04") || Equals(app, "urban_06") || Equals(app, "urban_07") { return "urban_02"; }
        break;
      case 738985534815992928ul:
        if Equals(app, "max_tac_01") { return "default"; }
        break;
      case 10960790793235566178ul:
        if Equals(app, "poor_02") || Equals(app, "poor_03") { return "poor_01"; }
        if Equals(app, "suburban_03") { return "suburban_02"; }
        if Equals(app, "urban_02") || Equals(app, "urban_03") { return "urban_01"; }
        break;
      case 1532982750697012390ul:
        if Equals(app, "suburban_02") || Equals(app, "suburban_03") { return "default"; }
        if Equals(app, "poor_02") || Equals(app, "poor_03") { return "poor_01"; }
        if Equals(app, "urban_02") || Equals(app, "urban_03") { return "urban_01"; }
        break;
      case 10110836307376216040ul:
        if Equals(app, "poor_02") || Equals(app, "poor_03") { return "poor_01"; }
        if Equals(app, "suburban_03") { return "suburban_02"; }
        if Equals(app, "urban_02") || Equals(app, "urban_03") { return "urban_01"; }
        break;
      case 5002399011213726660ul:
        if Equals(app, "suburban_02") || Equals(app, "suburban_03") { return "default"; }
        if Equals(app, "poor_02") || Equals(app, "poor_03") { return "poor_01"; }
        if Equals(app, "urban_02") || Equals(app, "urban_03") { return "urban_01"; }
        break;
      case 17458274755457440009ul:
        if Equals(app, "clean_02_yellow") || Equals(app, "clean_03_grey") || Equals(app, "clean_04_black") || Equals(app, "clean_05_blue") || Equals(app, "default") || Equals(app, "poor_01_red") || Equals(app, "poor_02_grey") || Equals(app, "poor_03_yellow") || Equals(app, "poor_04_black") || Equals(app, "poor_05_blue") { return "clean_01_red"; }
        break;
      case 10013456013635264329ul:
        if Equals(app, "mr_hands_01") { return "default"; }
        break;
      case 14192536662805707527ul:
        if Equals(app, "urban_01") { return "default"; }
        break;
      case 13994056877663702595ul:
        if Equals(app, "mr_hands_01") { return "default"; }
        break;
      case 2878769565744255630ul:
        if Equals(app, "poor_02") { return "poor_01"; }
        if Equals(app, "poor_04") { return "poor_03"; }
        if Equals(app, "poor_10") { return "poor_09"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "suburban_08") { return "suburban_07"; }
        if Equals(app, "urban_02") { return "urban_01"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        break;
      case 16953867103182477910ul:
        if Equals(app, "poor_02") { return "poor_01"; }
        if Equals(app, "poor_04") { return "poor_03"; }
        if Equals(app, "poor_06") { return "poor_05"; }
        if Equals(app, "poor_08") { return "poor_07"; }
        if Equals(app, "poor_10") { return "poor_09"; }
        if Equals(app, "suburban_02") { return "suburban_01"; }
        if Equals(app, "suburban_04") { return "suburban_03"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "suburban_08") { return "suburban_07"; }
        if Equals(app, "urban_02") { return "urban_01"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_08") { return "urban_07"; }
        break;
      case 13035892109718877518ul:
        if Equals(app, "poor_02") || Equals(app, "poor_03") { return "poor_01"; }
        if Equals(app, "poor_05") || Equals(app, "poor_06") { return "poor_04"; }
        if Equals(app, "poor_08") || Equals(app, "poor_09") { return "poor_07"; }
        if Equals(app, "poor_11") || Equals(app, "poor_12") { return "poor_10"; }
        if Equals(app, "poor_14") || Equals(app, "poor_15") { return "poor_13"; }
        if Equals(app, "suburban_02") { return "suburban_01"; }
        if Equals(app, "suburban_04") { return "suburban_03"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "suburban_08") { return "suburban_07"; }
        if Equals(app, "suburban_10") { return "suburban_09"; }
        if Equals(app, "urban_02") { return "urban_01"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_08") { return "urban_07"; }
        if Equals(app, "urban_10") { return "urban_09"; }
        break;
      case 6149739942476575254ul:
        if Equals(app, "poor_02") || Equals(app, "poor_03") { return "poor_01"; }
        if Equals(app, "poor_05") || Equals(app, "poor_06") { return "poor_04"; }
        if Equals(app, "poor_08") || Equals(app, "poor_09") { return "poor_07"; }
        if Equals(app, "poor_11") || Equals(app, "poor_12") { return "poor_10"; }
        if Equals(app, "poor_14") || Equals(app, "poor_15") { return "poor_13"; }
        if Equals(app, "suburban_02") { return "suburban_01"; }
        if Equals(app, "suburban_04") { return "suburban_03"; }
        if Equals(app, "suburban_06") { return "suburban_05"; }
        if Equals(app, "suburban_08") { return "suburban_07"; }
        if Equals(app, "suburban_10") { return "suburban_09"; }
        if Equals(app, "urban_02") { return "urban_01"; }
        if Equals(app, "urban_04") { return "urban_03"; }
        if Equals(app, "urban_06") { return "urban_05"; }
        if Equals(app, "urban_08") { return "urban_07"; }
        if Equals(app, "urban_10") { return "urban_09"; }
        break;
      case 13748048783919060801ul:
        if Equals(app, "default") || Equals(app, "valentinos_01") || Equals(app, "valentinos_02") { return "combat_cab_01"; }
        break;
      case 15444563453076775745ul:
        if Equals(app, "urban_02") { return "urban_01"; }
        break;
      case 4989348328536605811ul:
        if Equals(app, "poor_02") || Equals(app, "poor_03") { return "poor_01"; }
        if Equals(app, "poor_05") || Equals(app, "poor_06") { return "poor_04"; }
        if Equals(app, "poor_08") || Equals(app, "poor_09") { return "poor_07"; }
        if Equals(app, "poor_11") || Equals(app, "poor_12") { return "poor_10"; }
        if Equals(app, "poor_14") || Equals(app, "poor_15") { return "poor_13"; }
        break;
      case 5538285916716455325ul:
        if Equals(app, "clean_02_yellow") || Equals(app, "clean_03_grey") || Equals(app, "clean_04_black") || Equals(app, "clean_05_blue") || Equals(app, "default") || Equals(app, "poor_01_red") || Equals(app, "poor_02_grey") || Equals(app, "poor_03_yellow") || Equals(app, "poor_04_black") || Equals(app, "poor_05_blue") { return "clean_01_red"; }
        break;
    }
    return app;
  }

  public static func UniqueTrim(veh: wref<VehicleObject>, menu: ref<NCC_MenuItem>,
      const saved: script_ref<NCC_SavedCar>) -> Bool {
    if !IsDefined(menu) || ArraySize(menu.children) == 0 { return false; }
    let factory: ref<NCC_MenuItem> = menu.children[0];
    if !factory.isStock { return true; }
    let hashes: array<Uint64>;
    let originals: array<String>;
    for patch in factory.patches {
      let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, patch.compName);
      ArrayPush(hashes, h);
      ArrayPush(originals, NCC_CrossParts.TrimKey(h, patch.meshApp));
    }
    let keep: array<ref<NCC_MenuItem>>;
    let keys: array<String>;
    let ranks: array<Int32>;
    ArrayPush(keep, factory);
    let hasBaseLayout: Bool = false;
    for opt in menu.children {
      if Equals(opt.id, "xuph_default") {
        let cabin: Bool = false;
        let seat: Bool = false;
        for m in opt.patches {
          if Equals(m.compName, "interior_01") { cabin = true; }
          if StrBeginsWith(m.compName, "seat_") { seat = true; }
        }
        hasBaseLayout = cabin && seat;
      }
    }
    for choice in menu.children {
      if !choice.isStock {
        let differs: Bool = false;
        let signature: String = "";
        let active: Bool = ArraySize(choice.patches) > 0;
        let layoutAlias: Bool = false;
        for target in choice.patches {
          let i: Int32 = 0;
          while i < ArraySize(factory.patches) && NotEquals(factory.patches[i].compName, target.compName) { i += 1; }
          let name: String = target.meshApp;
          if i < ArraySize(hashes) {
            name = NCC_CrossParts.TrimKey(hashes[i], name);
            if NotEquals(name, originals[i]) { differs = true; }

            if hasBaseLayout && hashes[i] == 738985534815992928ul && Equals(choice.id, "xuph_max_tac_01")
              && Equals(name, "default") && ArraySize(choice.patches) == 1 { layoutAlias = true; }
          } else {
            differs = true;
          }
          if NotEquals(NCC_Bodywork.SavedPaintOf(saved, target.compName), target.meshApp) { active = false; }
          signature += target.compName + "=" + name + ";";
        }
        let owned: Bool = NCC_Pricing.IsOwned(saved, choice.ownedKey);
        if differs && (!layoutAlias || owned || active) {
          let rank: Int32 = active ? 2 : (owned ? 1 : 0);
          let j: Int32 = 0;
          while j < ArraySize(keys) && NotEquals(keys[j], signature) { j += 1; }
          if j == ArraySize(keys) {
            ArrayPush(keys, signature);
            ArrayPush(keep, choice);
            ArrayPush(ranks, rank);
          } else if rank > ranks[j] {
            keep[j + 1] = choice;
            ranks[j] = rank;
          }
        }
      }
    }
    if ArraySize(keep) < 2 { return false; }
    menu.children = keep;
    menu.sub = IntToString(ArraySize(keep)) + " trims";
    let n: Int32 = 1;
    while n < ArraySize(keep) {
      let item: ref<NCC_MenuItem> = keep[n];
      if StrBeginsWith(item.id, "xuph_") { item.sub = "Trim " + IntToString(n + 1) + " / " + IntToString(ArraySize(keep)); }
      n += 1;
    }
    return true;
  }

  public static func BuildUpholsteryMenu(veh: wref<VehicleObject>, recordId: String,
                                         const origs: script_ref<array<NCC_OrigCompState>>,
                                         const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let allRows: array<String> = NCC_CrossData.GetUpholstery(NCC_PartsEngine.ModelKey(recordId));
    let rows: array<String>;
    for ar in allRows { if NCC_CrossParts.UphRowFits(veh, ar) { ArrayPush(rows, ar); } }
    if ArraySize(rows) == 0 { return null; }

    let cabinFinishes: array<String>;
    for r in rows {
      if Equals(NCC_CrossParts.Field(r, 0), "cabin") {
        for f in StrSplit(NCC_CrossParts.Field(r, 3), ";") {
          if !NCC_PartsEngine.ArrayContainsStr(cabinFinishes, f) && !NCC_PartsEngine.BurntAppearance(f) { ArrayPush(cabinFinishes, f); }
        }
      }
    }
    if ArraySize(cabinFinishes) < 2 { return null; }
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "xupholstery";
    root.label = "Upholstery";
    root.sub = IntToString(ArraySize(cabinFinishes)) + " trims  //  dash, door cards, seats, wheel";
    root.desc = "Re-trim the whole cabin in one finish: dashboard, door cards, seats and the wheel rim.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Interior;

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "xuph_factory";
    fac.label = "Factory Trim";
    fac.sub = "As the car came";
    fac.kind = NCC_ItemKind.PartPaint;
    fac.camPreset = NCC_CamPreset.Interior;
    fac.isStock = true;
    let facApps: array<String>;
    for r0 in rows {
      let k0: String = NCC_CrossParts.Field(r0, 0);
      if Equals(k0, "cabin") || Equals(k0, "seat") || Equals(k0, "armrest") || Equals(k0, "wheel") {
        let oa: String = NCC_CrossParts.OrigApp(origs, NCC_CrossParts.Field(r0, 1));
        if NotEquals(oa, "") {
          let fp: NCC_PartPatch;
          fp.compName = NCC_CrossParts.Field(r0, 1);
          fp.meshIdx = -1;
          fp.meshApp = oa;
          ArrayPush(fac.patches, fp);
          ArrayPush(facApps, oa);
        }
      }
    }
    if ArraySize(fac.patches) > 0 { ArrayPush(root.children, fac); }
    let n: Int32 = 1;
    for f in cabinFinishes {
    if !NCC_PartsEngine.ArrayContainsStr(facApps, f) {
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "xuph_" + f;
      it.label = (Equals(f, "default") ? "Base Trim" : NCC_CrossParts.Humanize(f));
      it.sub = "Trim " + IntToString(n + 1) + " / " + IntToString(ArraySize(cabinFinishes));
      it.kind = NCC_ItemKind.PartPaint;
      it.camPreset = NCC_CamPreset.Interior;
      it.price = NCC_Pricing.Round50(1200.0 * tier);
      it.ownedKey = "xuph|" + f;
      for r in rows {
        let kind: String = NCC_CrossParts.Field(r, 0);
        let rf: array<String> = StrSplit(NCC_CrossParts.Field(r, 3), ";");
        if (Equals(kind, "cabin") || Equals(kind, "seat") || Equals(kind, "armrest") || Equals(kind, "wheel"))
           && NCC_PartsEngine.ArrayContainsStr(rf, f) {
          let p: NCC_PartPatch;
          p.compName = NCC_CrossParts.Field(r, 1);
          p.meshIdx = -1;
          p.meshApp = f;
          ArrayPush(it.patches, p);
        }
      }
      if ArraySize(it.patches) > 0 { ArrayPush(root.children, it); n += 1; }
    }
    }
    return ArraySize(root.children) >= 2 ? root : null;
  }

  public static func BoltModels() -> array<String> {

    return ["quadra_type66", "quadra_turbo", "mizutani_shion", "thorton_colby_pickup", "archer_hella", "quadra_turbo_b",
            "rayfield_caliburn", "herrera_outlaw", "porsche_911turbo", "thorton_galena", "archer_quartz", "mizutani_hozuki",

            "rayfield_aerondight", "villefort_cortes", "thorton_mackinaw",

            "yaiba_semimaru", "makigai_maimai", "thorton_colby", "villefort_deleon",

            "chevalier_thrax", "villefort_columbus", "archer_bandit", "villefort_alvarado", "herrera_riptide", "quadra_sport_r7",

            "chevalier_emperor", "makigai_tanishi", "thorton_merrimac", "militech_hellhound", "militech_behemoth",
            "chevalier_centurion", "yaiba_kusanagi", "brennan_apollo",

            "chevalier_legatus", "quadra_type66_vtech", "quadra_type66_nomad",

            "mahir_supron", "arch_nemesis"];
  }
  public static func BoltModelOf(recordId: String) -> Int32 {
    let low: String = StrLower(recordId);
    let m: array<String> = NCC_CrossParts.BoltModels();

    if StrContains(low, "sportbike2_arch") { return NCC_CrossParts.BoltModelIndex("arch_nemesis"); }
    let i: Int32 = 0;
    while i < ArraySize(m) { if StrContains(low, m[i]) { return i; } i += 1; }
    return -1;
  }
  public static func BoltModelIndex(name: String) -> Int32 {
    let m: array<String> = NCC_CrossParts.BoltModels();
    let i: Int32 = 0;
    while i < ArraySize(m) { if Equals(m[i], name) { return i; } i += 1; }
    return -1;
  }
  public static func BoltOnComps() -> array<String> {
    return ["ncc_flare_fl", "ncc_flare_fr", "ncc_flare_rl", "ncc_flare_rr", "ncc_lip_f", "ncc_lip_f_std", "ncc_spoiler_duck",
            "ncc_conv_bed", "ncc_conv_bed_frame", "ncc_conv_armor_fl", "ncc_conv_armor_fr",

            "ncc_flare_box_fl", "ncc_flare_box_fr", "ncc_flare_box_rl", "ncc_flare_box_rr", "ncc_bike_bars"];
  }
  public static func BoltOnPath(idx: Int32) -> String {
    let c: array<String> = NCC_CrossParts.BoltOnComps();
    let m: array<String> = NCC_CrossParts.BoltModels();
    if idx < 0 { return ""; }
    let model: Int32 = idx / 100;
    let ci: Int32 = idx % 100;
    if model >= ArraySize(m) || ci >= ArraySize(c) { return ""; }
    return "ethan\\vanillaslots\\boltons\\" + m[model] + "\\" + c[ci] + ".mesh";
  }

  private static func FirstDrawn(veh: wref<VehicleObject>, cands: array<String>) -> String {
    for c in cands { if NCC_CrossParts.HasMesh(veh, c) { return c; } }
    return "";
  }
  private static func BoltIdx(comp: String) -> Int32 {
    let c: array<String> = NCC_CrossParts.BoltOnComps();
    let i: Int32 = 0;
    while i < ArraySize(c) { if Equals(c[i], comp) { return i; } i += 1; }
    return -1;
  }
  private static func HasMesh(veh: wref<VehicleObject>, comp: String) -> Bool {
    if !IsDefined(veh) { return false; }
    let mc: ref<MeshComponent> = veh.FindComponentByName(StringToName(comp)) as MeshComponent;
    return IsDefined(mc) && mc.IsEnabled() && ResourceAsyncRef.GetHash(mc.mesh) != 0ul;
  }
  private static func HasComp(veh: wref<VehicleObject>, comp: String) -> Bool {
    return IsDefined(veh) && IsDefined(veh.FindComponentByName(StringToName(comp)) as MeshComponent);
  }
  private static func AppOf(veh: wref<VehicleObject>, comp: String) -> String {
    let mc: ref<MeshComponent> = veh.FindComponentByName(StringToName(comp)) as MeshComponent;
    return IsDefined(mc) ? NameToString(mc.meshAppearance) : "default";
  }

  private static func PaintFor(veh: wref<VehicleObject>, comp: String, dflt: String) -> String {
    let host: String = "";
    if Equals(comp, "ncc_conv_bed_frame") { host = "body_01"; }
    if Equals(comp, "ncc_conv_armor_fl") { host = "door_fl_a"; }
    if Equals(comp, "ncc_conv_armor_fr") { host = "door_fr_a"; }
    if Equals(host, "") || !NCC_CrossParts.HasComp(veh, host) { return dflt; }
    return NCC_CrossParts.AppOf(veh, host);
  }

  private static func Kit(veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>, model: Int32, id: String,
                          title: String, desc: String, comps: array<String>, paintFrom: String, hideWhenFitted: array<String>,
                          cam: NCC_CamPreset, basePrice: Float) -> ref<NCC_MenuItem> {
    for c0 in comps { if !NCC_CrossParts.HasComp(veh, c0) { return null; } }

    if ArraySize(comps) > 0 && !NCC_CrossParts.HasMesh(veh, comps[0])
       && NCC_FitData.Blocked(recordId, NameToString(veh.GetCurrentAppearanceName()), "bolt|" + id) { return null; }
    let kit: ref<NCC_MenuItem> = new NCC_MenuItem();
    kit.id = "bolt_" + id;
    kit.label = title;
    kit.desc = desc;
    kit.kind = NCC_ItemKind.Submenu;
    kit.camPreset = cam;
    let none: ref<NCC_MenuItem> = new NCC_MenuItem();
    none.id = "bolt_" + id + "_none";
    none.label = "None";
    none.sub = "As the car came";
    none.kind = NCC_ItemKind.PartSwap;
    none.camPreset = cam;
    none.isStock = true;
    let fit: ref<NCC_MenuItem> = new NCC_MenuItem();
    fit.id = "bolt_" + id + "_fit";
    fit.label = title;
    fit.sub = "Hand-fitted, welded and painted to match";
    fit.desc = desc;
    fit.kind = NCC_ItemKind.PartSwap;
    fit.camPreset = cam;
    fit.price = NCC_Pricing.Round50(basePrice * NCC_Pricing.VehicleTierMult(recordId));
    fit.ownedKey = "bolt|" + id;
    let app: String = NCC_CrossParts.HasComp(veh, paintFrom) ? NCC_CrossParts.AppOf(veh, paintFrom) : "default";
    let allOn: Bool = true;
    for c in comps {
      let bi: Int32 = NCC_CrossParts.BoltIdx(c);
      let p: NCC_PartPatch;
      p.compName = c;
      p.meshIdx = 300000 + model * 100 + bi;
      p.meshPath = NCC_CrossParts.BoltOnPath(model * 100 + bi);

      p.meshApp = NCC_CrossParts.PaintFor(veh, c, app);
      ArrayPush(fit.patches, p);
      let n: NCC_PartPatch;
      n.compName = c;
      n.meshIdx = -1;
      n.meshPath = "";
      n.hideComp = true;
      ArrayPush(none.patches, n);
      let hid: Bool = false;
      if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, c, hid), p.meshPath) { allOn = false; }
    }
    for h in hideWhenFitted {
      if NCC_CrossParts.HasComp(veh, h) {
        let hp: NCC_PartPatch;
        hp.compName = h;
        hp.meshIdx = -1;
        hp.hideComp = true;
        ArrayPush(fit.patches, hp);
        let sp: NCC_PartPatch;
        sp.compName = h;
        sp.meshIdx = -2;
        sp.showOnly = true;
        ArrayPush(none.patches, sp);
      }
    }
    fit.installed = allOn;
    none.installed = !allOn;
    ArrayPush(kit.children, none);
    ArrayPush(kit.children, fit);
    kit.sub = allOn ? "Fitted" : "Not fitted";
    return kit;
  }

  public static func BuildBoltOnsMenu(veh: wref<VehicleObject>, recordId: String,
                                      const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let anySlot: Bool = false;
    for c0 in NCC_CrossParts.BoltOnComps() { if NCC_CrossParts.HasComp(veh, c0) { anySlot = true; } }
    if !anySlot { return null; }
    let model: Int32 = NCC_CrossParts.BoltModelOf(recordId);
    if model < 0 { return null; }
    if model == 1 && NCC_CrossParts.HasMesh(veh, "body_02") { model = 5; }

    if model == 0 {
      let lowRec: String = StrLower(recordId);
      let app: String = StrLower(NameToString(veh.GetCurrentAppearanceName()));
      if StrContains(lowRec, "avenger") || StrBeginsWith(app, "quadra_type66_vtech") {
        model = NCC_CrossParts.BoltModelIndex("quadra_type66_vtech");
      } else {
        if StrContains(lowRec, "nomad") || StrBeginsWith(app, "quadra_type66_nomad") {
          model = NCC_CrossParts.BoltModelIndex("quadra_type66_nomad");
        }
      }
    }
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "boltons";
    root.label = "Bolt-On Kits";
    root.desc = "Shop-built parts: flares, splitters and spoilers cut, welded and painted in this garage.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;
    let none: array<String>;
    let body: String = NCC_CrossParts.FirstDrawn(veh, ["body_01", "body_01_a", "body_a", "body", "body_02"]);
    if model == 5 { body = "body_02"; }

    let fl: array<String>;
    for c1 in ["ncc_flare_fl", "ncc_flare_fr", "ncc_flare_rl", "ncc_flare_rr"] { if NCC_CrossParts.HasComp(veh, c1) { ArrayPush(fl, c1); } }
    let flb: array<String>;
    for c2 in ["ncc_flare_box_fl", "ncc_flare_box_fr", "ncc_flare_box_rl", "ncc_flare_box_rr"] { if NCC_CrossParts.HasComp(veh, c2) { ArrayPush(flb, c2); } }
    let k: ref<NCC_MenuItem>;
    if ArraySize(fl) > 0 {
      let where: String = ArraySize(fl) == 4 ? "all four wheels" : (StrContains(fl[0], "_f") ? "the front arches" : "the rear arches");
      k = NCC_CrossParts.Kit(veh, recordId, saved, model, "flares", ArraySize(fl) == 4 ? "NCC Riveted Over-Fenders" : "NCC Riveted Flares",
        "Bolt-on arch flares over " + where + ", riveted to the body and painted in the car's colour.",
        fl, body, flb, NCC_CamPreset.Wheels, ArraySize(fl) == 4 ? 6500.0 : 4000.0);
    }
    if IsDefined(k) { ArrayPush(root.children, k); }
    if ArraySize(flb) > 0 {

      let kb: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "flares_box", "NCC Box Flares",
        "Squared-off steel box flares, welded over the arches and painted in the car's colour.", flb, body, fl,
        NCC_CamPreset.Wheels, ArraySize(flb) == 4 ? 7200.0 : 4400.0);
      if IsDefined(kb) { ArrayPush(root.children, kb); }
    }
    let bikeHost: String = NCC_CrossParts.FirstDrawn(veh, ["v_sportbike1_yaiba_kusanagi__ext01_body_011080", "v_sportbike3_brennan_apollo__ext01_body_a_01", "body_01", "body_a_01", "body"]);
    if NCC_CrossParts.HasComp(veh, "ncc_bike_bars") {
      let none3: array<String>;
      let bars: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "bars", "NCC Crash Bars",
        "Tubular crash bars bolted to the frame. They take the first hit so the fairing doesn't.", ["ncc_bike_bars"], bikeHost, none3,
        NCC_CamPreset.Side, 2400.0);
      if IsDefined(bars) { ArrayPush(root.children, bars); }
    }
    if model == 0 {

      if NCC_CrossParts.HasMesh(veh, "bumper_f_deathrace_03") {
        let bull: array<String> = ["bumper_f_deathrace_04"];
        let l1: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "lip", "NCC Deathrace Splitter",
          "A low splitter under the nose. The bull bar comes off to make room.", ["ncc_lip_f"], "bumper_f_deathrace_03", bull,
          NCC_CamPreset.Front, 3200.0);
        if IsDefined(l1) { ArrayPush(root.children, l1); }
      } else {
        if NCC_CrossParts.HasMesh(veh, "bumper_f_02") || NCC_CrossParts.HasMesh(veh, "bumper_f_01") {
          let l2: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "lip_std", "NCC Street Splitter",
            "A low splitter under the nose, bolted to the bumper.", ["ncc_lip_f_std"], "bumper_f_02", none,
            NCC_CamPreset.Front, 3200.0);
          if IsDefined(l2) { ArrayPush(root.children, l2); }
        }
      }
    } else {
      let bump: String = NCC_CrossParts.FirstDrawn(veh, ["bumper_f_01", "bumper_f_a", "bumper_f", "bumper_f_02", "bumper_f_a_01",
                                                          "bumper_front", "bumper_f_01_a", "bumper_a_01", "bumper_01"]);

      if Equals(bump, "") && NCC_CrossParts.HasComp(veh, "ncc_lip_f") { bump = body; }
      if NotEquals(bump, "") {
        let l3: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "lip", "NCC Street Splitter",
          "A low splitter under the nose, bolted to the bumper.", ["ncc_lip_f"], bump, none, NCC_CamPreset.Front, 3200.0);
        if IsDefined(l3) { ArrayPush(root.children, l3); }
      }
    }
    let trunk: String = NCC_CrossParts.FirstDrawn(veh, ["trunk_a", "trunk_01", "trunk", "trunk_01_a", "trunk_a_01", "trunk_b"]);
    if Equals(trunk, "") && NCC_CrossParts.HasComp(veh, "ncc_spoiler_duck") { trunk = body; }
    if NotEquals(trunk, "") && NCC_CrossParts.HasComp(veh, "ncc_spoiler_duck") {
      let d: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "duck", "NCC Ducktail",
        "A raised ducktail welded onto the trunk lid edge.", ["ncc_spoiler_duck"], trunk, none, NCC_CamPreset.Spoiler, 2800.0);
      if IsDefined(d) { ArrayPush(root.children, d); }
    }
    if model == 0 {

      if NCC_CrossParts.HasMesh(veh, "trunk_a") {
        let hideBed: array<String> = ["trunk_a", "trunk_a_shadow", "trunk_lights_l_01", "ncc_spoiler_duck"];
        let bed: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "conv_bed", "Badlands Bed Conversion",
          "The trunk comes out and a Colby pickup bed goes in on a welded steel adapter frame. Ugly, honest, Badlands-legal.",
          ["ncc_conv_bed", "ncc_conv_bed_frame"], "trunk_a", hideBed, NCC_CamPreset.Rear, 14500.0);
        if IsDefined(bed) { ArrayPush(root.children, bed); }
      }
      let none2: array<String>;
      let arm: ref<NCC_MenuItem> = NCC_CrossParts.Kit(veh, recordId, saved, model, "conv_armor", "Nomad Door Armour",
        "Colby Nomad armour slabs welded and bolted onto both doors.", ["ncc_conv_armor_fl", "ncc_conv_armor_fr"], "",
        none2, NCC_CamPreset.Side, 9800.0);
      if IsDefined(arm) { ArrayPush(root.children, arm); }
    }
    if ArraySize(root.children) == 0 { return null; }
    root.sub = IntToString(ArraySize(root.children)) + " kits";
    return root;
  }
}
