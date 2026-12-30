module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_SteerFit {

  public static func IsSteerComp(compName: String) -> Bool {
    let n: String = StrLower(compName);
    if StrContains(n, "shadow") || StrContains(n, "sticker") { return false; }
    return Equals(n, "steering_wheel") || StrBeginsWith(n, "steering_wheel_") || StrBeginsWith(n, "stwheel_")
      || StrEndsWith(n, "__ext01_stwheel_01");
  }

  private static func PathHash(path: String) -> Uint64 {
    if Equals(path, "") { return 0ul; }
    let r: ResRef = ResRef.FromString(path);
    if !ResRef.IsValid(r) { return 0ul; }
    return ResRef.GetHash(r);
  }

  private static func Frame(h: Uint64, out id: String, out c: Vector4, out tilt: Float, out r: Float) -> Bool {
    if h == 0ul { return false; }
    let rows: array<String> = NCC_SteerFitData.Rows();
    for row in rows {
      let f: array<String> = StrSplit(row, "|");
      if ArraySize(f) >= 6 {
        let p: String = f[1];
        if NCC_SteerFit.PathHash(p) == h {
          let cs: array<String> = StrSplit(f[2], ",");
          if ArraySize(cs) < 3 { return false; }
          let f0: String = f[0];
          let f3: String = f[3];
          let f4: String = f[4];
          id = f0;
          c = new Vector4(StringToFloat(cs[0]) * 0.001, StringToFloat(cs[1]) * 0.001, StringToFloat(cs[2]) * 0.001, 0.0);
          tilt = StringToFloat(f3);
          r = StringToFloat(f4) * 0.001;
          return r > 0.05;
        }
      }
    }
    return false;
  }

  private static func BlockedIds(facId: String, donorId: String) -> Bool {
    let rows: array<String> = NCC_SteerFitData.Blocked();
    for row in rows {
      let f: array<String> = StrSplit(row, "|");
      if ArraySize(f) >= 2 && Equals(f[0], facId) {
        let ds: array<String> = StrSplit(f[1], ";");
        for d in ds { if Equals(d, donorId) { return true; } }
        return false;
      }
    }
    return false;
  }

  public static func IdOfStock(stock: NCC_OrigCompState) -> String {
    let id: String;
    let center: Vector4;
    let tilt: Float;
    let radius: Float;
    if ResRef.IsValid(stock.meshRes) && NCC_SteerFit.Frame(ResRef.GetHash(stock.meshRes), id, center, tilt, radius) {
      return id;
    }
    return NCC_SteerFit.IdOfPath(stock.meshPath);
  }

  public static func IdOfPath(path: String) -> String {
    if Equals(path, "") { return ""; }
    let lp: String = StrLower(path);
    let rows: array<String> = NCC_SteerFitData.Rows();
    for row in rows {
      let f: array<String> = StrSplit(row, "|");
      if ArraySize(f) >= 2 {
        let rp: String = f[1];
        if Equals(StrLower(rp), lp) { return f[0]; }
      }
    }
    let fid: String;
    let fc: Vector4;
    let ft: Float;
    let fr: Float;
    if NCC_SteerFit.Frame(NCC_SteerFit.PathHash(path), fid, fc, ft, fr) { return fid; }
    return "";
  }

  public static func IsBlockedId(facId: String, donorPath: String) -> Bool {
    if Equals(facId, "") { return true; }
    let did: String = NCC_SteerFit.IdOfPath(donorPath);
    if Equals(did, "") { return true; }
    return NCC_SteerFit.BlockedIds(facId, did);
  }

  public static func Pose(fh: Uint64, dh: Uint64, out pos: Vector4, out rot: Quaternion, out s: Float) -> Bool {
    pos = new Vector4(0.0, 0.0, 0.0, 0.0);
    rot = new Quaternion(0.0, 0.0, 0.0, 1.0);
    s = 1.0;
    if fh == dh { return false; }
    let fid: String;
    let did: String;
    let fc: Vector4;
    let dc: Vector4;
    let ft: Float;
    let dt: Float;
    let fr: Float;
    let dr: Float;
    if !NCC_SteerFit.Frame(fh, fid, fc, ft, fr) || !NCC_SteerFit.Frame(dh, did, dc, dt, dr) { return false; }
    if NCC_SteerFit.BlockedIds(fid, did) { return false; }
    s = fr / dr;
    if AbsF(1.0 - s) <= 0.03 { s = 1.0; }
    let a: Float = Deg2Rad(dt - ft);
    let ca: Float = CosF(a);
    let sa: Float = SinF(a);

    let rx: Float = s * dc.X;
    let ry: Float = ca * s * dc.Y - sa * s * dc.Z;
    let rz: Float = sa * s * dc.Y + ca * s * dc.Z;
    pos = new Vector4(fc.X - rx, fc.Y - ry, fc.Z - rz, 0.0);
    rot = new Quaternion(SinF(a * 0.5), 0.0, 0.0, CosF(a * 0.5));
    return true;
  }

  private static func IsIdentity(q: Quaternion) -> Bool {
    return AbsF(q.i) < 0.002 && AbsF(q.j) < 0.002 && AbsF(q.k) < 0.002;
  }

  public static func Fit(veh: wref<VehicleObject>, c: ref<IComponent>, compName: String, targetPath: String) -> Bool {
    if !IsDefined(veh) || !NCC_SteerFit.IsSteerComp(compName) { return false; }
    let mc: ref<MeshComponent> = c as MeshComponent;
    if !IsDefined(mc) { return false; }
    let fsys: ref<NCC_SteerFitSystem> = NCC_SteerFitSystem.Get(veh.GetGame());
    if !IsDefined(fsys) { return false; }
    let key: String = NCC_SteerFitSystem.Key(veh, compName);
    let cur: Uint64 = NCC_PartsEngine.MeshCompHash(c);
    let tgt: Uint64 = NCC_SteerFit.PathHash(targetPath);
    if tgt == 0ul { return false; }
    let e: ref<NCC_SteerFitEntry> = fsys.Entry(key);
    if !IsDefined(e) {
      if tgt == cur { return false; }
      e = fsys.Add(key, cur, mc.GetLocalPosition(), mc.GetLocalOrientation(), mc.visualScale);
    } else {
      if cur == e.facHash && e.lastHash != e.facHash {

        e.facPos = mc.GetLocalPosition();
        e.facRot = mc.GetLocalOrientation();
        e.facScale = mc.visualScale;
      }
    }
    if !NCC_SteerFit.IsIdentity(e.facRot) { return false; }
    let dp: Vector4;
    let dq: Quaternion;
    let s: Float;
    let fitted: Bool = tgt != e.facHash && NCC_SteerFit.Pose(e.facHash, tgt, dp, dq, s);
    let fp: Vector4 = e.facPos;
    let fs: Vector3 = e.facScale;
    let np: Vector4 = fitted ? new Vector4(fp.X + dp.X, fp.Y + dp.Y, fp.Z + dp.Z, fp.W) : fp;
    let nq: Quaternion = fitted ? dq : e.facRot;
    let ns: Vector3 = fitted ? new Vector3(fs.X * s, fs.Y * s, fs.Z * s) : fs;
    let pos: Vector4 = mc.GetLocalPosition();
    let cs: Vector3 = mc.visualScale;
    let changed: Bool = AbsF(pos.X - np.X) + AbsF(pos.Y - np.Y) + AbsF(pos.Z - np.Z) > 0.0005
      || AbsF(cs.X - ns.X) > 0.0005;
    mc.visualScale = ns;
    mc.SetLocalOrientation(nq);
    mc.SetLocalPosition(np);
    e.lastHash = tgt;
    return changed;
  }

}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_SteerFitEntry {
  public let key: String;
  public let facHash: Uint64;
  public let facPos: Vector4;
  public let facRot: Quaternion;
  public let facScale: Vector3;
  public let lastHash: Uint64;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_SteerFitSystem extends ScriptableSystem {
  private let m_entries: array<ref<NCC_SteerFitEntry>>;

  public static func Get(gi: GameInstance) -> ref<NCC_SteerFitSystem> {
    return GameInstance.GetScriptableSystemsContainer(gi).Get(n"GarageVehicleParts.NCC_SteerFitSystem") as NCC_SteerFitSystem;
  }

  public static func Key(veh: wref<VehicleObject>, compName: String) -> String {
    if !IsDefined(veh) { return ""; }
    return EntityID.ToDebugString(veh.GetEntityID()) + "|" + StrLower(compName);
  }

  public func Entry(key: String) -> ref<NCC_SteerFitEntry> {
    let i: Int32 = 0;
    while i < ArraySize(this.m_entries) {
      let e: ref<NCC_SteerFitEntry> = this.m_entries[i];
      if IsDefined(e) && Equals(e.key, key) { return e; }
      i += 1;
    }
    return null;
  }

  public func Add(key: String, facHash: Uint64, pos: Vector4, rot: Quaternion, scale: Vector3) -> ref<NCC_SteerFitEntry> {
    while ArraySize(this.m_entries) >= 256 { ArrayErase(this.m_entries, 0); }
    let e: ref<NCC_SteerFitEntry> = new NCC_SteerFitEntry();
    e.key = key;
    e.facHash = facHash;
    e.facPos = pos;
    e.facRot = rot;
    e.facScale = scale;
    e.lastHash = facHash;
    ArrayPush(this.m_entries, e);
    return e;
  }
}
