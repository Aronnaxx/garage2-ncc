module Garage2NCC

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import Garage.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import Garage.Data.*

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import VehicleCore.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import VehicleCore.Schema.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
import NightCityCustoms.*

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
public class NccGarageIndex extends IScriptable {
  public let value: Int32;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
public class NccGarageOption extends IScriptable {
  public static func Key(slot: CName, id: CName) -> Uint64 {
    return Cast<Uint64>(slot) * 1099511628211ul + Cast<Uint64>(id);
  }

  public let id: CName;
  public let slot: CName;
  public let patches: array<NCC_PartPatch>;
  public let rim: Float;
  public let label: String;
  public let seatRims: Bool;
  public let isPaint: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))
public class NccGarageFit extends IScriptable {
  public let instance: wref<IScriptable>;
  public let components: wref<inkHashMap>;
  public let schema: ref<VehicleSchema>;
  public let model: String;
  public let options: array<ref<NccGarageOption>>;
  public let rejected: array<String>;
  public let errors: array<String>;
  public let original: array<NCC_OrigCompState>;
  public let touched: array<String>;
  public let rendered: array<ref<NccGarageOption>>;
  private let stock: ref<inkHashMap>;
  private let wheels: array<ref<NccGarageWheel>>;
  private let byChoice: ref<inkHashMap>;
  private let boltZone: ref<NCC_MenuItem>;
  private let mounts: array<String>;
  private let saved: NCC_SavedCar;
  private let views: array<ref<VehicleSlot>>;

  public func Build(v: ref<VehicleObject>, car: ref<NccGarageCar>) -> Void {
    this.stock = new inkHashMap();
    this.byChoice = new inkHashMap();
    let record = NCC_PartsEngine.RecordIdOf(v);
    this.model = NCC_PartsEngine.ModelKey(record);
    this.wheels = NccGarageWheel.Collect(this, v);
    let original = NCC_PartsEngine.CaptureOriginalComponents(v);
    this.saved.recordId = v.GetRecordID();
    let catalog = NCC_PartsEngine.LoadFamilyCatalog(this.model);
    let menu = NCC_PartsEngine.BuildMainMenu(v.GetGame(), v, record, original, catalog, this.saved);
    if v.GetRecordID() == t"Vehicle.v_kaukaz_z71_aras" {
      ArrayPush(menu, NccGarageStock.Aras());
    }
    NCC_Names.Tidy(menu);
    let links: array<String>;
    NCC_Links.Apply(menu, record, NameToString(v.GetCurrentAppearanceName()), links);
    NCC_Variants.Attach(menu, v, record, this.saved);
    for root in menu {
      let section: CName = n"body";
      if StrContains(root.id, "wheel") { section = n"wheels"; }
      if StrContains(root.id, "interior") { section = n"interior"; }
      if Equals(root.id, "cosmetics") { section = n"paint"; }
      if StrContains(root.id, "perf") { section = n"misc"; }
      this.Walk(v, car, root, section);
    }
    // The NCC palette knows all possible mounts. Build this zone only after
    // the vehicle, look and resource checks have selected the actual kits.
    if IsDefined(this.boltZone) {
      if ArraySize(this.mounts) > 0 { this.Walk(v, car, this.boltZone, n"paint"); }
      this.boltZone = null;
    }
  }

  // Group by intent once, then map to the camera names available on this visit.
  // Camera() is write-once. Slots let a returning car switch between garages.
  private func GroupView(category: CName, view: CName) -> Void {
    for group in this.views {
      if Equals(group.id, view) {
        ArrayPush(group.maps, category);
        return;
      }
    }
    let entry = new VehicleSlot();
    entry.id = view;
    ArrayPush(entry.maps, category);
    ArrayPush(this.views, entry);
  }

  public func MapViews(visit: ref<GarageVisit>) -> Void {
    let data = GarageSystem.Get().Data();
    let points = data.CarCameras(this.schema.id).Cloud();
    if !IsDefined(points) && IsDefined(visit.location) { points = data.CamerasOf(visit.location.id).Cloud(); }
    if !IsDefined(points) { points = data.DefaultCameras().Cloud(); }
    ArrayClear(this.schema.slots);
    for group in this.views {
      let slot = new VehicleSlot();
      slot.vehicleId = this.schema.id;
      slot.id = this.ResolveView(group.id, points);
      slot.name = NameToString(slot.id);
      slot.maps = group.maps;
      ArrayPush(this.schema.slots, slot);
    }
    if IsDefined(visit.schema) && visit.schema != this.schema { visit.schema.slots = this.schema.slots; }
  }

