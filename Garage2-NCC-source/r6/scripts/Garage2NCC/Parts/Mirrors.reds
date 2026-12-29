module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_Mirrors {

  public static func IsIdx(idx: Int32) -> Bool {
    return idx >= 780000 && idx < 800000;
  }

  private static func Mm3(s: String, out v: Vector4) -> Bool {
    let f: array<String> = StrSplit(s, ",");
    if ArraySize(f) < 3 { return false; }
    v = new Vector4(StringToFloat(f[0]) * 0.001, StringToFloat(f[1]) * 0.001, StringToFloat(f[2]) * 0.001, 1.0);
    return true;
  }

  private static func DonorFields(donor: Int32) -> array<String> {
    let none: array<String>;
    let rows: array<String> = NCC_MirrorData.Donors();
    if donor < 0 || donor >= ArraySize(rows) { return none; }
    let row: String = rows[donor];
    return StrSplit(row, "|");
  }

  public static func PathOf(rel: Int32) -> String {
    if rel < 0 { return ""; }
    let f: array<String> = NCC_Mirrors.DonorFields(rel / 2);
    let side: Int32 = rel % 2;
    return ArraySize(f) > 7 ? f[2 + side] : "";
  }

  public static func AppOf(rel: Int32) -> String {
    let f: array<String> = NCC_Mirrors.DonorFields(rel / 2);
    let side: Int32 = rel % 2;
    return ArraySize(f) > 7 ? f[4 + side] : "";
  }

  public static func LabelOf(donor: Int32) -> String {
    let f: array<String> = NCC_Mirrors.DonorFields(donor);
    return ArraySize(f) > 1 ? f[1] : "";
  }

  private static func OwnRow(modelKey: String, comp: String, out side: String, out anchor: Vector4, out base: Vector4) -> Bool {
    let rows: String = NCC_MirrorData.OwnRows(modelKey);
    if Equals(rows, "") { return false; }
    let items: array<String> = StrSplit(rows, ";");
    let i: Int32 = 0;
    while i < ArraySize(items) {
      let f: array<String> = StrSplit(items[i], "|");
      if ArraySize(f) >= 4 && Equals(f[0], comp) {
        side = f[1];
        let ok1: Bool = NCC_Mirrors.Mm3(f[2], anchor);
        let ok2: Bool = NCC_Mirrors.Mm3(f[3], base);
        return ok1 && ok2;
      }
      i += 1;
    }
    return false;
  }

  public static func TargetPos(veh: wref<VehicleObject>, comp: String, meshIdx: Int32, out pos: Vector4) -> Bool {
    if !IsDefined(veh) { return false; }
    let mk: String = NCC_PartsEngine.ModelKey(NCC_PartsEngine.RecordIdOf(veh));
    let side: String;
    let anchor: Vector4;
    let base: Vector4;
    if !NCC_Mirrors.OwnRow(mk, comp, side, anchor, base) { return false; }
    if !NCC_Mirrors.IsIdx(meshIdx) {
      pos = base;
      return true;
    }
    let rel: Int32 = meshIdx - 780000;
    let ds: Int32 = rel % 2;
    if NotEquals(side, ds == 0 ? "L" : "R") { return false; }
    let f: array<String> = NCC_Mirrors.DonorFields(rel / 2);
    if ArraySize(f) < 8 { return false; }
    let da: Vector4;
    if !NCC_Mirrors.Mm3(f[6 + ds], da) { return false; }
    pos = new Vector4(base.X + anchor.X - da.X, base.Y + anchor.Y - da.Y, base.Z + anchor.Z - da.Z, 1.0);
    return true;
  }

  public static func PlaceFor(veh: wref<VehicleObject>, comp: ref<IComponent>, meshIdx: Int32) -> Void {
    if !IsDefined(veh) || !IsDefined(comp) { return; }
    let cn: String = NameToString(comp.GetName());
    if !StrContains(StrLower(cn), "mirror") { return; }
    let placed: ref<IPlacedComponent> = comp as IPlacedComponent;
    if !IsDefined(placed) { return; }
    let pos: Vector4;
    if !NCC_Mirrors.TargetPos(veh, cn, meshIdx, pos) { return; }
    let cur: Vector4 = placed.GetLocalPosition();
    if AbsF(cur.X - pos.X) + AbsF(cur.Y - pos.Y) + AbsF(cur.Z - pos.Z) > 0.0005 {
      placed.SetLocalPosition(pos);
    }
  }

  public static func RestorePos(comp: ref<IComponent>, orig: NCC_OrigCompState) -> Void {
    if !IsDefined(comp) { return; }
    if !StrContains(StrLower(NameToString(comp.GetName())), "mirror") { return; }
    let placed: ref<IPlacedComponent> = comp as IPlacedComponent;
    if !IsDefined(placed) { return; }
    let cur: Vector4 = placed.GetLocalPosition();
    let o: Vector4 = orig.origLocalPos;
    if AbsF(cur.X - o.X) + AbsF(cur.Y - o.Y) + AbsF(cur.Z - o.Z) > 0.0005 {
      placed.SetLocalPosition(o);
    }
  }

  private static func OrigOf(const origs: script_ref<array<NCC_OrigCompState>>, comp: String, out st: NCC_OrigCompState) -> Bool {
    let o: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(o) {
      if Equals(o[i].compName, comp) { st = o[i]; return true; }
      i += 1;
    }
    return false;
  }

  public static func BuildMenu(veh: wref<VehicleObject>, recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                               const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    if !IsDefined(veh) { return null; }
    let mk: String = NCC_PartsEngine.ModelKey(recordId);
    let rows: String = NCC_MirrorData.OwnRows(mk);
    if Equals(rows, "") { return null; }
    let fitIds: array<String> = StrSplit(NCC_MirrorData.FitIds(mk), ",");
    if ArraySize(fitIds) == 0 { return null; }

    let comps: array<String>;
    let sides: array<Int32>;
    let origsMesh: array<String>;
    let hiddenSides: Int32 = 0;
    let items: array<String> = StrSplit(rows, ";");
    let i: Int32 = 0;
    while i < ArraySize(items) {
      let f: array<String> = StrSplit(items[i], "|");
      if ArraySize(f) >= 4 {
        let cn: String = f[0];
        let st: NCC_OrigCompState;
        if NCC_Mirrors.OrigOf(origs, cn, st) && !st.wasEmpty {
          let hid: Bool = false;
          NCC_PartsEngine.GetSavedPartPath(saved, cn, hid);
          if hid || !st.wasEnabled {
            hiddenSides += 1;
          } else {
            ArrayPush(comps, cn);
            ArrayPush(sides, Equals(f[1], "L") ? 0 : 1);
            ArrayPush(origsMesh, StrLower(st.meshPath));
          }
        }
      }
      i += 1;
    }
    if ArraySize(comps) == 0 { return null; }

    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "mirror_styles";
    root.label = "Mirror Styles";
    root.desc = "Door mirrors from other Night City rides, fitted to this car's own mirror mounts. They go with their door: a removed door takes its mirror off, refitting the door brings the factory mirror back.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Side;

    let stock: ref<NCC_MenuItem> = new NCC_MenuItem();
    stock.id = "mirror_stock";
    stock.label = "Stock Mirrors";
    stock.sub = "As the car came";
    stock.kind = NCC_ItemKind.PartSwap;
    stock.camPreset = NCC_CamPreset.Side;
    stock.isStock = true;
    let anyMod: Bool = false;
    let k: Int32 = 0;
    while k < ArraySize(comps) {
      let st2: NCC_OrigCompState;
      if NCC_Mirrors.OrigOf(origs, comps[k], st2) {
        let p: NCC_PartPatch;
        p.compName = comps[k];
        p.meshIdx = -1;
        p.meshPath = st2.meshPath;
        p.meshApp = NameToString(st2.meshApp);
        ArrayPush(stock.patches, p);
        let hid2: Bool = false;
        if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, comps[k], hid2), "") { anyMod = true; }
      }
      k += 1;
    }
    stock.installed = !anyMod;
    ArrayPush(root.children, stock);

    let count: Int32 = 0;
    let fitted: String = "";
    let fi: Int32 = 0;
    while fi < ArraySize(fitIds) {
      let donor: Int32 = StringToInt(fitIds[fi]);
      let label: String = NCC_Mirrors.LabelOf(donor);
      fi += 1;
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "mirror_" + IntToString(donor);
      it.label = label + " Mirrors";
      it.sub = "Donor part, set on this car's mounts" + (hiddenSides > 0 ? "  //  removed door side stays off" : "");
      it.kind = NCC_ItemKind.PartSwap;
      it.camPreset = NCC_CamPreset.Side;
      it.price = NCC_Pricing.Round50(1100.0 * tier);
      it.ownedKey = "mirror|" + IntToString(donor);
      let allSame: Bool = true;
      let inst: Bool = true;
      let c: Int32 = 0;
      while c < ArraySize(comps) {
        let rel: Int32 = donor * 2 + sides[c];
        let path: String = NCC_Mirrors.PathOf(rel);
        if NotEquals(StrLower(path), origsMesh[c]) { allSame = false; }
        let p2: NCC_PartPatch;
        p2.compName = comps[c];
        p2.meshIdx = 780000 + rel;
        p2.meshPath = path;
        p2.meshApp = NCC_Mirrors.AppOf(rel);
        ArrayPush(it.patches, p2);
        let hid3: Bool = false;
        if NotEquals(NCC_PartsEngine.GetSavedPartPath(saved, comps[c], hid3), path) || hid3 { inst = false; }
        c += 1;
      }

      if NotEquals(label, "") && !allSame
         && !NCC_FitData.Blocked(recordId, NameToString(veh.GetCurrentAppearanceName()), "mirror|" + IntToString(donor)) {
        it.installed = inst;
        if inst { fitted = label; }
        ArrayPush(root.children, it);
        count += 1;
      }
    }
    if count == 0 { return null; }
    stock.installed = Equals(fitted, "") && !anyMod;
    root.sub = Equals(fitted, "") ? IntToString(count) + " styles" : "Fitted: " + fitted;
    return root;
  }
}
