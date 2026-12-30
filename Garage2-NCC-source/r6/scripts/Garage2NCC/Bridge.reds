module Garage2NCC

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import Garage.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import Garage.Services.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import Garage.Aftermarket.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import Garage.Vehicle.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import VehicleCore.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import VehicleCore.Schema.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import VehicleCore.Internal.*
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
import GarageVehicleParts.*

// Prepare appearance-specific choices for the existing Parts counter.
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class VanillaVehicleSupport extends GarageAddon {
  private let framing: ref<NccGarageFraming>;

  public func Id() -> CName { return n"vanilla_vehicle_support"; }

  public func OnVisitStart(ctx: ref<GarageContext>) -> Void {
    let parts = AftermarketAddon.Parts();
    if !IsDefined(parts) { return; }
    let visit = GarageSystem.Get().Visit();
    if !NccGarageCar.Prepare(visit) { return; }
    // Add-on discovery order is unspecified. Begin refreshes the catalog
    // before any user input, even when Aftermarket opened first.
    parts.Begin(visit);
    this.framing = new NccGarageFraming();
    this.framing.Open(visit);
  }

  public func OnVisitEnd(ctx: ref<GarageContext>) -> Void {
    if IsDefined(this.framing) { this.framing.Close(); }
    this.framing = null;
  }
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
@addField(VehicleObject)
public let nccGarageFit: ref<NccGarageFit>;

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
@addField(VehicleObject)
public let nccGarageReady: Bool;

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NccGarageCar extends VehicleCar {
  public static func Prepare(visit: ref<GarageVisit>) -> Bool {
    if !IsDefined(visit) || !IsDefined(visit.vehicle) { return false; }
    let v = visit.vehicle;
    let entry = VehicleInstances.EntryOf(v);
    let car = IsDefined(entry) ? entry.car as NccGarageCar : null;
    if !IsDefined(car) { return false; }
    // Never let an appearance shared with a quest vehicle open its catalog.
    if car.schema.recordId != v.GetRecordID() || !VehicleCoreApi.AtLeast("2.0.0") {
      visit.context.hasSchema = false;
      return false;
    }
    if !VehicleCoreApi.IsCustomizable(v) { visit.context.hasSchema = false; return false; }
    let instances = VehicleInstances.Get();
    if !IsDefined(instances) || !instances.IsActive() { return false; }
    v.nccGarageReady = true;
    let live = instances.Live(v);
    if !IsDefined(live) {
      live = instances.Track(v);
      if !IsDefined(live) { return false; }
      // A vehicle already parked for a visit is fully attached.
      instances.BuildNow(live, v);
    }
    car.Bind(v, live);
    v.nccGarageFit.MapViews(visit);
    visit.schema = car.schema;
    visit.context.hasSchema = ArraySize(car.schema.categories) > 0;
    visit.context.schemaId = car.schema.id;
    return ArraySize(car.schema.categories) > 0;
  }

  private func Bind(v: ref<VehicleObject>, live: ref<VehicleInstance>) -> Void {
    let fit = v.nccGarageFit;
    if !IsDefined(fit) || fit.instance != live || fit.components != live.meshes {
      fit = new NccGarageFit();
      v.nccGarageFit = fit;
      fit.instance = live;
      fit.components = live.meshes;
      // A fresh reference invalidates Garage's cached catalog for this record.
      let s = new VehicleSchema();
      s.id = this.schema.id;
      s.dataFolder = this.schema.dataFolder;
      s.hasBox = this.schema.hasBox;
      s.boxHalf = this.schema.boxHalf;
      s.boxOffset = this.schema.boxOffset;
      s.recordId = v.GetRecordID();
      s.name = NCC_PartsEngine.DisplayNameOf(v);
      fit.schema = s;
      this.schema = s;
      fit.Build(v, this);
    } else {
      this.schema = fit.schema;
    }
  }

  public func Override(ctx: ref<VehicleOverrideContext>) -> Void {
    let live = ctx.instance;
    if !IsDefined(live) { return; }
    let v = live.vehicle;
    if !IsDefined(v) || v.GetRecordID() != this.schema.recordId { return; }
    // The first VC apply can precede the stock wheel meshes and panel
    // visibility. Never cache a half-streamed car as the factory layout.
    if !v.nccGarageReady { return; }
    let memory = NccGarageMemory.Get();
    if !IsDefined(v.nccGarageFit) && (!IsDefined(memory) || !memory.Known(v.GetRecordID())) { return; }
    this.Bind(v, live);
    v.nccGarageFit.Render(v, ctx);
  }
}

// Only remember which records need a rebuild on a fresh spawn. All selections
// belong to Vehicle Core. Don't build the NCC menu on every passing car.
@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NccGarageMemory extends ScriptableSystem {
  private persistent let fitted: array<TweakDBID>;
  public static func Get() -> ref<NccGarageMemory> {
    let c = GameInstance.GetScriptableSystemsContainer(GetGameInstance());
    return IsDefined(c) ? c.Get(n"Garage2NCC.NccGarageMemory") as NccGarageMemory : null;
  }
  public func Known(id: TweakDBID) -> Bool { return ArrayContains(this.fitted, id); }
  public func Remember(id: TweakDBID) -> Void {
    if !this.Known(id) { ArrayPush(this.fitted, id); }
  }
  private func OnAttach() -> Void {
    GameInstance.GetCallbackSystem().RegisterCallback(n"Entity/Attach", this, n"OnVehicle")
      .AddTarget(EntityTarget.Type(n"vehicleBaseObject"));
  }
  private cb func OnVehicle(evt: ref<EntityLifecycleEvent>) {
    let v = evt.GetEntity() as VehicleObject;
    if !IsDefined(v) || !this.Known(v.GetRecordID()) { return; }
    // Old saves may remember non-player records. A shared appearance alone
    // must never opt a traffic or quest vehicle into a parts restore.
    let registry = VehicleRegistry.Get();
    let entry = IsDefined(registry) ? registry.EntryForRecord(v.GetRecordID()) : null;
    if !IsDefined(entry) || !IsDefined(entry.car as NccGarageCar) { return; }
    let cb = new NccGarageSpawn();
    cb.v = v;
    GameInstance.GetDelaySystem(GetGameInstance()).DelayCallback(cb, 0.50, false);
  }
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NccGarageSpawn extends DelayCallback {
  public let v: wref<VehicleObject>;
  public func Call() -> Void {
    let car = this.v;
    if !IsDefined(car) || !car.IsAttached() { return; }
    let memory = NccGarageMemory.Get();
    if !IsDefined(memory) || !memory.Known(car.GetRecordID()) { return; }
    // Begin installed-only spawn checks
    // A late appearance load can switch stock pieces back on after an
    // otherwise correct restore. Recheck current choices, never old patches.
    NccGarageSettle.Queue(car, 1.50);
    NccGarageSettle.Queue(car, 2.75);
    NccGarageSettle.Queue(car, 5.00);
    // End installed-only spawn checks
    let system = VehicleInstances.Get();
    if !IsDefined(system) || !system.IsActive() || car.nccGarageReady { return; }
    car.nccGarageReady = true;
    // Vehicle Core may already be tracking this car. Request one current
    // render after streaming, never replay a cached purchase or preview.
    if IsDefined(system.Live(car)) {
      let all: array<CName>;
      system.Refresh(car, all);
      return;
    }
    let entry = VehicleInstances.EntryOf(car);
    if IsDefined(entry) && IsDefined(entry.car as NccGarageCar) { system.QueueAttach(car, entry); }
  }
}
// Begin installed-only spawn checks

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NccGarageSettle extends DelayCallback {
  private let vehicle: wref<VehicleObject>;

  public static func Queue(v: ref<VehicleObject>, delay: Float) -> Void {
    let cb = new NccGarageSettle();
    cb.vehicle = v;
    GameInstance.GetDelaySystem(v.GetGame()).DelayCallback(cb, delay, false);
  }

  public func Call() -> Void {
    let v = this.vehicle;
    if !IsDefined(v) || !v.IsAttached() || !VehicleCoreApi.IsCustomizable(v) { return; }
    let fit = v.nccGarageFit;
    if !IsDefined(fit) || !IsDefined(fit.instance) || ArraySize(fit.rendered) == 0 { return; }
    let previews = VehicleCoreApi.PreviewedCategories(fit.schema.id);
    if ArraySize(previews) > 0 { return; }
    let hide: array<String>;
    for option in fit.rendered {
      if NotEquals(VehicleCoreApi.GetSaved(fit.schema.id, option.slot), option.id) { return; }
      for p in option.patches {
        if p.hideComp {
          if !ArrayContains(hide, p.compName) { ArrayPush(hide, p.compName); }
        } else {
          if !p.paintOnly && !option.isPaint { ArrayRemove(hide, p.compName); }
        }
      }
    }
    if ArraySize(hide) > 0 { NCC_PartsEngine.HideAll(v, hide); }
  }
}
// End installed-only spawn checks