  private func ResolveView(id: CName, points: ref<XUtilsPointCloud>) -> CName {
    if !IsDefined(points) || points.Find(id) >= 0 { return id; }
    // Shipped locations and player-edited sets can use different vocabularies.
    switch id {
      case n"bumper_front":
      case n"front": return points.Find(n"front_bumper") >= 0 ? n"front_bumper" : n"bumper_front";
      case n"bumper_back":
      case n"plate": return points.Find(n"rear_bumper") >= 0 ? n"rear_bumper" : n"bumper_back";
      case n"back": return points.Find(n"trunk") >= 0 ? n"trunk" : n"rear_bumper";
      case n"top": return n"hood";
      case n"steering": return points.Find(n"steering_wheel") >= 0 ? n"steering_wheel" : n"interior_dash";
      case n"interior_trim": return n"interior_color";
      case n"interior_seats": return n"seat_color";
      case n"windshield": return points.Find(n"window_front") >= 0 ? n"window_front" : n"window_tint";
      case n"fuel": if points.Find(n"fuelcap") >= 0 { return n"fuelcap"; } return n"side_left";
      case n"mirror_left": if points.Find(n"mirror") >= 0 { return n"mirror"; } return n"side_left";
      case n"mirror_right":
      case n"rear_right":
      case n"side_right": return points.Find(n"right_side") >= 0 ? n"right_side" : n"right";
      case n"rear_left":
      case n"side_left": return points.Find(n"left_side") >= 0 ? n"left_side" : n"side_left";
    }
    return id;
  }

  // A variant slot can have Overview even when its mesh names a single panel.
  // Read the stable slot first. Palette options often include unrelated patches.
  private func Point(raw: String, row: ref<NCC_MenuItem>) -> CName {
    let key = StrLower(raw) + "_";
    let right = StrContains(key, "_fr_") || StrContains(key, "_br_") || StrContains(key, "_rr_") || StrContains(key, "_r_") || StrContains(key, "right");
    let rear = StrContains(key, "rear") || StrContains(key, "_back") || StrContains(key, "_b_") || StrContains(key, "_br_") || StrContains(key, "_bl_") || StrContains(key, "_rr_") || StrContains(key, "_rl_");
    if StrContains(key, "bumper") { return rear ? n"bumper_back" : n"bumper_front"; }
    if StrContains(key, "steer") || StrContains(key, "stwheel") { return n"steering"; }
    if StrContains(key, "seat") || StrContains(key, "uphol") || StrContains(key, "stitch") || StrContains(key, "xtrim") { return n"interior_seats"; }
    if StrContains(key, "exhaust") || StrContains(key, "tailpipe") { return n"exhaust"; }
    if StrContains(key, "spoiler") || StrContains(key, "wing_") || StrContains(key, "duck_") { return n"wing"; }
    if StrContains(key, "plates_") || StrContains(key, "license_plate") { return n"plate"; }
    if StrContains(key, "fairing") || StrContains(key, "headlight") || StrContains(key, "headlamp") { return n"headlight"; }
    if StrContains(key, "taillight") || StrContains(key, "brakelight") || StrContains(key, "tail_light") { return n"taillight"; }
    if StrContains(key, "mirror") { return right ? n"mirror_right" : n"mirror_left"; }
    if StrContains(key, "window_f_") || StrContains(key, "tint_front") || StrContains(key, "wiper") && !rear { return n"windshield"; }
    if StrContains(key, "trunk") || StrContains(key, "tint_rear") || StrContains(key, "window_b_") || StrContains(key, "wiper_b_") { return n"back"; }
    if StrContains(key, "door") || StrContains(key, "window") || StrContains(key, "crystaldome") || StrContains(key, "tint") || StrContains(key, "skirt") {
      if rear { return right ? n"rear_right" : n"rear_left"; }
      return right ? n"side_right" : n"side_left";
    }
    if StrContains(key, "wheel") || StrContains(key, "tyre") || StrContains(key, "_rim_") || StrContains(key, "rims_") || StrContains(key, "fender") || StrContains(key, "flare") {
      return rear ? n"rear_wheel" : n"front_wheel";
    }
    if StrContains(key, "hood") || StrContains(key, "bonnet") || StrContains(key, "scoop") { return n"hood"; }
    if StrContains(key, "roof") || StrContains(key, "lights_bars") || StrContains(key, "turret") || StrContains(key, "launcher") { return n"roof"; }
    if StrContains(key, "engine") { return n"top"; }
    if StrContains(key, "fuelcap") || StrContains(key, "fuel_cap") || StrContains(key, "fuelport") { return n"fuel"; }
    if StrContains(key, "interior") || StrContains(key, "int01_") { return n"interior_trim"; }
    if StrContains(key, "lip_") || StrContains(key, "splitter") || StrContains(key, "grille") { return n"front"; }
    switch row.camPreset {
      case NCC_CamPreset.Front: return n"front";
      case NCC_CamPreset.Hood: return n"hood";
      case NCC_CamPreset.Rear: return n"back";
      case NCC_CamPreset.Spoiler: return n"wing";
      case NCC_CamPreset.Wheels: return n"front_wheel";
      case NCC_CamPreset.Tyres: return n"front_wheel";
      case NCC_CamPreset.Side: return right ? n"side_right" : n"side_left";
      case NCC_CamPreset.Roof: return n"roof";
      case NCC_CamPreset.LightsFront: return n"headlight";
      case NCC_CamPreset.LightsRear: return n"taillight";
      case NCC_CamPreset.Interior: return n"interior_trim";
      case NCC_CamPreset.Exhaust: return n"exhaust";
      case NCC_CamPreset.EngineBay: return n"top";
    }
    return n"default";
  }

