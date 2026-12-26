module Garage2NCC

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import Garage.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import Garage.Data.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import VehicleCore.Schema.*

// Garage places a private copy of the active shots at the deck. Only the
// shared default can need help. Never touch a car, a shop or a user's set.
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
public class NccGarageFraming extends IScriptable {
  private let vehicle: wref<VehicleObject>;
  private let token: Uint64;
  private let camera: wref<XUtilsCamera>;
  private let adjusted: wref<XUtilsPointCloud>;
  private let cloud: ref<XUtilsPointCloud>;
  private let edits: ref<XUtilsPointCloud>;
  private let base: Vector4;
  private let cosY: Float;
  private let sinY: Float;

  public func Open(visit: ref<GarageVisit>) -> Void {
    let system = GarageSystem.Get();
    let data = system.Data();
    if !IsDefined(visit.location) || IsDefined(data.CarCameras(visit.schema.id).Cloud())
      || IsDefined(data.CamerasOf(visit.location.id).Cloud()) { return; }
    this.vehicle = visit.vehicle;
    this.camera = system.Xu().Camera();
    this.token = this.camera.On(XUtilsEventType.DriverChange, this, n"OnDriver");
    this.Update();
  }

  public func Close() -> Void {
    if IsDefined(this.camera) && this.token != 0ul { this.camera.Off(this.token); }
    this.token = 0ul;
    this.vehicle = null;
  }

  public func OnDriver(e: ref<XUtilsEvent>) -> Void { this.Update(); }

  private func Update() -> Void {
    if !IsDefined(this.vehicle) || !IsDefined(this.camera) || !this.camera.IsMine() { return; }
    let driver = this.camera.GetDriver() as XUtilsPointCloudCamera;
    if !IsDefined(driver) { return; }
    let placed = driver.GetCloud();
    if !IsDefined(placed) || this.adjusted == placed || !placed.HasBox() { return; }
    let visit = GarageSystem.Get().Visit();
    if !IsDefined(visit) || visit.vehicle != this.vehicle || !IsDefined(visit.schema) { return; }
    let center = placed.GetCenter();
    if Vector4.Distance(center, this.vehicle.GetWorldPosition()) > 5.0 { return; }
    this.adjusted = placed;
    this.cloud = placed;
    this.edits = GarageSystem.Get().Xu().Motion().PointCloud();
    let yaw = placed.GetBoxYaw();
    this.cosY = CosF(Deg2Rad(yaw));
    this.sinY = SinF(Deg2Rad(yaw));
    this.base = this.vehicle.GetWorldPosition();
    let half = visit.schema.boxHalf;
    this.base.Z += visit.schema.boxOffset.Z - half.Z;
    let bike = half.X < 0.6;
    let length = half.Y;
    let height = half.Z * 2.0;
    // The shared framing assumes a sedan. Keep its view direction on
    // shorter bikes and longer cars, with the body clear of the menu.
    this.Frame(n"default", this.Local(0.0, 0.12, height*0.47), bike ? 2.85 : length+2.8);
    let wheel: Vector4;
    let front = bike ? n"wheel_front" : n"wheel_front_left";
    let rear = bike ? n"wheel_back" : n"wheel_back_left";
    // The parked wreck at Chop Shop covers the driver's side wheels.
    // Mirror Garage's direction across the deck and use the open aisle.
    let mirror = IsDefined(visit.location) && Equals(visit.location.id, n"chop_shop");
    if mirror && !bike {
      front = n"wheel_front_right";
      rear = n"wheel_back_right";
    }
    let reachWheel = bike ? 1.4 : (mirror ? 1.55 : 2.0);
    if this.Anchor(front, wheel) { this.Frame(n"front_wheel", wheel, reachWheel, mirror); }
    if this.Anchor(rear, wheel) { this.Frame(n"rear_wheel", wheel, reachWheel, mirror); }
    let nose = this.Local(0.0, length - 0.13, height * (bike ? 0.58 : 0.38));
    let tail = this.Local(0.0, -length + 0.13, height * (bike ? 0.57 : 0.4));
    let reach = bike ? 1.52 : 2.32 * half.X;
    this.Frame(n"front", nose, reach);
    this.Frame(n"bumper_front", nose, reach);
    this.Frame(n"headlight", nose, reach);
    this.Frame(n"bumper_back", tail, reach);
    this.Frame(n"back", tail, reach);
    this.Frame(n"taillight", tail, reach);
    this.Frame(n"wing", this.Local(0.0, -length + 0.35, height * 0.78), reach);
    this.Frame(n"exhaust", this.Local(0.0, -length + 0.14, height * 0.21), reach);
    this.Frame(n"side_left", this.Local(-half.X * 0.8, 0.0, height * 0.54), bike ? 2.0 : 2.65);
    this.Frame(n"right", this.Local(half.X * 0.8, 0.0, height * 0.54), bike ? 2.0 : 2.65);
    if bike {
      this.Frame(n"roof", this.Local(0.0, 0.38, height * 0.85), 1.6);
    } else {
      // The shared file gives both panels the same pose. Use that view
      // over the selected panel, accounting for the cab's position.
      let cab = 0.0;
      let sw: Vector4;
      if this.Anchor(n"steering_wheel", sw) {
        cab = (sw.Y-this.base.Y)*this.cosY - (sw.X-this.base.X)*this.sinY - 0.42;
      }
      this.Frame(n"roof", this.Local(0.0, cab, height*0.90), 2.48);
      this.Frame(n"hood", this.Local(0.0, length-0.68, height*0.60), 2.52);
      this.Cabin();
    }
    if this.edits.GetCount() > 0 {
      // Keep the shop's wall clearance on the adjusted positions.
      this.edits.SetCenter(center);
      this.edits.SetBox(placed.GetBoxHalf(), yaw, placed.GetBoxOffset());
      let guard = XUtilsSafeguardOptions.Create().Mode(XUtilsSafeguardMode.Positions).Clearance(1.5)
        .Box(placed.GetBoxHalf(), yaw, placed.GetBoxOffset()).SkipBoxPush(true);
      this.edits.Safeguard(guard);
      let i = 0;
      while i < this.edits.GetCount() {
        let point = this.edits.Get(i);
        let index = placed.Find(point.GetName());
        if index >= 0 { placed.Set(index, point); }
        i += 1;
      }
      driver.Recalculate();
    }
    this.cloud = null;
    this.edits = null;
  }

