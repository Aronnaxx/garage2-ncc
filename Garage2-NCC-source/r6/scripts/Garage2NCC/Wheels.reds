module Garage2NCC

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import NightCityCustoms.*

// Cache the host's footprint before any kit or individual part has rendered.
// Wheel labels and the ordinal numbers on rim and tyre often do not match.
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
public class NccGarageWheel extends IScriptable {
  public let rim: String;
  public let tyre: String;
  private let positive: Bool;
  private let contact: Float;
  private let tread: Vector3;
  private let hub: Float;
  private let stockRim: Uint64;
  private let stockTyre: Uint64;
  private let stockScale: Vector3;
  private let twinSpan: Float;

  public static func Collect(fit: ref<NccGarageFit>, v: ref<VehicleObject>) -> array<ref<NccGarageWheel>> {
    let result: array<ref<NccGarageWheel>>;
    if IsDefined(v as BikeObject) { return result; }
    let record = NCC_PartsEngine.RecordIdOf(v);
    let fields = StrSplit(NCC_CrossData.GetCarWheelRow(fit.model), "|");
    if ArraySize(fields) <= 10 { return result; }
    let side: String = fields[10];
    let positive = NCC_RimFit.PositiveSide(record, side);
    for c in v.GetComponents() {
      let corner = NccGarageWheel.Corner(fit, v, record, positive, c as MeshComponent);
      if IsDefined(corner) { ArrayPush(result, corner); }
    }
    return result;
  }

  private static func Corner(fit: ref<NccGarageFit>, v: ref<VehicleObject>, record: String, positive: Bool, r: ref<MeshComponent>) -> ref<NccGarageWheel> {
    if !IsDefined(r) || !r.IsEnabled() { return null; }
    let nm = NameToString(r.GetName());
    if !NCC_RimFit.IsRimCompName(nm) || NCC_RimFit.NomadCover(record, nm) { return null; }
    if NccGarageStock.ExcludeRim(record, nm) { return null; }
    let rh = NCC_PartsEngine.MeshCompHash(r);
    if rh == 0ul { return null; }
    let t = NCC_RimFit.AxleTyre(v, StrLower(nm));
    // Shion has several enabled but empty alternative tyre mounts. Count
    // only loaded tread meshes, and never guess between two real axles.
    if !IsDefined(t) || NCC_PartsEngine.MeshCompHash(t) == 0ul {
      if StrContains(record, "makigai_tanishi") { return null; }
      t = NccGarageWheel.SingleTread(v, StrLower(nm));
    }
    if !IsDefined(t) { return null; }
    let th = NCC_PartsEngine.MeshCompHash(t);
    let edge = NCC_WheelEdges.Edge(th, positive);
    let box = NccGarageBounds.Size(th);
    if edge.Y < 1.0 || box.Z < 1.0 { return null; }
    let w = new NccGarageWheel();
    w.rim = nm;
    w.tyre = NameToString(t.GetName());
    if fit.Capture(v, w.rim) < 0 || fit.Capture(v, w.tyre) < 0 { return null; }
    let scale: Vector3 = t.visualScale;
    w.contact = edge.X * AbsF(scale.X) + edge.Z * 1000.0 * NCC_TyreFit.MountedX(v, t);
    w.tread = new Vector3((box.X + box.Y) * scale.X, box.Z * scale.Y, box.Z * scale.Z);
    w.hub = NCC_TyreFit.MountedX(v, r);
    w.stockRim = rh;
    w.stockTyre = th;
    w.stockScale = r.visualScale;
    w.positive = positive;
    // On the six-rim Tanishi, one rear tread has two exposed beads.
    // Preserve the span between them so the inside wheel stays seated.
    if StrContains(record, "makigai_tanishi") && (Equals(nm, "wheel_01_bl_a") || Equals(nm, "wheel_01_br_a")) {
      let innerName = Equals(nm, "wheel_01_bl_a") ? n"wheel_01_bl_b" : n"wheel_01_br_b";
      let innerRim = v.FindComponentByName(innerName) as MeshComponent;
      if IsDefined(innerRim) && innerRim.IsEnabled() && NCC_PartsEngine.MeshCompHash(innerRim) != 0ul {
        let back = NCC_WheelEdges.Edge(th, !positive);
        if back.Y > 1.0 { w.twinSpan = (edge.X + back.X) * AbsF(scale.X); }
      }
    }
    return w;
  }