  private func Walk(v: ref<VehicleObject>, car: ref<NccGarageCar>, parent: ref<NCC_MenuItem>, section: CName, opt group: ref<NCC_MenuItem>) -> Void {
    let source = IsDefined(group) ? group : parent;
    let byPart = StrBeginsWith(parent.id, "vspec_");
    for it in parent.children {
      if ArraySize(it.children) > 0 {
        // The NCC palette and wheel tabs are filters. Purchasing from a
        // second tab should replace the first choice on that same panel.
        let tab = StrContains(it.id, "_tab_") && (StrBeginsWith(it.id, "paint_") || StrBeginsWith(it.id, "xrim_") || StrBeginsWith(it.id, "xtyre_"));
        if Equals(it.id, "paint_boltons") {
          this.boltZone = it;
        } else {
          this.Walk(v, car, it, section, tab ? parent : null);
        }
      }
      if ArraySize(it.patches) > 0 && !it.isStock {
        let first: NCC_PartPatch = it.patches[0];
        let key = byPart ? "piece_" + first.compName : source.id;
        let slot = StringToName("ng_" + key);
        let category = this.schema.GetCategory(slot);
        let count = NCC_Variants.Has(it) ? ArraySize(it.variants) : 1;
        let i = 0;
        while i < count {
          let opt = this.MakeOption(v, slot, it, count);
          if IsDefined(opt) {
            if !IsDefined(category) {
              let title = byPart ? NCC_PartsEngine.HumanizeCompName(first.compName) : source.label;
              category = car.Part(slot, title, section, source.desc);
              category.vehicleId = this.schema.id;
              if byPart {
                if !IsDefined(this.schema.GetFolder(n"ng_pieces")) {
                  let folder = car.Folder(n"ng_pieces", "Variant parts", section);
                  folder.vehicleId = this.schema.id;
                }
                category.In(n"ng_pieces");
              }
              if opt.isPaint { category.Consumable(); }
              category.Choice(n"OptionNone", "Factory", "Restore the original components.", 0).Default(n"OptionNone");
              this.GroupView(slot, this.Point(key, it));
            }
            if !this.byChoice.KeyExist(NccGarageOption.Key(slot, opt.id)) {
              category.Choice(opt.id, opt.label, it.desc, Max(0, it.price + NCC_Links.ExtraCost(it, this.saved)));
              ArrayPush(this.options, opt);
              this.byChoice.Insert(NccGarageOption.Key(slot, opt.id), opt);
              if StrBeginsWith(it.id, "bolt_") {
                for patch in opt.patches {
                  if !patch.hideComp && NotEquals(patch.meshPath, "") && NCC_BoltPaint.IsSlot(patch.compName) {
                    ArrayPush(this.mounts, patch.compName);
                  }
                }
              }
            }
          }
          if count > 1 { NCC_Variants.Step(it, 1, this.saved); }
          i += 1;
        }
      }
    }
  }

