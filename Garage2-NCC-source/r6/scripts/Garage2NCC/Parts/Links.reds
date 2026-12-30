module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_LinkRow {
  public let part: String;
  public let req: array<String>;
  public let excl: array<String>;
  public let why: String;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_LinkSet {
  public let car: String;
  public let rows: array<ref<NCC_LinkRow>>;
  public let leaves: array<ref<NCC_MenuItem>>;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Links {

  private static func Tokens(s: String) -> array<String> {
    let out: array<String>;
    let norm: String = StrReplaceAll(StrReplaceAll(StrLower(s), ".", "_"), "-", "_");
    for t in StrSplit(norm, "_") {
      if NotEquals(t, "") && !ArrayContains(out, t) { ArrayPush(out, t); }
    }
    return out;
  }

  public static func CarIdFor(recordId: String, appName: String) -> String {
    let hay: array<String> = NCC_Links.Tokens(recordId + "_" + appName);
    let best: String = "";
    let bestN: Int32 = 0;
    for c in NCC_LinkData.Cars() {
      let n: Int32 = 0;
      let ok: Bool = true;
      for t in NCC_Links.Tokens(c) {
        if NotEquals(t, "basic") {
          n += 1;
          if !ArrayContains(hay, t) { ok = false; }
        }
      }
      if ok && n > bestN { best = c; bestN = n; }
    }
    return best;
  }

  private static func SplitIds(s: String) -> array<String> {
    let out: array<String>;
    for t in StrSplit(s, ",") {
      if NotEquals(t, "") { ArrayPush(out, t); }
    }
    return out;
  }

  private static func FieldAt(text: String, idx: Int32) -> String {
    let start: Int32 = 0;
    let n: Int32 = 0;
    let len: Int32 = StrLen(text);
    let i: Int32 = 0;
    while i <= len {
      if i == len || Equals(StrMid(text, i, 1), "|") {
        if n == idx { return StrMid(text, start, i - start); }
        n += 1;
        start = i + 1;
      }
      i += 1;
    }
    return "";
  }

  public static func ParseRow(text: String) -> ref<NCC_LinkRow> {
    let p0: String = NCC_Links.FieldAt(text, 0);
    if Equals(p0, "") { return null; }
    let row: ref<NCC_LinkRow> = new NCC_LinkRow();
    row.part = p0;
    row.req = NCC_Links.SplitIds(NCC_Links.FieldAt(text, 1));
    row.excl = NCC_Links.SplitIds(NCC_Links.FieldAt(text, 2));
    row.why = NCC_Links.FieldAt(text, 3);
    return row;
  }

  public static func ShowComps(it: ref<NCC_MenuItem>) -> array<String> {
    let out: array<String>;
    if !IsDefined(it) { return out; }
    let i: Int32 = 0;
    while i < ArraySize(it.patches) {
      let p: NCC_PartPatch = it.patches[i];
      if !p.hideComp && !p.showOnly && NotEquals(p.compName, "") { ArrayPush(out, p.compName); }
      i += 1;
    }
    return out;
  }

  private static func HasPatchFor(arr: array<NCC_PartPatch>, comp: String) -> Bool {
    let i: Int32 = 0;
    while i < ArraySize(arr) {

      let pa: NCC_PartPatch = arr[i];
      if Equals(pa.compName, comp) { return true; }
      i += 1;
    }
    return false;
  }

  private static func ContainsItem(arr: array<ref<NCC_MenuItem>>, it: ref<NCC_MenuItem>) -> Bool {
    for x in arr {
      if IsDefined(x) && Equals(x.id, it.id) { return true; }
    }
    return false;
  }

  private static func HidePatch(comp: String) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = comp;
    p.meshIdx = -1;
    p.meshPath = "";
    p.hideComp = true;
    return p;
  }

  public static func FindItemFor(set: ref<NCC_LinkSet>, id: String, skipId: String) -> ref<NCC_MenuItem> {
    let best: ref<NCC_MenuItem>;
    let bestN: Int32 = 9999;
    if !IsDefined(set) { return best; }
    for l in set.leaves {
      if IsDefined(l) && !l.isStock && NotEquals(l.id, skipId) {
        let sc: array<String> = NCC_Links.ShowComps(l);
        if ArrayContains(sc, id) && ArraySize(sc) < bestN {
          best = l;
          bestN = ArraySize(sc);
        }
      }
    }
    return best;
  }

  public static func SavedVisible(const saved: script_ref<NCC_SavedCar>, comp: String) -> Bool {
    let hid: Bool = false;
    let p: String = NCC_PartsEngine.GetSavedPartPath(saved, comp, hid);
    return NotEquals(p, "") && !hid;
  }

  public static func InstalledNow(it: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> Bool {
    let any: Bool = false;
    let i: Int32 = 0;
    while i < ArraySize(it.patches) {
      let p: NCC_PartPatch = it.patches[i];
      if !p.hideComp && !p.showOnly && NotEquals(p.meshPath, "") {
        any = true;
        let hid: Bool = false;
        let path: String = NCC_PartsEngine.GetSavedPartPath(saved, p.compName, hid);
        if hid || NotEquals(path, p.meshPath) { return false; }
      }
      i += 1;
    }
    return any;
  }

  private static func Reset(items: array<ref<NCC_MenuItem>>) -> Void {
    for it in items {
      if IsDefined(it) {
        it.links = null;
        ArrayClear(it.linkReq);
        ArrayClear(it.linkReqItems);
        ArrayClear(it.linkMissing);
        ArrayClear(it.linkExcl);
        ArrayClear(it.linkShow);
        ArrayClear(it.linkHide);
        it.linkWhy = "";
        it.linkTouched = false;
        if ArraySize(it.children) > 0 { NCC_Links.Reset(it.children); }
      }
    }
  }

  private static func Collect(items: array<ref<NCC_MenuItem>>, set: ref<NCC_LinkSet>) -> Void {
    for it in items {
      if IsDefined(it) {
        if (Equals(it.kind, NCC_ItemKind.PartSwap) || Equals(it.kind, NCC_ItemKind.WheelSet)) && ArraySize(it.patches) > 0 {
          ArrayPush(set.leaves, it);
        }
        if ArraySize(it.children) > 0 { NCC_Links.Collect(it.children, set); }
      }
    }
  }

  private static func Resolve(set: ref<NCC_LinkSet>, l: ref<NCC_MenuItem>) -> Void {
    l.links = set;
    if l.isStock { return; }
    let own: array<String> = NCC_Links.ShowComps(l);
    if ArraySize(own) == 0 { return; }
    for row in set.rows {
      if IsDefined(row) && ArrayContains(own, row.part) {
        for r in row.req {
          if !ArrayContains(own, r) && !ArrayContains(l.linkReq, r) { ArrayPush(l.linkReq, r); }
        }
        for x in row.excl {
          if !ArrayContains(own, x) && !ArrayContains(l.linkExcl, x) { ArrayPush(l.linkExcl, x); }
        }
        if Equals(l.linkWhy, "") { l.linkWhy = row.why; }
      }
    }
    for r2 in l.linkReq {
      let ri: ref<NCC_MenuItem> = NCC_Links.FindItemFor(set, r2, l.id);
      if IsDefined(ri) {
        ri.linkTouched = true;
        if !NCC_Links.ContainsItem(l.linkReqItems, ri) { ArrayPush(l.linkReqItems, ri); }
        let k: Int32 = 0;
        while k < ArraySize(ri.patches) {
          let p: NCC_PartPatch = ri.patches[k];
          if !p.hideComp && !p.showOnly && !NCC_Links.HasPatchFor(l.patches, p.compName) && !NCC_Links.HasPatchFor(l.linkShow, p.compName) {
            ArrayPush(l.linkShow, p);
          }
          k += 1;
        }
      } else {
        ArrayPush(l.linkMissing, r2);

      }
    }
    for x2 in l.linkExcl {
      let xi: ref<NCC_MenuItem> = NCC_Links.FindItemFor(set, x2, l.id);
      let comps: array<String>;
      if IsDefined(xi) { comps = NCC_Links.ShowComps(xi); xi.linkTouched = true; } else { ArrayPush(comps, x2); }
      for c in comps {
        if !NCC_Links.HasPatchFor(l.patches, c) && !NCC_Links.HasPatchFor(l.linkShow, c) && !NCC_Links.HasPatchFor(l.linkHide, c) {
          ArrayPush(l.linkHide, NCC_Links.HidePatch(c));
        }
      }
    }
    if ArraySize(l.linkReq) > 0 || ArraySize(l.linkExcl) > 0 { l.linkTouched = true; }
  }

  public static func Apply(items: array<ref<NCC_MenuItem>>, recordId: String, appName: String,
                           extraRows: array<String>) -> ref<NCC_LinkSet> {
    NCC_Links.Reset(items);
    let set: ref<NCC_LinkSet> = new NCC_LinkSet();
    set.car = NCC_Links.CarIdFor(recordId, appName);
    if NotEquals(set.car, "") {
      for t in NCC_LinkData.Rows(set.car) {
        let row: ref<NCC_LinkRow> = NCC_Links.ParseRow(t);
        if IsDefined(row) { ArrayPush(set.rows, row); }
      }
    }
    for t2 in extraRows {
      let row2: ref<NCC_LinkRow> = NCC_Links.ParseRow(t2);
      if IsDefined(row2) { ArrayPush(set.rows, row2); }
    }
    if ArraySize(set.rows) == 0 { return null; }
    NCC_Links.Collect(items, set);
    for l in set.leaves { NCC_Links.Resolve(set, l); }
    return set;
  }

  public static func ExtraCost(it: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> Int32 {
    let sum: Int32 = 0;
    if !IsDefined(it) { return 0; }
    for ri in it.linkReqItems {
      if IsDefined(ri) && !(ri.installed || NCC_Links.InstalledNow(ri, saved)) && !NCC_Pricing.IsOwned(saved, ri.ownedKey) {
        sum += ri.price;
      }
    }
    return sum;
  }

  public static func Dependents(it: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> array<String> {
    let out: array<String>;
    if !IsDefined(it) || !IsDefined(it.links) { return out; }
    let own: array<String> = NCC_Links.ShowComps(it);
    let affected: array<String>;
    let i: Int32 = 0;
    while i < ArraySize(it.patches) {
      let p: NCC_PartPatch = it.patches[i];
      if p.hideComp {
        ArrayPush(affected, p.compName);
      } else if !p.showOnly && NotEquals(p.compName, "") {
        let hid: Bool = false;
        let cur: String = NCC_PartsEngine.GetSavedPartPath(saved, p.compName, hid);
        if NotEquals(cur, "") && !hid && NotEquals(cur, p.meshPath) { ArrayPush(affected, p.compName); }
      }
      i += 1;
    }
    let j: Int32 = 0;
    while j < ArraySize(it.linkHide) {
      let hj: NCC_PartPatch = it.linkHide[j];
      ArrayPush(affected, hj.compName);
      j += 1;
    }
    let supplied: array<String> = own;
    let s: Int32 = 0;
    while s < ArraySize(it.linkShow) {
      let ss: NCC_PartPatch = it.linkShow[s];
      ArrayPush(supplied, ss.compName);
      s += 1;
    }
    for row in it.links.rows {
      if IsDefined(row) && ArraySize(row.req) > 0 && !ArrayContains(supplied, row.part) && !ArrayContains(out, row.part)
         && !ArrayContains(it.linkExcl, row.part) && NCC_Links.SavedVisible(saved, row.part) {
        let hit: Bool = false;
        for r in row.req {
          if ArrayContains(affected, r) && !ArrayContains(supplied, r) { hit = true; }
        }
        if hit { ArrayPush(out, row.part); }
      }
    }
    return out;
  }

  public static func PreviewPatches(it: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> array<NCC_PartPatch> {

    let out: array<NCC_PartPatch>;
    let c: Int32 = 0;
    while c < ArraySize(it.patches) {
      let p0: NCC_PartPatch = it.patches[c];
      ArrayPush(out, p0);
      c += 1;
    }
    if !IsDefined(it.links) { return out; }
    let i: Int32 = 0;
    while i < ArraySize(it.linkShow) {
      let p1: NCC_PartPatch = it.linkShow[i];
      ArrayPush(out, p1);
      i += 1;
    }
    let j: Int32 = 0;
    while j < ArraySize(it.linkHide) {
      let p2: NCC_PartPatch = it.linkHide[j];
      ArrayPush(out, p2);
      j += 1;
    }
    for d in NCC_Links.Dependents(it, saved) {
      let di: ref<NCC_MenuItem> = NCC_Links.FindItemFor(it.links, d, it.id);
      let comps: array<String>;
      if IsDefined(di) { comps = NCC_Links.ShowComps(di); } else { ArrayPush(comps, d); }
      for c in comps {
        if !NCC_Links.HasPatchFor(out, c) { ArrayPush(out, NCC_Links.HidePatch(c)); }
      }
    }
    return out;
  }

  public static func FindById(items: array<ref<NCC_MenuItem>>, id: String) -> ref<NCC_MenuItem> {
    let none: ref<NCC_MenuItem>;
    for it in items {
      if IsDefined(it) {
        if Equals(it.id, id) { return it; }
        if ArraySize(it.children) > 0 {
          let f: ref<NCC_MenuItem> = NCC_Links.FindById(it.children, id);
          if IsDefined(f) { return f; }
        }
      }
    }
    return none;
  }

}
