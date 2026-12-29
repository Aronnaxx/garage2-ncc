module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public enum NCC_CamPreset {
  Overview = 0,
  Front = 1,
  Hood = 2,
  Rear = 3,
  Spoiler = 4,
  Wheels = 5,
  Stance = 6,
  Side = 7,
  Roof = 8,
  LightsFront = 9,
  LightsRear = 10,
  Interior = 11,
  Tyres = 12,
  Exhaust = 13,
  EngineBay = 14,
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public enum NCC_ItemKind {
  Submenu = 0,
  PartSwap = 1,
  WheelSet = 2,
  Skin = 3,
  CrystalCoat = 4,
  LightColor = 5,
  PerfTier = 6,
  StanceOpt = 7,
  Repair = 8,
  ResetStock = 9,
  Info = 10,
  PartPaint = 11,
  Claim = 12,
  Sell = 13,
  Type66 = 14,
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_MenuItem {
  public let id: String;
  public let label: String;
  public let sub: String;
  public let desc: String;
  public let badge: String;
  public let kind: NCC_ItemKind;
  public let camPreset: NCC_CamPreset;
  public let price: Int32;
  public let ownedKey: String;

  public let fitPrice66: Int32;
  public let fitLabel66: String;
  public let fitPart66: wref<NCC_MenuItem>;

  public let build66: array<ref<NCC_MenuItem>>;
  public let installed: Bool;
  public let isStock: Bool;

  public let refitOnly: Bool;

  public let children: array<ref<NCC_MenuItem>>;

  public let patches: array<NCC_PartPatch>;

  public let donorPicture: String;

  public let skinApp: String;

  public let ccR1: Int32;
  public let ccG1: Int32;
  public let ccB1: Int32;
  public let ccR2: Int32;
  public let ccG2: Int32;
  public let ccB2: Int32;
  public let ccDisable: Bool;

  public let lightZone: Int32;
  public let lightR: Int32;
  public let lightG: Int32;
  public let lightB: Int32;
  public let lightReset: Bool;

  public let statGroup: String;
  public let tierIdx: Int32;
  public let floatVal: Float;

  public let links: ref<NCC_LinkSet>;
  public let linkReq: array<String>;
  public let linkReqItems: array<ref<NCC_MenuItem>>;
  public let linkMissing: array<String>;
  public let linkExcl: array<String>;
  public let linkShow: array<NCC_PartPatch>;
  public let linkHide: array<NCC_PartPatch>;
  public let linkWhy: String;
  public let linkTouched: Bool;

  public let variants: array<String>;
  public let variantApps: array<String>;
  public let variantVals: array<Float>;
  public let variantIdx: Int32;
  public let variantAxis: String;
  public let variantGroup: String;
  public let variantBase: array<NCC_PartPatch>;
  public let exclusive: Bool;
  public let proUpgrades: String;
  public let isProBuild: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_OrigCompState {
  public let compName: String;
  public let meshPath: String;
  public let meshApp: CName;
  public let wasEnabled: Bool;
  public let wasEmpty: Bool;
  public let meshRes: ResRef;
  public let chunkMask: Uint64;
  public let origLocalPos: Vector4;
  public let origLocalRot: Quaternion;
  public let hasVisualScale: Bool;
  public let origVisualScale: Vector3;
  public let origWheelOffset: Vector4;
  public let origParentSlide: Float;
  public let toggleOnly: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_PartPatch {
  public let compName: String;
  public let meshIdx: Int32;
  public let meshPath: String;
  public let meshApp: String;
  public let hideComp: Bool;
  public let showOnly: Bool;
  public let chunkMask: Uint64;
  public let restoreFactory: Bool;
  public let paintOnly: Bool;
  public let hasScale: Bool;
  public let scaleX: Float;
  public let scaleY: Float;
  public let scaleZ: Float;
  public let toggleLight: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_Pricing {
  public static func VehicleTierMult(recordId: String) -> Float {
    let tdb: TweakDBID = TDBID.Create(recordId);
    let rec: wref<Vehicle_Record> = TweakDBInterface.GetVehicleRecord(tdb);
    if IsDefined(rec) {
      let p: Int32 = TweakDBInterface.GetInt(TDBID.Create(recordId + ".purchasePrice"), 0);
      if p >= 110000 { return 1.85; }
      if p >= 65000 { return 1.40; }
      if p >= 35000 { return 1.10; }
      if p >= 18000 { return 0.90; }
      if p > 0 { return 0.75; }
    }
    let low: String = StrLower(recordId);
    if StrContains(low, "sport1") || StrContains(low, "caliburn") || StrContains(low, "aerondight") { return 1.75; }
    if StrContains(low, "sport2") || StrContains(low, "type66") || StrContains(low, "turbo") || StrContains(low, "outlaw") { return 1.30; }
    if StrContains(low, "sportbike") { return 0.90; }
    if StrContains(low, "standard1") || StrContains(low, "maimai") || StrContains(low, "galena") { return 0.75; }
    if StrContains(low, "utility") { return 1.15; }
    return 1.0;
  }

  public static func Round50(val: Float) -> Int32 {
    if val <= 0.0 { return 0; }
    let r: Int32 = Cast<Int32>((val + 25.0) / 50.0) * 50;
    return Max(50, r);
  }

  public static func PartPrice(recordId: String, catKey: String, isStock: Bool) -> Int32 {
    if isStock { return 0; }
    let base: Float = 1800.0;
    if Equals(catKey, "bumpers_front") { base = 2200.0; }
    else if Equals(catKey, "bumpers_rear") { base = 2100.0; }
    else if Equals(catKey, "bonnet") { base = 2600.0; }
    else if Equals(catKey, "aero") { base = 3000.0; }
    else if Equals(catKey, "boot") { base = 2200.0; }
    else if Equals(catKey, "roof") { base = 2800.0; }
    else if Equals(catKey, "doors") { base = 2400.0; }
    else if Equals(catKey, "mirrors") { base = 950.0; }
    else if Equals(catKey, "wheels") { base = 3200.0; }
    else if Equals(catKey, "stance") { base = 1800.0; }
    else if Equals(catKey, "paint_skin") { base = 1600.0; }
    else if Equals(catKey, "paint_cc") { base = 2200.0; }
    else if Equals(catKey, "stickers") { base = 1100.0; }
    else if Equals(catKey, "lights") { base = 1200.0; }
    else if Equals(catKey, "engine_part") || Equals(catKey, "exhaust_part") || Equals(catKey, "engine_bay") { base = 2400.0; }
    return NCC_Pricing.Round50(base * NCC_Pricing.VehicleTierMult(recordId));
  }

  public static func PerfPrice(recordId: String, statGroup: String, tierIdx: Int32) -> Int32 {
    if tierIdx <= 0 { return 0; }
    let base: Float = 0.0;
    if Equals(statGroup, "engine") {
      switch tierIdx { case 1: base = 4500.0; break; case 2: base = 9500.0; break; case 3: base = 18000.0; break; case 4: base = 32000.0; break; case 5: base = 52000.0; break; default: base = 0.0; }
    } else if Equals(statGroup, "trans") {
      switch tierIdx { case 1: base = 4000.0; break; case 2: base = 8500.0; break; case 3: base = 16000.0; break; case 4: base = 28000.0; break; case 5: base = 45000.0; break; default: base = 0.0; }
    } else if Equals(statGroup, "brakes") {
      switch tierIdx { case 1: base = 3200.0; break; case 2: base = 6800.0; break; case 3: base = 13000.0; break; case 4: base = 22000.0; break; case 5: base = 34000.0; break; default: base = 0.0; }
    } else if Equals(statGroup, "susp") {
      switch tierIdx { case 1: base = 2800.0; break; case 2: base = 6000.0; break; case 3: base = 11500.0; break; case 4: base = 19000.0; break; case 5: base = 28000.0; break; default: base = 0.0; }
    } else if Equals(statGroup, "tyres") {
      switch tierIdx { case 1: base = 3000.0; break; case 2: base = 6500.0; break; case 3: base = 12500.0; break; case 4: base = 20000.0; break; case 5: base = 30000.0; break; default: base = 0.0; }
    } else if Equals(statGroup, "weight") {
      switch tierIdx { case 1: base = 5000.0; break; case 2: base = 12000.0; break; case 3: base = 22000.0; break; default: base = 0.0; }
    } else if Equals(statGroup, "drift") {
      if tierIdx == 1 { base = 5500.0; }
    } else if Equals(statGroup, "armor") {
      switch tierIdx { case 1: base = 5000.0; break; case 2: base = 11000.0; break; case 3: base = 20000.0; break; case 4: base = 36000.0; break; case 5: base = 55000.0; break; default: base = 0.0; }
    }
    return NCC_Pricing.Round50(base * NCC_Pricing.VehicleTierMult(recordId));
  }

  public static func IsOwned(const car: script_ref<NCC_SavedCar>, key: String) -> Bool {
    if Equals(key, "") { return false; }
    let kn: CName = StringToName(key);
    let arr: array<CName> = Deref(car).ownedKeys;
    let i: Int32 = 0;
    while i < ArraySize(arr) {
      if Equals(arr[i], kn) { return true; }
      i += 1;
    }

    if TDBID.IsValid(NCC_Type66.Origin(Deref(car).recordId)) && StrBeginsWith(key, "part|") {
      let path: String = StrLower(NCC_PartsEngine.MeshPathOf(458));
      let single: String = "part|hood_a|" + path;
      let panel: String = "part|bonnet|hood_a=" + path + "|";
      if Equals(key, single) || Equals(key, panel) {
        return ArrayContains(arr, StringToName(single)) || ArrayContains(arr, StringToName(panel)) || ArrayContains(arr, n"t66_cutout");
      }
    }
    return false;
  }

}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_SavedCar {
  public persistent let recordId: TweakDBID;
  public persistent let parts: array<NCC_SavedPart>;
  public persistent let lights: array<NCC_SavedLight>;
  public persistent let skinApp: CName;
  public persistent let ccActive: Bool;
  public persistent let ccR1: Int32;
  public persistent let ccG1: Int32;
  public persistent let ccB1: Int32;
  public persistent let ccR2: Int32;
  public persistent let ccG2: Int32;
  public persistent let ccB2: Int32;

  public persistent let engineTier: Int32;
  public persistent let transTier: Int32;
  public persistent let brakesTier: Int32;
  public persistent let suspTier: Int32;
  public persistent let tyresTier: Int32;
  public persistent let weightTier: Int32;
  public persistent let driftTier: Int32;
  public persistent let armorTier: Int32;

  public persistent let stanceHeight: Float;
  public persistent let stanceCamber: Float;
  public persistent let stanceTrack: Float;

  public persistent let ownedKeys: array<CName>;

  public persistent let paints: array<NCC_SavedPaint>;

  public persistent let invested: Int32;
  public persistent let visits: Int32;

  public persistent let claimedAt: Float;

  public persistent let type66Parts: array<CName>;
  public persistent let sirenOn: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_SavedLight {
  public persistent let lightZone: Int32;
  public persistent let r: Int32;
  public persistent let g: Int32;
  public persistent let b: Int32;
  public persistent let custom: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_SavedPaint {
  public persistent let compName: CName;
  public persistent let meshApp: CName;
  public persistent let chunkMask: Uint64;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_SavedPart {
  public persistent let compName: CName;
  public persistent let meshIdx: Int32;
  public persistent let meshApp: CName;
  public persistent let hideComp: Bool;
  public persistent let chunkMask: Uint64;
  public persistent let scaleX: Float;
  public persistent let scaleY: Float;
  public persistent let scaleZ: Float;
  public persistent let isLight: Bool;
}