  private func MakeOption(v: ref<VehicleObject>, slot: CName, it: ref<NCC_MenuItem>, count: Int32) -> ref<NccGarageOption> {
    let option = new NccGarageOption();
    option.slot = slot;
    option.label = it.label;
    let key = "ng_" + it.id;
    if StrBeginsWith(it.id, "paint_") && StrEndsWith(key, "_rec") { key = StrLeft(key, StrLen(key)-4); }
    if count > 1 {
      key += "_v" + IntToString(it.variantIdx);
      option.label += " / " + it.variants[it.variantIdx];
    }
    option.id = StringToName(key);
    option.rim = NCC_Variants.CurrentMult(it);
    option.isPaint = Equals(it.kind, NCC_ItemKind.PartPaint);
    option.seatRims = Equals(it.kind, NCC_ItemKind.WheelSet) || it.isProBuild;
    if ArraySize(it.linkMissing) > 0 {
      ArrayPush(this.rejected, key + "|requires|" + it.linkMissing[0]);
      return null;
    }
    let patches = NCC_Links.PreviewPatches(it, this.saved);
    for p in patches {
      // The packaged wing and skirt meshes already contain the transform
      // into the vehicle's Base slot. Older universal slots retain a donor
      // pose. Only reset the fitted meshes, never generic donor parts.
      if !option.isPaint && this.Baked(p) {
        p.hasScale = true;
        p.scaleX = 1.0;
        p.scaleY = 1.0;
        p.scaleZ = 1.0;
      }
      if option.seatRims && StrContains(this.model, "mizutani_shion") && !p.hideComp && !p.showOnly && !p.restoreFactory && !p.paintOnly && NotEquals(p.meshPath, "") {
        let mounted = this.ShionMount(p.compName);
        if NotEquals(mounted, p.compName) {
          p.compName = mounted;
        }
      }
      let idx = this.Capture(v, p.compName);
      if idx < 0 {
        // Optional hides for donor-only parts already absent from the host.
        if !p.hideComp && !p.restoreFactory {
          ArrayPush(this.rejected, key + "|missing|" + p.compName);
          return null;
        }
      } else if p.hideComp && StrBeginsWith(it.id, "varpro_") && IsDefined(v as BikeObject) && NccGarageStock.Structural(v, p.compName) {
        // Public NCC treats an omitted fork, handlebar or frame as a
        // removable accessory. Keep the host structure and fit the rest.
      } else {
        let o: NCC_OrigCompState = this.original[idx];
        if p.hideComp && NccGarageStock.Structural(v, p.compName) {
          ArrayPush(this.rejected, key + "|structural|" + p.compName);
          return null;
        }
        if option.isPaint && !NCC_Livery.IsPartPatch(p) && !p.paintOnly {
          if o.toggleOnly || (o.wasEmpty && !NCC_BoltPaint.IsSlot(p.compName)) || Equals(p.meshApp, "") {
            ArrayPush(this.rejected, key + "|paint|" + p.compName);
            return null;
          }
        } else {
          if !p.hideComp && !p.showOnly && !p.toggleLight && !p.restoreFactory {
            if o.toggleOnly || (!p.paintOnly && (Equals(p.meshPath, "") || !GameInstance.GetResourceDepot().ResourceExists(ResRef.FromString(p.meshPath)))) {
              ArrayPush(this.rejected, key + "|resource|" + p.compName + "|" + p.meshPath);
              return null;
            }
            // Factory engine alternatives share the model's mounting point.
            // Some are also listed in the unrelated cross-model swap table.
            if Equals(p.compName, "engine") && NotEquals(this.model, "") && p.meshIdx >= 0 && p.meshIdx < 100000 && StrContains(p.meshPath, this.model) {
              p.meshIdx = -3;
            }
          }
        }
        if !option.isPaint { p.meshApp = NCC_BoltPaint.FitApp(v, this.saved, p); }
        if NotEquals(slot, n"ng_paint_boltons") || ArrayContains(this.mounts, p.compName) {
          // Some kits map a thin cover and its rim onto one component.
          if !this.OverlayReplacesRim(option, p) && !this.HidesRoadWheel(option, p) && !this.StackedTread(v, p, o.wasEmpty) {
            ArrayPush(option.patches, p);
          }
        }
      }
    }
    // On some hosts the second mount has no _a suffix and a donor kit
    // only supplies one rim. Mirror it when both stock meshes match.
    if option.seatRims {
      if StrContains(this.model, "thorton_galena") {
        this.CompleteAxle(v, option, "wheel_02_bl_a", "wheel_02_br", "tire_01_br_a");
      }
      if StrContains(this.model, "thorton_mackinaw") {
        this.CompleteAxle(v, option, "wheel_02_br_a", "wheel_02_bl", "tire_01_bl_a");
      }
      if StrContains(this.model, "mahir_supron") {
        this.CompleteAxle(v, option, "wheel_fr_03", "v_standard25_mahir_supron_kurtz__ext01_wheel_kurtz_03", "tire_fl_01");
      }
    }
    if ArraySize(option.patches) == 0 {
      ArrayPush(this.rejected, key + "|empty");
      return null;
    }
    return option;
  }

