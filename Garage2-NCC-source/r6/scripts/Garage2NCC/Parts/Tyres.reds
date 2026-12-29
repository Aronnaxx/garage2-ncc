module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_RimFit {
  public static func NomadCover(record: String, name: String) -> Bool {
    if StrContains(record, "galena_nomad") {
      return Equals(name, "wheel_02_br_b") || Equals(name, "v_standard2_chevalier_thrax__ext01_wheel_bl_01");
    }
    if !StrContains(record, "quadra_type66_nomad") { return false; }
    return Equals(name, "wheel_01_fl_b") || Equals(name, "wheel_01_fr_b") || Equals(name, "wheel_02_fr_b")
      || Equals(name, "wheel_fl_03") || Equals(name, "wheel_br_03") || StrContains(name, "archer_hella__ext01_wheel_fl_03");
  }
  public static func PositiveSide(record: String, side: String) -> Bool {
    return Equals(side, "1") || StrContains(record, "villefort_deleon_sport") || StrContains(record, "thorton_colby_pickup_kurtz");
  }

  public static func IsRimCompName(compName: String) -> Bool {
    let n: String = StrLower(compName);
    if NCC_TyreFit.WheelCargo(n) || Equals(n, "wheel_01_bl_a4088") || Equals(n, "wheel_01_br_a1880") || StrContains(n, "brennan_apollo__")
      || StrContains(n, "hubcap") || StrContains(n, "spare_") || StrContains(n, "trunk_") { return false; }
    if StrEndsWith(n, "_trunk") || Equals(n, "wheel_01_fr_a6437") || StrContains(n, "graffiti") || Equals(n, "wheel_fl_c_01")
      || Equals(n, "wheel_fr_c_01") { return false; }

    if StrBeginsWith(n, "wheel_cortes_") || StrBeginsWith(n, "wheel_hellhound_") || StrBeginsWith(n, "wheel_riptide_")
      || Equals(n, "wheel_bl_a_b") || Equals(n, "wheel_br_a_b") { return false; }
    if !(StrBeginsWith(n, "wheel_") || StrContains(n, "__ext01_wheel_")) { return false; }
    return !(StrContains(n, "tire") || StrContains(n, "tyre") || StrContains(n, "center") || StrContains(n, "cover")
      || StrContains(n, "caliper") || StrContains(n, "brake") || StrContains(n, "shadow") || StrContains(n, "flat")
      || StrContains(n, "sticker") || StrContains(n, "holo") || StrContains(n, "stwheel") || StrContains(n, "steering")
      || StrContains(n, "destr") || StrContains(n, "_lod"));
  }

  public static func IsFront(compName: String) -> Bool {
    let n: String = StrLower(compName);
    if StrContains(n, "columbus__ext01_wheel_quadra66_b2_fl_01") { return false; }
    return StrContains(n, "__ext01_wheel_kurtz_03") || StrContains(n, "_fl") || StrContains(n, "_fr") || StrContains(n, "front")
      || StrContains(n, "wheel_f_") || StrEndsWith(n, "wheel_f");
  }

  public static func LipMm(path: String) -> Float {
    let p: String = NCC_Tyres.NormPath(path);
    if StrLen(p) == 0 { return 0.0; }
    let idx: Int32 = -1;
    let i: Int32 = 0;
    while i < 2000 && idx < 0 {
      let mp: String = NCC_CrossData.GetRimMeshPath(i);
      if StrLen(mp) == 0 { i = 2000; }
      else {
        if Equals(NCC_Tyres.NormPath(mp), p) { idx = i; }
        i += 1;
      }
    }
    if idx < 0 { return 0.0; }
    let rows: array<String> = NCC_CrossData.GetRimRows();
    for r in rows {
      let f: array<String> = StrSplit(r, "|");
      if ArraySize(f) >= 9 {
        let f3: String = f[3];
        let ix: array<String> = StrSplit(f3, ",");
        if ArraySize(ix) >= 4 {
          let a0: String = ix[0];
          let a2: String = ix[2];
          if StringToInt(a0, -1) == idx { let rf: String = f[5]; return StringToFloat(rf, 0.0); }
          if StringToInt(a2, -1) == idx { let rb: String = f[7]; return StringToFloat(rb, 0.0); }
        }
      }
    }
    return 0.0;
  }

  private static func CarLipMm(veh: wref<VehicleObject>, front: Bool) -> Float {
    let row: String = NCC_CrossData.GetCarWheelRow(NCC_PartsEngine.ModelKey(NCC_PartsEngine.RecordIdOf(veh)));
    let f: array<String> = StrSplit(row, "|");
    if ArraySize(f) < 8 { return 0.0; }
    let v: String = front ? f[4] : f[7];
    return StringToFloat(v, 0.0);
  }

  public static func Factor(veh: wref<VehicleObject>, compName: String, fac: String, tgt: String) -> Float {
    if Equals(fac, tgt) { return 1.0; }
    let lt: Float = NCC_RimFit.LipMm(tgt);
    if lt <= 1.0 { return 1.0; }
    let lf: Float = NCC_RimFit.LipMm(fac);
    if lf <= 1.0 && NotEquals(fac, "") {
      let outer: Vector3 = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(fac)), false);
      lf = outer.Y;
    }
    if lf <= 1.0 { lf = NCC_RimFit.CarLipMm(veh, NCC_RimFit.IsFront(compName)); }
    if lf <= 1.0 { return 1.0; }
    let k: Float = lf / lt;
    if k < 0.82 || k > 1.22 {

      let sys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
      if !IsDefined(sys) { return 1.0; }
      let fitted: ref<NCC_TyreFitEntry> = sys.Entry(NCC_TyreFitSystem.Key(veh, compName));
      if !IsDefined(fitted) { return 1.0; }
      let baseScale: Vector3 = fitted.facScale;
      let installed: Float = k * AbsF(baseScale.Y);
      if installed < 0.82 || installed > 1.22 { return 1.0; }
    }
    return k;
  }

  public static func SeatPatchedRims(veh: wref<VehicleObject>, const patches: script_ref<array<NCC_PartPatch>>) -> Void {
    if !IsDefined(veh) || IsDefined(veh as BikeObject) { return; }
    for p in Deref(patches) {
      if !p.hideComp && !p.restoreFactory && p.meshIdx >= 0 && NCC_RimFit.IsRimCompName(p.compName) {
        NCC_RimFit.SeatCorner(veh, p.compName, p.meshPath, patches);
      }
    }
  }

  private static func CatalogPair(const patches: script_ref<array<NCC_PartPatch>>, name: String) -> Bool {
    for patch in Deref(patches) {
      if Equals(patch.compName, name) {
        return !patch.restoreFactory && !patch.hideComp && patch.meshIdx >= 0 && patch.meshIdx < 100000;
      }
    }
    return false;
  }

  private static func SetScale(mc: ref<MeshComponent>, value: Vector3) -> Void {
    let current: Vector3 = mc.visualScale;
    if AbsF(current.X - value.X) < 0.0005 && AbsF(current.Y - value.Y) < 0.0005 && AbsF(current.Z - value.Z) < 0.0005 { return; }
    mc.visualScale = value;
    mc.LoadAppearance(true);
  }

  public static func AxleTyre(veh: wref<VehicleObject>, nm: String) -> ref<MeshComponent> {

    if (Equals(nm, "wheel_01_bl_b") || Equals(nm, "wheel_01_br_b"))
      && StrContains(NCC_PartsEngine.RecordIdOf(veh), "makigai_tanishi") { return null; }
    let tail: String = StrMid(nm, 6);
    let tyre: ref<MeshComponent> = veh.FindComponentByName(StringToName("tire_" + tail)) as MeshComponent;
    if !IsDefined(tyre) { tyre = veh.FindComponentByName(StringToName("tyre_" + tail)) as MeshComponent; }
    if IsDefined(tyre) && tyre.IsEnabled() { return tyre; }

    if Equals(nm, "wheel_fl_03") { tail = "01_fl_a"; }
    if Equals(nm, "wheel_fr_04") { tail = "01_fr_a"; }
    if Equals(nm, "wheel_fl_b_03") { tail = "01_fl_b"; }
    if Equals(nm, "wheel_fr_b_03") { tail = "01_fr_b"; }

    if Equals(nm, "wheel_02_bl_b") { tail = "01_bl_b"; }
    if Equals(nm, "wheel_02_br_b") { tail = "01_br_b"; }
    if StrContains(nm, "columbus__ext01_wheel_quadra66_b2_fl_01") { tail = "01_bl_a"; }
    if Equals(nm, "wheel_fl_a_01") { tail = "01_fl_a"; }
    if Equals(nm, "wheel_fr_a_01") { tail = "01_fr_a"; }
    if Equals(nm, "wheel_fl_b_01") { tail = "01_fl_b"; }
    if Equals(nm, "wheel_fr_b_01") { tail = "01_fr_b"; }
    if Equals(nm, "wheel_bl_a") { tail = "01_bl_a"; }
    if Equals(nm, "wheel_br_a") { tail = "01_br_a"; }
    tyre = veh.FindComponentByName(StringToName("tire_" + tail)) as MeshComponent;
    if IsDefined(tyre) && tyre.IsEnabled() { return tyre; }

    let tag: String = "";
    let corners: array<String> = ["_fl_", "_fr_", "_bl_", "_br_"];
    for token in corners { if StrContains(nm + "_", token) { tag = token; } }
    if StrContains(nm, "__ext01_wheel_kurtz_03") { tag = "_fl_"; }
    if Equals(tag, "") { return null; }
    let match: ref<MeshComponent>;
    for c in veh.GetComponents() {
      let name: String = StrLower(NameToString(c.GetName()));
      if c.IsEnabled() && NCC_TyreFit.IsTyreCompName(name) && StrContains(name + "_", tag) {
        if IsDefined(match) { return null; }
        match = c as MeshComponent;
      }
    }
    return match;
  }

  private static func SeatCorner(veh: wref<VehicleObject>, compName: String, path: String,
                                 const patches: script_ref<array<NCC_PartPatch>>) -> Void {
    let nm: String = StrLower(compName);
    if Equals(path, "") { return; }
    let rim: ref<MeshComponent> = veh.FindComponentByName(StringToName(compName)) as MeshComponent;
    if !IsDefined(rim) || !rim.IsEnabled() { return; }
    if NCC_PartsEngine.MeshCompHash(rim) != ResRef.GetHash(ResRef.FromString(path)) { return; }
    let tyre: ref<MeshComponent> = NCC_RimFit.AxleTyre(veh, nm);
    if !IsDefined(tyre) || !tyre.IsEnabled() { return; }
    let model: String = NCC_PartsEngine.ModelKey(NCC_PartsEngine.RecordIdOf(veh));
    let car: String = NCC_CrossData.GetCarWheelRow(model);
    let fields: array<String> = StrSplit(car, "|");
    if ArraySize(fields) <= 10 { return; }
    let side: String = fields[10];
    let positive: Bool = NCC_RimFit.PositiveSide(NCC_PartsEngine.RecordIdOf(veh), side);
    let paired: Bool = NCC_RimFit.CatalogPair(patches, compName) && NCC_RimFit.CatalogPair(patches, NameToString(tyre.GetName()));
    if paired {
      let rh: Uint64 = NCC_PartsEngine.MeshCompHash(rim);
      let th: Uint64 = NCC_PartsEngine.MeshCompHash(tyre);
      let front: Bool = NCC_RimFit.IsFront(compName);
      let left: Bool = StrContains(nm, "_fl") || StrContains(nm, "_bl") || StrContains(nm, "__ext01_wheel_kurtz_03");
      let modelName: CName = StringToName(model);
      let fit: NCC_AxleFit = NCC_WheelEdges.Assembly(modelName, rh, th, front, left);
      if fit.known {
        NCC_TyreFit.ClearHub(veh, tyre, rh, th, front, positive, fit);
        NCC_RimFit.SetScale(tyre, fit.tyreSize);
        NCC_RimFit.SetScale(rim, fit.wheelSize);
        NCC_TyreFit.SeatPair(veh, rim, tyre, fit.spacing, positive);
        if AbsF(fit.spacing) <= 0.25 { return; }
      } else {
        NCC_TyreFit.MatchTread(veh, tyre);
        NCC_TyreFit.SeatPair(veh, rim, tyre, 1.0, positive);
      }
    }
    let system: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(system) { return; }
    let entry: ref<NCC_TyreFitEntry> = system.Entry(NCC_TyreFitSystem.Key(veh, compName));
    if !IsDefined(entry) || (!paired && Equals(entry.facPath, NCC_Tyres.NormPath(path))) { return; }

    let flange: Vector3 = NCC_WheelEdges.Edge(NCC_PartsEngine.MeshCompHash(rim), positive);
    let bead: Vector3 = NCC_WheelEdges.Edge(NCC_PartsEngine.MeshCompHash(tyre), positive);
    let rs: Vector3 = rim.visualScale;
    let ts: Vector3 = tyre.visualScale;
    let lip: Float = flange.Y * AbsF(rs.Y);
    let opening: Float = bead.Y * AbsF(ts.Y);
    if lip <= 1.0 || opening <= 1.0 { return; }
    let k: Float = 1.0;
    let width: Float = 1.0;
    if lip < opening + 2.0 {
      k = (opening + 6.0) / lip;
      if k > (paired ? 1.35 : 1.18) { return; }
    }

    let edge: Float = flange.X * AbsF(rs.X);
    let sidewall: Float = bead.X * AbsF(ts.X) + bead.Z * 1000.0 * (NCC_TyreFit.MountedX(veh, tyre) - NCC_TyreFit.MountedX(veh, rim));
    if edge > 30.0 && sidewall > 30.0 && AbsF(edge - sidewall) > 12.0 {
      let ratio: Float = (sidewall + 2.0) / edge;
      let linked: Bool = !paired && IsDefined(NCC_TyreFit.ParentRim(veh, tyre));

      let narrowRear: Bool = NCC_PartsEngine.MeshCompHash(rim) == 516192664801688034ul
        && StrContains(model, "quadra_sport") && !NCC_RimFit.IsFront(compName);
      if (ratio >= 0.74 && ratio <= 1.33) || (linked && ratio >= 0.52 && ratio <= 1.70)
        || (narrowRear && ratio >= 0.35 && ratio < 0.74) { width = ratio; }
      else { NCC_TyreFit.MoveRim(veh, rim, tyre, 0.001 * bead.Z * (sidewall + 2.0 - edge)); }
    }
    if k == 1.0 && width == 1.0 { return; }
    rim.visualScale = new Vector3(rs.X * width, rs.Y * k, rs.Z * k);
    rim.LoadAppearance(true);
  }

  public static func FitRim(veh: wref<VehicleObject>, c: ref<IComponent>, compName: String, targetPath: String, aftermarket: Bool) -> Bool {
    let mc: ref<MeshComponent> = c as MeshComponent;
    if !IsDefined(mc) { return false; }
    let fsys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(fsys) { return false; }
    let key: String = NCC_TyreFitSystem.Key(veh, compName);
    let cur: String = NCC_Tyres.NormPath(ResRef.ToString(NCC_PartsEngine.MeshCompResRef(c)));
    let tgt: String = NCC_Tyres.NormPath(targetPath);
    let e: ref<NCC_TyreFitEntry> = fsys.Entry(key);
    if !IsDefined(e) {

      e = fsys.Add(key, cur, mc.meshAppearance, mc.visualScale);
    }
    let old: Vector4 = e.lastOff;
    if AbsF(old.X) + AbsF(old.Y) + AbsF(old.Z) > 0.00001 {
      if NotEquals(cur, e.facPath) || Equals(e.lastPath, e.facPath) {
        let pos: Vector4 = mc.GetLocalPosition();
        NCC_TyreFit.ResetChild(veh, mc, old, new Vector4(0.0, 0.0, 0.0, 0.0));
        mc.SetLocalPosition(new Vector4(pos.X - old.X, pos.Y - old.Y, pos.Z - old.Z, pos.W));
      }
      e.lastOff = new Vector4(0.0, 0.0, 0.0, 0.0);
    }
    let k: Float = NCC_RimFit.Factor(veh, compName, e.facPath, tgt);

    let sameFace: Bool = Equals(e.facPath, tgt);
    if aftermarket || !sameFace { k *= NCC_Variants.RimSizeFor(veh); }
    let fs: Vector3 = e.facScale;
    let ns: Vector3 = new Vector3(sameFace ? fs.X : fs.X * k, fs.Y * k, fs.Z * k);
    let cs: Vector3 = mc.visualScale;
    e.lastPath = tgt;
    if AbsF(cs.X - ns.X) < 0.0005 && AbsF(cs.Y - ns.Y) < 0.0005 && AbsF(cs.Z - ns.Z) < 0.0005 { return false; }
    mc.visualScale = ns;

    return true;
  }
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_TyreFit {

  public static func WheelCargo(name: String) -> Bool {
    return StrBeginsWith(name, "v_standard3_thorton_mackinaw_nomad__ext01_tire_fl_")
      || StrBeginsWith(name, "v_standard3_makigai_tanishi__ext01_tire_")
      || StrBeginsWith(name, "v_standard3_makigai_tanishi__ext01_wheel_");
  }

  public static func IsTyreCompName(compName: String) -> Bool {
    let n: String = StrLower(compName);
    if NCC_TyreFit.WheelCargo(n) || !(StrContains(n, "tire") || StrContains(n, "tyre")) { return false; }
    return !(StrContains(n, "shadow") || StrContains(n, "flat") || StrContains(n, "burnt") || StrContains(n, "destr") || StrContains(n, "_lod")
      || StrContains(n, "trunk_") || StrEndsWith(n, "_trunk") || StrContains(n, "spare_") || StrContains(n, "brennan_apollo__"));
  }

  private static func Dims(idx: Int32, out r: Float, out w: Float, out c: Float) -> Bool {
    if idx < 0 { return false; }
    let s: String = NCC_TyreData.GetTyreMeshDims(idx);
    if StrLen(s) == 0 { return false; }
    let f: array<String> = StrSplit(s, "|");
    if ArraySize(f) < 4 { return false; }
    let f0: String = f[0];
    let f2: String = f[2];
    let f3: String = f[3];
    r = Cast<Float>(StringToInt(f0, 0)) / 1000.0;
    w = Cast<Float>(StringToInt(f2, 0)) / 1000.0;
    c = Cast<Float>(StringToInt(f3, 0)) / 1000.0;
    return r > 0.05 && w > 0.02;
  }

  private static func Side(c: Float) -> Int32 {
    if AbsF(c) < 0.015 { return 0; }
    return c > 0.0 ? 1 : -1;
  }

  public static func Scale(fac: String, tgt: String, out kx: Float, out kr: Float, out dx: Float) -> Bool {
    kx = 1.0;
    kr = 1.0;
    dx = 0.0;
    if Equals(fac, tgt) { return true; }
    let fi: Int32 = NCC_TyreData.FindTyreMesh(fac);
    let ti: Int32 = NCC_TyreData.FindTyreMesh(tgt);
    return NCC_TyreFit.ScaleIndices(fi, ti, kx, kr, dx);
  }

  public static func InnerMm(idx: Int32) -> Float {
    if idx < 0 { return 0.0; }
    let f: array<String> = StrSplit(NCC_TyreData.GetTyreMeshDims(idx), "|");
    if ArraySize(f) < 2 { return 0.0; }
    let value: String = f[1];
    return StringToFloat(value, 0.0);
  }

  public static func Seated(row: String, factory: array<Int32>, limits: array<Float>, positive: Bool) -> Bool {
    let parts: array<String> = StrSplit(row, "|");
    if ArraySize(parts) < 4 { return false; }
    let list: String = parts[3];
    let ids: array<String> = StrSplit(list, ",");
    if ArraySize(ids) != 4 { return false; }
    let i: Int32 = 0;
    while i < 4 {
      let limit: Float = limits[i];
      let fi: Int32 = factory[i];
      let ti: Int32 = StringToInt(ids[i], -1);
      if limit > 0.0 && ti != fi {
        let kx: Float;
        let kr: Float;
        let dx: Float;
        if !NCC_TyreFit.ScaleIndices(fi, ti, kx, kr, dx) { return false; }
        let path: String = NCC_TyreData.GetTyreMeshPath(ti);
        let face: Vector3 = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(path)), positive);
        let inner: Float = face.Y > 0.0 ? face.Y : NCC_TyreFit.InnerMm(ti);
        if inner <= 0.0 || inner * kr > limit + 0.01 { return false; }
      }
      i += 1;
    }
    return true;
  }

  private static func ScaleIndices(fi: Int32, ti: Int32, out kx: Float, out kr: Float, out dx: Float) -> Bool {
    kx = 1.0;
    kr = 1.0;
    dx = 0.0;
    let sr: Float;
    let sw: Float;
    let sc: Float;
    let dr: Float;
    let dw: Float;
    let dc: Float;
    if !NCC_TyreFit.Dims(fi, sr, sw, sc) || !NCC_TyreFit.Dims(ti, dr, dw, dc) { return true; }
    let sideOk: Bool = NCC_TyreFit.Side(dc) == 0 || NCC_TyreFit.Side(sc) == 0 || NCC_TyreFit.Side(dc) == NCC_TyreFit.Side(sc);
    if AbsF(dr - sr) / sr <= NCC_TyreData.FitTolR() + 0.002 && AbsF(dw - sw) / sw <= NCC_TyreData.FitTolW() + 0.002
       && AbsF(dc - sc) <= NCC_TyreData.FitTolC() + 0.001 && sideOk {
      return true;
    }
    kx = sw / dw;
    kr = sr / dr;
    dx = sc - dc * kx;
    if kx < 0.5 || kx > 2.0 || kr < 0.6 || kr > 1.6 || AbsF(dx) > 0.25 {
      kx = 1.0;
      kr = 1.0;
      dx = 0.0;
      return false;
    }
    return true;
  }

  private static func AxisX(q: Quaternion, len: Float) -> Vector4 {
    let x: Float = q.i;
    let y: Float = q.j;
    let z: Float = q.k;
    let w: Float = q.r;
    return new Vector4(len * (1.0 - 2.0 * (y * y + z * z)), len * (2.0 * (x * y + w * z)), len * (2.0 * (x * z - w * y)), 0.0);
  }

  private static func HasPath(const arr: script_ref<array<String>>, p: String) -> Bool {
    for s in Deref(arr) { if Equals(s, p) { return true; } }
    return false;
  }

  public static func FitComponent(veh: wref<VehicleObject>, c: ref<IComponent>, compName: String, targetPath: String, fromMenu: Bool, opt aftermarket: Bool) -> Bool {

    if IsDefined(veh) && NCC_RimFit.IsRimCompName(compName) { return NCC_RimFit.FitRim(veh, c, compName, targetPath, aftermarket); }
    if !IsDefined(veh) || !NCC_TyreFit.IsTyreCompName(compName) { return false; }
    let mc: ref<MeshComponent> = c as MeshComponent;
    if !IsDefined(mc) { return false; }
    let fsys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(fsys) { return false; }
    let key: String = NCC_TyreFitSystem.Key(veh, compName);
    let cur: String = NCC_Tyres.NormPath(ResRef.ToString(NCC_PartsEngine.MeshCompResRef(c)));
    let tgt: String = NCC_Tyres.NormPath(targetPath);
    let e: ref<NCC_TyreFitEntry> = fsys.Entry(key);
    if !IsDefined(e) {
      if !fromMenu && Equals(cur, tgt) { return false; }
      e = fsys.Add(key, cur, mc.meshAppearance, mc.visualScale);
    } else {
      if Equals(cur, e.facPath) && NotEquals(e.lastPath, e.facPath) {

        e.lastPath = e.facPath;
        e.lastOff = new Vector4(0.0, 0.0, 0.0, 0.0);
      }
    }
    if fromMenu && !NCC_TyreFit.HasPath(e.menuPaths, tgt) { ArrayPush(e.menuPaths, tgt); }
    let kx: Float = 1.0;
    let kr: Float = 1.0;
    let dx: Float = 0.0;
    if NotEquals(tgt, e.facPath) && (fromMenu || NCC_TyreFit.HasPath(e.menuPaths, tgt)) {
      NCC_TyreFit.Scale(e.facPath, tgt, kx, kr, dx);

      if !IsDefined(veh as BikeObject) && NotEquals(e.facPath, "") {
        let record: String = NCC_PartsEngine.RecordIdOf(veh);
        let info: String = NCC_CrossData.GetCarWheelRow(NCC_PartsEngine.ModelKey(record));
        let fields: array<String> = StrSplit(info, "|");
        if ArraySize(fields) > 10 {
          let direction: String = fields[10];
          let posX: Bool = NCC_RimFit.PositiveSide(record, direction);
          let old: Vector3 = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(e.facPath)), posX);
          let newFace: Vector3 = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(tgt)), posX);
          if old.Y > 0.0 && newFace.Y > 0.0 {
            let move: Float = old.Z * (old.X - kx * newFace.X) * 0.001;
            if AbsF(move) <= 0.30 { dx = move; }
          }
        }
      }
    }
    let fs: Vector3 = e.facScale;
    let ns: Vector3 = new Vector3(fs.X * kx, fs.Y * kr, fs.Z * kr);
    let rot: Quaternion = mc.GetLocalOrientation();
    let off: Vector4 = NCC_TyreFit.AxisX(rot, dx * fs.X);
    let last: Vector4 = e.lastOff;
    let pos: Vector4 = mc.GetLocalPosition();
    let np: Vector4 = new Vector4(pos.X - last.X + off.X, pos.Y - last.Y + off.Y, pos.Z - last.Z + off.Z, pos.W);
    let cs: Vector3 = mc.visualScale;
    let changed: Bool = AbsF(cs.X - ns.X) > 0.0005 || AbsF(cs.Y - ns.Y) > 0.0005 || AbsF(cs.Z - ns.Z) > 0.0005
      || AbsF(np.X - pos.X) > 0.0005 || AbsF(np.Y - pos.Y) > 0.0005 || AbsF(np.Z - pos.Z) > 0.0005;
    mc.visualScale = ns;

    mc.SetLocalPosition(np);
    e.lastPath = tgt;
    e.lastOff = off;
    return changed;
  }

  public static func AlongAxle(mc: ref<MeshComponent>) -> Float {
    let axis: Vector4 = NCC_TyreFit.AxisX(mc.GetLocalOrientation(), 1.0);
    let pos: Vector4 = mc.GetLocalPosition();
    return axis.X * pos.X + axis.Y * pos.Y + axis.Z * pos.Z;
  }

  public static func MatchTread(veh: wref<VehicleObject>, tyre: ref<MeshComponent>) -> Void {
    let sys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(sys) { return; }
    let entry: ref<NCC_TyreFitEntry> = sys.Entry(NCC_TyreFitSystem.Key(veh, NameToString(tyre.GetName())));
    if !IsDefined(entry) || Equals(entry.facPath, "") { return; }
    let cur: String = NCC_Tyres.NormPath(ResRef.ToString(NCC_PartsEngine.MeshCompResRef(tyre)));
    if Equals(cur, entry.facPath) || Equals(cur, "") { return; }
    let sr: Float;
    let sw: Float;
    let sc: Float;
    let dr: Float;
    let dw: Float;
    let dc: Float;
    if !NCC_TyreFit.Dims(NCC_TyreData.FindTyreMesh(entry.facPath), sr, sw, sc) { return; }
    if !NCC_TyreFit.Dims(NCC_TyreData.FindTyreMesh(cur), dr, dw, dc) { return; }
    let fac: Vector3 = entry.facScale;
    let radial: Float = sr / dr;
    let width: Float = sw / dw;
    if radial < 0.6 || radial > 1.6 { return; }
    if width < 0.5 || width > 2.0 { width = 1.0; }
    let size: Vector3 = new Vector3(fac.X * width, fac.Y * radial, fac.Z * radial);
    let actual: Vector3 = tyre.visualScale;
    if AbsF(size.X - actual.X) + AbsF(size.Y - actual.Y) + AbsF(size.Z - actual.Z) < 0.001 { return; }
    tyre.visualScale = size;
    tyre.LoadAppearance(true);
  }

  public static func ParentRim(veh: wref<VehicleObject>, mc: ref<MeshComponent>) -> ref<MeshComponent> {
    let link: ref<entHardTransformBinding> = mc.parentTransform as entHardTransformBinding;
    if !IsDefined(link) || Equals(link.bindName, mc.GetName()) || !NCC_RimFit.IsRimCompName(NameToString(link.bindName)) { return null; }
    return veh.FindComponentByName(link.bindName) as MeshComponent;
  }

  public static func MountedX(veh: wref<VehicleObject>, mc: ref<MeshComponent>) -> Float {
    let pos: Float = NCC_TyreFit.AlongAxle(mc);
    let parent: ref<MeshComponent> = NCC_TyreFit.ParentRim(veh, mc);
    if IsDefined(parent) { pos += NCC_TyreFit.AlongAxle(parent); }
    return pos;
  }

  private static func AxialOffset(rim: ref<MeshComponent>, off: Vector4) -> Float {
    let axis: Vector4 = NCC_TyreFit.AxisX(rim.GetLocalOrientation(), 1.0);
    return axis.X * off.X + axis.Y * off.Y + axis.Z * off.Z;
  }

  public static func ParentSlide(veh: wref<VehicleObject>, tyre: ref<MeshComponent>) -> Float {
    if !IsDefined(veh) || !IsDefined(tyre) || !NCC_TyreFit.IsTyreCompName(NameToString(tyre.GetName())) { return 0.0; }
    let parent: ref<MeshComponent> = NCC_TyreFit.ParentRim(veh, tyre);
    if !IsDefined(parent) { return 0.0; }
    return NCC_TyreFit.AxialOffset(parent, NCC_TyreFit.CurrentOffset(veh, NameToString(parent.GetName())));
  }

  public static func ResetChild(veh: wref<VehicleObject>, rim: ref<MeshComponent>, old: Vector4, target: Vector4) -> Void {
    let delta: Float = NCC_TyreFit.AxialOffset(rim, target) - NCC_TyreFit.AxialOffset(rim, old);
    if AbsF(delta) < 0.00001 { return; }
    let tyre: ref<MeshComponent> = NCC_RimFit.AxleTyre(veh, StrLower(NameToString(rim.GetName())));
    NCC_TyreFit.KeepChildInPlace(veh, rim, tyre, delta);
  }

  private static func KeepChildInPlace(veh: wref<VehicleObject>, rim: ref<MeshComponent>, tyre: ref<MeshComponent>, delta: Float) -> Void {
    if !IsDefined(tyre) { return; }
    let parent: ref<MeshComponent> = NCC_TyreFit.ParentRim(veh, tyre);
    if IsDefined(parent) && Equals(parent.GetName(), rim.GetName()) {
      let p: Vector4 = tyre.GetLocalPosition();
      tyre.SetLocalPosition(new Vector4(p.X - delta, p.Y, p.Z, p.W));
    }
  }

  public static func MoveRim(veh: wref<VehicleObject>, rim: ref<MeshComponent>, tyre: ref<MeshComponent>,
                             delta: Float) -> Void {
    if AbsF(delta) < 0.0005 || AbsF(delta) > 0.30 { return; }
    let sys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(sys) { return; }
    let fitted: ref<NCC_TyreFitEntry> = sys.Entry(NCC_TyreFitSystem.Key(veh, NameToString(rim.GetName())));
    if !IsDefined(fitted) { return; }
    NCC_TyreFit.KeepChildInPlace(veh, rim, tyre, delta);
    NCC_TyreFit.Translate(rim, fitted, delta);
  }

  public static func CurrentOffset(veh: wref<VehicleObject>, compName: String) -> Vector4 {
    let zero: Vector4 = new Vector4(0.0, 0.0, 0.0, 0.0);
    if !IsDefined(veh) || (!NCC_TyreFit.IsTyreCompName(compName) && !NCC_RimFit.IsRimCompName(compName)) { return zero; }
    let fsys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(fsys) { return zero; }
    let e: ref<NCC_TyreFitEntry> = fsys.Entry(NCC_TyreFitSystem.Key(veh, compName));
    if !IsDefined(e) { return zero; }
    return e.lastOff;
  }

  public static func RestoreOffset(veh: wref<VehicleObject>, mc: ref<MeshComponent>, orig: NCC_OrigCompState) -> Void {
    let fsys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(fsys) { return; }
    let e: ref<NCC_TyreFitEntry> = fsys.Entry(NCC_TyreFitSystem.Key(veh, orig.compName));
    let pos: Vector4 = orig.origLocalPos;
    if NCC_TyreFit.IsTyreCompName(orig.compName) {

      pos.X += orig.origParentSlide - NCC_TyreFit.ParentSlide(veh, mc);
    } else {
      if !IsDefined(e) { return; }
      NCC_TyreFit.ResetChild(veh, mc, e.lastOff, orig.origWheelOffset);
    }
    if IsDefined(e) { e.lastOff = orig.origWheelOffset; }
    mc.SetLocalPosition(pos);
  }

  public static func Translate(mc: ref<MeshComponent>, e: ref<NCC_TyreFitEntry>, delta: Float) -> Void {
    if !IsDefined(e) || AbsF(delta) < 0.0005 || AbsF(delta) > 0.30 { return; }
    let shift: Vector4 = NCC_TyreFit.AxisX(mc.GetLocalOrientation(), delta);
    let pos: Vector4 = mc.GetLocalPosition();
    let prev: Vector4 = e.lastOff;
    mc.SetLocalPosition(new Vector4(pos.X + shift.X, pos.Y + shift.Y, pos.Z + shift.Z, pos.W));
    e.lastOff = new Vector4(prev.X + shift.X, prev.Y + shift.Y, prev.Z + shift.Z, 0.0);
  }

  public static func ClearHub(veh: wref<VehicleObject>, tyre: ref<MeshComponent>, rh: Uint64, th: Uint64,
                                front: Bool, positive: Bool, out fit: NCC_AxleFit) -> Void {
    let centre: Float;
    switch rh {
      case 5128187587920827101ul: centre = 109.0; break;
      case 11867068659304610473ul: centre = 74.0; break;
      case 15878094585497454200ul:
        if !front { return; }
        centre = 205.0;
        break;
      default: return;
    }
    if AbsF(fit.spacing) > 0.25 { return; }
    let sys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(sys) { return; }
    let entry: ref<NCC_TyreFitEntry> = sys.Entry(NCC_TyreFitSystem.Key(veh, NameToString(tyre.GetName())));
    if !IsDefined(entry) || Equals(entry.facPath, "") { return; }
    let base: Vector3 = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(entry.facPath)), positive);
    let bead: Vector3 = NCC_WheelEdges.Edge(th, positive);
    if base.Y < 1.0 || bead.Y < 1.0 { return; }
    let origin: Float = NCC_TyreFit.MountedX(veh, tyre) - NCC_TyreFit.AxialOffset(tyre, entry.lastOff);
    let host: Float = base.X * AbsF(entry.facScale.X) + bead.Z * 1000.0 * origin;
    let r: Vector3 = fit.wheelSize;
    let t: Vector3 = fit.tyreSize;
    let reach: Float = bead.X * AbsF(t.X) + bead.Z * 1000.0 * fit.spacing;
    if reach - host < 50.0 { return; }
    let recess: Float = reach - centre * AbsF(r.X);
    let clear: Float = front ? 100.0 : 70.0;
    if recess < 1.0 || host - recess >= clear { return; }
    let ratio: Float = (host - clear) / recess;
    if ratio < 0.50 || ratio >= 1.0 { return; }
    fit.wheelSize = new Vector3(r.X * ratio, r.Y, r.Z);
    fit.tyreSize = new Vector3(t.X * ratio, t.Y, t.Z);
    fit.spacing *= ratio;
  }

  public static func SeatPair(veh: wref<VehicleObject>, rim: ref<MeshComponent>, tyre: ref<MeshComponent>,
                              spacing: Float, positive: Bool) -> Void {
    let fsys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(fsys) { return; }
    let entry: ref<NCC_TyreFitEntry> = fsys.Entry(NCC_TyreFitSystem.Key(veh, NameToString(tyre.GetName())));
    if IsDefined(entry) && NotEquals(entry.facPath, "") {
      let base: Vector3 = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(entry.facPath)), positive);
      let bead: Vector3 = NCC_WheelEdges.Edge(NCC_PartsEngine.MeshCompHash(tyre), positive);
      let scale: Vector3 = tyre.visualScale;
      let fac: Vector3 = entry.facScale;
      if base.Y > 0.0 && bead.Y > 0.0 {
        let axis: Vector4 = NCC_TyreFit.AxisX(tyre.GetLocalOrientation(), 1.0);
        let prev: Vector4 = entry.lastOff;
        let offset: Float = axis.X * prev.X + axis.Y * prev.Y + axis.Z * prev.Z;
        let shift: Float = 0.001 * bead.Z * (base.X * AbsF(fac.X) - bead.X * AbsF(scale.X));
        if AbsF(shift) < 0.012 { shift = 0.0; }
        NCC_TyreFit.Translate(tyre, entry, shift - offset);
      }
    }
    if AbsF(spacing) > 0.25 { return; }
    let delta: Float = NCC_TyreFit.MountedX(veh, tyre) - NCC_TyreFit.MountedX(veh, rim) - spacing;
    NCC_TyreFit.MoveRim(veh, rim, tyre, delta);
  }

}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_TyreFitEntry {
  public let key: String;
  public let facPath: String;
  public let facApp: CName;
  public let facScale: Vector3;
  public let lastPath: String;
  public let lastOff: Vector4;
  public let menuPaths: array<String>;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_TyreFitSystem extends ScriptableSystem {
  private let m_entries: array<ref<NCC_TyreFitEntry>>;

  public static func Get(gi: GameInstance) -> ref<NCC_TyreFitSystem> {
    return GameInstance.GetScriptableSystemsContainer(gi).Get(n"GarageVehicleParts.NCC_TyreFitSystem") as NCC_TyreFitSystem;
  }

  public static func Key(veh: wref<VehicleObject>, compName: String) -> String {
    if !IsDefined(veh) { return ""; }
    return EntityID.ToDebugString(veh.GetEntityID()) + "|" + StrLower(compName);
  }

  public func Entry(key: String) -> ref<NCC_TyreFitEntry> {
    let i: Int32 = 0;
    while i < ArraySize(this.m_entries) {
      let e: ref<NCC_TyreFitEntry> = this.m_entries[i];
      if IsDefined(e) && Equals(e.key, key) { return e; }
      i += 1;
    }
    return null;
  }

  public func Add(key: String, facPath: String, facApp: CName, facScale: Vector3) -> ref<NCC_TyreFitEntry> {

    while ArraySize(this.m_entries) >= 512 { ArrayErase(this.m_entries, 0); }
    let e: ref<NCC_TyreFitEntry> = new NCC_TyreFitEntry();
    e.key = key;
    e.facPath = facPath;
    e.facApp = facApp;
    e.facScale = facScale;
    e.lastPath = facPath;
    e.lastOff = new Vector4(0.0, 0.0, 0.0, 0.0);
    ArrayPush(this.m_entries, e);
    return e;
  }

}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_Tyres {

  private static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }

  public static func ScaleToFitOn() -> Bool = true;

  public static func TyreMeshPath(idx: Int32) -> String {
    return NCC_TyreData.GetTyreMeshPath(idx);
  }

  public static func UseOrder() -> array<String> {
    return ["Street", "Sport", "Low Profile", "Classic", "All-Terrain", "Extreme", "Heavy Duty", "Bike"];
  }

  public static func UseOf(family: String, display: String) -> String {
    if Equals(family, "Performance") { return "Sport"; }
    if Equals(family, "Low-profile") { return "Low Profile"; }
    if Equals(family, "Whitewall/Classic") { return "Classic"; }
    if Equals(family, "Off-road") { return "All-Terrain"; }
    if Equals(family, "Bike") { return "Bike"; }
    if Equals(family, "Truck") {
      let d: String = StrLower(display);
      if StrContains(d, "hellhound") || StrContains(d, "centurion") || StrContains(d, "monster") { return "Extreme"; }
      return "Heavy Duty";
    }
    return "Street";
  }
  public static func RowUse(row: String) -> String = NCC_Tyres.UseOf(NCC_Tyres.Field(row, 2), NCC_Tyres.Field(row, 1));

  public static func AsphaltGrip(use: String) -> Float {
    switch use {
      case "Sport": return 1.08;
      case "Low Profile": return 1.05;
      case "Classic": return 0.97;
      case "All-Terrain": return 0.93;
      case "Extreme": return 0.84;
      case "Heavy Duty": return 0.90;
      default: return 1.0;
    }
  }
  public static func OffroadGrip(use: String) -> Float {
    switch use {
      case "Sport": return 0.82;
      case "Low Profile": return 0.75;
      case "Classic": return 0.90;
      case "All-Terrain": return 1.25;
      case "Extreme": return 1.40;
      case "Heavy Duty": return 1.12;
      default: return 1.0;
    }
  }

  private static func UseDesc(use: String) -> String {
    switch use {
      case "Sport": return "Wide, sticky sport rubber with a stiff sidewall: more asphalt grip, less in the dirt.";
      case "Low Profile": return "Thin-sidewall tyres for a planted, lowered look: sharp on asphalt, poor off-road.";
      case "Classic": return "Whitewall and white-letter tyres for a classic look.";
      case "All-Terrain": return "All-terrain pickup and Nomad tyres: much better in the Badlands, a little softer on asphalt.";
      case "Extreme": return "Deep modelled lugs from military and monster rigs: the best off-road grip, the worst on asphalt.";
      case "Heavy Duty": return "Tall-sidewall truck tyres: tough and a bit better off-road, slower on asphalt.";
      case "Bike": return "Bike tyres, front and back, mounted on the stock rims.";
      default: return "Everyday street tyres in another maker's tread.";
    }
  }

  private static func StylePrice(family: String) -> Float {
    switch family {
      case "Performance": return 4200.0;
      case "Low-profile": return 3600.0;
      case "Off-road": return 3800.0;
      case "Whitewall/Classic": return 3000.0;
      case "Truck": return 4000.0;
      case "Bike": return 1800.0;
      default: return 2400.0;
    }
  }

  private static func TabId(family: String) -> String {
    let t: String = StrLower(family);
    t = StrReplaceAll(t, " ", "_");
    t = StrReplaceAll(t, "/", "_");
    t = StrReplaceAll(t, "-", "_");
    return "xtyre_tab_" + t;
  }

  public static func NormPath(p: String) -> String {
    let s: String = StrLower(p);
    return StrReplaceAll(s, "/", "\\");
  }

  private static func SavedApp(const saved: script_ref<NCC_SavedCar>, comp: String) -> String {
    let cn: CName = StringToName(comp);
    for sp in Deref(saved).parts {
      if Equals(sp.compName, cn) { return NameToString(sp.meshApp); }
    }
    return "";
  }

  public static func TyreComps(const origs: script_ref<array<NCC_OrigCompState>>, isBike: Bool, out comps: array<String>,
                               out states: array<NCC_OrigCompState>) -> Bool {
    ArrayClear(comps);
    ArrayClear(states);
    let corners: array<String> = ["fl", "fr", "bl", "br"];
    for c in corners { ArrayPush(comps, ""); }
    let blank: NCC_OrigCompState;
    for c in corners { ArrayPush(states, blank); }
    let dual: Bool = false;
    for o in Deref(origs) {
      let n: String = StrLower(o.compName);
      let isTyre: Bool = StrContains(n, "tire") || StrContains(n, "tyre");
      let skip: Bool = !isTyre || o.wasEmpty || NCC_TyreFit.WheelCargo(n) || StrContains(n, "shadow") || StrContains(n, "flat") || StrContains(n, "burnt")
         || StrContains(n, "destr") || StrContains(n, "_lod");
      let slot: Int32 = -1;
      if !skip {
        let k: Int32 = 0;
        while k < 4 {
          if StrContains(n, "_" + corners[k] + "_") || StrEndsWith(n, "_" + corners[k]) { slot = k; }
          k += 1;
        }
        if slot >= 0 && StrEndsWith(n, "_b") { dual = true; slot = -1; }
        if slot < 0 && isBike && !dual {
          if StrContains(n, "_f_") || StrEndsWith(n, "_f") { slot = 0; }
          if StrContains(n, "_b_") || StrContains(n, "_r_") || StrEndsWith(n, "_b") || StrEndsWith(n, "_r") { slot = 2; }
        }
      }
      if slot >= 0 && Equals(comps[slot], "") {
        comps[slot] = o.compName;
        states[slot] = o;
      }
    }
    if dual { return false; }
    if isBike { return NotEquals(comps[0], "") && NotEquals(comps[2], ""); }
    let found: Int32 = 0;
    for cn in comps { if NotEquals(cn, "") { found += 1; } }
    return found == 4;
  }

  public static func BuildTyresMenuFor(veh: wref<VehicleObject>, recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                                       const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let mkey: String = NCC_PartsEngine.ModelKey(recordId);
    let carRow: String = NCC_CrossData.GetCarWheelRow(mkey);
    let isBike: Bool = Equals(NCC_Tyres.Field(carRow, 2), "sportbike");
    let comps: array<String>;
    let states: array<NCC_OrigCompState>;
    if !NCC_Tyres.TyreComps(origs, isBike, comps, states) { return null; }
    let fsys: ref<NCC_TyreFitSystem> = IsDefined(veh) ? NCC_TyreFitSystem.Get(veh.GetGame()) : null;
    if IsDefined(fsys) {
      let fk: Int32 = 0;
      while fk < 4 {
        if NotEquals(comps[fk], "") {
          let fe: ref<NCC_TyreFitEntry> = fsys.Entry(NCC_TyreFitSystem.Key(veh, comps[fk]));
          if IsDefined(fe) {
            let st: NCC_OrigCompState = states[fk];
            st.meshPath = fe.facPath;
            st.meshApp = fe.facApp;
            st.origVisualScale = fe.facScale;
            st.hasVisualScale = true;
            states[fk] = st;
          }
        }
        fk += 1;
      }
    }

    let ci: Int32 = 0;
    while ci < 4 {
      if NotEquals(comps[ci], "") && Equals(states[ci].meshPath, "") { return null; }
      ci += 1;
    }

    let fitStr: String = NCC_TyreData.GetCarTyreFitFor(mkey, states[0].meshPath, states[2].meshPath);
    if Equals(fitStr, "") || Equals(fitStr, "?") { return null; }
    let fits: array<String> = StrSplit(fitStr, ";");
    if ArraySize(fits) == 0 { return null; }
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "xtyres";
    root.label = "Tyre Style";
    root.desc = "Tyres by use: street, sport, low profile, classic, all-terrain, extreme and heavy duty, fitted to this car's own wheels. Off-road tyres trade asphalt grip for grip in the dirt. The rims stay.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Tyres;

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "xtyre_factory";
    fac.label = "Factory Tyres";
    fac.sub = "As the car came";
    fac.kind = NCC_ItemKind.WheelSet;
    fac.camPreset = NCC_CamPreset.Tyres;
    fac.isStock = true;
    let anyMod: Bool = false;
    let k: Int32 = 0;
    while k < 4 {
      if NotEquals(comps[k], "") {
        let p: NCC_PartPatch;
        p.compName = comps[k];
        p.meshIdx = -1;
        p.meshPath = states[k].meshPath;
        p.meshApp = NameToString(states[k].meshApp);
        ArrayPush(fac.patches, p);
        let hid: Bool = false;
        if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, comps[k], hid), "") { anyMod = true; }
      }
      k += 1;
    }
    fac.installed = !anyMod;
    let ftab: ref<NCC_MenuItem> = new NCC_MenuItem();
    ftab.id = "xtyre_tab_factory";
    ftab.label = "Factory";
    ftab.kind = NCC_ItemKind.Submenu;
    ftab.camPreset = NCC_CamPreset.Tyres;
    ArrayPush(ftab.children, fac);
    ArrayPush(root.children, ftab);

    let order: array<String> = NCC_Tyres.UseOrder();
    let tabs: array<ref<NCC_MenuItem>>;
    for fam in order {
      let tab: ref<NCC_MenuItem> = new NCC_MenuItem();
      tab.id = NCC_Tyres.TabId(fam);
      tab.label = fam;
      tab.kind = NCC_ItemKind.Submenu;
      tab.camPreset = NCC_CamPreset.Tyres;
      ArrayPush(tabs, tab);
    }
    let rows: array<String> = NCC_TyreData.GetTyreRows();

    let rimNames: array<String>;
    let rims: array<NCC_OrigCompState>;
    let haveRims: Bool = !isBike && NCC_CrossParts.RimComps(recordId, origs, rimNames, rims);
    let limits: array<Float>;
    let factoryIndices: array<Int32>;
    let positive: Bool = NCC_RimFit.PositiveSide(recordId, NCC_Tyres.Field(carRow, 10));
    let corner: Int32 = 0;
    while corner < 4 {
      let tyre: NCC_OrigCompState = states[corner];
      let fi: Int32 = NCC_TyreData.FindTyreMesh(tyre.meshPath);
      ArrayPush(factoryIndices, fi);
      let lip: Float = 0.0;
      if haveRims {
        let rim: NCC_OrigCompState = rims[corner];
        if IsDefined(fsys) {
          let fixed: ref<NCC_TyreFitEntry> = fsys.Entry(NCC_TyreFitSystem.Key(veh, rim.compName));
          if IsDefined(fixed) {
            rim.meshPath = fixed.facPath;
            rim.origVisualScale = fixed.facScale;
            rim.hasVisualScale = true;
          }
        }
        let scaleT: Float = tyre.hasVisualScale ? AbsF(tyre.origVisualScale.Y) : 1.0;
        let scaleR: Float = rim.hasVisualScale ? AbsF(rim.origVisualScale.Y) : 1.0;
        if scaleT > 0.001 {
          let flange: Vector3 = NCC_WheelEdges.Edge(ResRef.GetHash(rim.meshRes), positive);
          if NotEquals(rim.meshPath, "") {
            flange = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(rim.meshPath)), positive);
          }
          let outer: Float = flange.Y > 0.0 ? flange.Y : NCC_RimFit.LipMm(rim.meshPath);
          lip = (outer * scaleR - 2.0) / scaleT;
        }
      }

      let stockBead: Vector3;
      if !isBike && NotEquals(tyre.meshPath, "") {
        stockBead = NCC_WheelEdges.Edge(ResRef.GetHash(ResRef.FromString(tyre.meshPath)), positive);
      }
      let factoryOpening: Float = stockBead.Y > 0.0 ? stockBead.Y : NCC_TyreFit.InnerMm(fi);
      ArrayPush(limits, isBike ? 0.0 : (lip > 0.0 ? lip : factoryOpening));
      corner += 1;
    }

    let offered: array<String>;
    for fit in fits {
      let row: String = "";
      for r in rows { if Equals(row, "") && StrBeginsWith(r, fit + "|") { row = r; } }
      if NotEquals(row, "") {
        let it: ref<NCC_MenuItem> = NCC_Tyres.MakeItem(row, comps, tier, saved);
        if IsDefined(it) && !ArrayContains(offered, it.ownedKey) && NCC_TyreFit.Seated(row, factoryIndices, limits, positive) {
          let family: String = NCC_Tyres.RowUse(row);
          let ti: Int32 = 0;
          while ti < ArraySize(order) {
            if Equals(order[ti], family) {
              ArrayPush(tabs[ti].children, it);
              ArrayPush(offered, it.ownedKey);
            }
            ti += 1;
          }
        }
      }
    }
    let total: Int32 = 0;
    let styles: Int32 = 0;
    for t in tabs {
      if ArraySize(t.children) > 0 {

        for item in t.children { NCC_Variants.AttachTyre(item, saved, rows, offered); }
        ArrayPush(root.children, t);
        total += ArraySize(t.children);
        styles += 1;
      }
    }
    if total == 0 && !anyMod { return null; }
    root.sub = IntToString(total) + " tyres  //  " + IntToString(styles) + " styles";
    return root;
  }

  private static func MakeItem(row: String, const comps: script_ref<array<String>>, tier: Float,
                               const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let idxs: array<String> = StrSplit(NCC_Tyres.Field(row, 3), ",");
    let apps: array<String> = StrSplit(NCC_Tyres.Field(row, 4), ",");
    if ArraySize(idxs) < 4 || ArraySize(apps) < 4 { return null; }

    if StrBeginsWith(NCC_Tyres.Field(row, 0), "U") && !NCC_Tyres.ScaleToFitOn() { return null; }
    let family: String = NCC_Tyres.Field(row, 2);
    let it: ref<NCC_MenuItem> = new NCC_MenuItem();
    it.id = "xtyre_" + NCC_Tyres.Field(row, 0);

    let nm: String = NCC_Tyres.Field(row, 1);
    let n1: String = StrReplace(nm, " front / Factory rear", " (front)");
    let n2: String = StrReplace(n1, " rear / Factory front", " (rear)");
    let n3: String = StrReplace(n2, "Factory front / ", "");
    let n4: String = StrReplace(n3, " / Factory rear", " (front)");
    it.label = n4;

    let use: String = NCC_Tyres.RowUse(row);
    it.sub = StrBeginsWith(NCC_Tyres.Field(row, 0), "U") ? use + "  //  sized to fit" : use + "  //  " + NCC_Tyres.Field(row, 6) + " mm";
    it.desc = NCC_Tyres.UseDesc(use) + " Asphalt grip x" + FloatToStringPrec(NCC_Tyres.AsphaltGrip(use), 2) + ", off-road x" + FloatToStringPrec(NCC_Tyres.OffroadGrip(use), 2) + ".";
    it.kind = NCC_ItemKind.WheelSet;
    it.camPreset = NCC_CamPreset.Tyres;
    it.price = NCC_Pricing.Round50(NCC_Tyres.StylePrice(family) * tier);
    let allOn: Bool = true;
    let key: String = "";
    let c: Int32 = 0;
    while c < 4 {
      if NotEquals(Deref(comps)[c], "") {
        let mi: Int32 = StringToInt(idxs[c], -1);
        let p: NCC_PartPatch;
        p.compName = Deref(comps)[c];
        p.meshIdx = 500000 + mi;
        p.meshPath = NCC_TyreData.GetTyreMeshPath(mi);
        p.meshApp = apps[c];
        if Equals(p.meshPath, "") { return null; }
        ArrayPush(it.patches, p);
        key += NCC_Tyres.NormPath(p.meshPath) + "~" + p.meshApp + ";";
        let hid: Bool = false;
        let sp: String = NCC_PartsEngine.GetSavedPartPath(saved, p.compName, hid);
        if hid || NotEquals(NCC_Tyres.NormPath(sp), NCC_Tyres.NormPath(p.meshPath)) || NotEquals(NCC_Tyres.SavedApp(saved, p.compName), p.meshApp) {
          allOn = false;
        }
      }
      c += 1;
    }
    if ArraySize(it.patches) == 0 { return null; }
    it.ownedKey = "xtyre|" + key;
    it.installed = allOn;
    return it;
  }
}
