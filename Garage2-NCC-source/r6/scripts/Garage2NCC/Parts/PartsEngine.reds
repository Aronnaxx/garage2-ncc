module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_CatalogLookEntry {
  public let lookLabel: String;
  public let skinApp: String;
  public let compNames: array<String>;
  public let meshIdxs: array<Int32>;
  public let meshPaths: array<String>;
  public let meshApps: array<String>;
  public let cats: array<String>;
  public let masks: array<Uint64>;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_PartsEngine {

  public static func ModelKey(recordId: String) -> String {
    let id: String = recordId;
    if !StrBeginsWith(StrLower(id), "vehicle.") { id = "Vehicle." + id; }
    let rec: ref<Vehicle_Record> = TweakDBInterface.GetVehicleRecord(TDBID.Create(id));
    if IsDefined(rec) {
      let exact: String = NCC_TemplateKeys.Lookup(ResRef.GetHash(rec.EntityTemplatePath()));
      if NotEquals(exact, "") { return exact; }
    }
    let k: String = NCC_PartsEngine.NameKey(recordId);
    if NotEquals(NCC_BodyworkData.ZoneRows(k), "") { return k; }

    let tk: String = NCC_PartsEngine.TemplateKeyOf(rec);
    if NotEquals(tk, "") && NotEquals(NCC_BodyworkData.ZoneRows(tk), "") { return tk; }
    if StrBeginsWith(k, "v_") { return k; }
    let low: String = StrLower(recordId);
    let inName: String = NCC_PartsEngine.KeyIn(low);
    if NotEquals(inName, "") { return inName; }
    if NotEquals(tk, "") { return tk; }
    let wk: String = NCC_PartsEngine.WordsKey(low);
    return NotEquals(wk, "") ? wk : k;
  }

  public static func WordsKey(low: String) -> String {
    let w: array<String> = StrSplit(StrReplaceAll(low, ".", "_"), "_");
    let t: array<String> = ["outlaw=v_sport1_herrera_outlaw", "riptide=v_sport1_herrera_riptide", "r7=v_sport1_quadra_sport",
      "aerondight=v_sport1_rayfield_aerondight", "caliburn=v_sport1_rayfield_caliburn", "semimaru=v_sport1_yaiba_semimaru",
      "shion=v_sport2_mizutani_shion", "911turbo=v_sport2_porsche_911turbo", "type66=v_sport2_quadra_type66",
      "alvarado=v_sport2_villefort_alvarado", "deleon=v_sport2_villefort_deleon", "kusanagi=v_sportbike1_yaiba_kusanagi",
      "muramasa=v_sportbike1_yaiba_muramasa", "supron=v_standard25_mahir_supron", "merrimac=v_standard25_thorton_merrimac",
      "columbus=v_standard25_villefort_columbus", "bandit=v_standard2_archer_bandit", "hella=v_standard2_archer_hella",
      "quartz=v_standard2_archer_quartz", "thrax=v_standard2_chevalier_thrax", "maimai=v_standard2_makigai_maimai",
      "hozuki=v_standard2_mizutani_hozuki", "galena=v_standard2_thorton_galena", "cortes=v_standard2_villefort_cortes",
      "emperor=v_standard3_chevalier_emperor", "tanishi=v_standard3_makigai_tanishi", "hellhound=v_standard3_militech_hellhound",
      "mackinaw=v_standard3_thorton_mackinaw", "legatus=v_utility4_chevalier_legatus"];
    let i: Int32 = 0;
    while i < ArraySize(t) {
      let kv: array<String> = StrSplit(t[i], "=");
      if ArrayContains(w, kv[0]) { return kv[1]; }
      i += 1;
    }
    if ArrayContains(w, "colby") { return ArrayContains(w, "pickup") ? "v_standard25_thorton_colby" : "v_standard2_thorton_colby"; }
    if ArrayContains(w, "turbo") && ArrayContains(w, "quadra") { return "v_sport1_quadra_turbo"; }
    return "";
  }

  public static func KeyIn(text: String) -> String {
    let w: array<String> = StrSplit(text, "_");
    let n: Int32 = ArraySize(w);
    let i: Int32 = 0;
    while i + 3 < n {
      let a: String = w[i];
      let b: String = w[i + 1];
      if (Equals(a, "v") || StrEndsWith(a, ".v")) && (StrBeginsWith(b, "sport") || StrBeginsWith(b, "standard") || StrBeginsWith(b, "utility")) {
        let c: String = w[i + 2];
        let d: String = w[i + 3];
        return "v_" + b + "_" + c + "_" + d;
      }
      i += 1;
    }
    return "";
  }

  private static func TemplateKeyOf(rec: ref<Vehicle_Record>) -> String {
    if !IsDefined(rec) { return ""; }
    let path: String = StrLower(ResRef.ToString(rec.EntityTemplatePath()));
    let norm: String = StrReplaceAll(path, "/", "\\");
    let segs: array<String> = StrSplit(norm, "\\");
    let i: Int32 = ArraySize(segs) - 1;
    while i >= 0 {
      let seg: String = segs[i];
      if StrBeginsWith(seg, "v_") {
        let key: String = NCC_PartsEngine.KeyIn(seg);
        if NotEquals(key, "") { return key; }
      }
      i -= 1;
    }
    return "";
  }

  public static func NameKey(recordId: String) -> String {
    let s: String = StrLower(recordId);
    if StrBeginsWith(s, "vehicle.") {
      s = StrRight(s, StrLen(s) - 8);
    }
    let parts: array<String> = StrSplit(s, "_");
    let clean: array<String>;
    let i: Int32 = 0;
    while i < ArraySize(parts) {
      if NotEquals(parts[i], "") {
        ArrayPush(clean, parts[i]);
      }
      i += 1;
    }
    if ArraySize(clean) >= 4 {
      return clean[0] + "_" + clean[1] + "_" + clean[2] + "_" + clean[3];
    }
    return s;
  }

  public static func RecordIdOf(veh: wref<VehicleObject>) -> String {
    if !IsDefined(veh) { return ""; }
    return TDBID.ToStringDEBUG(veh.GetRecordID());
  }

  public static func DisplayNameOf(veh: wref<VehicleObject>) -> String {
    if !IsDefined(veh) { return "VEHICLE"; }
    let rec: wref<Vehicle_Record> = veh.GetRecord();
    if IsDefined(rec) {
      let uiData: wref<VehicleUIData_Record> = rec.VehicleUIData();
      let loc: String = GetLocalizedTextByKey(rec.DisplayName());
      if NotEquals(loc, "") && !StrBeginsWith(loc, "LocKey#") {
        return loc;
      }
    }
    let s: String = NCC_PartsEngine.RecordIdOf(veh);
    return StrReplaceAll(StrReplaceAll(s, "Vehicle.", ""), "_", " ");
  }

  public static func Categorise(compName: String) -> String {
    let n: String = StrLower(compName);
    if StrContains(n, "shadow") || StrContains(n, "proxy") || StrContains(n, "_sh_") || StrEndsWith(n, "_sh") || StrContains(n, "_lod") || StrContains(n, "destr") {
      return "shadow";
    }
    if StrContains(n, "sticker") || StrContains(n, "stikcers") || StrContains(n, "decal") || StrContains(n, "graffiti") || StrContains(n, "livery") || StrContains(n, "emblem") || StrContains(n, "vinyl")
       || StrContains(n, "stripe") || StrContains(n, "_number") {
      return "stickers";
    }
    if StrContains(n, "stwheel") { return "interior"; }
    if (StrContains(n, "wheel") || StrContains(n, "tire") || StrContains(n, "tyre") || StrContains(n, "rim") || StrContains(n, "hubcap") || StrContains(n, "caliper") || StrContains(n, "brake_disc")) && !StrContains(n, "steering") {
      return "wheels";
    }
    if StrContains(n, "window") || StrContains(n, "glass") || StrContains(n, "windshield") || StrContains(n, "windscreen") {
      return "windows";
    }

    if StrContains(n, "interior_trunk") { return "interior"; }
    if StrContains(n, "roofhatch") { return "roof"; }
    if StrContains(n, "hood") || StrContains(n, "bonnet") { return "bonnet"; }
    if StrContains(n, "bumper") { return "bumpers"; }
    if StrContains(n, "door") { return "doors"; }
    if StrContains(n, "trunk") || StrContains(n, "boot") || StrContains(n, "tailgate") || StrContains(n, "hatch") { return "boot"; }
    if StrContains(n, "spoiler") || StrContains(n, "wing") || StrContains(n, "diffuser") || StrContains(n, "splitter") || StrContains(n, "skirt") || StrContains(n, "fender") || StrContains(n, "flare") { return "aero"; }
    if StrContains(n, "mirror") { return "mirrors"; }
    if StrContains(n, "light") || StrContains(n, "lamp") || StrContains(n, "headlight") || StrContains(n, "taillight") || StrContains(n, "neon") { return "lights"; }
    if StrContains(n, "license") || StrContains(n, "licence") || StrContains(n, "plate") { return "plates"; }
    if StrContains(n, "fuel") { return "fuel"; }
    if StrContains(n, "engine") || StrContains(n, "exhaust") || StrContains(n, "muffler") || StrContains(n, "intake") || StrContains(n, "turbo") { return "engine"; }
    if StrContains(n, "interior") || StrContains(n, "seat") || StrContains(n, "steering") || StrContains(n, "dashboard") || StrContains(n, "dash") || StrContains(n, "cockpit") || StrContains(n, "console") || StrContains(n, "int_") { return "interior"; }
    if StrContains(n, "roof") || StrContains(n, "frame") || StrContains(n, "chassis") || StrContains(n, "cage") || StrContains(n, "rack") { return "roof"; }
    if StrContains(n, "body") || StrContains(n, "base") || StrContains(n, "exterior") || StrContains(n, "ext_") || StrContains(n, "shell") { return "body"; }
    return "other";
  }

  public static func IsFrontBumper(compName: String) -> Bool {
    let n: String = StrLower(compName);
    return StrContains(n, "bumper_f") || StrContains(n, "bumper_front") || (StrContains(n, "bumper") && StrContains(n, "front"));
  }

  public static func IsRearBumper(compName: String) -> Bool {
    let n: String = StrLower(compName);
    return StrContains(n, "bumper_b") || StrContains(n, "bumper_r") || StrContains(n, "bumper_back") || StrContains(n, "bumper_rear");
  }

  public static func IsExhaustPart(compName: String) -> Bool {
    let n: String = StrLower(compName);
    return StrContains(n, "exhaust") || StrContains(n, "muffler") || StrContains(n, "tailpipe");
  }

  public static func IsBrakePart(compName: String) -> Bool {
    let n: String = StrLower(compName);
    return StrContains(n, "caliper") || StrContains(n, "brake") || StrContains(n, "disc") || StrContains(n, "rotor");
  }

  public static func SameFactoryMesh(stock: NCC_OrigCompState, path: String) -> Bool {
    if stock.wasEmpty || Equals(path, "") { return false; }
    if Equals(StrLower(stock.meshPath), StrLower(path)) { return true; }
    if !ResRef.IsValid(stock.meshRes) { return false; }
    return ResRef.GetHash(stock.meshRes) == ResRef.GetHash(ResRef.FromString(path));
  }

  public static func IsWidebodyWheelMismatch(origPath: String, donorPath: String) -> Bool {
    let o: String = StrLower(origPath);
    let d: String = StrLower(donorPath);
    let kits: array<String> = ["deathrace", "widebody", "wide_body"];
    for k in kits {
      if StrContains(d, k) && !StrContains(o, k) { return true; }
    }
    return false;
  }

  public static func HumanizeCompName(compName: String) -> String {
    let s: String = StrReplaceAll(compName, "_", " ");
    if StrLen(s) == 0 { return "Part"; }
    let parts: array<String> = StrSplit(s, " ");
    let out: String = "";
    let i: Int32 = 0;
    while i < ArraySize(parts) {
      let w: String = parts[i];
      if StrLen(w) > 0 {
        let low: String = StrLower(w);
        if Equals(low, "f") { w = "Front"; }
        else if Equals(low, "b") { w = "Rear"; }
        else if Equals(low, "fl") { w = "Front-L"; }
        else if Equals(low, "fr") { w = "Front-R"; }
        else if Equals(low, "bl") || Equals(low, "rl") { w = "Rear-L"; }
        else if Equals(low, "br") || Equals(low, "rr") { w = "Rear-R"; }
        else if Equals(low, "01") || Equals(low, "a") { w = ""; }
        else {
          w = StrUpper(StrLeft(w, 1)) + StrRight(w, StrLen(w) - 1);
        }
        if StrLen(w) > 0 {
          if StrLen(out) > 0 { out += " "; }
          out += w;
        }
      }
      i += 1;
    }
    return StrLen(out) > 0 ? out : compName;
  }

  public static func BurntAppearance(app: String) -> Bool {
    let key: String = StrLower(app);
    return StrContains(key, "burnt") || StrContains(key, "burned");
  }

  public static func LoadFamilyCatalog(modelKey: String) -> array<NCC_CatalogLookEntry> {
    let out: array<NCC_CatalogLookEntry>;
    let rows: array<String> = NCC_CatalogData.GetFamilyRows(modelKey);
    let r: Int32 = 0;
    while r < ArraySize(rows) {
      let fields: array<String> = StrSplit(rows[r], "|");
      if ArraySize(fields) >= 3 && !NCC_PartsEngine.BurntAppearance(fields[0]) && !NCC_PartsEngine.BurntAppearance(fields[1]) {
        let entry: NCC_CatalogLookEntry;
        entry.lookLabel = fields[0];
        entry.skinApp = fields[1];
        let items: array<String> = StrSplit(fields[2], ";");
        let j: Int32 = 0;
        while j < ArraySize(items) {
          let kv: array<String> = StrSplit(items[j], "=");
          if ArraySize(kv) == 2 {
            let meta: array<String> = StrSplit(kv[1], ":");

            if ArraySize(meta) >= 3 && !NCC_PartsEngine.BurntAppearance(meta[1]) {
              let midx: Int32 = StringToInt(meta[0], -1);
              let mpath: String = NCC_CatalogData.GetMeshPath(midx);
              if NotEquals(mpath, "") {
                ArrayPush(entry.compNames, kv[0]);
                ArrayPush(entry.meshIdxs, midx);
                ArrayPush(entry.meshPaths, mpath);
                ArrayPush(entry.meshApps, meta[1]);
                ArrayPush(entry.cats, meta[2]);
                ArrayPush(entry.masks, ArraySize(meta) >= 4 ? StringToUint64(meta[3]) : 0ul);
              }
            }
          }
          j += 1;
        }
        if ArraySize(entry.compNames) > 0 {
          ArrayPush(out, entry);
        }
      }
      r += 1;
    }
    return out;
  }

  public static func CamPresetForComp(compName: String, fallback: NCC_CamPreset) -> NCC_CamPreset {
    let n: String = StrLower(compName);
    if StrContains(n, "fender") || StrContains(n, "flare") || StrContains(n, "skirt") || StrContains(n, "door") || StrContains(n, "mirror") || StrContains(n, "step") {
      return NCC_CamPreset.Side;
    }
    if StrContains(n, "spoiler") || StrContains(n, "wing") || StrContains(n, "trunk") || StrContains(n, "tailgate") {
      return NCC_CamPreset.Spoiler;
    }
    if StrContains(n, "bumper_b") || StrContains(n, "diffuser") || StrContains(n, "exhaust") || StrContains(n, "muffler") {
      return NCC_CamPreset.Rear;
    }
    if StrContains(n, "bumper_f") || StrContains(n, "splitter") || StrContains(n, "grille") {
      return NCC_CamPreset.Front;
    }
    if StrContains(n, "hood") || StrContains(n, "bonnet") || StrContains(n, "turret") || StrContains(n, "intake") {
      return NCC_CamPreset.Hood;
    }
    if StrContains(n, "roof") || StrContains(n, "rack") || StrContains(n, "cage") {
      return NCC_CamPreset.Roof;
    }
    if StrContains(n, "wheel") || StrContains(n, "tire") || StrContains(n, "rim") {
      return NCC_CamPreset.Wheels;
    }
    return fallback;
  }

  public static func IsMeshComp(c: ref<IComponent>) -> Bool {
    return IsDefined(c) && (IsDefined(c as MeshComponent) || IsDefined(c as entSkinnedMeshComponent));
  }
  public static func MeshCompHash(c: ref<IComponent>) -> Uint64 {
    let mc: ref<MeshComponent> = c as MeshComponent;
    if IsDefined(mc) { return ResourceAsyncRef.GetHash(mc.mesh); }
    let sk: ref<entSkinnedMeshComponent> = c as entSkinnedMeshComponent;
    if IsDefined(sk) { return ResourceAsyncRef.GetHash(sk.mesh); }
    return 0ul;
  }
  public static func MeshCompResRef(c: ref<IComponent>) -> ResRef {
    let mc: ref<MeshComponent> = c as MeshComponent;
    if IsDefined(mc) { return ResourceAsyncRef.GetPath(mc.mesh); }
    let sk: ref<entSkinnedMeshComponent> = c as entSkinnedMeshComponent;
    if IsDefined(sk) { return ResourceAsyncRef.GetPath(sk.mesh); }
    let empty: ResRef;
    return empty;
  }
  public static func MeshCompApp(c: ref<IComponent>) -> CName {
    let mc: ref<MeshComponent> = c as MeshComponent;
    if IsDefined(mc) { return mc.meshAppearance; }
    let sk: ref<entSkinnedMeshComponent> = c as entSkinnedMeshComponent;
    if IsDefined(sk) { return sk.meshAppearance; }
    return n"";
  }
  public static func SetMeshCompApp(c: ref<IComponent>, app: CName) -> Void {
    let mc: ref<MeshComponent> = c as MeshComponent;
    if IsDefined(mc) { mc.meshAppearance = app; return; }
    let sk: ref<entSkinnedMeshComponent> = c as entSkinnedMeshComponent;
    if IsDefined(sk) { sk.meshAppearance = app; }
  }
  public static func MeshCompChunkMask(c: ref<IComponent>) -> Uint64 {
    let mc: ref<MeshComponent> = c as MeshComponent;
    if IsDefined(mc) { return mc.chunkMask; }
    let sk: ref<entSkinnedMeshComponent> = c as entSkinnedMeshComponent;
    if IsDefined(sk) { return sk.chunkMask; }
    return 0ul;
  }
  public static func SetMeshCompChunkMask(c: ref<IComponent>, mask: Uint64) -> Void {
    let mc: ref<MeshComponent> = c as MeshComponent;
    if IsDefined(mc) { mc.chunkMask = mask; return; }
    let sk: ref<entSkinnedMeshComponent> = c as entSkinnedMeshComponent;
    if IsDefined(sk) { sk.chunkMask = mask; }
  }
  public static func MeshCompTempHide(c: ref<IComponent>, hide: Bool) -> Void {
    let vis: ref<IVisualComponent> = c as IVisualComponent;
    if IsDefined(vis) { vis.TemporaryHide(hide); }
  }

  private static func CaptureMeshState(veh: wref<VehicleObject>, c: ref<IComponent>, compName: String, out st: NCC_OrigCompState) -> Bool {
    if !NCC_PartsEngine.IsMeshComp(c) { return false; }
    st.compName = compName;
    let mhash: Uint64 = NCC_PartsEngine.MeshCompHash(c);
    let rref: ResRef = NCC_PartsEngine.MeshCompResRef(c);
    st.wasEmpty = (mhash == 0ul);
    st.meshPath = st.wasEmpty ? "" : ResRef.ToString(rref);
    st.meshRes = rref;
    st.chunkMask = NCC_PartsEngine.MeshCompChunkMask(c);
    st.meshApp = NCC_PartsEngine.MeshCompApp(c);
    st.wasEnabled = c.IsEnabled();
    let mesh: ref<MeshComponent> = c as MeshComponent;
    st.hasVisualScale = IsDefined(mesh);
    if st.hasVisualScale { st.origVisualScale = mesh.visualScale; }
    st.origWheelOffset = NCC_TyreFit.CurrentOffset(veh, compName);
    st.origParentSlide = NCC_TyreFit.ParentSlide(veh, mesh);
    let placed: ref<IPlacedComponent> = c as IPlacedComponent;
    if IsDefined(placed) {
      st.origLocalPos = placed.GetLocalPosition();
      st.origLocalRot = placed.GetLocalOrientation();
    }
    return true;
  }

  public static func CaptureComponent(veh: wref<VehicleObject>, compName: String, out st: NCC_OrigCompState) -> Bool {
    if !IsDefined(veh) { return false; }
    let c: ref<IComponent> = veh.FindComponentByName(StringToName(compName));
    if !IsDefined(c) { return false; }
    if NCC_PartsEngine.IsMeshComp(c) { return NCC_PartsEngine.CaptureMeshState(veh, c, compName, st); }

    st.compName = compName;
    st.wasEnabled = c.IsEnabled();
    st.toggleOnly = true;
    return true;
  }

  public static func CaptureOriginalComponents(veh: wref<VehicleObject>) -> array<NCC_OrigCompState> {
    let out: array<NCC_OrigCompState>;
    if !IsDefined(veh) { return out; }
    let comps: array<ref<IComponent>> = veh.GetComponents();
    let i: Int32 = 0;
    while i < ArraySize(comps) {
      if NCC_PartsEngine.IsMeshComp(comps[i]) {
        let cname: String = NameToString(comps[i].GetName());
        let cat: String = NCC_PartsEngine.Categorise(cname);
        if NotEquals(cat, "shadow") {
          let st: NCC_OrigCompState;
          if NCC_PartsEngine.CaptureMeshState(veh, comps[i], cname, st) {
            ArrayPush(out, st);
          }
        }
      }
      i += 1;
    }
    return out;
  }

  public static func ApplyPatchToVehicle(veh: wref<VehicleObject>, patch: NCC_PartPatch) -> Bool {
    if !IsDefined(veh) || Equals(patch.compName, "") { return false; }
    if patch.toggleLight {
      let lc: ref<IComponent> = veh.FindComponentByName(StringToName(patch.compName));
      if IsDefined(lc) {
        let wantOn: Bool = !patch.hideComp;
        if NotEquals(lc.IsEnabled(), wantOn) { lc.Toggle(wantOn); }
        return true;
      }
      return false;
    }
    if patch.showOnly {
      NCC_Bodywork.ShowComponent(veh, patch.compName);
      return true;
    }
    let anyComp: ref<IComponent> = veh.FindComponentByName(StringToName(patch.compName));
    if !NCC_PartsEngine.IsMeshComp(anyComp) {

      if IsDefined(anyComp) && patch.hideComp {
        if anyComp.IsEnabled() { anyComp.Toggle(false); }
        return true;
      }
      return false;
    }

    if patch.paintOnly {
      let pApp: CName = StringToName(NotEquals(patch.meshApp, "") ? patch.meshApp : "default");
      NCC_PartsEngine.MeshCompTempHide(anyComp, false);
      if !anyComp.IsEnabled() { anyComp.Toggle(true); }
      if patch.chunkMask != 0ul && NCC_PartsEngine.MeshCompChunkMask(anyComp) != patch.chunkMask {
        NCC_PartsEngine.SetMeshCompChunkMask(anyComp, patch.chunkMask);
      }
      if NotEquals(NCC_PartsEngine.MeshCompApp(anyComp), pApp) {
        NCC_PartsEngine.SetMeshCompApp(anyComp, pApp);
      }
      anyComp.LoadAppearance(true);
      if patch.chunkMask != 0ul { NCC_PartsEngine.SetMeshCompChunkMask(anyComp, patch.chunkMask); }
      return true;
    }

    if patch.hideComp || Equals(patch.meshPath, "") {
      if anyComp.IsEnabled() {
        anyComp.Toggle(false);
        NCC_PartsEngine.MeshCompTempHide(anyComp, true);
      }
      return true;
    }

    let rref: ResRef = ResRef.FromString(patch.meshPath);
    if !ResRef.IsValid(rref) { return false; }
    if patch.meshIdx == 458 { NCC_Type66Fit.SeatCutout(veh, patch); }

    let refit: Bool = false;
    if patch.hasScale {
      let smc: ref<MeshComponent> = anyComp as MeshComponent;
      if IsDefined(smc) && patch.scaleX > 0.01 && patch.scaleY > 0.01 && patch.scaleZ > 0.01 {
        let nv: Vector3 = new Vector3(patch.scaleX, patch.scaleY, patch.scaleZ);
        let ov: Vector3 = smc.visualScale;
        if AbsF(ov.X - nv.X) > 0.002 || AbsF(ov.Y - nv.Y) > 0.002 || AbsF(ov.Z - nv.Z) > 0.002 {
          smc.visualScale = nv;
          smc.SetLocalPosition(smc.GetLocalPosition());
          refit = true;
        }
      }
    } else {
      refit = NCC_TyreFit.FitComponent(veh, anyComp, patch.compName, patch.meshPath, patch.meshIdx >= 500000 && patch.meshIdx < 600000,
                                       patch.meshIdx >= 100000 && patch.meshIdx < 200000);
      if NCC_SteerFit.Fit(veh, anyComp, patch.compName, patch.meshPath) { refit = true; }
    }

    let appName: CName = StringToName(NCC_BareAppData.Fix(patch.meshPath, NotEquals(patch.meshApp, "") ? patch.meshApp : "default"));
    let curHash: Uint64 = NCC_PartsEngine.MeshCompHash(anyComp);
    let tgtHash: Uint64 = ResRef.GetHash(rref);
    let wasEnabled: Bool = anyComp.IsEnabled();
    if Equals(StrLower(patch.compName), "engine") && NCC_EngineSwap.IsOurVisualIdx(patch.meshIdx) {
      if !NCC_EngineFit.Fit(veh, anyComp, tgtHash) { return false; }
    }
    if curHash == tgtHash && Equals(NCC_PartsEngine.MeshCompApp(anyComp), appName) && wasEnabled {
      NCC_PartsEngine.MeshCompTempHide(anyComp, false);
      if refit { anyComp.LoadAppearance(true); }
      NCC_Mirrors.PlaceFor(veh, anyComp, patch.meshIdx);
      NCC_CrossBody.PlaceFor(veh, anyComp, patch.meshIdx);
      if patch.chunkMask != 0ul { NCC_PartsEngine.SetMeshCompChunkMask(anyComp, patch.chunkMask); }
      return true;
    }

    NCC_PartsEngine.MeshCompTempHide(anyComp, false);

    if patch.chunkMask != 0ul && NCC_PartsEngine.MeshCompChunkMask(anyComp) != patch.chunkMask {
      NCC_PartsEngine.SetMeshCompChunkMask(anyComp, patch.chunkMask);
    }
    if !wasEnabled {
      anyComp.Toggle(true);
    }
    if curHash != tgtHash {
      anyComp.ChangeResource(rref, true);
    }
    NCC_PartsEngine.SetMeshCompApp(anyComp, appName);
    anyComp.LoadAppearance(true);
    if patch.chunkMask != 0ul { NCC_PartsEngine.SetMeshCompChunkMask(anyComp, patch.chunkMask); }
    if (patch.meshIdx == 899998 || patch.meshIdx == 899999) && Equals(appName, n"ncc_r7_amber") {
      let ds: ref<DelaySystem> = GameInstance.GetDelaySystem(veh.GetGame());
      if IsDefined(ds) {
        let refresh: ref<NCC_StripeRefresh> = new NCC_StripeRefresh();
        refresh.part = anyComp;
        refresh.hash = tgtHash;
        ds.DelayCallback(refresh, 0.22, false);
      }
    }
    NCC_Mirrors.PlaceFor(veh, anyComp, patch.meshIdx);
    NCC_CrossBody.PlaceFor(veh, anyComp, patch.meshIdx);
    return true;
  }

  public static func RestoreOriginalComponent(veh: wref<VehicleObject>, orig: NCC_OrigCompState) -> Void {
    if !IsDefined(veh) { return; }
    let mc: ref<IComponent> = veh.FindComponentByName(StringToName(orig.compName));
    if orig.toggleOnly {
      if IsDefined(mc) && NotEquals(mc.IsEnabled(), orig.wasEnabled) { mc.Toggle(orig.wasEnabled); }
      return;
    }
    if !NCC_PartsEngine.IsMeshComp(mc) { return; }

    if orig.hasVisualScale && TDBID.IsValid(NCC_Type66.Origin(veh.GetRecordID())) {
      let part66: ref<MeshComponent> = mc as MeshComponent;
      if IsDefined(part66) { part66.SetLocalPosition(orig.origLocalPos); }
    }

    if NCC_PartsEngine.MeshCompChunkMask(mc) != orig.chunkMask { NCC_PartsEngine.SetMeshCompChunkMask(mc, orig.chunkMask); }
    if orig.wasEmpty {

      let borrowed: Bool = NCC_PartsEngine.MeshCompHash(mc) != 0ul;
      if borrowed {
        NCC_PartsEngine.MeshCompTempHide(mc, true);
        mc.ChangeResource(orig.meshRes, true);
      }
      if NotEquals(NCC_PartsEngine.MeshCompApp(mc), orig.meshApp) { NCC_PartsEngine.SetMeshCompApp(mc, orig.meshApp); }
      if NCC_PartsEngine.MeshCompChunkMask(mc) != orig.chunkMask { NCC_PartsEngine.SetMeshCompChunkMask(mc, orig.chunkMask); }
      if NotEquals(mc.IsEnabled(), orig.wasEnabled) { mc.Toggle(orig.wasEnabled); }

      if borrowed || !orig.wasEnabled { NCC_PartsEngine.MeshCompTempHide(mc, true); }
      return;
    }

    NCC_Mirrors.RestorePos(mc, orig);
    NCC_CrossBody.RestorePos(veh, mc, orig);
    if Equals(StrLower(orig.compName), "engine") {
      let engine: ref<MeshComponent> = mc as MeshComponent;
      if IsDefined(engine) { engine.SetLocalPosition(orig.origLocalPos); }
    }
    let refit: Bool = false;
    if NotEquals(orig.meshPath, "") {
      refit = NCC_TyreFit.FitComponent(veh, mc, orig.compName, orig.meshPath, false);
      if NCC_SteerFit.Fit(veh, mc, orig.compName, orig.meshPath) { refit = true; }
    }

    let mesh: ref<MeshComponent> = mc as MeshComponent;
    if orig.hasVisualScale && IsDefined(mesh) {
      if NCC_TyreFit.IsTyreCompName(orig.compName) || NCC_RimFit.IsRimCompName(orig.compName) {
        NCC_TyreFit.RestoreOffset(veh, mesh, orig);
      }
      let v: Vector3 = mesh.visualScale;
      if v.X != orig.origVisualScale.X || v.Y != orig.origVisualScale.Y || v.Z != orig.origVisualScale.Z {
        mesh.visualScale = orig.origVisualScale;
        mesh.SetLocalPosition(mesh.GetLocalPosition());
        refit = true;
      }
    }
    let rref: ResRef = Equals(orig.meshPath, "") ? orig.meshRes : ResRef.FromString(orig.meshPath);
    if !ResRef.IsValid(rref) { rref = orig.meshRes; }

    if orig.wasEnabled {
      NCC_PartsEngine.MeshCompTempHide(mc, false);
      if !mc.IsEnabled() { mc.Toggle(true); }
    } else if mc.IsEnabled() {
      mc.Toggle(false);
      NCC_PartsEngine.MeshCompTempHide(mc, true);
    }
    if ResRef.IsValid(rref) {
      let curHash: Uint64 = NCC_PartsEngine.MeshCompHash(mc);
      let tgtHash: Uint64 = ResRef.GetHash(rref);
      if curHash != tgtHash {
        mc.ChangeResource(rref, true);
      }
      if !Equals(NCC_PartsEngine.MeshCompApp(mc), orig.meshApp) || curHash != tgtHash || (refit && orig.wasEnabled) {
        NCC_PartsEngine.SetMeshCompApp(mc, orig.meshApp);
        mc.LoadAppearance(true);
      }
    }
    if NCC_PartsEngine.MeshCompChunkMask(mc) != orig.chunkMask { NCC_PartsEngine.SetMeshCompChunkMask(mc, orig.chunkMask); }
  }

  public static func EnabledMeshNames(veh: wref<VehicleObject>) -> array<String> {
    let out: array<String>;
    if !IsDefined(veh) { return out; }
    for c in veh.GetComponents() {
      if NCC_PartsEngine.IsMeshComp(c) && c.IsEnabled() { ArrayPush(out, NameToString(c.GetName())); }
    }
    return out;
  }

  public static func ReshowCollateral(veh: wref<VehicleObject>, before: array<String>, hiddenOnPurpose: array<String>) -> Void {
    if !IsDefined(veh) { return; }
    for n in before {
      if !NCC_PartsEngine.ArrayContainsStr(hiddenOnPurpose, n) {
        let mc: ref<IComponent> = veh.FindComponentByName(StringToName(n));
        if NCC_PartsEngine.IsMeshComp(mc) && !mc.IsEnabled() { NCC_Bodywork.ShowComponent(veh, n); }
      }
    }
  }

  public static func HideAll(veh: wref<VehicleObject>, names: array<String>) -> Int32 {
    if !IsDefined(veh) { return 0; }
    let n: Int32 = 0;
    let k: Int32 = 0;
    while k < ArraySize(names) {
      let nm: String = names[k];
      let comp: ref<IComponent> = veh.FindComponentByName(StringToName(nm));
      if IsDefined(comp) && comp.IsEnabled() {
        let hp: NCC_PartPatch;
        hp.compName = nm;
        hp.meshIdx = -1;
        hp.meshPath = "";
        hp.hideComp = true;
        NCC_PartsEngine.ApplyPatchToVehicle(veh, hp);
        n += 1;
      }
      k += 1;
    }
    return n;
  }

  public static func GetSavedPartPath(const car: script_ref<NCC_SavedCar>, compName: String, out isHidden: Bool) -> String {
    isHidden = false;
    let cn: CName = StringToName(compName);
    let parts: array<NCC_SavedPart> = Deref(car).parts;
    let i: Int32 = 0;
    while i < ArraySize(parts) {
      if Equals(parts[i].compName, cn) {
        isHidden = parts[i].hideComp;
        return NCC_PartsEngine.MeshPathOf(parts[i].meshIdx);
      }
      i += 1;
    }
    return "";
  }

  public static func SupportsCrystalCoat(recordId: String) -> Bool {
    return TweakDBInterface.GetBool(TDBID.Create(recordId + ".hasVisualCustomization"), false);
  }

  private static func CollectLiveZoneComps(const origs: script_ref<array<NCC_OrigCompState>>, zone: String) -> array<NCC_OrigCompState> {
    let out: array<NCC_OrigCompState>;
    let arr: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(arr) {
      let c: NCC_OrigCompState = arr[i];
      let cat: String = NCC_PartsEngine.Categorise(c.compName);
      let keep: Bool = false;
      if Equals(zone, "bumpers_front") { keep = Equals(cat, "bumpers") && NCC_PartsEngine.IsFrontBumper(c.compName); }
      else if Equals(zone, "bumpers_rear") { keep = Equals(cat, "bumpers") && !NCC_PartsEngine.IsFrontBumper(c.compName); }
      else if Equals(zone, "bonnet") { keep = Equals(cat, "bonnet"); }
      else if Equals(zone, "boot") { keep = Equals(cat, "boot"); }
      else if Equals(zone, "aero") { keep = Equals(cat, "aero"); }
      else if Equals(zone, "roof") { keep = Equals(cat, "roof"); }
      else if Equals(zone, "doors") { keep = Equals(cat, "doors") || Equals(cat, "mirrors"); }
      else if Equals(zone, "engine_part") { keep = Equals(cat, "engine"); }

      else if Equals(zone, "exhaust_part") { keep = Equals(cat, "engine") && NCC_PartsEngine.IsExhaustPart(c.compName); }
      else if Equals(zone, "engine_bay") { keep = Equals(cat, "engine") && !NCC_PartsEngine.IsExhaustPart(c.compName); }
      else if Equals(zone, "stickers") { keep = Equals(cat, "stickers"); }
      else if Equals(zone, "other") { keep = Equals(cat, "other"); }
      else if Equals(zone, "wheels") {

        keep = (Equals(cat, "wheels") || (Equals(cat, "interior") && StrContains(StrLower(c.compName), "stwheel")))
          && !NCC_PartsEngine.IsBrakePart(c.compName);
      }
      if keep { ArrayPush(out, c); }
      i += 1;
    }
    return out;
  }

  private static func BuildUnifiedZoneOptions(
    recordId: String,
    zoneKey: String,
    zoneLabel: String,
    cam: NCC_CamPreset,
    const origs: script_ref<array<NCC_OrigCompState>>,
    const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> array<ref<NCC_MenuItem>> {
    let out: array<ref<NCC_MenuItem>>;
    let zoneComps: array<NCC_OrigCompState> = NCC_PartsEngine.CollectLiveZoneComps(origs, zoneKey);
    if ArraySize(zoneComps) == 0 { return out; }

    let stockItem: ref<NCC_MenuItem> = new NCC_MenuItem();
    stockItem.id = zoneKey + "_stock";
    stockItem.label = "Stock " + zoneLabel;
    stockItem.sub = "Factory OEM fitment";
    stockItem.desc = "Restore the vehicle's factory " + StrLower(zoneLabel) + " assembly.";
    stockItem.kind = NCC_ItemKind.PartSwap;
    stockItem.camPreset = cam;
    stockItem.price = 0;
    stockItem.isStock = true;
    stockItem.ownedKey = "";
    let anyModified: Bool = false;
    let i: Int32 = 0;
    while i < ArraySize(zoneComps) {
      let p: NCC_PartPatch;
      p.compName = zoneComps[i].compName;
      p.meshIdx = -1;
      p.meshPath = zoneComps[i].meshPath;
      p.meshApp = NameToString(zoneComps[i].meshApp);
      p.hideComp = zoneComps[i].wasEmpty || !zoneComps[i].wasEnabled;
      p.restoreFactory = true;
      ArrayPush(stockItem.patches, p);
      let spHid: Bool = false;
      let spPath: String = NCC_PartsEngine.GetSavedPartPath(saved, zoneComps[i].compName, spHid);
      if NotEquals(spPath, "") || spHid { anyModified = true; }
      i += 1;
    }
    stockItem.installed = !anyModified;
    ArrayPush(out, stockItem);

    let seenSig: array<String>;
    let carIsNomad: Bool = StrContains(StrLower(recordId), "nomad");

    let catList: array<NCC_CatalogLookEntry> = Deref(catalog);
    let li: Int32 = 0;
    while li < ArraySize(catList) {
      let look: NCC_CatalogLookEntry = catList[li];
      let lookIsNomad: Bool = StrContains(StrLower(look.skinApp), "nomad") || StrContains(StrLower(look.lookLabel), "nomad");
      if Equals(carIsNomad, lookIsNomad) {
        let matchedComps: array<String>;
        let matchedIdxs: array<Int32>;
        let matchedPaths: array<String>;
        let matchedApps: array<String>;
        let matchedMasks: array<Uint64>;
        let hasPanel: Bool = false;
        let kitSig: String = "";
        let sameAsStock: Bool = true;

        let zi: Int32 = 0;
        while zi < ArraySize(zoneComps) {
          let zName: String = zoneComps[zi].compName;
          let stockVisible: Bool = !zoneComps[zi].wasEmpty && zoneComps[zi].wasEnabled;
          let ci: Int32 = 0;
          while ci < ArraySize(look.compNames) {
            if Equals(look.compNames[ci], zName) {
              let dCat: String = look.cats[ci];
              let matchZone: Bool = false;
              if Equals(zoneKey, "bumpers_front") { matchZone = Equals(dCat, "bumpers") && NCC_PartsEngine.IsFrontBumper(zName); }
              else if Equals(zoneKey, "bumpers_rear") { matchZone = Equals(dCat, "bumpers") && NCC_PartsEngine.IsRearBumper(zName); }
              else if Equals(zoneKey, "bonnet") { matchZone = Equals(dCat, "bonnet"); }
              else if Equals(zoneKey, "boot") { matchZone = Equals(dCat, "boot"); }

              if matchZone {

                let panel: String = StrLower(zName);
                if !StrContains(panel, "light") && !StrContains(panel, "scoop") && !StrContains(panel, "interior")
                  && !StrContains(panel, "roofhatch") && !StrContains(panel, "addons") && !StrContains(panel, "stikcer") {
                  hasPanel = true;
                }
                if !stockVisible || !NCC_PartsEngine.SameFactoryMesh(zoneComps[zi], look.meshPaths[ci]) {
                  sameAsStock = false;
                }
                ArrayPush(matchedComps, zName);
                ArrayPush(matchedIdxs, look.meshIdxs[ci]);
                ArrayPush(matchedPaths, look.meshPaths[ci]);
                ArrayPush(matchedApps, look.meshApps[ci]);
                let panelMask: Uint64 = ci < ArraySize(look.masks) ? look.masks[ci] : 0ul;
                if stockVisible && NCC_PartsEngine.SameFactoryMesh(zoneComps[zi], look.meshPaths[ci]) {

                  panelMask = zoneComps[zi].chunkMask | panelMask;
                }
                ArrayPush(matchedMasks, panelMask);
                kitSig += zName + "=" + StrLower(look.meshPaths[ci]) + "|";
              }
              break;
            }
            ci += 1;
          }

          zi += 1;
        }

        if hasPanel && !sameAsStock && ArraySize(matchedComps) > 0 && !NCC_PartsEngine.ArrayContainsStr(seenSig, kitSig) {
          ArrayPush(seenSig, kitSig);
          let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
          opt.id = zoneKey + "_" + IntToString(ArraySize(out));

          let pn: String = NCC_PartNamesData.Name(matchedIdxs[0]);
          opt.label = NotEquals(pn, "") ? pn : (look.lookLabel + " " + zoneLabel);
          opt.sub = (ArraySize(matchedComps) > 1)
            ? ("From " + look.lookLabel + "  //  " + IntToString(ArraySize(matchedComps)) + "-piece kit, exact fit")
            : ("From " + look.lookLabel + "  //  exact OEM fit");
          opt.desc = "Complete " + StrLower(zoneLabel) + " kit from " + look.lookLabel + ". Exact factory mount points; conflicting stock pieces auto-hidden.";
          opt.kind = NCC_ItemKind.PartSwap;
          opt.camPreset = cam;
          opt.price = NCC_Pricing.PartPrice(recordId, zoneKey, false);
          opt.ownedKey = "part|" + zoneKey + "|" + kitSig;

          let allInstalled: Bool = true;
          zi = 0;
          while zi < ArraySize(zoneComps) {
            let zName2: String = zoneComps[zi].compName;
            let mi: Int32 = -1;
            let k: Int32 = 0;
            while k < ArraySize(matchedComps) {
              if Equals(matchedComps[k], zName2) { mi = k; break; }
              k += 1;
            }
            let zp: NCC_PartPatch;
            zp.compName = zName2;
            if mi >= 0 {
              zp.meshIdx = matchedIdxs[mi];
              zp.meshPath = matchedPaths[mi];
              zp.meshApp = matchedApps[mi];
              zp.chunkMask = matchedMasks[mi];
              zp.hideComp = false;
              let curHid: Bool = false;
              let curSavedPath: String = NCC_PartsEngine.GetSavedPartPath(saved, zName2, curHid);
              if curHid || !Equals(StrLower(curSavedPath), StrLower(zp.meshPath)) { allInstalled = false; }
            } else {
              zp.meshIdx = -1;
              zp.meshPath = "";
              zp.meshApp = "default";
              zp.hideComp = true;
            }
            ArrayPush(opt.patches, zp);
            zi += 1;
          }
          opt.installed = allInstalled;
          ArrayPush(out, opt);
        }
      }
      li += 1;
    }

    return out;
  }

  private static func BuildSlotSubmenus(
    recordId: String,
    catKey: String,
    cam: NCC_CamPreset,
    const origs: script_ref<array<NCC_OrigCompState>>,
    const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> array<ref<NCC_MenuItem>> {
    return NCC_PartsEngine.BuildSlotSubmenusInner(recordId, catKey, cam, origs, catalog, saved, false);
  }

  private static func BuildSlotSubmenusStockOnly(
    recordId: String,
    catKey: String,
    cam: NCC_CamPreset,
    const origs: script_ref<array<NCC_OrigCompState>>,
    const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> array<ref<NCC_MenuItem>> {
    return NCC_PartsEngine.BuildSlotSubmenusInner(recordId, catKey, cam, origs, catalog, saved, true);
  }

  private static func HasEngineLid(const origs: script_ref<array<NCC_OrigCompState>>) -> Bool {
    let arr: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(arr) {
      let n: String = StrLower(arr[i].compName);
      if StrBeginsWith(n, "hood") || StrBeginsWith(n, "trunk")
        || StrContains(n, "engine_cover") || StrContains(n, "engine_hood") || StrContains(n, "engine_lid") {
        return true;
      }
      i += 1;
    }
    return false;
  }

  private static func BuildSlotSubmenusInner(
    recordId: String,
    catKey: String,
    cam: NCC_CamPreset,
    const origs: script_ref<array<NCC_OrigCompState>>,
    const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>,
    stockOnly: Bool
  ) -> array<ref<NCC_MenuItem>> {
    let out: array<ref<NCC_MenuItem>>;
    let zoneComps: array<NCC_OrigCompState> = NCC_PartsEngine.CollectLiveZoneComps(origs, catKey);
    let catList: array<NCC_CatalogLookEntry> = Deref(catalog);

    let zi: Int32 = 0;
    while zi < ArraySize(zoneComps) {
      let zc: NCC_OrigCompState = zoneComps[zi];

      let slotCam: NCC_CamPreset = (Equals(cam, NCC_CamPreset.Exhaust) || Equals(cam, NCC_CamPreset.EngineBay))
        ? cam : NCC_PartsEngine.CamPresetForComp(zc.compName, cam);
      let opts: array<ref<NCC_MenuItem>>;

      let stockOpt: ref<NCC_MenuItem> = new NCC_MenuItem();
      stockOpt.id = zc.compName + "_stock";
      stockOpt.label = zc.wasEmpty ? "None (Remove)" : "Stock Factory";
      stockOpt.sub = zc.wasEmpty ? "Empty bolt-on mount" : "OEM component";
      stockOpt.desc = zc.wasEmpty ? "Remove this bolt-on accessory." : "Restore factory component.";
      stockOpt.kind = NCC_ItemKind.PartSwap;
      stockOpt.camPreset = slotCam;
      stockOpt.price = 0;
      stockOpt.isStock = true;
      let sp: NCC_PartPatch;
      sp.compName = zc.compName;
      sp.meshIdx = -1;
      sp.meshPath = zc.meshPath;
      sp.meshApp = NameToString(zc.meshApp);
      sp.hideComp = zc.wasEmpty || !zc.wasEnabled;
      sp.restoreFactory = true;
      ArrayPush(stockOpt.patches, sp);

      let curHid: Bool = false;
      let curSavedPath: String = NCC_PartsEngine.GetSavedPartPath(saved, zc.compName, curHid);
      stockOpt.installed = Equals(curSavedPath, "") && !curHid;
      ArrayPush(opts, stockOpt);

      let seen: array<String>;
      if !zc.wasEmpty && NotEquals(zc.meshPath, "") { ArrayPush(seen, StrLower(zc.meshPath)); }

      let li: Int32 = 0;
      while li < ArraySize(catList) {
        let look: NCC_CatalogLookEntry = catList[li];
        let ci: Int32 = 0;
        while ci < ArraySize(look.compNames) {
          if Equals(look.compNames[ci], zc.compName) {
            let dp: String = look.meshPaths[ci];
            if !NCC_PartsEngine.ArrayContainsStr(seen, StrLower(dp)) && !NCC_PartsEngine.SameFactoryMesh(zc, dp) {
              ArrayPush(seen, StrLower(dp));
              let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
              opt.id = zc.compName + "_" + IntToString(ArraySize(opts));
              let pn2: String = NCC_PartNamesData.Name(look.meshIdxs[ci]);
              opt.label = NotEquals(pn2, "") ? pn2 : look.lookLabel;
              opt.sub = "From " + look.lookLabel + (zc.wasEmpty ? "  //  bolt-on accessory" : "  //  direct fit");
              opt.desc = NCC_PartsEngine.HumanizeCompName(zc.compName) + " from " + look.lookLabel + ". Live preview.";
              opt.kind = NCC_ItemKind.PartSwap;
              opt.camPreset = slotCam;
              opt.price = NCC_Pricing.PartPrice(recordId, catKey, false);
              opt.ownedKey = "part|" + zc.compName + "|" + StrLower(dp);
              let pp: NCC_PartPatch;
              pp.compName = zc.compName;
              pp.meshIdx = look.meshIdxs[ci];
              pp.meshPath = dp;
              pp.meshApp = look.meshApps[ci];
              if ci < ArraySize(look.masks) { pp.chunkMask = look.masks[ci]; }
              pp.hideComp = false;
              ArrayPush(opt.patches, pp);
              opt.installed = !curHid && Equals(StrLower(curSavedPath), StrLower(dp));
              ArrayPush(opts, opt);
            }
          }
          ci += 1;
        }
        li += 1;
      }

      if ArraySize(opts) > 1 || stockOnly {
        let sub: ref<NCC_MenuItem> = new NCC_MenuItem();
        sub.id = zc.compName;
        sub.label = NCC_PartsEngine.HumanizeCompName(zc.compName);
        sub.sub = ArraySize(opts) > 1
          ? IntToString(ArraySize(opts) - 1) + " custom styles"
          : "Factory engine - opens the bay";
        sub.desc = "Customize " + sub.label + ".";
        sub.badge = (!stockOpt.installed) ? "MODIFIED" : "";
        sub.kind = NCC_ItemKind.Submenu;
        sub.camPreset = slotCam;
        sub.children = opts;
        ArrayPush(out, sub);
      }
      zi += 1;
    }
    return out;
  }

  private static func SameWheelFinish(path: String, fitted: String, donor: String) -> Bool {
    if Equals(fitted, donor) { return true; }
    if NotEquals(fitted, "default") && NotEquals(donor, "default") { return false; }
    let named: String = Equals(fitted, "default") ? donor : fitted;
    if Equals(named, "black_01") {
      return Equals(path, "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_wheel_bl_01.mesh");
    }
    if Equals(named, "wheel_01") {
      return Equals(path, "ep1\\vehicles\\standard\\v_standard3_makigai_tanishi\\entities\\meshes\\v_standard3_makigai_tanishi__ext01_wheel_02.mesh");
    }
    return false;
  }

  private static func IsWheelCargo(name: String, isBike: Bool) -> Bool {
    let n: String = StrLower(name);
    return NCC_TyreFit.WheelCargo(n) || StrContains(n, "stwheel") || (!isBike && (StrContains(n, "trunk_") || StrEndsWith(n, "_trunk")
      || StrContains(n, "spare_") || StrContains(n, "brennan_apollo__")));
  }

  private static func RimCorner(name: String) -> Int32 {
    if !NCC_RimFit.IsRimCompName(name) || NCC_PartsEngine.IsWheelCargo(name, false) { return -1; }
    let n: String = "_" + StrLower(name) + "_";
    if StrContains(n, "__ext01_wheel_kurtz_03_") { return 0; }
    if StrContains(n, "__ext01_wheel_kurtz_02_") || StrContains(n, "columbus__ext01_wheel_quadra66_b2_fl_01_") { return 2; }
    if StrContains(n, "_fl_") { return 0; }
    if StrContains(n, "_fr_") { return 1; }
    if StrContains(n, "_bl_") || StrContains(n, "_rl_") { return 2; }
    if StrContains(n, "_br_") || StrContains(n, "_rr_") { return 3; }
    return -1;
  }

  private static func HasFourCorners(const patches: script_ref<array<NCC_PartPatch>>) -> Bool {
    let fl: Bool = false;
    let fr: Bool = false;
    let bl: Bool = false;
    let br: Bool = false;
    for p in Deref(patches) {
      if !p.hideComp {
        let corner: Int32 = NCC_PartsEngine.RimCorner(p.compName);
        if corner == 0 { fl = true; }
        else if corner == 1 { fr = true; }
        else if corner == 2 { bl = true; }
        else if corner == 3 { br = true; }
      }
    }
    return fl && fr && bl && br;
  }

  private static func DonorRim(name: String, source: String) -> String {
    let tags: array<String> = ["fl", "fr", "bl", "br"];
    for tag in tags {
      if Equals(name, "wheel_01_" + tag + "_a") || Equals(name, "wheel_02_" + tag) || Equals(name, "wheel_custom_" + tag + "_01")
        || Equals(name, "wheel_02_" + tag + "_a") || Equals(name, "wheel_" + tag + "_02") || Equals(name, "wheel_" + tag + "_03")
        || Equals(name, "wheel_" + tag + "_a_02") {
        if Equals(source, "tribute") { return Equals(tag, "bl") ? "wheel_01_bl_a" : "wheel_02_" + tag + "_a"; }
        if Equals(source, "pickup") { return "wheel_" + tag + "_02"; }
        if Equals(source, "pickup_03") { return "wheel_" + tag + "_03"; }
        if Equals(source, "nomad_pickup") { return Equals(tag, "bl") ? "wheel_bl_a_02" : "wheel_02_" + tag + "_a"; }
        if Equals(source, "02") { return "wheel_02_" + tag; }
        if Equals(source, "custom") { return "wheel_custom_" + tag + "_01"; }
        if Equals(source, "01") { return "wheel_01_" + tag + "_a"; }
      }
    }
    return name;
  }

  private static func AlvaradoDonor(name: String, scheme: String) -> String {
    let canonical: array<String> = ["wheel_01_fl_a", "wheel_01_fr_a", "wheel_01_fl_b", "wheel_01_fr_b", "wheel_01_bl_a", "wheel_01_br_a"];
    let alternate: array<String> = ["wheel_fl_03", "wheel_fr_04", "wheel_fl_b_03", "wheel_fr_b_03", "wheel_bl_04", "wheel_br_04"];
    if Equals(scheme, "four") {
      if Equals(name, "tire_01_fl_b") { return "tire_01_fl_a"; }
      if Equals(name, "tire_01_fr_b") { return "tire_01_fr_a"; }
    }
    let i: Int32 = 0;
    while i < 6 {
      if Equals(name, canonical[i]) || Equals(name, alternate[i]) {
        if Equals(scheme, "numbered") { return alternate[i]; }
        if Equals(scheme, "four") && (i == 2 || i == 3) { return canonical[i - 2]; }
        return canonical[i];
      }
      i += 1;
    }
    return name;
  }

  public static func WheelSetPictures(const items: script_ref<array<ref<NCC_MenuItem>>>,
                                      const origs: script_ref<array<NCC_OrigCompState>>) -> Void {
    let used: array<Int32>;
    for it in Deref(items) {
      let best: Int32 = -1;
      let score: Int32 = 0;
      for p in it.patches {
        if !p.hideComp && NotEquals(p.meshPath, "") {
          let corner: Int32 = NCC_PartsEngine.RimCorner(p.compName);
          if corner >= 0 {
            let pic: Int32 = NCC_PreviewData.Find(ResRef.GetHash(ResRef.FromString(StrLower(p.meshPath))));
            if pic >= 0 {
              let changed: Bool = it.isStock;
              if !changed {
                for stock in Deref(origs) {
                  if Equals(stock.compName, p.compName) {
                    changed = !NCC_PartsEngine.SameFactoryMesh(stock, p.meshPath)
                      || !NCC_PartsEngine.SameWheelFinish(p.meshPath, NameToString(stock.meshApp), p.meshApp);
                    break;
                  }
                }
              }
              let rank: Int32 = (corner < 2 ? 2 : 1) + (changed ? 4 : 0) + (ArrayContains(used, pic) ? 0 : 3);
              if rank > score {
                it.donorPicture = p.meshPath;
                score = rank;
                best = pic;
              }
            }
          }
        }
      }
      if best >= 0 { ArrayPush(used, best); }
    }
  }

  private static func BuildWheelSetOptions(
    recordId: String,
    isBike: Bool,
    const origs: script_ref<array<NCC_OrigCompState>>,
    const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> array<ref<NCC_MenuItem>> {
    let out: array<ref<NCC_MenuItem>>;
    let wheelComps: array<NCC_OrigCompState> = NCC_PartsEngine.CollectLiveZoneComps(origs, "wheels");
    if ArraySize(wheelComps) == 0 { return out; }

    let stockW: ref<NCC_MenuItem> = new NCC_MenuItem();
    stockW.id = "wheels_stock";
    stockW.label = "Stock Factory Wheels";
    stockW.sub = "OEM rims & tyres";
    stockW.desc = "Restore factory wheel and tyre set on all corners.";
    stockW.kind = NCC_ItemKind.WheelSet;
    stockW.camPreset = NCC_CamPreset.Wheels;
    stockW.price = 0;
    stockW.isStock = true;
    let anyWheelMod: Bool = false;
    let wi: Int32 = 0;
    while wi < ArraySize(wheelComps) {
      if !NCC_PartsEngine.IsWheelCargo(wheelComps[wi].compName, isBike) {
        let p: NCC_PartPatch;
        p.compName = wheelComps[wi].compName;
        p.meshIdx = -1;
        p.meshPath = wheelComps[wi].meshPath;
        p.meshApp = NameToString(wheelComps[wi].meshApp);
        p.hideComp = wheelComps[wi].wasEmpty || !wheelComps[wi].wasEnabled;
        p.restoreFactory = true;
        ArrayPush(stockW.patches, p);
        let hid: Bool = false;
        if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, wheelComps[wi].compName, hid), "") { anyWheelMod = true; }
      }
      wi += 1;
    }
    stockW.installed = !anyWheelMod;
    ArrayPush(out, stockW);

    let shion: Bool = StrContains(StrLower(recordId), "mizutani_shion") && !StrContains(StrLower(recordId), "nomad");
    let targa: Bool = shion && StrContains(StrLower(recordId), "targa");
    let type66: Bool = StrContains(StrLower(recordId), "quadra_type66");
    let hostKey: String = StrLower(recordId);
    let pickup: Bool = StrContains(hostKey, "standard25_thorton_colby") || StrContains(hostKey, "archer_quartz");
    let numbered: Bool = pickup || StrContains(hostKey, "quadra_sport_r7") || StrContains(hostKey, "villefort_columbus")
      || StrContains(hostKey, "mahir_supron_kurtz") || StrContains(hostKey, "thorton_mackinaw") || StrContains(hostKey, "makigai_tanishi")
      || StrContains(hostKey, "standard2_thorton_colby") || StrContains(hostKey, "thorton_galena") || StrContains(hostKey, "archer_hella");
    let merrimac: Bool = StrContains(hostKey, "thorton_merrimac");
    let alvarado: Bool = StrContains(hostKey, "villefort_alvarado");
    let tanishi: Bool = StrContains(hostKey, "makigai_tanishi");
    let seenSig: array<String>;
    let catList: array<NCC_CatalogLookEntry> = Deref(catalog);
    let li: Int32 = 0;
    while li < ArraySize(catList) {
      let look: NCC_CatalogLookEntry = catList[li];
      let patches: array<NCC_PartPatch>;
      let sig: String = "";
      let legacySig: String = "";
      let matched: Int32 = 0;
      let sameGeometry: Int32 = 0;
      let sameAsCar: Int32 = 0;
      let widebody: Bool = false;

      let scheme: String = "";

      let byCorner: array<String> = ["", "", "", ""];
      if numbered {
        let unique: Bool = true;
        let commonTyres: Int32 = 0;
        for srcName in look.compNames {
          if NCC_TyreFit.IsTyreCompName(srcName) {
            for tyreComp in wheelComps {
              if Equals(tyreComp.compName, srcName) { commonTyres += 1; break; }
            }
          }
          let pos: Int32 = NCC_PartsEngine.RimCorner(srcName);
          if pos >= 0 {
            if NotEquals(byCorner[pos], "") { unique = false; break; }
            byCorner[pos] = srcName;
          }
        }
        if unique && commonTyres == 4 && !ArrayContains(byCorner, "") { scheme = "corners"; }
      }
      if shion {
        if ArrayContains(look.compNames, "wheel_02_bl") { scheme = "02"; }
        else { if ArrayContains(look.compNames, "wheel_custom_bl_01") { scheme = "custom"; }
          else { if ArrayContains(look.compNames, "wheel_01_bl_a") { scheme = "01"; } }
        }
      }
      if alvarado {
        if ArrayContains(look.compNames, "wheel_fl_b_03") { scheme = "numbered"; }
        else { if ArrayContains(look.compNames, "wheel_01_fl_a") {
          scheme = ArrayContains(look.compNames, "wheel_01_fl_b") ? "six" : "four";
        } }
      }
      if merrimac && ArrayContains(look.compNames, "wheel_01_bl_a") {
        if ArrayContains(look.compNames, "wheel_03_bl_b") { scheme = "rear3"; }
        else { if ArrayContains(look.compNames, "wheel_01_bl_b") { scheme = "rear1"; } }
      }
      if (pickup && Equals(scheme, "")) || type66 {
        if ArrayContains(look.compNames, "wheel_01_fl_a") { scheme = "01"; }
        if type66 && ArrayContains(look.compNames, "wheel_02_fl_a") { scheme = "tribute"; }
        if pickup {
          if ArrayContains(look.compNames, "wheel_fl_03") { scheme = "pickup_03"; }
          if ArrayContains(look.compNames, "wheel_fl_02") { scheme = "pickup"; }
          if ArrayContains(look.compNames, "wheel_bl_a_02") { scheme = "nomad_pickup"; }
        }
      }
      wi = 0;
      while wi < ArraySize(wheelComps) {
        let wcName: String = wheelComps[wi].compName;
        let donor: String = wcName;
        let ci: Int32 = 0;
        if NotEquals(scheme, "") {
          if alvarado { donor = NCC_PartsEngine.AlvaradoDonor(wcName, scheme); }
          else { donor = NCC_PartsEngine.DonorRim(wcName, scheme); }
          if Equals(scheme, "corners") {
            let target: Int32 = NCC_PartsEngine.RimCorner(wcName);
            if target >= 0 { donor = byCorner[target]; }
          }
          if merrimac && (Equals(wcName, "wheel_02_bl_b") || Equals(wcName, "wheel_02_br_b")) {

            donor = (Equals(scheme, "rear3") ? "wheel_03_" : "wheel_01_") + (Equals(wcName, "wheel_02_bl_b") ? "bl_b" : "br_b");
          }
          while ci < ArraySize(look.compNames) {
            if Equals(look.compNames[ci], wcName) { legacySig += StrLower(look.meshPaths[ci]) + "|"; break; }
            ci += 1;
          }
          ci = 0;
          let missingCap: Bool = (Equals(wcName, "wheel_fl_c_01") || Equals(wcName, "wheel_fr_c_01")
            || Equals(wcName, "wheel_01_bl_a4088") || Equals(wcName, "wheel_01_br_a1880")) && !ArrayContains(look.compNames, wcName);
          if missingCap || (targa && Equals(wcName, "wheel_custom_fl_01")) || NCC_RimFit.NomadCover(hostKey, wcName) {
            let cover: NCC_PartPatch;
            cover.compName = wcName;
            cover.meshIdx = -1;
            cover.hideComp = true;
            ArrayPush(patches, cover);
            ci = ArraySize(look.compNames);
          }
        }
        while ci < ArraySize(look.compNames) {
          if Equals(look.compNames[ci], donor) {
            if Equals(scheme, "") { legacySig += StrLower(look.meshPaths[ci]) + "|"; }
            if NCC_PartsEngine.IsWheelCargo(wcName, isBike) { break; }
            if NCC_PartsEngine.IsWidebodyWheelMismatch(wheelComps[wi].meshPath, look.meshPaths[ci]) { widebody = true; }
            let wp: NCC_PartPatch;
            wp.compName = wcName;
            wp.meshIdx = look.meshIdxs[ci];
            wp.meshPath = look.meshPaths[ci];
            wp.meshApp = look.meshApps[ci];

            if Equals(recordId, "Vehicle.v_standard3_thorton_mackinaw_02_player")
              && Equals(look.skinApp, "thorton_mackinaw_nomad_deathrace_01")
              && StrEndsWith(wp.meshPath, "v_standard3_thorton_mackinaw__ext01_wheel_fl_01.mesh") {
              wp.meshApp = "black_dirt";
            }
            if ci < ArraySize(look.masks) { wp.chunkMask = look.masks[ci]; }

            if tanishi && (Equals(wcName, "tire_01_bl_a") || Equals(wcName, "tire_01_br_a"))
              && (wp.meshIdx == 1713 || wp.meshIdx == 1736) {
              let wide: String = NCC_CatalogData.GetMeshPath(1736);
              let single: String = NCC_CatalogData.GetMeshPath(1713);
              let hostWide: Bool = NCC_PartsEngine.SameFactoryMesh(wheelComps[wi], wide);
              if hostWide || NCC_PartsEngine.SameFactoryMesh(wheelComps[wi], single) {
                wp.meshIdx = hostWide ? 1736 : 1713;
                wp.meshPath = hostWide ? wide : single;
              }
            }
            wp.hideComp = false;
            ArrayPush(patches, wp);
            sig += StrLower(wp.meshPath) + "|";
            matched += 1;
            if NCC_PartsEngine.SameFactoryMesh(wheelComps[wi], wp.meshPath) {
              sameGeometry += 1;
              if NCC_PartsEngine.SameWheelFinish(wp.meshPath, NameToString(wheelComps[wi].meshApp), wp.meshApp) {
                sameAsCar += 1;
              }
            }
            break;
          }
          ci += 1;
        }
        wi += 1;
      }

      let isFitted: Bool = matched > 0;
      for wheel in patches {
        let foundWheel: Bool = false;
        for fitted in Deref(saved).parts {
          if Equals(fitted.compName, StringToName(wheel.compName)) {
            let wheelApp: CName = Equals(wheel.meshApp, "") ? n"default" : StringToName(wheel.meshApp);
            foundWheel = wheel.hideComp ? fitted.hideComp : (!fitted.hideComp && fitted.meshIdx == wheel.meshIdx && Equals(fitted.meshApp, wheelApp));
            break;
          }
        }
        if !foundWheel { isFitted = false; break; }
      }

      let ghost: Bool = StrContains(StrLower(look.skinApp), "hologrom") || StrContains(StrLower(look.skinApp), "hologram")
        || ArrayContains(look.meshApps, "q305_hologram_red");
      let complete: Bool = !ghost && (isBike || NCC_PartsEngine.HasFourCorners(patches));
      let priorKey: String = "wheels|" + legacySig;
      let priorOwned: Bool = NotEquals(sig, legacySig) && NCC_Pricing.IsOwned(Deref(saved), priorKey);
      if priorOwned || isFitted {
        let prev: Int32 = 0;
        while prev < ArraySize(seenSig) {
          if Equals(seenSig[prev], sig) {
            let prior: ref<NCC_MenuItem> = out[prev + 1];
            if priorOwned { prior.ownedKey = priorKey; }
            if isFitted { prior.installed = true; prior.patches = patches; }
            break;
          }
          prev += 1;
        }
      }
      if matched >= 2 && !widebody && ((complete && sameAsCar < matched) || isFitted) && !NCC_PartsEngine.ArrayContainsStr(seenSig, sig) {
        ArrayPush(seenSig, sig);
        let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
        opt.id = "wheels_" + IntToString(ArraySize(out));
        opt.label = look.lookLabel + " Wheels";
        opt.sub = complete ? ("Matched set (" + IntToString(matched) + " components)") : "Previously fitted partial set";
        opt.desc = "Fits complete matched rim & tyre set from " + look.lookLabel + ". Live preview.";
        if !isBike && complete && sameGeometry == matched {
          opt.label = look.lookLabel + " Finish";
          opt.sub = "Wheel finish";
          opt.desc = "Applies the " + look.lookLabel + " finish to the factory wheels and tyres.";
          if StrContains(hostKey, "chevalier_legatus") {
            let muddy: Bool = false;
            for leg in patches {
              if NCC_TyreFit.IsTyreCompName(leg.compName) && Equals(leg.meshApp, "muddy_01") { muddy = true; }
            }
            opt.label = muddy ? "Muddy Tyres" : "Dusty Tyres";
            opt.sub = "Tyre finish";
            opt.desc = "Changes the tread and sidewall finish while keeping the Legatus wheel design.";
          }
        }
        opt.kind = NCC_ItemKind.WheelSet;
        opt.camPreset = NCC_CamPreset.Wheels;
        opt.price = NCC_Pricing.PartPrice(recordId, "wheels", false);
        opt.ownedKey = priorOwned ? priorKey : ("wheels|" + sig);
        opt.patches = patches;
        opt.installed = isFitted;
        ArrayPush(out, opt);
      }
      li += 1;
    }

    if !isBike && ArraySize(out) > 1 { NCC_PartsEngine.WheelSetPictures(out, wheelComps); }
    return out;
  }

  private static func BuildPaintMenu(
    recordId: String,
    const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "paint";
    root.label = "Respray & CrystalCoat";
    root.sub = "Factory Liveries & CrystalCoat Finishes";
    root.desc = "Change factory paint jobs or activate custom Rayfield CrystalCoat hues.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;

    if NCC_PartsEngine.SupportsCrystalCoat(recordId) {
      let ccSub: ref<NCC_MenuItem> = new NCC_MenuItem();
      ccSub.id = "paint_cc";
      ccSub.label = "CrystalCoat Finish";
      ccSub.sub = "Dynamic metallic paint shader";
      ccSub.desc = "Live Rayfield CrystalCoat respray presets.";
      ccSub.kind = NCC_ItemKind.Submenu;
      ccSub.camPreset = NCC_CamPreset.Overview;

      let ccLabs: array<String> = ["Disable CrystalCoat (Stock)", "Arasaka Crimson", "Night City Gold", "Cyber Cyan", "Emerald Venom", "Cobalt Metallic", "Mox Violet", "Sunset Orange", "Stealth Graphite"];
      let ccR1: array<Int32> = [0, 195, 245,  15,  30,  25, 175, 235,  38];
      let ccG1: array<Int32> = [0,  22, 210, 225, 215,  95,  35, 110,  42];
      let ccB1: array<Int32> = [0,  38,  20, 245,  85, 235, 215,  20,  48];
      let ccR2: array<Int32> = [0,  25,  35,  10,  15,  15,  30,  25,  18];
      let ccG2: array<Int32> = [0,  25,  35,  35,  45,  25,  15,  25,  20];
      let ccB2: array<Int32> = [0,  28,  40,  55,  30,  55,  45,  25,  24];
      let ci: Int32 = 0;
      while ci < ArraySize(ccLabs) {
        let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
        opt.id = "cc_" + IntToString(ci);
        opt.label = ccLabs[ci];
        opt.sub = (ci == 0) ? "Restore stock paint" : "CrystalCoat shader";
        opt.desc = "Apply " + ccLabs[ci] + " live.";
        opt.kind = NCC_ItemKind.CrystalCoat;
        opt.camPreset = NCC_CamPreset.Overview;
        opt.ccDisable = (ci == 0);
        opt.ccR1 = ccR1[ci]; opt.ccG1 = ccG1[ci]; opt.ccB1 = ccB1[ci];
        opt.ccR2 = ccR2[ci]; opt.ccG2 = ccG2[ci]; opt.ccB2 = ccB2[ci];
        opt.isStock = (ci == 0);
        opt.price = NCC_Pricing.PartPrice(recordId, "paint_cc", ci == 0);
        opt.ownedKey = (ci > 0) ? ("cc|" + IntToString(ci)) : "";
        ArrayPush(ccSub.children, opt);
        ci += 1;
      }
      ArrayPush(root.children, ccSub);
    }

    let skinSub: ref<NCC_MenuItem> = new NCC_MenuItem();
    skinSub.id = "paint_skins";
    skinSub.label = "Factory Skins & Liveries";
    skinSub.sub = "CDPR factory paint & trim packages";
    skinSub.desc = "Switch base appearance livery across this model family.";
    skinSub.kind = NCC_ItemKind.Submenu;
    skinSub.camPreset = NCC_CamPreset.Overview;

    let catList: array<NCC_CatalogLookEntry> = Deref(catalog);
    let seenApp: array<String>;
    let li: Int32 = 0;
    while li < ArraySize(catList) {
      let app: String = catList[li].skinApp;
      if NotEquals(app, "") && !NCC_PartsEngine.ArrayContainsStr(seenApp, app) {
        ArrayPush(seenApp, app);
        let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
        opt.id = "skin_" + IntToString(ArraySize(skinSub.children));
        opt.label = catList[li].lookLabel;
        opt.sub = app;
        opt.desc = "Switch base vehicle appearance to " + catList[li].lookLabel + ".";
        opt.kind = NCC_ItemKind.Skin;
        opt.camPreset = NCC_CamPreset.Overview;
        opt.skinApp = app;
        opt.price = NCC_Pricing.PartPrice(recordId, "paint_skin", false);
        opt.ownedKey = "skin|" + app;
        opt.installed = Equals(Deref(saved).skinApp, StringToName(app));
        ArrayPush(skinSub.children, opt);
      }
      li += 1;
    }
    if ArraySize(skinSub.children) > 0 {
      ArrayPush(root.children, skinSub);
    }

    return root;
  }

  public static func BuildMainMenu(
    gi: GameInstance,
    veh: wref<VehicleObject>,
    recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>,
    const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> array<ref<NCC_MenuItem>> {
    let menu: array<ref<NCC_MenuItem>>;

    let conversion: ref<NCC_MenuItem> = NCC_Type66.Menu(recordId, saved);
    let wheelKits: ref<NCC_MenuItem> = new NCC_MenuItem();
    let kits: ref<NCC_MenuItem> = NCC_Bodywork.BuildProBuildsMenu(veh, recordId, origs, catalog, saved, wheelKits);
    let pro66: ref<NCC_MenuItem> = NCC_Type66Build.Menu(conversion, saved);
    let pro: ref<NCC_MenuItem> = NCC_VariantEngine.BuildProBuildsMenu(veh, recordId, origs, saved, kits);
    if IsDefined(pro66) {
      let p66i: Int32 = 0;
      while p66i < ArraySize(pro66.children) {
        let p66it: ref<NCC_MenuItem> = pro66.children[p66i];
        p66it.isProBuild = true;
        ArrayInsert(pro.children, p66i, p66it);
        p66i += 1;
      }
    }
    if ArraySize(pro.children) > 0 { ArrayPush(menu, pro); }
    else if ArraySize(kits.children) > 0 { ArrayPush(menu, kits); }

    let cos: ref<NCC_MenuItem> = new NCC_MenuItem();
    cos.id = "cosmetics";
    cos.label = "Cosmetics";
    cos.sub = "Respray  //  Variant Paints  //  Decals  //  Liveries";
    cos.desc = "Paint the whole car or single panels, variant paint jobs, decals, signage, CrystalCoat, and liveries.";
    cos.kind = NCC_ItemKind.Submenu;
    cos.camPreset = NCC_CamPreset.Overview;
    let resp: ref<NCC_MenuItem> = NCC_Bodywork.BuildResprayMenu(veh, recordId, origs, saved);
    if ArraySize(resp.children) > 0 { ArrayPush(cos.children, resp); }
    let vpaints: ref<NCC_MenuItem> = NCC_VariantEngine.BuildVariantPaintsMenu(veh, recordId, saved);
    if IsDefined(vpaints) { ArrayPush(cos.children, vpaints); }
    let vdecals: ref<NCC_MenuItem> = NCC_VariantEngine.BuildSectionMenu(veh, recordId, "decals",
      "variant_decals", "Decals & Signage", "Variant decals, custom signage & stripe removal",
      "Install decals/signage from any variant of this chassis, or strip base decals/stripes.",
      NCC_CamPreset.Overview, origs, saved);
    if IsDefined(vdecals) { ArrayPush(cos.children, vdecals); }
    let decals: ref<NCC_MenuItem> = NCC_Bodywork.BuildDecalsMenu(veh, recordId, origs, catalog, saved);
    if IsDefined(decals) { ArrayPush(cos.children, decals); }

    let livery: ref<NCC_MenuItem> = NCC_Livery.BuildLiveryMenu(gi, veh, recordId, origs, catalog, saved);
    if IsDefined(livery) { ArrayPush(cos.children, livery); }
    let paintRoot: ref<NCC_MenuItem> = NCC_PartsEngine.BuildPaintMenu(recordId, catalog, saved);
    let pc: Int32 = 0;
    while pc < ArraySize(paintRoot.children) { ArrayPush(cos.children, paintRoot.children[pc]); pc += 1; }
    if ArraySize(cos.children) > 0 { ArrayPush(menu, cos); }

    let bw: ref<NCC_MenuItem> = new NCC_MenuItem();
    bw.id = "bodywork";
    bw.label = "Bodywork";
    bw.sub = "Bumpers, hood, trunk, doors, aero, roof, lights";
    bw.desc = "Body panels and bolt-ons, including panel removal (no doors / no hood / no trunk).";
    bw.kind = NCC_ItemKind.Submenu;
    bw.camPreset = NCC_CamPreset.Overview;

    let fbOpts: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildUnifiedZoneOptions(recordId, "bumpers_front", "Front Bumper", NCC_CamPreset.Front, origs, catalog, saved);
    NCC_CrossBody.AppendZone(veh, recordId, "bumpers_front", origs, saved, fbOpts);
    if ArraySize(fbOpts) > 1 {
      let fb: ref<NCC_MenuItem> = new NCC_MenuItem();
      fb.id = "bumpers_front";
      fb.label = "Front Bumper";
      fb.sub = IntToString(ArraySize(fbOpts) - 1) + " custom styles";
      fb.desc = "Swap front bumpers & bullbars. Automatically clears conflicting stock bumpers.";
      fb.kind = NCC_ItemKind.Submenu;
      fb.camPreset = NCC_CamPreset.Front;
      fb.children = fbOpts;
      ArrayPush(bw.children, fb);
    }

    let hoodOpts: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildUnifiedZoneOptions(recordId, "bonnet", "Hood", NCC_CamPreset.Hood, origs, catalog, saved);
    NCC_CrossBody.AppendZone(veh, recordId, "bonnet", origs, saved, hoodOpts);
    let hoodRm: array<ref<NCC_MenuItem>> = NCC_Bodywork.PanelRemovalOptions(veh, recordId, "hood", origs, saved);
    if ArraySize(hoodOpts) > 1 || ArraySize(hoodRm) > 0 {
      let hd: ref<NCC_MenuItem> = new NCC_MenuItem();
      hd.id = "bonnet";
      hd.label = "Hood";
      hd.sub = IntToString(Max(0, ArraySize(hoodOpts) - 1)) + " custom styles" + (ArraySize(hoodRm) > 0 ? "  //  No Hood" : "");
      hd.desc = "Swap vented, armored or custom hoods, or pull the hood off.";
      hd.kind = NCC_ItemKind.Submenu;
      hd.camPreset = NCC_CamPreset.Hood;
      if ArraySize(hoodOpts) > 1 {
        hd.children = hoodOpts;

        if ArraySize(hoodRm) > 0 { NCC_Bodywork.MergeRefit(hoodOpts[0], hoodRm[0]); }
      }
      else if ArraySize(hoodRm) > 0 { ArrayPush(hd.children, hoodRm[0]); }
      if ArraySize(hoodRm) > 1 { ArrayPush(hd.children, hoodRm[1]); }
      ArrayPush(bw.children, hd);
    }

    let aeroSubs: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildSlotSubmenus(recordId, "aero", NCC_CamPreset.Spoiler, origs, catalog, saved);
    if ArraySize(aeroSubs) > 0 {
      let ae: ref<NCC_MenuItem> = new NCC_MenuItem();
      ae.id = "aero";
      ae.label = "Spoilers & Aero";
      ae.sub = IntToString(ArraySize(aeroSubs)) + " aero slots";
      ae.desc = "Mount wings, spoilers, splitters, skirts, and widebody fender flares.";
      ae.kind = NCC_ItemKind.Submenu;
      ae.camPreset = NCC_CamPreset.Spoiler;
      ae.children = aeroSubs;
      ArrayPush(bw.children, ae);
    }

    let rbOpts: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildUnifiedZoneOptions(recordId, "bumpers_rear", "Rear Bumper", NCC_CamPreset.Rear, origs, catalog, saved);
    NCC_CrossBody.AppendZone(veh, recordId, "bumpers_rear", origs, saved, rbOpts);
    if ArraySize(rbOpts) > 1 {
      let rb: ref<NCC_MenuItem> = new NCC_MenuItem();
      rb.id = "rear_bumper_unified";
      rb.label = "Rear Bumper";
      rb.sub = IntToString(ArraySize(rbOpts) - 1) + " custom styles";
      rb.desc = "Swap rear bumper assembly.";
      rb.kind = NCC_ItemKind.Submenu;
      rb.camPreset = NCC_CamPreset.Rear;
      rb.children = rbOpts;
      ArrayPush(bw.children, rb);
    }

    let trOpts: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildUnifiedZoneOptions(recordId, "boot", "Trunk", NCC_CamPreset.Rear, origs, catalog, saved);
    NCC_CrossBody.AppendZone(veh, recordId, "boot", origs, saved, trOpts);
    let trRm: array<ref<NCC_MenuItem>> = NCC_Bodywork.PanelRemovalOptions(veh, recordId, "trunk", origs, saved);
    if ArraySize(trOpts) > 1 || ArraySize(trRm) > 0 {
      let tr: ref<NCC_MenuItem> = new NCC_MenuItem();
      tr.id = "trunk_unified";
      tr.label = "Trunk";
      tr.sub = IntToString(Max(0, ArraySize(trOpts) - 1)) + " custom styles" + (ArraySize(trRm) > 0 ? "  //  No Trunk" : "");
      tr.desc = "Swap the trunk / decklid, or pull it off.";
      tr.kind = NCC_ItemKind.Submenu;
      tr.camPreset = NCC_CamPreset.Rear;
      if ArraySize(trOpts) > 1 {
        tr.children = trOpts;

        if ArraySize(trRm) > 0 { NCC_Bodywork.MergeRefit(trOpts[0], trRm[0]); }
      }
      else if ArraySize(trRm) > 0 { ArrayPush(tr.children, trRm[0]); }
      if ArraySize(trRm) > 1 { ArrayPush(tr.children, trRm[1]); }
      ArrayPush(bw.children, tr);
    }

    let exSubs: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildSlotSubmenus(recordId, "exhaust_part", NCC_CamPreset.Exhaust, origs, catalog, saved);

    if ArraySize(exSubs) > 0 {
      let ex: ref<NCC_MenuItem> = new NCC_MenuItem();
      ex.id = "exhaust";
      ex.label = "Exhaust";
      ex.sub = IntToString(ArraySize(exSubs)) + " slots";
      ex.desc = "Exhaust pipes, mufflers and tips.";
      ex.kind = NCC_ItemKind.Submenu;
      ex.camPreset = NCC_CamPreset.Exhaust;
      ex.children = exSubs;
      ArrayPush(bw.children, ex);
    }
    let ebSubs: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildSlotSubmenus(recordId, "engine_bay", NCC_CamPreset.EngineBay, origs, catalog, saved);

    if ArraySize(ebSubs) == 0 && NCC_PartsEngine.HasEngineLid(origs) {
      ebSubs = NCC_PartsEngine.BuildSlotSubmenusStockOnly(recordId, "engine_bay", NCC_CamPreset.EngineBay, origs, catalog, saved);
    }
    if ArraySize(ebSubs) > 0 {
      let eb: ref<NCC_MenuItem> = new NCC_MenuItem();
      eb.id = "engine_bay";
      eb.label = "Engine Bay";
      eb.sub = IntToString(ArraySize(ebSubs)) + " slots";
      eb.desc = "Engine covers, scoops, intakes and engine-bay parts. The bay opens so you can see them.";
      eb.kind = NCC_ItemKind.Submenu;
      eb.camPreset = NCC_CamPreset.EngineBay;
      eb.children = ebSubs;
      ArrayPush(bw.children, eb);
    }

    let doorRm: ref<NCC_MenuItem> = NCC_Bodywork.BuildDoorsMenu(veh, recordId, origs, saved);
    let doorSubs: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildSlotSubmenus(recordId, "doors", NCC_CamPreset.Side, origs, catalog, saved);
    NCC_CrossBody.AppendDoors(veh, recordId, origs, saved, doorSubs);
    let mirSt: ref<NCC_MenuItem> = NCC_Mirrors.BuildMenu(veh, recordId, origs, saved);
    if IsDefined(doorRm) || ArraySize(doorSubs) > 0 || IsDefined(mirSt) {
      let dr: ref<NCC_MenuItem> = new NCC_MenuItem();
      dr.id = "doors";
      dr.label = "Doors & Mirrors";
      dr.sub = IsDefined(doorRm) ? "Door removal  //  door & mirror styles" : "Door & mirror styles";
      dr.desc = "Remove doors for an open build, or swap door skins and mirrors.";
      dr.kind = NCC_ItemKind.Submenu;
      dr.camPreset = NCC_CamPreset.Side;
      if IsDefined(doorRm) { ArrayPush(dr.children, doorRm); }
      let dk: Int32 = 0;
      while dk < ArraySize(doorSubs) { ArrayPush(dr.children, doorSubs[dk]); dk += 1; }
      if IsDefined(mirSt) { ArrayPush(dr.children, mirSt); }
      ArrayPush(bw.children, dr);
    }

    let roofSubs: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildSlotSubmenus(recordId, "roof", NCC_CamPreset.Roof, origs, catalog, saved);
    let othSubs: array<ref<NCC_MenuItem>>  = NCC_PartsEngine.BuildSlotSubmenus(recordId, "other", NCC_CamPreset.Roof, origs, catalog, saved);
    if ArraySize(roofSubs) > 0 || ArraySize(othSubs) > 0 {
      let bo: ref<NCC_MenuItem> = new NCC_MenuItem();
      bo.id = "bolt_ons";
      bo.label = "Roof & Accessories";
      bo.sub = IntToString(ArraySize(roofSubs) + ArraySize(othSubs)) + " slots";
      bo.desc = "Roof racks, Nomad turrets, cages, armor and other bolt-ons.";
      bo.kind = NCC_ItemKind.Submenu;
      bo.camPreset = NCC_CamPreset.Roof;
      let k: Int32 = 0;
      while k < ArraySize(roofSubs) { ArrayPush(bo.children, roofSubs[k]); k += 1; }
      k = 0;
      while k < ArraySize(othSubs) { ArrayPush(bo.children, othSubs[k]); k += 1; }
      ArrayPush(bw.children, bo);
    }

    let tint: ref<NCC_MenuItem> = NCC_Bodywork.BuildWindowTint(veh, recordId, origs, saved);
    let wcol: ref<NCC_MenuItem> = NCC_GlassTint.BuildMenu(veh, recordId, origs, saved);
    if IsDefined(wcol) && IsDefined(tint) { ArrayInsert(tint.children, 0, wcol); }
    else if IsDefined(wcol) { tint = new NCC_MenuItem(); tint.id = "tint"; tint.label = "Window Tint"; tint.kind = NCC_ItemKind.Submenu; tint.camPreset = NCC_CamPreset.Side; ArrayPush(tint.children, wcol); }
    if IsDefined(tint) { ArrayPush(bw.children, tint); }
    let plates: ref<NCC_MenuItem> = NCC_Bodywork.BuildPlatesMenu(veh, recordId, origs, saved);
    if IsDefined(plates) { ArrayPush(bw.children, plates); }
    let vplates: ref<NCC_MenuItem> = NCC_VariantEngine.BuildSectionMenu(veh, recordId, "plates",
      "variant_plates", "License Plate Hardware", "Fit or remove factory license plate",
      "Mount or remove the license plate mesh from any variant of this chassis.",
      NCC_CamPreset.Rear, origs, saved);
    if IsDefined(vplates) { ArrayPush(bw.children, vplates); }
    let vlights: ref<NCC_MenuItem> = NCC_VariantEngine.BuildSectionMenu(veh, recordId, "lights_bars",
      "lights_bars", "Lightbars & Top Bar Systems", "Lightbars, spotlights, strobes & beacons",
      "Install or remove lightbars, bumper strobes, roof spotlights, and taxi signs from any variant.",
      NCC_CamPreset.Roof, origs, saved);
    if IsDefined(vlights) { ArrayPush(bw.children, vlights); }
    let vwin: ref<NCC_MenuItem> = NCC_VariantEngine.BuildSectionMenu(veh, recordId, "windows_grating",
      "windows_grating", "Window Grating & Armor", "Armored windows, grates & cages",
      "Swap armored rear/side windows and window grating from any variant of this chassis.",
      NCC_CamPreset.Side, origs, saved);
    if IsDefined(vwin) { ArrayPush(bw.children, vwin); }
    let vtrim: ref<NCC_MenuItem> = NCC_VariantEngine.BuildSectionMenu(veh, recordId, "body_trim",
      "body_trim", "Body Armor & Trim Overlays", "Police/Nomad overlays, pushbars, sensors & clutter",
      "Add or remove body armor overlays, door armor, pushbars, roof sensors, and base-only trim.",
      NCC_CamPreset.Overview, origs, saved);
    if IsDefined(vtrim) { ArrayPush(bw.children, vtrim); }
    let vbrowser: ref<NCC_MenuItem> = NCC_VariantEngine.BuildVariantPartsBrowser(veh, recordId, origs, saved);
    if IsDefined(vbrowser) { ArrayPush(bw.children, vbrowser); }

    let bolt: ref<NCC_MenuItem> = NCC_CrossParts.BuildBoltOnsMenu(veh, recordId, saved);
    if IsDefined(bolt) { ArrayPush(bw.children, bolt); }
    let uni: ref<NCC_MenuItem> = NCC_Universal.BuildMenu(veh, recordId, saved);
    if IsDefined(uni) { ArrayPush(bw.children, uni); }
    if IsDefined(pro) && ArraySize(kits.children) > 0 { ArrayPush(bw.children, kits); }
    ArrayPush(menu, bw);

    let perfRoot: ref<NCC_MenuItem> = new NCC_MenuItem();
    perfRoot.id = "perf";
    let engSwap: ref<NCC_MenuItem> = NCC_EngineSwap.BuildMenu(recordId, saved, origs);

    let trb: ref<NCC_MenuItem> = NCC_Turbo.BuildMenu(veh, recordId, saved);

    let ebc: ref<NCC_MenuItem> = NCC_EngineLook.BuildMenu(veh, recordId, saved);
    let pIns: Int32 = 0;
    if IsDefined(trb) { trb.label = "Induction"; trb.sub = "Turbo + intake  //  " + trb.sub; ArrayPush(perfRoot.children, trb); pIns += 1; }

    if IsDefined(engSwap) { ArrayInsert(perfRoot.children, pIns, engSwap); pIns += 1; }
    if IsDefined(ebc) { ArrayInsert(perfRoot.children, pIns, ebc); pIns += 1; }

    if IsDefined(conversion) { ArrayPush(perfRoot.children, conversion); }
    ArrayPush(menu, perfRoot);

    let whRoot: ref<NCC_MenuItem> = new NCC_MenuItem();
    whRoot.id = "wheels";
    whRoot.label = "Wheels";
    whRoot.sub = "Rim sets, rim colour, ride height, camber, track";
    whRoot.desc = "Fit complete per-corner matched wheels and dial in your ride height, camber, and widebody track.";
    whRoot.kind = NCC_ItemKind.Submenu;
    whRoot.camPreset = NCC_CamPreset.Wheels;

    let wSets: array<ref<NCC_MenuItem>> = NCC_PartsEngine.BuildWheelSetOptions(recordId, IsDefined(veh as BikeObject), origs, catalog, saved);
    if ArraySize(wSets) > 1 {
      let wsSub: ref<NCC_MenuItem> = new NCC_MenuItem();
      wsSub.id = "wheels_all";
      wsSub.label = IsDefined(veh as BikeObject) ? "Wheel Sets" : "Wheel Sets (All 4)";
      wsSub.sub = IntToString(ArraySize(wSets) - 1) + " matched wheel styles";
      wsSub.desc = "Swap complete matched rims & tyres on every corner simultaneously.";
      wsSub.kind = NCC_ItemKind.Submenu;
      wsSub.camPreset = NCC_CamPreset.Wheels;
      wsSub.children = wSets;
      ArrayPush(whRoot.children, wsSub);
    }
    let rimPaint: ref<NCC_MenuItem> = NCC_Bodywork.BuildPaintZone(veh, recordId, "rims", "Rim Colour", origs, saved);
    if IsDefined(rimPaint) { ArrayPush(whRoot.children, rimPaint); }

    let xr: ref<NCC_MenuItem> = NCC_CrossParts.BuildRimsMenu(recordId, origs, saved);
    if IsDefined(xr) { ArrayInsert(whRoot.children, (ArraySize(wSets) > 1) ? 1 : 0, xr); }
    let xt: ref<NCC_MenuItem> = NCC_Tyres.BuildTyresMenuFor(veh, recordId, origs, saved);
    if IsDefined(xt) { ArrayInsert(whRoot.children, ((ArraySize(wSets) > 1) ? 1 : 0) + (IsDefined(xr) ? 1 : 0), xt); }
    let pkg: ref<NCC_MenuItem> = NCC_Packages.BuildMenu(recordId, saved);
    if IsDefined(pkg) { ArrayPush(whRoot.children, pkg); }
    let vwhl: ref<NCC_MenuItem> = NCC_VariantEngine.BuildVariantWheelsMenu(veh, recordId, saved);
    if IsDefined(vwhl) { ArrayPush(whRoot.children, vwhl); }
    if ArraySize(wheelKits.children) > 0 { ArrayPush(whRoot.children, wheelKits); }
    ArrayPush(menu, whRoot);

    let inter: ref<NCC_MenuItem> = NCC_Bodywork.BuildInteriorMenu(veh, recordId, origs, saved);
    let vihw: ref<NCC_MenuItem> = NCC_VariantEngine.BuildSectionMenu(veh, recordId, "interior_hw",
      "interior_hw", "Cabin Hardware & Clutter", "Partition cages, MDT consoles, bobblehead & props",
      "Install police partitions/MDTs or remove base cabin clutter and props.",
      NCC_CamPreset.Interior, origs, saved);
    if IsDefined(vihw) { ArrayPush(inter.children, vihw); }
    let xs: ref<NCC_MenuItem> = NCC_CrossParts.BuildSteeringMenu(recordId, origs, saved);
    if IsDefined(xs) { ArrayInsert(inter.children, 0, xs); }
    let xseat: ref<NCC_MenuItem> = NCC_Seats.BuildSeatsMenu(veh, recordId, origs, saved);
    if IsDefined(xseat) { ArrayInsert(inter.children, 0, xseat); }
    let xtrim: ref<NCC_MenuItem> = NCC_Seats.BuildTrimsMenu(veh, recordId, origs, saved);
    if IsDefined(xtrim) { ArrayInsert(inter.children, Min(1, ArraySize(inter.children)), xtrim); }
    let xstitch: ref<NCC_MenuItem> = NCC_Stitch.BuildStitchMenu(veh, recordId, origs, saved);
    if IsDefined(xstitch) { ArrayInsert(inter.children, ArraySize(inter.children) < 3 ? ArraySize(inter.children) : 2, xstitch); }
    if ArraySize(inter.children) > 0 { ArrayPush(menu, inter); }

    if StrContains(recordId, "thorton_mackinaw") { NCC_Bodywork.MatchMackinawTrim(menu, origs); }
    return menu;
  }

  public static func MeshPathOf(idx: Int32) -> String {

    if idx >= 899992 && idx <= 899997 { return NCC_CatalogData.GetMeshPath(NCC_EngineSwap.NativeMesh(idx)); }

    if idx == 899998 { return "ethan\\nccstripes\\door_fl.mesh"; }
    if idx == 899999 { return "ethan\\nccstripes\\door_fr.mesh"; }
    if idx >= 1200000 && idx < 1300000 { return NCC_VariantData.MeshPath(idx - 1200000); }
    if idx >= 1000000 { return NCC_Seats.MeshPathOf(idx - 1000000); }
    if idx >= 900000 { return ""; }
    if idx >= 800000 { return NCC_Bodywork.PlateMeshPath(idx - 800000); }
    if idx >= 780000 && idx < 800000 { return NCC_Mirrors.PathOf(idx - 780000); }
    if idx >= 600000 && idx < 780000 { return NCC_Universal.PathOf(idx - 600000); }
    if idx >= 500000 { return NCC_Tyres.TyreMeshPath(idx - 500000); }
    if idx >= 400000 && idx < 500000 { return NCC_CrossBody.MeshPathOf(idx - 400000); }
    if idx >= 300000 { return NCC_CrossParts.BoltOnPath(idx - 300000); }
    if idx >= 200000 {
      let rows: array<String> = NCC_CrossData.GetSteeringRows();
      let r: Int32 = idx - 200000;
      if r >= ArraySize(rows) { return ""; }
      let f: array<String> = StrSplit(rows[r], "|");
      return ArraySize(f) > 3 ? f[3] : "";
    }

    if idx == 100076 { return NCC_CrossData.GetRimMeshPath(75); }
    if idx >= 100000 { return NCC_CrossData.GetRimMeshPath(idx - 100000); }
    return (idx >= 0) ? NCC_CatalogData.GetMeshPath(idx) : "";
  }

  public static func ArrayContainsStr(const arr: script_ref<array<String>>, val: String) -> Bool {
    let a: array<String> = Deref(arr);
    let i: Int32 = 0;
    while i < ArraySize(a) {
      if Equals(a[i], val) { return true; }
      i += 1;
    }
    return false;
  }
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_StripeRefresh extends DelayCallback {
  public let part: wref<IComponent>;
  public let hash: Uint64;
  public func Call() -> Void {
    let c: ref<IComponent> = this.part;
    if !IsDefined(c) || !c.IsEnabled() || NCC_PartsEngine.MeshCompHash(c) != this.hash
      || NotEquals(NCC_PartsEngine.MeshCompApp(c), n"ncc_r7_amber") || NCC_PartsEngine.MeshCompChunkMask(c) != 1ul { return; }
    c.Toggle(false);
    c.Toggle(true);
    NCC_PartsEngine.MeshCompTempHide(c, false);
    c.LoadAppearance(true);
  }
}