  public func Baked(p: NCC_PartPatch) -> Bool {
    return p.meshIdx >= 601000 && p.meshIdx < 800000 && !p.hideComp && !p.restoreFactory
      && StrBeginsWith(p.meshPath, "ethan\\vanillaslots\\universal\\")
      && (StrBeginsWith(p.compName, "ncc_u_wing_") || StrBeginsWith(p.compName, "ncc_u_skirt_"));
  }

  // Some kits add a second tread to an empty donor mount while the
  // host tire stays enabled. Check bindings, since even a front-labelled
  // Hellhound part can be attached to the Mackinaw's rear left rim.
  private func StackedTread(v: ref<VehicleObject>, p: NCC_PartPatch, empty: Bool) -> Bool {
    if !empty || p.hideComp || p.restoreFactory || p.showOnly || p.paintOnly || !NCC_TyreFit.IsTyreCompName(p.compName) { return false; }
    let extra = v.FindComponentByName(StringToName(p.compName)) as MeshComponent;
    if !IsDefined(extra) { return false; }
    let link = extra.parentTransform as entHardTransformBinding;
    if !IsDefined(link) { return false; }
    for w in this.wheels {
      if Equals(link.bindName, StringToName(w.rim)) || Equals(link.bindName, StringToName(w.tyre)) { return true; }
      if Equals(link.bindName, n"vehicle_slots") && StrBeginsWith(NameToString(link.slotName), "wheel_") {
        let t = v.FindComponentByName(StringToName(w.tyre)) as MeshComponent;
        let r = v.FindComponentByName(StringToName(w.rim)) as MeshComponent;
        if this.SameSlot(t, link.slotName) || this.SameSlot(r, link.slotName) { return true; }
      }
    }
    return false;
  }

  private func SameSlot(m: ref<MeshComponent>, slot: CName) -> Bool {
    if !IsDefined(m) { return false; }
    let link = m.parentTransform as entHardTransformBinding;
    return IsDefined(link) && Equals(link.bindName, n"vehicle_slots") && Equals(link.slotName, slot);
  }

  // A kit's list of optional cap hides can include a host's only
  // load-bearing wheel (Columbus rear left). Keep that mount visible.
  private func HidesRoadWheel(option: ref<NccGarageOption>, p: NCC_PartPatch) -> Bool {
    if option.seatRims && p.hideComp {
      for w in this.wheels {
        if Equals(p.compName, w.rim) || Equals(p.compName, w.tyre) { return true; }
      }
    }
    return false;
  }