  private static func SingleTread(v: ref<VehicleObject>, name: String) -> ref<MeshComponent> {
    let tags: array<String> = ["_fl_", "_fr_", "_bl_", "_br_"];
    let token = "";
    for tag in tags {
      if StrContains(name + "_", tag) { token = tag; }
    }
    if Equals(token, "") { return null; }
    let found: ref<MeshComponent>;
    for c in v.GetComponents() {
      let nm = StrLower(NameToString(c.GetName()));
      if c.IsEnabled() && StrContains(nm + "_", token) && NCC_TyreFit.IsTyreCompName(nm) {
        let t = c as MeshComponent;
        if IsDefined(t) && NCC_PartsEngine.MeshCompHash(t) != 0ul {
          if IsDefined(found) { return null; }
          found = t;
        }
      }
    }
    return found;
  }

  // Some appearance kits specify a scale and bypass NCC's menu fitter.
  // Prime its undo state with the original component, never the donor.
  private func Prepare(fit: ref<NccGarageFit>, v: ref<VehicleObject>, name: String) -> ref<NCC_TyreFitEntry> {
    let sys = NCC_TyreFitSystem.Get(v.GetGame());
    if !IsDefined(sys) { return null; }
    let key = NCC_TyreFitSystem.Key(v, name);
    let entry = sys.Entry(key);
    if !IsDefined(entry) {
      let i = fit.Capture(v, name);
      if i < 0 { return null; }
      let st: NCC_OrigCompState = fit.original[i];
      entry = sys.Add(key, NCC_Tyres.NormPath(st.meshPath), st.meshApp, st.origVisualScale);
    }
    if !ArrayContains(fit.touched, name) { ArrayPush(fit.touched, name); }
    return entry;
  }

  private func Scale(m: ref<MeshComponent>, size: Vector3) -> Void {
    let s: Vector3 = m.visualScale;
    if AbsF(s.X - size.X) + AbsF(s.Y - size.Y) + AbsF(s.Z - size.Z) < 0.0001 { return; }
    m.visualScale = size;
    m.LoadAppearance(true);
  }