  private func Anchor(id: CName, out p: Vector4) -> Bool {
    let sc = this.vehicle.FindComponentByName(n"vehicle_slots") as SlotComponent;
    let wt: WorldTransform;
    if !IsDefined(sc) || !sc.GetSlotTransform(id, wt) { return false; }
    p = WorldPosition.ToVector4(WorldTransform.GetWorldPosition(wt));
    return Vector4.Distance(p, this.base) < 6.0;
  }

  private func Local(x: Float, y: Float, z: Float) -> Vector4 {
    return new Vector4(this.base.X + this.cosY*x - this.sinY*y, this.base.Y + this.sinY*x + this.cosY*y, this.base.Z + z, 1.0);
  }

  // Keep the native lens and yaw. The stock wheel pitch looks along
  // the floor and can put a lift between the camera and the tyre.
  private func Frame(id: CName, subject: Vector4, distance: Float, opt mirror: Bool) -> Void {
    let index = this.cloud.Find(id);
    if index < 0 { return; }
    let old = this.cloud.Get(index);
    if !old.HasRotation() { return; }
    let rot = old.GetRotation();
    if mirror {
      rot.Yaw = 2.0 * this.cloud.GetBoxYaw() - rot.Yaw;
      while rot.Yaw > 180.0 { rot.Yaw -= 360.0; }
      while rot.Yaw < -180.0 { rot.Yaw += 360.0; }
      rot.Roll = -rot.Roll;
    }
    let tilt = rot.Pitch;
    let reference: EulerAngles;
    if (Equals(id, n"front_wheel") || Equals(id, n"rear_wheel")) && rot.Pitch > -10.0 {
      let frontIndex = this.cloud.Find(n"bumper_front");
      if frontIndex >= 0 { reference = this.cloud.Get(frontIndex).GetRotation(); }
      tilt = ClampF(reference.Pitch, -28.0, -19.0);
    }
    if (Equals(id, n"roof") || Equals(id, n"hood")) && subject.Z-this.base.Z > 1.38 {
      let sideIndex = this.cloud.Find(n"side_left");
      if sideIndex >= 0 { reference = this.cloud.Get(sideIndex).GetRotation(); }
      tilt = ClampF(reference.Pitch, -35.0, -28.0);
    }
    rot.Pitch = tilt;
    let yaw = Deg2Rad(rot.Yaw);
    let pitch = Deg2Rad(tilt);
    let aim = new Vector4(subject.X - CosF(yaw)*distance*0.15, subject.Y - SinF(yaw)*distance*0.15, subject.Z, 1.0);
    let d = distance * CosF(pitch);
    let eye = new Vector4(aim.X + SinF(yaw)*d, aim.Y - CosF(yaw)*d, aim.Z - SinF(pitch)*distance, 1.0);
    if Vector4.Distance(eye, old.GetPosition()) < distance * 0.12 { return; }
    this.Add(old, eye, aim, rot);
  }

  // Garage's generic cabin cameras are outside the car. Anchor these to
  // the real steering slot so cab-forward trucks and coupes both work.
  private func Cabin() -> Void {
    let hub: Vector4;
    if !this.Anchor(n"steering_wheel", hub) { return; }
    let dx = hub.X - this.base.X;
    let dy = hub.Y - this.base.Y;
    let x = dx*this.cosY + dy*this.sinY;
    let y = dy*this.cosY - dx*this.sinY;
    let z = hub.Z - this.base.Z;
    if z < 0.25 || z > 3.0 { return; }
    this.Inside(n"interior_dash", this.Local(x,y-0.53,z+0.16), this.Local(x-0.1,y,z));
    this.Inside(n"interior_trim", this.Local(0.0,y-0.62,z+0.18), this.Local(x-0.02,y+0.1,z-0.04));
    this.Inside(n"interior_seats", this.Local(-x*0.4,y-0.05,z+0.16), this.Local(x*0.45+0.12,y-0.94,z-0.1));
  }

  private func Inside(id: CName, eye: Vector4, aim: Vector4) -> Void {
    let i = this.cloud.Find(id);
    if i >= 0 { this.Add(this.cloud.Get(i), eye, aim, Vector4.ToRotation(aim - eye)); }
  }

  private func Add(old: ref<XUtilsCloudPoint>, eye: Vector4, aim: Vector4, rot: EulerAngles) -> Void {
    let point = XUtilsCloudPoint.At(eye).Name(old.GetName()).Rotation(rot).LookAt(aim);
    if old.HasFov() { point.Fov(old.GetFov()); }
    if old.HasShake() { point.Shake(old.GetShakeIntensity(), old.GetShakeFrequency()); }
    this.edits.Add(point);
  }
}