  private func OverlayReplacesRim(option: ref<NccGarageOption>, p: NCC_PartPatch) -> Bool {
    if !option.seatRims || p.hideComp || p.restoreFactory || !NCC_RimFit.IsRimCompName(p.compName) { return false; }
    let cover = StrContains(p.meshPath, "_graffiti.") || StrContains(p.meshPath, "_center_") || StrEndsWith(p.meshPath, "herrera_riptide__ext01_wheel_f_c_01.mesh")
      || (StrContains(p.meshPath, "yaiba_semimaru") && (StrEndsWith(p.meshPath, "__ext01_wheel_fl_02.mesh")
        || StrEndsWith(p.meshPath, "__ext01_wheel_fr_02.mesh")));
    if !cover { return false; }
    for prev in option.patches {
      if Equals(prev.compName, p.compName) && !prev.hideComp && !prev.restoreFactory && !prev.paintOnly && NotEquals(prev.meshPath, "") { return true; }
    }
    return false;
  }

  // The road, Targa and Nomad looks have different, simultaneously
  // enabled slots for the same four wheels. Route only the road assemblies
  // onto the active mounts. Leave armour, spares and covers independent.
  private func ShionMount(name: String) -> String {
    if !StrBeginsWith(name, "wheel_") && !StrBeginsWith(name, "tire_") { return name; }
    let corners: array<String> = ["fl", "fr", "bl", "br"];
    for tag in corners {
      let isRim = Equals(name, "wheel_custom_" + tag + "_01") || Equals(name, "wheel_" + tag + "_a_01")
        || Equals(name, "wheel_02_" + tag) || Equals(name, "wheel_01_" + tag + "_a");
      let isTyre = Equals(name, "tire_" + tag + "_a_01") || Equals(name, "tire_01_" + tag + "_a");
      if isRim || isTyre {
        for w in this.wheels {
          if StrContains(w.tyre + "_", "_" + tag + "_") { return isRim ? w.rim : w.tyre; }
        }
      }
    }
    return name;
  }

  private func CompleteAxle(v: ref<VehicleObject>, option: ref<NccGarageOption>, source: String, target: String, tyre: String) -> Void {
    let donor: NCC_PartPatch;
    let found = false;
    let swappedTyre = false;
    for p in option.patches {
      if Equals(p.compName, target) { return; }
      if Equals(p.compName, tyre) && !p.hideComp && !p.restoreFactory { swappedTyre = true; }
      if Equals(p.compName, source) && !p.hideComp && !p.restoreFactory && !p.paintOnly && NotEquals(p.meshPath, "") {
        donor = p;
        found = true;
      }
    }
    if !found || !swappedTyre { return; }
    let left = this.Capture(v, source);
    let right = this.Capture(v, target);
    if left < 0 || right < 0 { return; }
    let l: NCC_OrigCompState = this.original[left];
    let r: NCC_OrigCompState = this.original[right];
    if !l.wasEnabled || !r.wasEnabled || r.wasEmpty || ResRef.GetHash(l.meshRes) != ResRef.GetHash(r.meshRes) { return; }
    donor.compName = target;
    ArrayPush(option.patches, donor);
  }

  public func Capture(v: ref<VehicleObject>, name: String) -> Int32 {
    let k = Cast<Uint64>(StringToName(name));
    let hit = this.stock.Get(k) as NccGarageIndex;
    if IsDefined(hit) { return hit.value; }
    let st: NCC_OrigCompState;
    if !NCC_PartsEngine.CaptureComponent(v, name, st) { return -1; }
    let i = ArraySize(this.original);
    let index = new NccGarageIndex();
    index.value = i;
    this.stock.Insert(k, index);
    ArrayPush(this.original, st);
    return i;
  }

  public func Restore(v: ref<VehicleObject>, name: String) -> Void {
    let i = this.Capture(v, name);
    if i < 0 { ArrayPush(this.errors, name + "|lost"); return; }
    let o: NCC_OrigCompState = this.original[i];
    NCC_PartsEngine.RestoreOriginalComponent(v, o);
    if o.hasVisualScale {
      let mesh = v.FindComponentByName(StringToName(name)) as MeshComponent;
      if IsDefined(mesh) {
        mesh.visualScale = o.origVisualScale;
        mesh.SetLocalPosition(o.origLocalPos);
        mesh.SetLocalOrientation(o.origLocalRot);
      }
    }
  }

