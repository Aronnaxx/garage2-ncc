module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_CrossBody {

  public static func MeshBase() -> Int32 { return 400000; }

  public static func MeshPathOf(idx: Int32) -> String {
    if idx < 0 { return ""; }
    return NCC_CrossBodyData.MeshPath(idx);
  }

  private static func Field(row: String, idx: Int32) -> String {
    let f: array<String> = StrSplit(row, "|");
    return idx < ArraySize(f) ? f[idx] : "";
  }

  private static func HashOf(o: NCC_OrigCompState) -> String {
    if ResRef.IsValid(o.meshRes) { return ToString(ResRef.GetHash(o.meshRes)); }
    if NotEquals(o.meshPath, "") { return ToString(ResRef.GetHash(ResRef.FromString(o.meshPath))); }
    return "";
  }

  private static func FindOrig(const origs: script_ref<array<NCC_OrigCompState>>, comp: String, out st: NCC_OrigCompState) -> Bool {
    for o in Deref(origs) {
      if Equals(o.compName, comp) { st = o; return true; }
    }
    return false;
  }

  public static func IsIdx(idx: Int32) -> Bool { return idx >= 400000 && idx < 500000; }

  private static func Mm3(s: String, out v: Vector4) -> Bool {
    let f: array<String> = StrSplit(s, ",");
    if ArraySize(f) < 3 { return false; }
    v = new Vector4(StringToFloat(f[0]) * 0.001, StringToFloat(f[1]) * 0.001, StringToFloat(f[2]) * 0.001, 1.0);
    return true;
  }

  private static func BaseOf(veh: wref<VehicleObject>, comp: String, out base: Vector4) -> Bool {
    if !IsDefined(veh) { return false; }
    let rows: array<String> = NCC_CrossBodyData.Rows(NCC_PartsEngine.ModelKey(NCC_PartsEngine.RecordIdOf(veh)));
    for row in rows {
      if Equals(NCC_CrossBody.Field(row, 1), comp) {
        return NCC_CrossBody.Mm3(NCC_CrossBody.Field(row, 8), base);
      }
    }
    return false;
  }

  public static func PlaceFor(veh: wref<VehicleObject>, comp: ref<IComponent>, meshIdx: Int32) -> Void {
    if !IsDefined(veh) || !IsDefined(comp) { return; }
    let placed: ref<IPlacedComponent> = comp as IPlacedComponent;
    if !IsDefined(placed) { return; }
    let base: Vector4;
    if !NCC_CrossBody.BaseOf(veh, NameToString(comp.GetName()), base) { return; }
    let pos: Vector4 = base;
    if NCC_CrossBody.IsIdx(meshIdx) {
      let off: Vector4;
      if NCC_CrossBody.Mm3(NCC_CrossBodyData.Offset(meshIdx - 400000), off) {
        pos = new Vector4(base.X + off.X, base.Y + off.Y, base.Z + off.Z, 1.0);
      }
    }
    let cur: Vector4 = placed.GetLocalPosition();
    if AbsF(cur.X - pos.X) + AbsF(cur.Y - pos.Y) + AbsF(cur.Z - pos.Z) > 0.0005 {
      placed.SetLocalPosition(pos);
    }
  }

  public static func RestorePos(veh: wref<VehicleObject>, comp: ref<IComponent>, orig: NCC_OrigCompState) -> Void {
    if !IsDefined(comp) { return; }
    let placed: ref<IPlacedComponent> = comp as IPlacedComponent;
    let base: Vector4;
    if !IsDefined(placed) || !NCC_CrossBody.BaseOf(veh, orig.compName, base) { return; }
    let cur: Vector4 = placed.GetLocalPosition();
    let o: Vector4 = orig.origLocalPos;
    if AbsF(cur.X - o.X) + AbsF(cur.Y - o.Y) + AbsF(cur.Z - o.Z) > 0.0005 {
      placed.SetLocalPosition(o);
    }
  }

  private static func HexVal(s: String) -> Int32 {
    let digits: String = "0123456789abcdef";
    let t: String = StrLower(s);
    let v: Int32 = 0;
    let i: Int32 = 0;
    while i < StrLen(t) {
      let ch: String = StrMid(t, i, 1);
      let k: Int32 = 0;
      let d: Int32 = -1;
      while k < 16 {
        if Equals(StrMid(digits, k, 1), ch) { d = k; }
        k += 1;
      }
      if d < 0 { return -1; }
      v = v * 16 + d;
      i += 1;
    }
    return v;
  }

  private static func ColDist(a: String, b: String) -> Int32 {
    let x: Int32 = NCC_CrossBody.HexVal(a);
    let y: Int32 = NCC_CrossBody.HexVal(b);
    if x < 0 || y < 0 { return 999999; }
    let dr: Int32 = (x / 65536) % 256 - (y / 65536) % 256;
    let dg: Int32 = (x / 256) % 256 - (y / 256) % 256;
    let db: Int32 = x % 256 - y % 256;
    return dr * dr + dg * dg + db * db;
  }

  public static func MatchApp(veh: wref<VehicleObject>, recordId: String, st: NCC_OrigCompState) -> String {
    let fallback: String = "ncc_gloss_black";
    if !IsDefined(veh) { return fallback; }
    let c: ref<IComponent> = veh.FindComponentByName(StringToName(st.compName));
    let live: String = NameToString(NCC_PartsEngine.MeshCompApp(c));
    if StrBeginsWith(live, "ncc_") { return live; }
    let stockHash: Uint64 = ResRef.IsValid(st.meshRes) ? ResRef.GetHash(st.meshRes) : 0ul;
    let app: String = NameToString(st.meshApp);
    if stockHash != 0ul && NCC_PartsEngine.MeshCompHash(c) == stockHash && NotEquals(live, "") { app = live; }
    let fac: array<NCC_PaintRow> = NCC_Bodywork.ParsePaintRows(NCC_BodyworkData.PaintRows(NCC_PartsEngine.ModelKey(recordId), stockHash));
    let hex: String = "";
    let finish: String = "";
    for r in fac {
      if Equals(r.app, app) && Equals(hex, "") { hex = r.hex; finish = r.finish; }
    }
    if Equals(hex, "") { return fallback; }
    let pal: array<NCC_PaintRow> = NCC_Bodywork.ParsePaintRows(NCC_Palette.Rows());
    let best: String = fallback;
    let bestD: Int32 = 999999999;
    for p in pal {
      let d: Int32 = NCC_CrossBody.ColDist(hex, p.hex);
      if NotEquals(p.finish, finish) { d += 6000; }
      if d < bestD { bestD = d; best = p.app; }
    }
    return best;
  }

  public static func AppendZone(veh: wref<VehicleObject>, recordId: String, zoneKey: String,
                                const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>,
                                out opts: array<ref<NCC_MenuItem>>) -> Int32 {
    let rows: array<String> = NCC_CrossBodyData.Rows(NCC_PartsEngine.ModelKey(recordId));
    let added: Int32 = 0;
    for row in rows {
      if Equals(NCC_CrossBody.Field(row, 0), zoneKey) {
        let it: ref<NCC_MenuItem> = NCC_CrossBody.Item(veh, recordId, zoneKey, row, origs, saved);
        if IsDefined(it) && ArraySize(opts) > 0 {
          ArrayPush(opts, it);
          added += 1;
          if opts[0].isStock { NCC_CrossBody.AddRestores(opts[0], row, origs); }
        }
      }
    }
    return added;
  }

  public static func AppendDoors(veh: wref<VehicleObject>, recordId: String, const origs: script_ref<array<NCC_OrigCompState>>,
                                 const saved: script_ref<NCC_SavedCar>, out subs: array<ref<NCC_MenuItem>>) -> Int32 {
    let rows: array<String> = NCC_CrossBodyData.Rows(NCC_PartsEngine.ModelKey(recordId));
    let added: Int32 = 0;
    for row in rows {
      let zk: String = NCC_CrossBody.Field(row, 0);
      if StrBeginsWith(zk, "door_") {
        let it: ref<NCC_MenuItem> = NCC_CrossBody.Item(veh, recordId, "doors", row, origs, saved);
        if IsDefined(it) {
          let comp: String = NCC_CrossBody.Field(row, 1);
          let si: Int32 = -1;
          let i: Int32 = 0;
          while i < ArraySize(subs) { if Equals(subs[i].id, comp) { si = i; } i += 1; }
          if si < 0 {
            let st: NCC_OrigCompState;
            NCC_CrossBody.FindOrig(origs, comp, st);
            let sub: ref<NCC_MenuItem> = new NCC_MenuItem();
            sub.id = comp;
            sub.label = NCC_PartsEngine.HumanizeCompName(comp);
            sub.desc = "Customize " + sub.label + ".";
            sub.kind = NCC_ItemKind.Submenu;
            sub.camPreset = NCC_CamPreset.Side;
            let stock: ref<NCC_MenuItem> = new NCC_MenuItem();
            stock.id = comp + "_stock";
            stock.label = "Stock Factory";
            stock.sub = "OEM component";
            stock.desc = "Restore factory component.";
            stock.kind = NCC_ItemKind.PartSwap;
            stock.camPreset = NCC_CamPreset.Side;
            stock.isStock = true;
            let sp: NCC_PartPatch;
            sp.compName = comp;
            sp.meshIdx = -1;
            sp.meshPath = st.meshPath;
            sp.meshApp = NameToString(st.meshApp);
            sp.hideComp = st.wasEmpty || !st.wasEnabled;
            ArrayPush(stock.patches, sp);
            let hid: Bool = false;
            stock.installed = Equals(NCC_PartsEngine.GetSavedPartPath(saved, comp, hid), "") && !hid;
            ArrayPush(sub.children, stock);
            ArrayPush(subs, sub);
            si = ArraySize(subs) - 1;
          }
          let target: ref<NCC_MenuItem> = subs[si];
          ArrayPush(target.children, it);
          if ArraySize(target.children) > 0 && target.children[0].isStock { NCC_CrossBody.AddRestores(target.children[0], row, origs); }
          target.sub = IntToString(ArraySize(target.children) - 1) + " custom styles";
          added += 1;
        }
      }
    }
    return added;
  }

  private static func Item(veh: wref<VehicleObject>, recordId: String, catKey: String, row: String,
                           const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let comp: String = NCC_CrossBody.Field(row, 1);
    let st: NCC_OrigCompState;
    if !NCC_CrossBody.FindOrig(origs, comp, st) || st.wasEmpty { return null; }

    if NotEquals(NCC_CrossBody.HashOf(st), NCC_CrossBody.Field(row, 2)) { return null; }
    let id: Int32 = StringToInt(NCC_CrossBody.Field(row, 4), -1);
    let path: String = NCC_CrossBodyData.MeshPath(id);
    if id < 0 || Equals(path, "") { return null; }
    let it: ref<NCC_MenuItem> = new NCC_MenuItem();
    it.id = "xbody_" + comp + "_" + IntToString(id);
    it.label = NCC_CrossBody.Field(row, 5);
    it.sub = "From " + NCC_CrossBody.Field(row, 6) + "  //  cross-fit " + NCC_CrossBody.Field(row, 7) + "  //  painted to match";
    it.desc = "A " + NCC_CrossBody.Field(row, 6) + " panel, measured and fitted to this car's own mounts"
      + (StrBeginsWith(catKey, "bumpers") ? "." : " and hinges: it still opens and can still come off.");
    it.kind = NCC_ItemKind.PartSwap;
    it.camPreset = NCC_PartsEngine.CamPresetForComp(comp, NCC_CamPreset.Overview);
    it.price = NCC_Pricing.Round50(Cast<Float>(NCC_Pricing.PartPrice(recordId, catKey, false)) * 1.25);
    it.ownedKey = "xbody|" + comp + "|" + StrLower(path);
    let p: NCC_PartPatch;
    p.compName = comp;
    p.meshIdx = NCC_CrossBody.MeshBase() + id;
    p.meshPath = path;
    p.meshApp = NCC_CrossBody.MatchApp(veh, recordId, st);
    ArrayPush(it.patches, p);
    let hid: Bool = false;
    let cur: String = NCC_PartsEngine.GetSavedPartPath(saved, comp, hid);
    it.installed = !hid && Equals(StrLower(cur), StrLower(path));

    let hides: array<String> = StrSplit(NCC_CrossBody.Field(row, 3), ",");
    for h in hides {
      let hs: NCC_OrigCompState;
      if NotEquals(h, "") && NCC_CrossBody.FindOrig(origs, h, hs) && !hs.wasEmpty {
        let hp: NCC_PartPatch;
        hp.compName = h;
        hp.meshIdx = -1;
        hp.hideComp = true;
        ArrayPush(it.patches, hp);
      }
    }
    return it;
  }

  private static func AddRestores(stock: ref<NCC_MenuItem>, row: String, const origs: script_ref<array<NCC_OrigCompState>>) -> Void {
    let hides: array<String> = StrSplit(NCC_CrossBody.Field(row, 3), ",");
    for h in hides {
      let hs: NCC_OrigCompState;
      if NotEquals(h, "") && NCC_CrossBody.FindOrig(origs, h, hs) && !hs.wasEmpty {
        let have: Bool = false;
        for p0 in stock.patches { if Equals(p0.compName, h) { have = true; } }
        if !have {
          let rp: NCC_PartPatch;
          rp.compName = h;
          rp.meshIdx = -1;
          rp.meshPath = hs.meshPath;
          rp.meshApp = NameToString(hs.meshApp);
          rp.hideComp = !hs.wasEnabled;
          if Equals(hs.meshPath, "") { rp.showOnly = true; rp.meshIdx = -2; }
          ArrayPush(stock.patches, rp);
        }
      }
    }
  }
}