  // Use the last actual mesh on each component. A saved rim with a preview
  // tyre and a saved tyre with a preview rim must yield the same assembly.
  public func Align(fit: ref<NccGarageFit>, v: ref<VehicleObject>) -> Void {
    let changeRim = false;
    let changeTyre = false;
    let mult = 1.0;
    for o in fit.rendered {
      if !o.isPaint {
        for p in o.patches {
          if !p.paintOnly && !p.showOnly && !p.toggleLight {
            let swap = !p.hideComp && !p.restoreFactory && NotEquals(p.meshPath, "");
            if Equals(p.compName, this.rim) {
              changeRim = swap;
              mult = swap ? MaxF(1.0, o.rim) : 1.0;
            }
            if Equals(p.compName, this.tyre) { changeTyre = swap; }
          }
        }
      }
    }
    if !changeRim && !changeTyre { return; }
    let r = v.FindComponentByName(StringToName(this.rim)) as MeshComponent;
    let t = v.FindComponentByName(StringToName(this.tyre)) as MeshComponent;
    if !IsDefined(r) || !IsDefined(t) || !r.IsEnabled() || !t.IsEnabled() { return; }
    let rh = NCC_PartsEngine.MeshCompHash(r);
    let th = NCC_PartsEngine.MeshCompHash(t);
    let flange = NCC_WheelEdges.Edge(rh, this.positive);
    let bead = NCC_WheelEdges.Edge(th, this.positive);
    let rb = NccGarageBounds.Size(rh);
    let tb = NccGarageBounds.Size(th);
    if flange.Y <= 1.0 || bead.Y <= 1.0 || tb.Z < 1.0 || tb.X + tb.Y < 1.0 || rb.Z < 1.0 { return; }
    let ts: Vector3 = t.visualScale;
    if changeTyre {
      let te = this.Prepare(fit, v, this.tyre);
      if !IsDefined(te) { return; }
      let size = this.tread;
      ts = new Vector3(size.X / (tb.X + tb.Y), size.Y / tb.Z, size.Z / tb.Z);
      if this.twinSpan > 1.0 {
        let opposite = NCC_WheelEdges.Edge(th, !this.positive);
        if opposite.Y > 1.0 && bead.X + opposite.X > 1.0 {
          ts.X = this.twinSpan / (bead.X + opposite.X);
          if size.X < 0.0 { ts.X = -ts.X; }
        }
      }
      // Keep the host's rolling radius, track and width on each axle.
      let move = (this.contact - bead.X * AbsF(ts.X)) * bead.Z * 0.001 - NCC_TyreFit.MountedX(v, t);
      if AbsF(move) > 0.30 { return; }
      this.Scale(t, ts);
      NCC_TyreFit.Translate(t, te, move);
    }
    if AbsF(ts.Y) < 0.001 { return; }
    let face = bead.X * AbsF(ts.X) + bead.Z * 1000.0 * NCC_TyreFit.MountedX(v, t);
    let start = this.stockScale;
    let target = face + 2.0;
    let width = start.X;
    let offset = (target - flange.X * AbsF(width)) * bead.Z * 0.001;
    // Avoid pushing the back of a wide donor barrel through the inside
    // sidewall. Prefer the original hub when both barrel ends fit there.
    if rh != this.stockRim || AbsF(offset - this.hub) > 0.008 {
      let rear = this.positive ? rb.X : rb.Y;
      let inner = this.positive ? tb.X : tb.Y;
      let available = (bead.X + inner) * AbsF(ts.X) + 2.0;
      if this.twinSpan > 1.0 { available = this.twinSpan * 0.5; }
      if available < 1.0 || flange.X + rear < 1.0 { return; }
      let limit = available / (flange.X + rear);
      // Shallow faces (e.g. the R7's Riptide insert) end entirely
      // outboard of the hub. They do not span the width of the barrel.
      if rear < 0.0 && -rear > 0.25 * AbsF(flange.X) {
        limit = MinF(limit, MaxF(AbsF(start.X), bead.Y * AbsF(ts.Y) / flange.Y));
      }
      width = limit;
      if AbsF(flange.X) > 1.0 {
        let fixed = (target - bead.Z * 1000.0 * this.hub) / flange.X;
        if fixed >= 0.85 * limit && fixed <= limit { width = fixed; }
      }
      if width < 0.15 || width > 3.0 { return; }
      if start.X < 0.0 { width = -width; }
      offset = (target - flange.X * AbsF(width)) * bead.Z * 0.001;
    } else {
      offset = this.hub;
    }
    // Enlarge only the diameter on plus sizes. Keep a visible sidewall.
    let opening = bead.Y * AbsF(ts.Y);
    let lip = MinF((opening + 5.0) * mult, opening + MaxF(5.0, 0.35 * (tb.Z - bead.Y) * AbsF(ts.Y)));
    let radial = lip / flange.Y;
    let sy = start.Y < 0.0 ? -radial : radial;
    let sz = sy * ts.Z / ts.Y;
    if rh == this.stockRim && th == this.stockTyre && mult == 1.0 {
      sy = start.Y;
      sz = start.Z;
    }
    let delta = offset - NCC_TyreFit.MountedX(v, r);
    if AbsF(delta) > 0.30 || !IsDefined(this.Prepare(fit, v, this.rim)) { return; }
    if IsDefined(NCC_TyreFit.ParentRim(v, t)) && !ArrayContains(fit.touched, this.tyre) {
      ArrayPush(fit.touched, this.tyre);
    }
    this.Scale(r, new Vector3(width, sy, sz));
    NCC_TyreFit.MoveRim(v, r, t, delta);
  }
}