  // Assemble in deterministic order, with complete kits below individual
  // panels and the current preview last. Only touch components used by a choice.
  public func Render(v: ref<VehicleObject>, ctx: ref<VehicleOverrideContext>) -> Void {
    ArrayClear(this.errors);
    // Rim restore adjusts its bound tyre. Finish the children last.
    for name in this.touched { if !NCC_TyreFit.IsTyreCompName(name) { this.Restore(v, name); } }
    for name in this.touched { if NCC_TyreFit.IsTyreCompName(name) { this.Restore(v, name); } }
    ArrayClear(this.touched);
    ArrayClear(this.rendered);
    let previews: array<ref<NccGarageOption>>;
    let paints: array<ref<NccGarageOption>>;
    let installed = false;
    for cat in this.schema.categories {
      let id = ctx.Choice(cat.id);
      if IsNameValid(id) && NotEquals(id, n"OptionNone") {
        let option = this.byChoice.Get(NccGarageOption.Key(cat.id, id)) as NccGarageOption;
        if IsDefined(option) {
          if IsNameValid(VehicleCoreApi.GetPreview(this.schema.id, cat.id)) {
            ArrayPush(previews, option);
          } else {
            if option.isPaint { ArrayPush(paints, option); } else { ArrayPush(this.rendered, option); }
            installed = true;
          }
        } else {
          ArrayPush(this.errors, NameToString(id) + "|unavailable");
        }
      }
    }
    if installed { NccGarageMemory.Get().Remember(v.GetRecordID()); }
    for option in previews {
      if option.isPaint { ArrayPush(paints, option); } else { ArrayPush(this.rendered, option); }
    }
    for option in paints { ArrayPush(this.rendered, option); }
    let before: array<String>;
    let hide: array<String>;
    let follow: array<String>;
    if ArraySize(this.rendered) > 0 { before = NCC_PartsEngine.EnabledMeshNames(v); }
    for option in this.rendered {
      for patch in option.patches {
        if ArrayContains(this.mounts, patch.compName) {
          ArrayRemove(follow, patch.compName);
          if !patch.hideComp && !option.isPaint { ArrayPush(follow, patch.compName); }
        }
        if !ArrayContains(this.touched, patch.compName) { ArrayPush(this.touched, patch.compName); }
        if patch.hideComp {
          ArrayPush(hide, patch.compName);
        } else {
          ArrayRemove(hide, patch.compName);
        }
        if patch.restoreFactory {
          this.Restore(v, patch.compName);
        } else {
          if option.isPaint {
            NCC_Livery.PreviewPatch(v, patch);
          } else {
            if !NCC_PartsEngine.ApplyPatchToVehicle(v, patch) { ArrayPush(this.errors, patch.compName + "|apply"); }
            if this.Baked(patch) {
              let base = v.FindComponentByName(StringToName(patch.compName)) as MeshComponent;
              if IsDefined(base) {
                // NCC normally skips sub-0.002 scale changes. Baked
                // vertices require exact units even on the Caliburn.
                base.visualScale = new Vector3(1.0, 1.0, 1.0);
                base.SetLocalPosition(new Vector4(0.0, 0.0, 0.0, 1.0));
                base.SetLocalOrientation(new Quaternion(0.0, 0.0, 0.0, 1.0));
              }
            }
          }
        }
      }
      if option.rim > 1.0 {
        let item = new NCC_MenuItem();
        item.patches = option.patches;
        NCC_Variants.ApplyRimVisual(v, item, option.rim);
      }
      if option.seatRims { NCC_RimFit.SeatPatchedRims(v, option.patches); }
    }
    if ArraySize(this.rendered) > 0 {
      if ArraySize(this.rendered) > 1 && ArraySize(follow) > 0 { NCC_BoltPaint.SyncList(v, follow); }
      NCC_PartsEngine.ReshowCollateral(v, before, hide);
      NCC_PartsEngine.HideAll(v, hide);
      for wheel in this.wheels { wheel.Align(this, v); }
    }
  }
}
