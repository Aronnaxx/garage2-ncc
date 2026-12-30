module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Variants {

  public static func SavedIdx(const car: script_ref<NCC_SavedCar>, group: String) -> Int32 {
    let pre: String = "ncc_var|" + group + "|";
    let arr: array<CName> = Deref(car).ownedKeys;
    let i: Int32 = 0;
    while i < ArraySize(arr) {
      let k: String = NameToString(arr[i]);
      if StrBeginsWith(k, pre) { return StringToInt(StrAfterFirst(k, pre), 0); }
      i += 1;
    }
    return 0;
  }

  public static func Has(it: ref<NCC_MenuItem>) -> Bool = IsDefined(it) && ArraySize(it.variants) >= 2;

  public static func Attach(items: array<ref<NCC_MenuItem>>, veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>) -> Void {
    let rimBase: Float = NCC_Variants.RimInches(recordId);
    let uph: array<String> = NCC_CrossData.GetUpholstery(NCC_PartsEngine.ModelKey(recordId));
    NCC_Variants.Walk(items, rimBase, uph, saved, 0);
  }
  private static func Walk(items: array<ref<NCC_MenuItem>>, rimBase: Float, uph: array<String>, const saved: script_ref<NCC_SavedCar>, depth: Int32) -> Void {
    if depth > 12 { return; }
    for it in items {
      if IsDefined(it) {
        if Equals(it.kind, NCC_ItemKind.Submenu) {
          NCC_Variants.Walk(it.children, rimBase, uph, saved, depth + 1);
        } else if StrBeginsWith(it.id, "xrim_") && NotEquals(it.id, "xrim_factory") && NCC_Variants.RimSizeOn() {
          NCC_Variants.AttachRim(it, rimBase, saved);
        } else if StrBeginsWith(it.id, "xuph_") && NotEquals(it.id, "xuph_factory") {
          NCC_Variants.AttachUph(it, uph, saved);
        }
      }
    }
  }

  public static func TyreAppLabel(app: String) -> String {
    let a: String = StrLower(app);
    if Equals(a, "clean") || Equals(a, "tyre_clean") || Equals(a, "tire_clean") || Equals(a, "no_decal") { return "NO LETTERING"; }
    if Equals(a, "default") { return "FACTORY LETTERING"; }
    if StrContains(a, "letter") { return "WHITE LETTERS"; }
    if Equals(a, "whitewall") { return "WHITEWALL"; }
    if Equals(a, "tire_02") { return "TREAD B"; }
    if StrContains(a, "slick") { return "SEMI-SLICK"; }
    if StrContains(a, "deathrace") { return "DEATH RACE"; }
    return StrUpper(app);
  }
  public static func AttachTyre(it: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>,
                                const rows: script_ref<array<String>>, out offered: array<String>) -> Void {
    if ArraySize(it.patches) == 0 { return; }
    let rid: String = StrAfterFirst(it.id, "xtyre_");
    let row: String = "";
    for r in Deref(rows) { if Equals(row, "") && StrBeginsWith(r, rid + "|") { row = r; } }
    if Equals(row, "") { return; }
    let f: array<String> = StrSplit(row, "|");
    if ArraySize(f) < 6 { return; }
    let fi: String = f[3];
    let idxs: array<String> = StrSplit(fi, ",");
    if ArraySize(idxs) < 1 { return; }
    let i0: String = idxs[0];
    for x in idxs { if NotEquals(x, i0) { return; } }
    let fa: String = f[5];
    let apps: array<String> = StrSplit(fa, ";");
    if ArraySize(apps) < 2 { return; }
    let p0: NCC_PartPatch = it.patches[0];
    let own: String = p0.meshApp;
    ArrayClear(it.variants);
    ArrayClear(it.variantApps);
    ArrayPush(it.variantApps, own);
    ArrayPush(it.variants, NCC_Variants.TyreAppLabel(NCC_BareAppData.Fix(p0.meshPath, own)));
    for a in apps {
      if NotEquals(a, "") && !ArrayContains(it.variantApps, a) {
        let key: String = "xtyre|";
        for p in it.patches { key += NCC_Tyres.NormPath(p.meshPath) + "~" + a + ";"; }
        if !ArrayContains(offered, key) {
          ArrayPush(offered, key);
          ArrayPush(it.variantApps, a);
          ArrayPush(it.variants, NCC_Variants.TyreAppLabel(a));
        }
      }
    }
    if ArraySize(it.variants) < 2 {
      ArrayClear(it.variants);
      ArrayClear(it.variantApps);
      return;
    }
    it.variantAxis = (Equals(rid, "U095") || Equals(rid, "U096")) ? "FINISH" : "SIDEWALL";
    it.variantGroup = "";
    it.variantIdx = 0;

    let sa: String = NCC_Variants.SavedApp(saved, p0.compName);
    if NotEquals(sa, "") {
      let k: Int32 = 0;
      while k < ArraySize(it.variantApps) {
        let va: String = it.variantApps[k];
        if Equals(va, sa) && NCC_Variants.SamePath(saved, p0) { it.variantIdx = k; }
        k += 1;
      }
    }
    NCC_Variants.Realize(it, saved);
  }
  private static func SavedApp(const saved: script_ref<NCC_SavedCar>, comp: String) -> String {
    let cn: CName = StringToName(comp);
    let arr: array<NCC_SavedPart> = Deref(saved).parts;
    let i: Int32 = 0;
    while i < ArraySize(arr) {
      let sp: NCC_SavedPart = arr[i];
      if Equals(sp.compName, cn) { return NameToString(sp.meshApp); }
      i += 1;
    }
    return "";
  }
  private static func SamePath(const saved: script_ref<NCC_SavedCar>, p: NCC_PartPatch) -> Bool {
    let hid: Bool = false;
    let sp: String = NCC_PartsEngine.GetSavedPartPath(saved, p.compName, hid);
    return !hid && Equals(NCC_Tyres.NormPath(sp), NCC_Tyres.NormPath(p.meshPath));
  }

  public static func RimInches(recordId: String) -> Float {
    let row: String = NCC_CrossData.GetCarWheelRow(NCC_PartsEngine.ModelKey(recordId));
    let f: array<String> = StrSplit(row, "|");
    if ArraySize(f) < 5 { return 0.0; }
    let lip: String = f[4];
    let mm: Float = StringToFloat(lip, 0.0);
    if mm < 150.0 { return 0.0; }
    return Cast<Float>(RoundF(mm / 19.05));
  }

  public static func RimSizeOn() -> Bool = true;
  private static func AttachRim(it: ref<NCC_MenuItem>, base: Float, const saved: script_ref<NCC_SavedCar>) -> Void {
    if base < 10.0 { return; }
    ArrayClear(it.variants);
    ArrayClear(it.variantVals);
    let k: Int32 = 0;
    while k <= 2 {
      let mult: Float = (base + Cast<Float>(k)) / base;
      if mult <= 1.101 {
        ArrayPush(it.variants, "SIZING: " + IntToString(RoundF(base) + k));
        ArrayPush(it.variantVals, mult);
      }
      k += 1;
    }
    if ArraySize(it.variants) < 2 { ArrayClear(it.variants); ArrayClear(it.variantVals); return; }
    it.variantAxis = "RIM SIZE";
    it.variantGroup = "rimsize";
    it.variantIdx = it.installed ? Clamp(NCC_Variants.SavedIdx(saved, "rimsize"), 0, ArraySize(it.variants) - 1) : 0;
    NCC_Variants.Realize(it, saved);
  }

  private static func UphKind(uph: array<String>, comp: String) -> String {
    for r in uph {
      let f: array<String> = StrSplit(r, "|");
      if ArraySize(f) >= 2 {
        let c: String = f[1];
        if Equals(c, comp) { let k: String = f[0]; return k; }
      }
    }
    return "";
  }
  private static func AttachUph(it: ref<NCC_MenuItem>, uph: array<String>, const saved: script_ref<NCC_SavedCar>) -> Void {
    if ArraySize(it.patches) < 2 { return; }
    let nSeat: Int32 = 0;
    let nDash: Int32 = 0;
    let headrest: Bool = false;
    let armrest: Bool = false;
    let frontOnly: Bool = true;
    let wheel: Bool = false;
    let cabin: Bool = false;
    for p in it.patches {
      let k: String = NCC_Variants.UphKind(uph, p.compName);
      if Equals(k, "seat") {
        nSeat += 1;
        if StrBeginsWith(p.compName, "headrest_") { headrest = true; }
        if !StrBeginsWith(p.compName, "seat_fl_") && !StrBeginsWith(p.compName, "seat_fr_")
          && !StrBeginsWith(p.compName, "seat_front_") && !StrBeginsWith(p.compName, "seats_fl_")
          && !StrBeginsWith(p.compName, "seats_fr_") { frontOnly = false; }
      } else if Equals(k, "armrest") { armrest = true; }
      else if Equals(k, "cabin") { nDash += 1; cabin = true; }
      else if Equals(k, "wheel") { nDash += 1; wheel = true; }
    }
    if (nSeat == 0 && !armrest) || nDash == 0 { return; }

    let seatLabel: String = frontOnly ? "FRONT SEATS" : "SEATS ONLY";
    if nSeat == 0 { seatLabel = "ARMRESTS"; }
    else if headrest { seatLabel = armrest ? "HEAD & ARMRESTS" : "HEADRESTS"; }
    else if armrest { seatLabel = "SEATS & ARMRESTS"; }
    let trimLabel: String = wheel ? (cabin ? "CABIN & WHEEL" : "WHEEL ONLY") : "CABIN TRIM";
    ArrayClear(it.variants);
    ArrayClear(it.variantVals);
    it.variantBase = it.patches;
    ArrayPush(it.variants, "FULL CABIN"); ArrayPush(it.variantVals, 0.0);
    ArrayPush(it.variants, seatLabel); ArrayPush(it.variantVals, 1.0);
    ArrayPush(it.variants, trimLabel); ArrayPush(it.variantVals, 2.0);
    it.variantAxis = "LAYOUT";
    it.variantGroup = "xuph";
    it.variantIdx = it.installed ? Clamp(NCC_Variants.SavedIdx(saved, "xuph"), 0, 2) : 0;

    ArrayClear(it.variantApps);
    for bp in it.variantBase { ArrayPush(it.variantApps, NCC_Variants.UphKind(uph, bp.compName)); }
    NCC_Variants.Realize(it, saved);
  }

  public static func Realize(it: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> Void {
    if !NCC_Variants.Has(it) { return; }
    let vi: Int32 = Clamp(it.variantIdx, 0, ArraySize(it.variants) - 1);
    it.variantIdx = vi;
    if StrBeginsWith(it.id, "xtyre_") && vi < ArraySize(it.variantApps) {
      let app: String = it.variantApps[vi];
      let all: Bool = true;
      let i: Int32 = 0;
      while i < ArraySize(it.patches) {
        let p: NCC_PartPatch = it.patches[i];
        p.meshApp = app;
        it.patches[i] = p;
        if !NCC_Variants.SamePath(saved, p) || NotEquals(NCC_Variants.SavedApp(saved, p.compName), app) { all = false; }
        i += 1;
      }
      it.installed = all;
    } else if Equals(it.variantGroup, "xuph") {
      let mode: Int32 = RoundF(it.variantVals[vi]);
      let keep: array<NCC_PartPatch>;
      let j: Int32 = 0;
      while j < ArraySize(it.variantBase) {
        let bp: NCC_PartPatch = it.variantBase[j];
        let kind: String = j < ArraySize(it.variantApps) ? it.variantApps[j] : "";
        let seat: Bool = Equals(kind, "seat") || Equals(kind, "armrest");
        if mode == 0 || (mode == 1 && seat) || (mode == 2 && !seat) { ArrayPush(keep, bp); }
        j += 1;
      }
      it.patches = keep;
    }
  }

  public static func Step(it: ref<NCC_MenuItem>, delta: Int32, const saved: script_ref<NCC_SavedCar>) -> Bool {
    if !NCC_Variants.Has(it) { return false; }
    let n: Int32 = ArraySize(it.variants);
    let was: Int32 = it.variantIdx;
    let wasInst: Bool = it.installed;
    it.variantIdx = (it.variantIdx + delta + n) % n;
    if it.variantIdx == was { return false; }
    NCC_Variants.Realize(it, saved);

    if NotEquals(it.variantGroup, "") && wasInst {
      it.installed = it.variantIdx == NCC_Variants.SavedIdx(saved, it.variantGroup);
    }
    return true;
  }

  public static func RimSizeFor(veh: wref<VehicleObject>) -> Float {
    return 1.0;
  }

  public static func ApplyRimVisual(veh: wref<VehicleObject>, it: ref<NCC_MenuItem>, mult: Float) -> Void {
    if !IsDefined(veh) || !IsDefined(it) { return; }
    let fsys: ref<NCC_TyreFitSystem> = NCC_TyreFitSystem.Get(veh.GetGame());
    if !IsDefined(fsys) { return; }
    let i: Int32 = 0;
    while i < ArraySize(it.patches) {
      let p: NCC_PartPatch = it.patches[i];
      let c: ref<IComponent> = veh.FindComponentByName(StringToName(p.compName));
      let mc: ref<MeshComponent> = c as MeshComponent;
      let e: ref<NCC_TyreFitEntry> = fsys.Entry(NCC_TyreFitSystem.Key(veh, p.compName));

      if !p.hideComp && !p.restoreFactory && p.meshIdx >= 0 && IsDefined(mc) && IsDefined(e) {
        let k: Float = NCC_RimFit.Factor(veh, p.compName, e.facPath, NCC_Tyres.NormPath(p.meshPath)) * mult;
        let fs: Vector3 = e.facScale;
        let old: Vector3 = mc.visualScale;
        let sameFace: Bool = Equals(e.facPath, NCC_Tyres.NormPath(p.meshPath));
        let target: Vector3 = new Vector3(sameFace ? fs.X : fs.X * k, fs.Y * k, fs.Z * k);

        if AbsF(old.X - target.X) > 0.0005 || AbsF(old.Y - target.Y) > 0.0005 || AbsF(old.Z - target.Z) > 0.0005 {
          mc.visualScale = target;
          mc.LoadAppearance(true);
        }
      }
      i += 1;
    }
  }
  public static func CurrentMult(it: ref<NCC_MenuItem>) -> Float {
    if !NCC_Variants.Has(it) || NotEquals(it.variantGroup, "rimsize") { return 1.0; }
    let vi: Int32 = Clamp(it.variantIdx, 0, ArraySize(it.variantVals) - 1);
    return it.variantVals[vi];
  }

}
