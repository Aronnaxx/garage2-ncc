module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_Bodywork {

  public static func LoadZones(modelKey: String) -> array<NCC_ZoneEntry> {
    let out: array<NCC_ZoneEntry>;
    let rows: String = NCC_BodyworkData.ZoneRows(modelKey);

    if Equals(rows, "") { return out; }
    let items: array<String> = StrSplit(rows, ";");
    let i: Int32 = 0;
    while i < ArraySize(items) {
      let kv: array<String> = StrSplit(items[i], "=");
      if ArraySize(kv) == 2 {
        let zk: array<String> = StrSplit(kv[1], ":");
        if ArraySize(zk) == 2 {
          let e: NCC_ZoneEntry;
          e.compName = kv[0];
          e.zone = zk[0];
          e.isLight = Equals(zk[1], "L");
          ArrayPush(out, e);
        }
      }
      i += 1;
    }
    return out;
  }

  public static func ParsePaintRows(rows: String) -> array<NCC_PaintRow> {
    let out: array<NCC_PaintRow>;
    if Equals(rows, "") { return out; }
    let items: array<String> = StrSplit(rows, ";");
    let i: Int32 = 0;
    while i < ArraySize(items) {
      let f: array<String> = StrSplit(items[i], "|");

      if ArraySize(f) >= 6 && !NCC_PartsEngine.BurntAppearance(f[0]) {
        let r: NCC_PaintRow;
        r.app = f[0];
        r.colour = Equals(f[1], "Burnt Orange") ? "Deep Orange" : f[1];
        r.group = f[2];
        r.finish = f[3];
        r.hex = f[4];
        r.factory = Equals(f[5], "1");
        ArrayPush(out, r);
      }
      i += 1;
    }
    return out;
  }

  public static func MeshHashOf(veh: wref<VehicleObject>, compName: String) -> Uint64 {
    if !IsDefined(veh) { return 0ul; }

    return NCC_PartsEngine.MeshCompHash(veh.FindComponentByName(StringToName(compName)));
  }

  public static func PaintRowsFor(veh: wref<VehicleObject>, recordId: String, compName: String) -> array<NCC_PaintRow> {
    let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, compName);
    let none: array<NCC_PaintRow>;
    if h == 0ul { return none; }
    return NCC_Bodywork.ParsePaintRows(NCC_Bodywork.RawPaintRows(recordId, h));
  }

  public static func RawPaintRows(recordId: String, h: Uint64) -> String {
    let raw: String = NCC_BodyworkData.PaintRows(NCC_PartsEngine.ModelKey(recordId), h);
    if !NCC_Palette.Covers(h) { return raw; }
    let pal: String = NCC_Palette.Rows();
    if Equals(pal, "") { return raw; }
    return Equals(raw, "") ? pal : raw + ";" + pal;
  }

  public static func HasApp(const rows: script_ref<array<NCC_PaintRow>>, app: String) -> Bool {
    let a: array<NCC_PaintRow> = Deref(rows);
    let i: Int32 = 0;
    while i < ArraySize(a) {
      if Equals(a[i].app, app) { return true; }
      i += 1;
    }
    return false;
  }

  public static func ApplyPaintToComp(veh: wref<VehicleObject>, compName: String, app: String) -> Bool {
    if !IsDefined(veh) || Equals(app, "") { return false; }
    let mc: ref<IComponent> = veh.FindComponentByName(StringToName(compName));
    if !NCC_PartsEngine.IsMeshComp(mc) { return false; }
    if NCC_PartsEngine.MeshCompHash(mc) == 0ul { return false; }
    let an: CName = StringToName(app);
    if Equals(NCC_PartsEngine.MeshCompApp(mc), an) { return true; }
    let wasOn: Bool = mc.IsEnabled();
    NCC_PartsEngine.SetMeshCompApp(mc, an);
    mc.LoadAppearance(true);

    if !wasOn && mc.IsEnabled() {
      mc.Toggle(false);
      NCC_PartsEngine.MeshCompTempHide(mc, true);
    }
    return true;
  }

  public static func ShowComponent(veh: wref<VehicleObject>, compName: String) -> Void {
    if !IsDefined(veh) { return; }
    let c: ref<IComponent> = veh.FindComponentByName(StringToName(compName));
    if !IsDefined(c) { return; }
    NCC_PartsEngine.MeshCompTempHide(c, false);
    if !c.IsEnabled() { c.Toggle(true); }
  }

  public static func SavedPaintOf(const car: script_ref<NCC_SavedCar>, compName: String) -> String {
    let cn: CName = StringToName(compName);
    let ps: array<NCC_SavedPaint> = Deref(car).paints;
    let i: Int32 = 0;
    while i < ArraySize(ps) {
      if Equals(ps[i].compName, cn) { return NameToString(ps[i].meshApp); }
      i += 1;
    }
    return "";
  }

  public static func MeshHasApp(veh: wref<VehicleObject>, recordId: String, compName: String, app: String) -> Bool {
    let rows: array<NCC_PaintRow> = NCC_Bodywork.PaintRowsFor(veh, recordId, compName);
    if NCC_Bodywork.HasApp(rows, app) { return true; }
    let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, compName);
    if h == 0ul { return false; }
    if NCC_Livery.MeshHasLiveryApp(recordId, h, app) { return true; }

    if StrBeginsWith(app, "nccs_") && NCC_Stitch.MeshHashHasStitchApp(h, app) { return true; }

    if StrBeginsWith(app, "nccx_") && NCC_Seats.MeshHashHasTrimApp(h, app) { return true; }
    if NCC_EngineLook.MeshHashHasApp(h, app) { return true; }
    if Equals(app, "ncc_r7_amber") { return h == 15466690626452873599ul || h == 13907521040480908293ul; }
    if NCC_GlassTint.MeshHashHasApp(h, app) { return true; }
    let extra: array<String> = StrSplit(NCC_BodyworkData.TintRows(NCC_PartsEngine.ModelKey(recordId), h), ";");
    for r in StrSplit(NCC_Bodywork.PlateRows(h), ";") { ArrayPush(extra, r); }
    for r in extra {
      let f: array<String> = StrSplit(r, "|");
      if ArraySize(f) >= 1 && Equals(f[0], app) { return true; }
    }
    return false;
  }

  public static func FinishBase(finish: String) -> Float {
    if Equals(finish, "Gloss") { return 400.0; }
    if Equals(finish, "Matte") { return 550.0; }
    if Equals(finish, "Satin") { return 600.0; }
    if Equals(finish, "Metallic") { return 825.0; }
    if Equals(finish, "Pearlescent") { return 3800.0; }
    if Equals(finish, "Carbon") { return 4900.0; }
    if Equals(finish, "Brushed Metal") { return 6800.0; }
    if Equals(finish, "Chrome") { return 10000.0; }
    return 600.0;
  }

  public static func PaintPrice(recordId: String, finish: String, zoneFactor: Float) -> Int32 {

    return NCC_Pricing.Round50(NCC_Bodywork.FinishBase(finish) * 2.5 * zoneFactor * NCC_Pricing.VehicleTierMult(recordId));
  }

  public static func CompInPaintZone(compName: String, zone: String) -> Bool {
    let n: String = StrLower(compName);
    let cat: String = NCC_PartsEngine.Categorise(compName);

    if NCC_BoltPaint.IsSlot(compName) { return false; }
    if StrContains(n, "sticker") || StrContains(n, "number") || StrContains(n, "stripe") || StrContains(n, "light") { return false; }
    if Equals(zone, "rims") { return Equals(cat, "wheels") && !StrContains(n, "tire") && !StrContains(n, "tyre") && !NCC_PartsEngine.IsBrakePart(compName); }
    if Equals(cat, "wheels") || Equals(cat, "windows") || Equals(cat, "interior") || Equals(cat, "lights") || Equals(cat, "shadow")
       || Equals(cat, "stickers") || Equals(cat, "plates") || Equals(cat, "engine") { return false; }
    if Equals(zone, "all") { return true; }
    if Equals(zone, "body") { return Equals(cat, "body") || Equals(cat, "fuel"); }
    if Equals(zone, "hood") { return Equals(cat, "bonnet"); }
    if Equals(zone, "trunk") { return Equals(cat, "boot"); }
    if Equals(zone, "bumper_f") { return Equals(cat, "bumpers") && NCC_PartsEngine.IsFrontBumper(compName); }
    if Equals(zone, "bumper_b") { return Equals(cat, "bumpers") && !NCC_PartsEngine.IsFrontBumper(compName); }
    if Equals(zone, "doors") { return Equals(cat, "doors"); }
    if Equals(zone, "door_l") { return Equals(cat, "doors") && StrContains(n, "_fl"); }
    if Equals(zone, "door_r") { return Equals(cat, "doors") && StrContains(n, "_fr"); }
    if Equals(zone, "doors_rear") { return Equals(cat, "doors") && (StrContains(n, "_bl") || StrContains(n, "_br") || StrContains(n, "_rl") || StrContains(n, "_rr")); }
    if Equals(zone, "mirrors") { return Equals(cat, "mirrors"); }
    if Equals(zone, "aero") { return Equals(cat, "aero"); }
    if Equals(zone, "roof") { return Equals(cat, "roof"); }
    return false;
  }

  public static func GroupOrder() -> array<String> {
    return ["Black", "Gray", "White", "Red", "Blue", "Green", "Pink", "Purple", "Orange", "Yellow", "Brown", "Beige"];
  }

  private static func ZoneCam(zone: String) -> NCC_CamPreset {
    if Equals(zone, "hood") { return NCC_CamPreset.Hood; }
    if Equals(zone, "trunk") || Equals(zone, "bumper_b") { return NCC_CamPreset.Rear; }
    if Equals(zone, "bumper_f") { return NCC_CamPreset.Front; }
    if Equals(zone, "doors") || Equals(zone, "door_l") || Equals(zone, "door_r") || Equals(zone, "doors_rear") || Equals(zone, "mirrors") { return NCC_CamPreset.Side; }
    if Equals(zone, "aero") { return NCC_CamPreset.Spoiler; }
    if Equals(zone, "roof") { return NCC_CamPreset.Roof; }
    if Equals(zone, "rims") { return NCC_CamPreset.Wheels; }
    return NCC_CamPreset.Overview;
  }

  private static func ZoneFactor(zone: String) -> Float {
    if Equals(zone, "all") { return 1.0; }
    if Equals(zone, "body") { return 0.70; }
    if Equals(zone, "hood") || Equals(zone, "trunk") || Equals(zone, "doors") { return 0.35; }
    if Equals(zone, "rims") { return 0.40; }
    return 0.25;
  }

  public static func BuildPaintZone(
    veh: wref<VehicleObject>, recordId: String, zone: String, label: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let cam: NCC_CamPreset = NCC_Bodywork.ZoneCam(zone);
    let o: array<NCC_OrigCompState> = Deref(origs);
    let comps: array<String>;
    let panels: array<ref<NCC_ParsedPanel>>;
    let i: Int32 = 0;
    while i < ArraySize(o) {
      if !o[i].wasEmpty && o[i].wasEnabled && NCC_Bodywork.CompInPaintZone(o[i].compName, zone) {
        let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, o[i].compName);
        if h != 0ul {
          let raw: String = NCC_Bodywork.RawPaintRows(recordId, h);
          if NotEquals(raw, "") {
            ArrayPush(comps, o[i].compName);
            let panel: ref<NCC_ParsedPanel> = new NCC_ParsedPanel();
            let parsed: array<NCC_PaintRow> = NCC_Bodywork.ParsePaintRows(raw);
            panel.rows = parsed;
            for pr in parsed { ArrayPush(panel.apps, pr.app); }
            ArrayPush(panels, panel);
          }
        }
      }
      i += 1;
    }
    if ArraySize(comps) == 0 { return null; }

    let apps: array<String>;
    let rowsOut: array<NCC_PaintRow>;
    let c: Int32 = 0;
    while c < ArraySize(comps) {
      let rows: array<NCC_PaintRow> = panels[c].rows;
      let r: Int32 = 0;
      while r < ArraySize(rows) {
        if !NCC_PartsEngine.ArrayContainsStr(apps, rows[r].app) {
          ArrayPush(apps, rows[r].app);
          ArrayPush(rowsOut, rows[r]);
        }
        r += 1;
      }
      c += 1;
    }

    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "paint_" + zone;
    root.label = label;
    root.sub = IntToString(ArraySize(rowsOut)) + " paints  //  " + IntToString(ArraySize(comps)) + " panel" + (ArraySize(comps) == 1 ? "" : "s");
    root.desc = "Respray " + StrLower(label) + " separately. Mix panels for two-tone and multicolour builds.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = cam;

    let st: ref<NCC_MenuItem> = new NCC_MenuItem();
    st.id = "paint_" + zone + "_factory";
    st.label = "Factory Finish";
    st.sub = "Restore original paint";
    st.desc = "Remove custom respray from " + StrLower(label) + ".";
    st.kind = NCC_ItemKind.PartPaint;
    st.camPreset = cam;
    st.isStock = true;
    let anyPainted: Bool = false;
    c = 0;
    while c < ArraySize(comps) {
      let oi: Int32 = 0;
      while oi < ArraySize(o) {
        if Equals(o[oi].compName, comps[c]) {
          let p: NCC_PartPatch;
          p.compName = comps[c];
          p.meshIdx = -1;
          p.meshApp = NameToString(o[oi].meshApp);
          ArrayPush(st.patches, p);
          break;
        }
        oi += 1;
      }
      if NotEquals(NCC_Bodywork.SavedPaintOf(saved, comps[c]), "") { anyPainted = true; }
      c += 1;
    }
    st.installed = !anyPainted;
    ArrayPush(root.children, st);

    let tabs: array<String> = ["Recommended"];
    let go: array<String> = NCC_Bodywork.GroupOrder();
    let g: Int32 = 0;
    while g < ArraySize(go) { ArrayPush(tabs, go[g]); g += 1; }
    let t: Int32 = 0;
    while t < ArraySize(tabs) {
      let tab: ref<NCC_MenuItem> = new NCC_MenuItem();
      tab.id = "paint_" + zone + "_tab_" + IntToString(t);
      tab.label = tabs[t];
      tab.kind = NCC_ItemKind.Submenu;
      tab.camPreset = cam;
      let r2: Int32 = 0;
      while r2 < ArraySize(rowsOut) {
        let row: NCC_PaintRow = rowsOut[r2];
        let inTab: Bool = (t == 0) ? row.factory : Equals(row.group, tabs[t]);
        if inTab {
          let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
          opt.id = "paint_" + zone + "_" + row.app + (t == 0 ? "_rec" : "");
          opt.label = row.colour + "  " + row.finish;
          opt.sub = "#" + StrUpper(row.hex) + "  //  " + row.app;
          opt.desc = row.finish + " " + row.colour + " on " + StrLower(label) + ". Live preview; Back to cancel.";
          opt.badge = row.finish;
          opt.kind = NCC_ItemKind.PartPaint;
          opt.camPreset = cam;
          opt.price = NCC_Bodywork.PaintPrice(recordId, row.finish, NCC_Bodywork.ZoneFactor(zone));
          opt.ownedKey = "paint|" + zone + "|" + row.app;
          let allHave: Bool = true;
          let c2: Int32 = 0;
          while c2 < ArraySize(comps) {
            let pnl: ref<NCC_ParsedPanel> = panels[c2];
            let rowApp: String = row.app;
            if ArrayContains(pnl.apps, rowApp) {
              let pp: NCC_PartPatch;
              pp.compName = comps[c2];
              pp.meshIdx = -1;
              pp.meshApp = row.app;
              ArrayPush(opt.patches, pp);
              if !Equals(NCC_Bodywork.SavedPaintOf(saved, comps[c2]), row.app) { allHave = false; }
            }
            c2 += 1;
          }
          opt.installed = allHave && ArraySize(opt.patches) > 0;
          ArrayPush(tab.children, opt);
        }
        r2 += 1;
      }
      if ArraySize(tab.children) > 0 {
        tab.sub = IntToString(ArraySize(tab.children)) + " colours";
        tab.desc = (t == 0) ? "Paints Night City's factories put on this model." : (tabs[t] + " paints for " + StrLower(label) + ".");
        ArrayPush(root.children, tab);
      }
      t += 1;
    }
    return root;
  }

  public static func BuildResprayMenu(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "respray";
    root.label = "Respray";
    root.sub = "Per-panel paint  //  Multicolour builds";
    root.desc = "Paint the whole car or any panel on its own: body, hood, trunk, bumpers, each door, mirrors, aero, roof and rims.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;
    let zones: array<String>  = ["all", "body", "hood", "trunk", "bumper_f", "bumper_b", "doors", "door_l", "door_r", "doors_rear", "mirrors", "aero", "roof", "rims"];
    let labels: array<String> = ["Full Vehicle", "Body Shell", "Hood", "Trunk", "Front Bumper", "Rear Bumper", "All Doors", "Driver Door", "Passenger Door", "Rear Doors", "Mirrors", "Spoilers & Aero", "Roof", "Rims"];
    let z: Int32 = 0;
    while z < ArraySize(zones) {
      let it: ref<NCC_MenuItem> = NCC_Bodywork.BuildPaintZone(veh, recordId, zones[z], labels[z], origs, saved);
      if IsDefined(it) { ArrayPush(root.children, it); }
      z += 1;
    }

    let bz: ref<NCC_MenuItem> = NCC_BoltPaint.BuildZone(veh, recordId, saved);
    if IsDefined(bz) { ArrayPush(root.children, bz); }
    return root;
  }

  private static func DecalToken(compName: String) -> String {
    let stop: array<String> = ["door", "fl", "fr", "bl", "br", "rl", "rr", "a", "b", "c", "f", "l", "r", "sticker", "stickers",
      "decal", "decals", "body", "roof", "hood", "trunk", "window", "bumper", "front", "back", "side", "left", "right", "01",
      "02", "03", "04", "05", "1", "2", "3", "4", "5", "n", "g", "h", "i"];
    for t in StrSplit(StrLower(compName), "_") {
      if StrLen(t) > 0 && !NCC_PartsEngine.ArrayContainsStr(stop, t) { return t; }
    }
    return "misc";
  }

  private static func DecalSetLabel(token: String) -> String {
    switch token {
      case "aldecaldos": return "Aldecaldos";
      case "wraiths": return "Wraiths";
      case "kb": return "KB";
      case "number": return "Race Numbers";
      case "stripes": return "Stripes";
      case "barcode": return "Barcodes";
      case "rogue": return "Rogue";
      case "misc": return "Shop Decals";
      default: return StrUpper(StrMid(token, 0, 1)) + StrMid(token, 1);
    }
  }

  private static func DecalPatch(compName: String, origs: array<NCC_OrigCompState>, cl: array<NCC_CatalogLookEntry>,
                                 out p: NCC_PartPatch) -> Bool {
    p.compName = compName;

    let stripe: String = "";
    if Equals(compName, "door_fl_stripes_02") || Equals(compName, "door_fr_stripes_02") {
      stripe = "ep1\\vehicles\\sport\\v_sport1_quadra_sport_r7\\entities\\meshes\\v_sport1_quadra_sport_r7_ext01_" + compName + ".mesh";
    }
    for o in origs {
      if NotEquals(stripe, "") && Equals(o.compName, compName) && o.chunkMask == 0ul
         && NCC_PartsEngine.SameFactoryMesh(o, stripe) {
        p.meshIdx = Equals(compName, "door_fl_stripes_02") ? 899998 : 899999;
        p.meshPath = NCC_PartsEngine.MeshPathOf(p.meshIdx);
        p.meshApp = "ncc_r7_amber";
        p.showOnly = false;
        p.chunkMask = 1ul;
        return true;
      }

      if Equals(o.compName, compName) && !o.wasEmpty && o.chunkMask != 0ul {
        p.meshIdx = -1;
        p.meshPath = "";
        p.meshApp = NameToString(o.meshApp);
        p.showOnly = true;
        return true;
      }
    }
    for look in cl {
      let i: Int32 = 0;
      while i < ArraySize(look.compNames) {
        if Equals(look.compNames[i], compName) && NotEquals(look.meshPaths[i], "")
          && i < ArraySize(look.masks) && look.masks[i] != 0ul {
          p.meshIdx = look.meshIdxs[i];
          p.meshPath = look.meshPaths[i];
          p.meshApp = look.meshApps[i];
          p.showOnly = false;
          p.chunkMask = look.masks[i];
          if NotEquals(stripe, "") && Equals(StrLower(p.meshPath), stripe) {
            p.meshIdx = Equals(compName, "door_fl_stripes_02") ? 899998 : 899999;
            p.meshPath = NCC_PartsEngine.MeshPathOf(p.meshIdx);
            p.meshApp = "ncc_r7_amber";
            p.chunkMask = 1ul;
          }
          return true;
        }
        i += 1;
      }
    }
    return false;
  }

  private static func HasSavedPart(const saved: script_ref<NCC_SavedCar>, compName: String) -> Bool {
    let cn: CName = StringToName(compName);
    for sp in Deref(saved).parts {
      if Equals(sp.compName, cn) { return true; }
    }
    return false;
  }

  public static func BuildDecalsMenu(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let o: array<NCC_OrigCompState> = Deref(origs);
    let cl: array<NCC_CatalogLookEntry> = Deref(catalog);
    let names: array<String>;
    let pats: array<NCC_PartPatch>;
    for oc in o {
      if Equals(NCC_PartsEngine.Categorise(oc.compName), "stickers") && !NCC_PartsEngine.ArrayContainsStr(names, oc.compName) {
        let p: NCC_PartPatch;
        if NCC_Bodywork.DecalPatch(oc.compName, o, cl, p) {
          ArrayPush(names, oc.compName);
          ArrayPush(pats, p);
        }
      }
    }
    if ArraySize(names) == 0 { return null; }
    let tier: Float = NCC_Pricing.VehicleTierMult(recordId);
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "decals";
    root.label = "Decals";
    root.sub = IntToString(ArraySize(names)) + " decal pieces  //  sets, sticker bomb";
    root.desc = "Gang and race decals, stripes and numbers from this model's line-up. Stack sets or strip the car clean.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Side;

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "decals_factory";
    fac.label = "Factory Decals";
    fac.sub = "As this look came";
    fac.kind = NCC_ItemKind.PartSwap;
    fac.camPreset = NCC_CamPreset.Side;
    fac.isStock = true;
    let anyMod: Bool = false;
    for oc in o {
      if NCC_PartsEngine.ArrayContainsStr(names, oc.compName) {
        let p: NCC_PartPatch;
        p.compName = oc.compName;
        p.meshIdx = -1;
        p.meshPath = oc.meshPath;
        p.meshApp = NameToString(oc.meshApp);
        p.hideComp = oc.wasEmpty || !oc.wasEnabled || oc.chunkMask == 0ul;
        p.chunkMask = oc.chunkMask;
        ArrayPush(fac.patches, p);
        if NCC_Bodywork.HasSavedPart(saved, oc.compName) { anyMod = true; }
      }
    }
    fac.installed = !anyMod;
    ArrayPush(root.children, fac);

    let none: ref<NCC_MenuItem> = new NCC_MenuItem();
    none.id = "decals_none";
    none.label = "No Decals";
    none.sub = "Clean body";
    none.kind = NCC_ItemKind.PartSwap;
    none.camPreset = NCC_CamPreset.Side;
    none.price = NCC_Pricing.Round50(300.0 * tier);
    none.ownedKey = "decals|none";
    let allHidden: Bool = true;
    for n in names {
      let hp: NCC_PartPatch;
      hp.compName = n;
      hp.meshIdx = -1;
      hp.hideComp = true;
      ArrayPush(none.patches, hp);
      let hid: Bool = false;
      NCC_PartsEngine.GetSavedPartPath(saved, n, hid);
      if !hid { allHidden = false; }
    }
    none.installed = allHidden;
    ArrayPush(root.children, none);

    let tokens: array<String>;
    for n in names {
      let t: String = NCC_Bodywork.DecalToken(n);
      if !NCC_PartsEngine.ArrayContainsStr(tokens, t) { ArrayPush(tokens, t); }
    }
    for t in tokens {
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = "decals_set_" + t;
      it.label = NCC_Bodywork.DecalSetLabel(t) + " Set";
      it.kind = NCC_ItemKind.PartSwap;
      it.camPreset = NCC_CamPreset.Side;
      let k: Int32 = 0;
      while k < ArraySize(names) {
        if Equals(NCC_Bodywork.DecalToken(names[k]), t) { ArrayPush(it.patches, pats[k]); }
        k += 1;
      }

      if ArraySize(it.patches) > 1 {
        it.sub = IntToString(ArraySize(it.patches)) + " pieces  //  stacks with other sets";
        it.price = NCC_Pricing.Round50(450.0 * Cast<Float>(ArraySize(it.patches)) * tier);
        it.ownedKey = "decals|set|" + t;
        ArrayPush(root.children, it);
      }
    }

    if ArraySize(tokens) > 1 {
      let bomb: ref<NCC_MenuItem> = new NCC_MenuItem();
      bomb.id = "decals_bomb";
      bomb.label = "Sticker Bomb";
      bomb.sub = "Every decal at once  //  " + IntToString(ArraySize(pats)) + " pieces";
      bomb.kind = NCC_ItemKind.PartSwap;
      bomb.camPreset = NCC_CamPreset.Side;
      bomb.patches = pats;
      bomb.price = NCC_Pricing.Round50(350.0 * Cast<Float>(ArraySize(pats)) * tier);
      bomb.ownedKey = "decals|bomb";
      ArrayPush(root.children, bomb);
    }

    let one: ref<NCC_MenuItem> = new NCC_MenuItem();
    one.id = "decals_single";
    one.label = "Individual Decals";
    one.sub = "Switch single pieces on or off";
    one.kind = NCC_ItemKind.Submenu;
    one.camPreset = NCC_CamPreset.Side;
    let j: Int32 = 0;
    while j < ArraySize(names) {
      let on: ref<NCC_MenuItem> = new NCC_MenuItem();
      on.id = "decal_on_" + names[j];
      on.label = NCC_PartsEngine.HumanizeCompName(names[j]);
      on.sub = "Fit";
      on.kind = NCC_ItemKind.PartSwap;
      on.camPreset = NCC_CamPreset.Side;
      ArrayPush(on.patches, pats[j]);
      on.price = NCC_Pricing.Round50(450.0 * tier);
      on.ownedKey = "decals|on|" + names[j];

      let setKey: String = "decals|set|" + NCC_Bodywork.DecalToken(names[j]);
      if NCC_Pricing.IsOwned(saved, setKey) { on.ownedKey = setKey; }
      if ArraySize(names) == 1 { ArrayPush(root.children, on); }
      else { ArrayPush(one.children, on); }
      let off: ref<NCC_MenuItem> = new NCC_MenuItem();
      off.id = "decal_off_" + names[j];
      off.label = NCC_PartsEngine.HumanizeCompName(names[j]) + " (Off)";
      off.sub = "Peel it off";
      off.kind = NCC_ItemKind.PartSwap;
      off.camPreset = NCC_CamPreset.Side;
      let offp: NCC_PartPatch;
      offp.compName = names[j];
      offp.meshIdx = -1;
      offp.hideComp = true;
      ArrayPush(off.patches, offp);
      off.price = NCC_Pricing.Round50(100.0 * tier);
      off.ownedKey = "decals|off|" + names[j];
      if ArraySize(names) == 1 {
        none.price = off.price;
        if NCC_Pricing.IsOwned(saved, off.ownedKey) { none.ownedKey = off.ownedKey; }
      }
      if ArraySize(names) > 1 { ArrayPush(one.children, off); }
      j += 1;
    }
    if ArraySize(one.children) > 0 { ArrayPush(root.children, one); }
    NCC_Bodywork.SyncDecals(root, saved);
    return root;
  }

  public static func SyncDecals(root: ref<NCC_MenuItem>, const saved: script_ref<NCC_SavedCar>) -> Void {
    if !IsDefined(root) { return; }
    let visible: array<String>;
    let hasOverride: Bool = false;
    for factory in root.children {
      if Equals(factory.id, "decals_factory") {
        for original in factory.patches {
          let shown: Bool = !original.hideComp;
          let cn: CName = StringToName(original.compName);
          for sp in Deref(saved).parts {
            if Equals(sp.compName, cn) {
              hasOverride = true;
              shown = !sp.hideComp;
            }
          }
          if shown { ArrayPush(visible, original.compName); }
        }
        factory.installed = !hasOverride;
      }
    }
    for row in root.children {
      if Equals(row.id, "decals_single") {
        for single in row.children { NCC_Bodywork.MarkDecal(single, visible); }
      } else {
        if NotEquals(row.id, "decals_factory") { NCC_Bodywork.MarkDecal(row, visible); }
      }
    }
  }

  private static func MarkDecal(row: ref<NCC_MenuItem>, visible: array<String>) -> Void {
    row.installed = ArraySize(row.patches) > 0;
    for patch in row.patches {
      if Equals(NCC_PartsEngine.ArrayContainsStr(visible, patch.compName), patch.hideComp) {
        row.installed = false;
        return;
      }
    }
  }

  private static func GlassInZone(compName: String, zone: String) -> Bool {
    let n: String = StrLower(compName);
    if !StrContains(n, "window") && !StrContains(n, "glass") && !StrContains(n, "windshield") { return false; }
    if StrContains(n, "sticker") || StrContains(n, "shadow") { return false; }
    if Equals(zone, "all") { return true; }
    let front: Bool = StrContains(n, "window_f_") || StrEndsWith(n, "window_f") || StrContains(n, "windshield") || StrContains(n, "front_glass");
    let rear: Bool = StrContains(n, "window_b_") || StrEndsWith(n, "window_b") || StrContains(n, "rear_glass") || StrContains(n, "window_r_");
    if Equals(zone, "front") { return front; }
    if Equals(zone, "rear") { return rear; }
    return !front && !rear;
  }

  private static func TintRowsOf(veh: wref<VehicleObject>, recordId: String, compName: String) -> array<String> {
    let none: array<String>;
    let h: Uint64 = NCC_Bodywork.MeshHashOf(veh, compName);
    if h == 0ul { return none; }
    let raw: String = NCC_BodyworkData.TintRows(NCC_PartsEngine.ModelKey(recordId), h);
    if Equals(raw, "") { return none; }
    for row in StrSplit(raw, ";") {
      let fields: array<String> = StrSplit(row, "|");
      if ArraySize(fields) >= 3 && !NCC_PartsEngine.BurntAppearance(fields[0]) { ArrayPush(none, row); }
    }
    return none;
  }

  public static func BuildWindowTint(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "tint";
    root.label = "Window Tint";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Side;
    let zones: array<String> = ["all", "front", "side", "rear"];
    let zlabels: array<String> = ["All Windows", "Windshield", "Side Windows", "Rear Window"];
    let o: array<NCC_OrigCompState> = Deref(origs);
    let z: Int32 = 0;
    while z < ArraySize(zones) {
      let comps: array<String>;
      let compRows: array<array<String>>;
      let labels: array<String>;
      let i: Int32 = 0;
      while i < ArraySize(o) {
        if !o[i].wasEmpty && NCC_Bodywork.GlassInZone(o[i].compName, zones[z]) {
          let rows: array<String> = NCC_Bodywork.TintRowsOf(veh, recordId, o[i].compName);
          if ArraySize(rows) > 1 {
            ArrayPush(comps, o[i].compName);
            ArrayPush(compRows, rows);
            for r in rows {
              let f: array<String> = StrSplit(r, "|");
              if ArraySize(f) >= 2 && !NCC_PartsEngine.ArrayContainsStr(labels, f[1]) { ArrayPush(labels, f[1]); }
            }
          }
        }
        i += 1;
      }
      if ArraySize(comps) > 0 {
        let zone: ref<NCC_MenuItem> = new NCC_MenuItem();
        zone.id = "tint_" + zones[z];
        zone.label = zlabels[z];
        zone.sub = IntToString(ArraySize(labels)) + " tints  //  " + IntToString(ArraySize(comps)) + " glass piece" + (ArraySize(comps) == 1 ? "" : "s");
        zone.kind = NCC_ItemKind.Submenu;
        zone.camPreset = NCC_CamPreset.Side;

        let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
        fac.id = "tint_" + zones[z] + "_factory";
        fac.label = "Factory Glass";
        fac.sub = "As it left the plant";
        fac.kind = NCC_ItemKind.PartPaint;
        fac.camPreset = NCC_CamPreset.Side;
        fac.isStock = true;
        let c: Int32 = 0;
        while c < ArraySize(comps) {
          let oc: NCC_OrigCompState;
          if NCC_Bodywork.OrigOf(origs, comps[c], oc) {
            let p: NCC_PartPatch;
            p.compName = comps[c];
            p.meshApp = NameToString(oc.meshApp);
            p.meshIdx = -1;
            ArrayPush(fac.patches, p);
          }
          c += 1;
        }
        ArrayPush(zone.children, fac);
        let l: Int32 = 0;
        while l < ArraySize(labels) {
          let it: ref<NCC_MenuItem> = new NCC_MenuItem();

          let idTmp: String = labels[l];
          it.id = "tint_" + zones[z] + "_" + StrLower(StrReplaceAll(idTmp, " ", "_"));
          it.label = labels[l];
          it.kind = NCC_ItemKind.PartPaint;
          it.camPreset = NCC_CamPreset.Side;
          let pieces: Int32 = 0;
          let k: Int32 = 0;
          while k < ArraySize(comps) {
            let cur: String = "";
            let ocur: NCC_OrigCompState;
            if NCC_Bodywork.OrigOf(origs, comps[k], ocur) { cur = NameToString(ocur.meshApp); }
            let rowsK: array<String> = compRows[k];
            for r in rowsK {
              let f: array<String> = StrSplit(r, "|");

              if ArraySize(f) >= 2 && Equals(f[1], labels[l]) && NotEquals(f[0], cur) {
                let p: NCC_PartPatch;
                p.compName = comps[k];
                p.meshApp = f[0];
                p.meshIdx = -1;
                ArrayPush(it.patches, p);
                pieces += 1;
                break;
              }
            }
            k += 1;
          }
          if pieces > 0 {
            it.sub = IntToString(pieces) + " of " + IntToString(ArraySize(comps)) + " glass pieces";
            it.price = NCC_Pricing.Round50(250.0 * Cast<Float>(pieces) * NCC_Pricing.VehicleTierMult(recordId));

            let all: Bool = true;
            for p in it.patches {
              if NotEquals(NCC_Bodywork.SavedPaintOf(saved, p.compName), p.meshApp) { all = false; }
            }
            it.installed = all;
            ArrayPush(zone.children, it);
          }
          l += 1;
        }
        if ArraySize(zone.children) > 1 { ArrayPush(root.children, zone); }
      }
      z += 1;
    }
    if ArraySize(root.children) == 0 { return null; }
    root.sub = "Clear to limo black  //  per window";
    root.desc = "Tint all the glass or just the windshield, the side windows or the rear window.";
    return root;
  }

  public static func PlateRows(meshHash: Uint64) -> String {
    switch meshHash {
      case 1825335144094811213ul: return "default|Night City;socal_plate|SoCal;rogue_custom|Rogue Custom";
      case 16910845739566569249ul: return "default|Night City;socal_plate|SoCal";
      case 1737461497790917047ul: return "default|Night City";
      case 17308627719704525783ul: return "default|Night City";
    }
    return "";
  }

  public static func PlateMeshPath(k: Int32) -> String {
    switch k {
      case 0: return "base\\vehicles\\common\\parts\\v_common_licenseplate\\entities\\meshes\\license_plate.mesh";
      case 1: return "base\\vehicles\\common\\parts\\v_common_licenseplate\\entities\\meshes\\license_plate_small.mesh";
      case 2: return "base\\vehicles\\common\\parts\\v_common_licenseplate\\entities\\meshes\\license_plate_angle_01.mesh";
      case 3: return NCC_PlateText.MeshPath();
    }
    return "";
  }

  public static func PlateMeshIdx(h: Uint64) -> Int32 {
    switch h {
      case 1825335144094811213ul: return 0;
      case 16910845739566569249ul: return 1;
      case 1737461497790917047ul: return 2;
    }
    return -1;
  }

  private static func PlatePrintOn(k: Int32, app: String) -> String {
    if Equals(app, "socal_plate") && k <= 1 { return app; }
    if Equals(app, "rogue_custom") && k == 0 { return app; }
    return "default";
  }

  private static func PlateMountItems(veh: wref<VehicleObject>, recordId: String, comps: array<String>,
                                      const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>) -> array<ref<NCC_MenuItem>> {
    let out: array<ref<NCC_MenuItem>>;
    let origIdx: array<Int32>;
    let curPath: array<String>;
    let curApp: array<String>;
    for c in comps {
      let oc: NCC_OrigCompState;
      let oi: Int32 = -1;
      if NCC_Bodywork.OrigOf(origs, c, oc) { oi = NCC_Bodywork.PlateMeshIdx(ResRef.GetHash(oc.meshRes)); }
      if oi < 0 { oi = NCC_Bodywork.PlateMeshIdx(NCC_Bodywork.MeshHashOf(veh, c)); }
      ArrayPush(origIdx, oi);
      let hid: Bool = false;
      let sp: String = NCC_PartsEngine.GetSavedPartPath(saved, c, hid);
      ArrayPush(curPath, sp);
      let ca: String = NCC_Bodywork.SavedPaintOf(saved, c);
      if Equals(ca, "") { ca = NameToString(oc.meshApp); }
      ArrayPush(curApp, ca);
    }

    let labels: array<String> = ["Factory Plate Mounts", "Full-Size Plates", "Compact Plates", "Angled Plate Mount"];
    let subs: array<String> = ["Each plate on its factory bracket", "Standard plate frame front and back",
                               "Short euro-style plate", "Tilted plate on a raised bracket"];
    let m: Int32 = -1;
    while m <= 2 {
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();
      it.id = m < 0 ? "plates_mount_factory" : ("plates_mount_" + IntToString(m));
      it.label = labels[m + 1];
      it.sub = subs[m + 1];
      it.desc = "Plate frame and bracket. The plate print stays where this frame has it.";
      it.kind = NCC_ItemKind.PartSwap;
      it.camPreset = NCC_CamPreset.Rear;
      let differs: Bool = false;
      let all: Bool = true;
      let k: Int32 = 0;
      while k < ArraySize(comps) {
        let tgt: Int32 = m < 0 ? origIdx[k] : m;
        if tgt >= 0 {
          let p: NCC_PartPatch;
          p.compName = comps[k];
          p.meshIdx = 800000 + tgt;
          p.meshPath = NCC_Bodywork.PlateMeshPath(tgt);
          p.meshApp = NCC_Bodywork.PlatePrintOn(tgt, curApp[k]);
          ArrayPush(it.patches, p);
          if tgt != origIdx[k] { differs = true; }
          let now: String = curPath[k];
          if Equals(now, "") { now = NCC_Bodywork.PlateMeshPath(origIdx[k]); }
          if NotEquals(now, p.meshPath) { all = false; }

          if tgt != 0 {
            let one: array<String>;
            ArrayPush(one, comps[k]);
            for hp in NCC_PlateText.HidePatches(veh, one) { ArrayPush(it.patches, hp); }
          }
        }
        k += 1;
      }
      if ArraySize(it.patches) > 0 && (m < 0 || differs) {
        it.isStock = m < 0;
        if m >= 0 {
          it.price = NCC_Pricing.Round50(400.0 * NCC_Pricing.VehicleTierMult(recordId));
          it.ownedKey = "platemount|" + IntToString(m);
        }
        it.installed = all;
        ArrayPush(out, it);
      }
      m += 1;
    }

    if ArraySize(out) < 2 { ArrayClear(out); }
    return out;
  }

  public static func BuildPlatesMenu(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let o: array<NCC_OrigCompState> = Deref(origs);
    let comps: array<String>;
    let compRows: array<array<String>>;
    let zones: array<NCC_ZoneEntry>;
    let labels: array<String>;
    let i: Int32 = 0;
    while i < ArraySize(o) {
      let raw: String = NCC_Bodywork.PlateRows(NCC_Bodywork.MeshHashOf(veh, o[i].compName));
      if !o[i].wasEmpty && NotEquals(raw, "") {
        let rows: array<String> = StrSplit(raw, ";");
        ArrayPush(comps, o[i].compName);
        ArrayPush(compRows, rows);
        let ze: NCC_ZoneEntry;
        ze.compName = o[i].compName;
        ze.zone = "plates";
        ArrayPush(zones, ze);
        for r in rows {
          let f: array<String> = StrSplit(r, "|");
          if ArraySize(f) >= 2 && !NCC_PartsEngine.ArrayContainsStr(labels, f[1]) { ArrayPush(labels, f[1]); }
        }
      }
      i += 1;
    }
    if ArraySize(comps) == 0 { return null; }
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "plates";
    root.label = "License Plates";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Rear;
    root.sub = IntToString(ArraySize(labels)) + " styles  //  or no plates";
    root.desc = "Plate style, front and back, or run without plates.";

    let fac: ref<NCC_MenuItem> = new NCC_MenuItem();
    fac.id = "plates_factory";
    fac.label = "Factory Plates";
    fac.sub = "As it left the plant";
    fac.kind = NCC_ItemKind.PartPaint;
    fac.camPreset = NCC_CamPreset.Rear;
    fac.isStock = true;
    let facAll: Bool = true;
    let fc: Int32 = 0;
    while fc < ArraySize(comps) {
      let fo: NCC_OrigCompState;
      if NCC_Bodywork.OrigOf(origs, comps[fc], fo) {
        let fp: NCC_PartPatch;
        fp.compName = comps[fc];
        fp.meshIdx = -1;
        let fapp: String = NameToString(fo.meshApp);
        fp.meshApp = Equals(fapp, "") ? "default" : fapp;
        ArrayPush(fac.patches, fp);
        if NotEquals(NCC_Bodywork.SavedPaintOf(saved, comps[fc]), "") { facAll = false; }
      }
      fc += 1;
    }
    fac.installed = facAll;
    if ArraySize(fac.patches) > 0 { ArrayPush(root.children, fac); }

    let l: Int32 = 0;
    while l < ArraySize(labels) {
      let it: ref<NCC_MenuItem> = new NCC_MenuItem();

      let idTmp: String = labels[l];
      it.id = "plates_" + StrLower(StrReplaceAll(idTmp, " ", "_"));
      it.label = labels[l];
      it.kind = NCC_ItemKind.PartPaint;
      it.camPreset = NCC_CamPreset.Rear;
      let all: Bool = true;
      let k: Int32 = 0;
      while k < ArraySize(comps) {
        let rowsK: array<String> = compRows[k];
        for r in rowsK {
          let f: array<String> = StrSplit(r, "|");
          if ArraySize(f) >= 2 && Equals(f[1], labels[l]) {
            let p: NCC_PartPatch;
            p.compName = comps[k];
            p.meshIdx = -1;
            p.meshApp = f[0];
            ArrayPush(it.patches, p);
            let cur: String = NCC_Bodywork.SavedPaintOf(saved, comps[k]);
            if Equals(cur, "") {
              let oc: NCC_OrigCompState;
              if NCC_Bodywork.OrigOf(origs, comps[k], oc) { cur = NameToString(oc.meshApp); }
            }
            if NotEquals(cur, f[0]) { all = false; }
            break;
          }
        }
        k += 1;
      }
      it.sub = IntToString(ArraySize(it.patches)) + " of " + IntToString(ArraySize(comps)) + " plates";
      it.price = NCC_Pricing.Round50(150.0 * NCC_Pricing.VehicleTierMult(recordId));
      it.ownedKey = "plate|" + labels[l];
      it.installed = all;
      ArrayPush(root.children, it);
      l += 1;
    }

    let texts: array<ref<NCC_MenuItem>> = NCC_PlateText.BuildItems(veh, recordId, comps, saved);
    for tx in texts { ArrayPush(root.children, tx); }

    let mounts: array<ref<NCC_MenuItem>> = NCC_Bodywork.PlateMountItems(veh, recordId, comps, origs, saved);
    for mt in mounts { ArrayPush(root.children, mt); }
    if ArraySize(mounts) > 0 { root.sub = IntToString(ArraySize(labels)) + " styles  //  " + IntToString(ArraySize(mounts) - 1) + " mounts  //  or no plates"; }

    let none: ref<NCC_MenuItem> = NCC_Bodywork.RemovalItem(veh, recordId, "plates_none", "No Plates",
      "Pull both plates.", NCC_CamPreset.Rear, zones, ["plates"], saved);
    if IsDefined(none) {
      for tp in NCC_PlateText.HidePatches(veh, comps) { ArrayPush(none.patches, tp); }
      none.sub = "Both plates off";
      none.price = NCC_Pricing.Round50(100.0 * NCC_Pricing.VehicleTierMult(recordId));
      ArrayPush(root.children, none);
      let back: ref<NCC_MenuItem> = NCC_Bodywork.RestoreItem(veh, "plates_back", "Plates Fitted", NCC_CamPreset.Rear,
        zones, ["plates"], origs, saved);
      if IsDefined(back) {
        back.sub = "Plates back on";
        back.desc = "Bolt the plates back on.";
        ArrayPush(root.children, back);
      }
    }
    return root;
  }

  public static func BuildInteriorMenu(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "interior";
    root.label = "Interior";
    root.sub = "Upholstery & steering wheel trim";
    root.desc = "Factory interior trims from across this model's line-up.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Interior;

    let upholstery: ref<NCC_MenuItem> = NCC_CrossParts.BuildUpholsteryMenu(veh, recordId, origs, saved);
    let fullCabin: Bool = IsDefined(upholstery);
    let o: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(o) {
      let n: String = StrLower(o[i].compName);
      let isSeparate: Bool = StrContains(n, "steering") || StrContains(n, "seat");
      let cabin: Bool = !isSeparate && !fullCabin && StrContains(n, "interior") && !StrContains(n, "light") && !StrContains(n, "ui");
      if (cabin || isSeparate) && !o[i].wasEmpty && o[i].wasEnabled {
        let rows: array<NCC_PaintRow> = NCC_Bodywork.PaintRowsFor(veh, recordId, o[i].compName);
        if ArraySize(rows) > 1 {
          let sub: ref<NCC_MenuItem> = new NCC_MenuItem();
          sub.id = "trim_" + o[i].compName;
          sub.label = cabin ? "Upholstery" : (StrContains(n, "steering") ? "Wheel Colour" : "Seat Colour");
          sub.sub = IntToString(ArraySize(rows)) + " trims";
          sub.desc = "Swap " + StrLower(sub.label) + " trim.";
          sub.kind = NCC_ItemKind.Submenu;
          sub.camPreset = NCC_CamPreset.Interior;
          let st: ref<NCC_MenuItem> = new NCC_MenuItem();
          st.id = sub.id + "_factory";
          st.label = "Factory Trim";
          st.kind = NCC_ItemKind.PartPaint;
          st.camPreset = NCC_CamPreset.Interior;
          st.isStock = true;
          let sp: NCC_PartPatch;
          sp.compName = o[i].compName;
          sp.meshIdx = -1;
          sp.meshApp = NameToString(o[i].meshApp);
          ArrayPush(st.patches, sp);
          st.installed = Equals(NCC_Bodywork.SavedPaintOf(saved, o[i].compName), "");
          ArrayPush(sub.children, st);
          let r: Int32 = 0;
          let seen: array<String>;
          ArrayPush(seen, sp.meshApp);
          while r < ArraySize(rows) {
            if NotEquals(rows[r].app, "") && !NCC_PartsEngine.ArrayContainsStr(seen, rows[r].app) {
              ArrayPush(seen, rows[r].app);
              let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
              opt.id = sub.id + "_" + rows[r].app;
              opt.label = NCC_PartsEngine.HumanizeCompName(rows[r].app) + " Trim";
              opt.sub = rows[r].finish + "  //  #" + StrUpper(rows[r].hex);
              opt.desc = "Interior trim " + rows[r].app + ".";
              opt.kind = NCC_ItemKind.PartPaint;
              opt.camPreset = NCC_CamPreset.Interior;
              opt.price = NCC_Pricing.Round50(350.0 * 2.5 * NCC_Pricing.VehicleTierMult(recordId));
              opt.ownedKey = "trim|" + o[i].compName + "|" + rows[r].app;
              let pp: NCC_PartPatch;
              pp.compName = o[i].compName;
              pp.meshIdx = -1;
              pp.meshApp = rows[r].app;
              ArrayPush(opt.patches, pp);
              opt.installed = Equals(NCC_Bodywork.SavedPaintOf(saved, o[i].compName), rows[r].app);
              ArrayPush(sub.children, opt);
            }
            r += 1;
          }
          if ArraySize(sub.children) > 1 {
            sub.sub = IntToString(ArraySize(sub.children)) + " trims";
            if cabin {
              if !IsDefined(upholstery) {
                upholstery = sub;
                upholstery.id = "xupholstery";
              } else {

                for choice in sub.children {
                  let matched: Bool = false;
                  for existing in upholstery.children {
                    if (choice.isStock && existing.isStock) || (!choice.isStock && !existing.isStock && Equals(choice.patches[0].meshApp, existing.patches[0].meshApp)) {
                      ArrayPush(existing.patches, choice.patches[0]);
                      existing.installed = existing.installed && choice.installed;
                      matched = true;
                      break;
                    }
                  }
                  if !matched { ArrayPush(upholstery.children, choice); }
                }
                upholstery.sub = IntToString(ArraySize(upholstery.children)) + " trims";
              }
            } else if NCC_CrossParts.UniqueTrim(veh, sub, saved) {
              ArrayPush(root.children, sub);
            }
          }
        }
      }
      i += 1;
    }
    if NCC_CrossParts.UniqueTrim(veh, upholstery, saved) { ArrayInsert(root.children, 0, upholstery); }
    return root;
  }

  private static func ZoneComps(veh: wref<VehicleObject>, const zones: script_ref<array<NCC_ZoneEntry>>, want: array<String>) -> array<NCC_ZoneEntry> {
    let out: array<NCC_ZoneEntry>;
    let zs: array<NCC_ZoneEntry> = Deref(zones);
    let i: Int32 = 0;
    while i < ArraySize(zs) {
      if NCC_PartsEngine.ArrayContainsStr(want, zs[i].zone) && IsDefined(veh.FindComponentByName(StringToName(zs[i].compName))) {
        ArrayPush(out, zs[i]);
      }
      i += 1;
    }
    return out;
  }

  private static func OrigOf(const origs: script_ref<array<NCC_OrigCompState>>, compName: String, out found: NCC_OrigCompState) -> Bool {
    let o: array<NCC_OrigCompState> = Deref(origs);
    let i: Int32 = 0;
    while i < ArraySize(o) {
      if Equals(o[i].compName, compName) { found = o[i]; return true; }
      i += 1;
    }
    return false;
  }

  public static func PanelMassShare(zone: String) -> Float {
    if StrBeginsWith(zone, "door_") { return 0.025; }
    if Equals(zone, "hood") || Equals(zone, "trunk") { return 0.02; }
    return 0.0;
  }

  public static func WeightNote(want: array<String>) -> String {
    let cut: Float = 0.0;
    for x in want { cut += NCC_Bodywork.PanelMassShare(x); }
    return cut > 0.0 ? ("  //  -" + FloatToStringPrec(cut * 100.0, 1) + "% weight") : "";
  }

  private static func RemovalItem(
    veh: wref<VehicleObject>, recordId: String, id: String, label: String, desc: String, cam: NCC_CamPreset,
    const zones: script_ref<array<NCC_ZoneEntry>>, want: array<String>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let comps: array<NCC_ZoneEntry> = NCC_Bodywork.ZoneComps(veh, zones, want);
    if ArraySize(comps) == 0 { return null; }

    if Equals(veh.GetCurrentAppearanceName(), n"thorton_mackinaw_nomad_burnt_01") && !Equals(id, "plates_none") {
      let loaded: Bool = false;
      for mount in comps {
        if !mount.isLight && !StrContains(mount.compName, "sticker")
          && NCC_Bodywork.MeshHashOf(veh, mount.compName) != 0ul { loaded = true; }
      }
      if !loaded { return null; }
    }
    let it: ref<NCC_MenuItem> = new NCC_MenuItem();
    it.id = id;
    it.label = label;
    it.sub = "Panel removed  //  " + IntToString(ArraySize(comps)) + " parts" + NCC_Bodywork.WeightNote(want);
    it.desc = desc;
    it.kind = NCC_ItemKind.PartSwap;
    it.camPreset = cam;
    it.price = NCC_Pricing.Round50(250.0 * Cast<Float>(ArraySize(want)) * NCC_Pricing.VehicleTierMult(recordId));
    it.ownedKey = "remove|" + id;
    let all: Bool = true;
    let i: Int32 = 0;
    while i < ArraySize(comps) {
      let p: NCC_PartPatch;
      p.compName = comps[i].compName;
      p.meshIdx = -1;
      p.meshPath = "";
      p.meshApp = "default";
      p.hideComp = true;
      ArrayPush(it.patches, p);
      let hid: Bool = false;
      NCC_PartsEngine.GetSavedPartPath(saved, comps[i].compName, hid);
      if !hid && !comps[i].isLight { all = false; }
      i += 1;
    }
    it.installed = all;
    return it;
  }

  private static func RestoreItem(
    veh: wref<VehicleObject>, id: String, label: String, cam: NCC_CamPreset,
    const zones: script_ref<array<NCC_ZoneEntry>>, want: array<String>,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let comps: array<NCC_ZoneEntry> = NCC_Bodywork.ZoneComps(veh, zones, want);
    if ArraySize(comps) == 0 { return null; }
    let it: ref<NCC_MenuItem> = new NCC_MenuItem();
    it.id = id;
    it.label = label;
    it.sub = "Factory panels fitted";
    it.desc = "Refit the factory panels.";
    it.kind = NCC_ItemKind.PartSwap;
    it.camPreset = cam;
    it.isStock = true;
    it.refitOnly = true;
    let anyRemoved: Bool = false;
    let i: Int32 = 0;
    while i < ArraySize(comps) {
      let hid: Bool = false;
      let sp: String = NCC_PartsEngine.GetSavedPartPath(saved, comps[i].compName, hid);
      if hid { anyRemoved = true; }

      let p: NCC_PartPatch;
      p.compName = comps[i].compName;
      p.meshIdx = -1;
      let o: NCC_OrigCompState;
      if NCC_Bodywork.OrigOf(origs, comps[i].compName, o) {
        p.meshPath = o.meshPath;
        p.meshApp = NameToString(o.meshApp);
        p.hideComp = o.wasEmpty || !o.wasEnabled;
      } else {
        p.showOnly = true;
      }
      ArrayPush(it.patches, p);
      i += 1;
    }
    it.installed = !anyRemoved;
    return it;
  }

  public static func MergeRefit(stock: ref<NCC_MenuItem>, refit: ref<NCC_MenuItem>) -> Void {
    if !IsDefined(stock) || !IsDefined(refit) { return; }
    let i: Int32 = 0;
    while i < ArraySize(refit.patches) {
      let have: Bool = false;
      let j: Int32 = 0;
      while j < ArraySize(stock.patches) {
        if Equals(stock.patches[j].compName, refit.patches[i].compName) { have = true; break; }
        j += 1;
      }
      if !have { ArrayPush(stock.patches, refit.patches[i]); }
      i += 1;
    }
    stock.installed = stock.installed && refit.installed;
  }

  public static func BuildDoorsMenu(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> ref<NCC_MenuItem> {
    let zones: array<NCC_ZoneEntry> = NCC_Bodywork.LoadZones(NCC_PartsEngine.ModelKey(recordId));
    let all: array<String> = ["door_fl", "door_fr", "door_bl", "door_br"];
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "doors_removal";
    root.label = "Doors";
    root.sub = "Stock  //  Remove doors";
    root.desc = "Pull doors off for an open-air build. Door glass, mirrors and anything bolted to the door come off with it.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Side;
    let st: ref<NCC_MenuItem> = NCC_Bodywork.RestoreItem(veh, "doors_stock", "Stock Doors", NCC_CamPreset.Side, zones, all, origs, saved);
    if !IsDefined(st) { return null; }
    ArrayPush(root.children, st);
    let ids: array<String>    = ["doors_none", "doors_none_front", "doors_none_rear", "doors_none_driver", "doors_none_pass"];
    let labels: array<String> = ["No Doors", "No Front Doors", "No Rear Doors", "No Driver Door", "No Passenger Door"];
    let i: Int32 = 0;
    while i < ArraySize(ids) {
      let want: array<String>;
      if i == 0 { want = all; }
      else if i == 1 { want = ["door_fl", "door_fr"]; }
      else if i == 2 { want = ["door_bl", "door_br"]; }
      else if i == 3 { want = ["door_fl"]; }
      else { want = ["door_fr"]; }
      let rdesc: String = "Pull off: " + StrLower(labels[i]);
      let it: ref<NCC_MenuItem> = NCC_Bodywork.RemovalItem(veh, recordId, ids[i], labels[i], rdesc, NCC_CamPreset.Side, zones, want, saved);

      if IsDefined(it) && !(i == 1 && ArraySize(NCC_Bodywork.ZoneComps(veh, zones, ["door_bl", "door_br"])) == 0) {
        ArrayPush(root.children, it);
      }
      i += 1;
    }
    if ArraySize(root.children) == 1 && st.installed { return null; }
    return root;
  }

  public static func PanelRemovalOptions(
    veh: wref<VehicleObject>, recordId: String, panel: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const saved: script_ref<NCC_SavedCar>
  ) -> array<ref<NCC_MenuItem>> {
    let out: array<ref<NCC_MenuItem>>;
    let zones: array<NCC_ZoneEntry> = NCC_Bodywork.LoadZones(NCC_PartsEngine.ModelKey(recordId));
    let want: array<String> = [panel];
    let cam: NCC_CamPreset = Equals(panel, "hood") ? NCC_CamPreset.Hood : NCC_CamPreset.Rear;
    let lbl: String = Equals(panel, "hood") ? "Hood" : "Trunk";
    let st: ref<NCC_MenuItem> = NCC_Bodywork.RestoreItem(veh, panel + "_refit", "Refit Factory " + lbl, cam, zones, want, origs, saved);
    let rm: ref<NCC_MenuItem> = NCC_Bodywork.RemovalItem(veh, recordId, panel + "_none", "No " + lbl,
      Equals(panel, "hood") ? "Pull the hood for an exposed engine bay." : "Pull the trunk lid / decklid.", cam, zones, want, saved);
    if IsDefined(st) && (IsDefined(rm) || !st.installed) {
      ArrayPush(out, st);
      if IsDefined(rm) { ArrayPush(out, rm); }
    }
    return out;
  }

  public static func MatchMackinawTrim(items: array<ref<NCC_MenuItem>>, const origs: script_ref<array<NCC_OrigCompState>>) -> Void {
    let trim: NCC_OrigCompState;
    if !NCC_Bodywork.OrigOf(origs, "back_bunny", trim) || !trim.wasEnabled || trim.wasEmpty { return; }
    let guard: NCC_OrigCompState;
    if !NCC_Bodywork.OrigOf(origs, "bumper_f_01_b", guard) { return; }
    NCC_Bodywork.MatchGuardItems(items, guard);
  }

  private static func MatchGuardItems(items: array<ref<NCC_MenuItem>>, guard: NCC_OrigCompState) -> Void {
    for it in items {
      if IsDefined(it) {
        if Equals(it.kind, NCC_ItemKind.PartSwap) {
          let touched: Bool = false;
          let included: Bool = false;
          let factory: Bool = false;
          for p in it.patches {
            if Equals(p.compName, "back_bunny") { included = true; }
            if Equals(p.compName, "bumper_f_01_b") {
              touched = true;
              factory = p.restoreFactory || (!p.hideComp && NCC_PartsEngine.SameFactoryMesh(guard, p.meshPath));
            }
          }
          if touched && !included && (!factory || it.isStock) {
            let trim: NCC_PartPatch;
            trim.compName = "back_bunny";
            trim.meshIdx = -1;
            trim.hideComp = !factory;
            trim.restoreFactory = factory;
            ArrayPush(it.patches, trim);
          }
        }
        if ArraySize(it.children) > 0 { NCC_Bodywork.MatchGuardItems(it.children, guard); }
      }
    }
  }

  public static func BuildProBuildsMenu(
    veh: wref<VehicleObject>, recordId: String,
    const origs: script_ref<array<NCC_OrigCompState>>, const catalog: script_ref<array<NCC_CatalogLookEntry>>,
    const saved: script_ref<NCC_SavedCar>, wheelKits: ref<NCC_MenuItem>
  ) -> ref<NCC_MenuItem> {
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "factory_kits";
    root.label = "Factory Kits";
    root.sub = "Compatible exterior parts";
    root.desc = "Fit matching panels and accessories. The drivetrain, protection and weapon systems stay as fitted.";
    wheelKits.id = "factory_wheel_kits";
    wheelKits.kind = NCC_ItemKind.Submenu;
    wheelKits.label = "Factory Wheel Kits";
    wheelKits.camPreset = NCC_CamPreset.Wheels;
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = NCC_CamPreset.Overview;
    let o: array<NCC_OrigCompState> = Deref(origs);
    let cl: array<NCC_CatalogLookEntry> = Deref(catalog);
    let seen: array<String>;
    let li: Int32 = 0;
    while li < ArraySize(cl) {
      let look: NCC_CatalogLookEntry = cl[li];
      if true {
        let it: ref<NCC_MenuItem> = new NCC_MenuItem();
        let sig: String = "";
        let total: Int32 = 0;

        let wheelsOnly: Bool = true;

        let patrol: Bool = Equals(look.skinApp, "chevalier_emperor__basic_police");
        let refinish: Bool = patrol;
        let ci: Int32 = 0;
        while ci < ArraySize(look.compNames) {
          let cat: String = look.cats[ci];
          let nm: String = look.compNames[ci];
          let useIt: Bool = Equals(cat, "bumpers") || Equals(cat, "bonnet") || Equals(cat, "boot") || Equals(cat, "aero") || Equals(cat, "roof")
            || (Equals(cat, "wheels") && !NCC_PartsEngine.IsBrakePart(nm) && !StrContains(StrLower(nm), "stwheel"));
          let oc: NCC_OrigCompState;
          if useIt && NCC_Bodywork.OrigOf(origs, nm, oc)
            && (refinish
              ? (oc.wasEnabled && oc.chunkMask != 0ul
                && (Equals(look.meshApps[ci], "police_blue") || Equals(look.meshApps[ci], "police_white"))
                && NotEquals(oc.meshApp, StringToName(look.meshApps[ci])) && NCC_PartsEngine.SameFactoryMesh(oc, look.meshPaths[ci]))
              : !NCC_PartsEngine.SameFactoryMesh(oc, look.meshPaths[ci]))
            && !(Equals(cat, "wheels") && NCC_PartsEngine.IsWidebodyWheelMismatch(oc.meshPath, look.meshPaths[ci])) {
            let p: NCC_PartPatch;
            p.compName = nm;
            p.meshIdx = look.meshIdxs[ci];
            p.meshPath = look.meshPaths[ci];
            p.meshApp = look.meshApps[ci];
            if refinish { p.chunkMask = oc.chunkMask; }
            else if ci < ArraySize(look.masks) { p.chunkMask = look.masks[ci]; }
            ArrayPush(it.patches, p);
            if NotEquals(cat, "wheels") { wheelsOnly = false; }
            sig += nm + "=" + StrLower(look.meshPaths[ci]) + "|";
            if refinish { sig += look.meshApps[ci] + "|"; }
            total += NCC_Pricing.PartPrice(recordId, Equals(cat, "bonnet") ? "bonnet" : (Equals(cat, "boot") ? "boot" : cat), false);
          }
          ci += 1;
        }
        if ArraySize(it.patches) >= 2 && !NCC_PartsEngine.ArrayContainsStr(seen, sig) {
          ArrayPush(seen, sig);
          it.id = "pro_" + IntToString(li);
          it.label = look.lookLabel + (wheelsOnly ? " Wheels" : " Kit");
          it.sub = IntToString(ArraySize(it.patches)) + " parts  //  20% kit discount";
          it.desc = look.lookLabel + " exterior kit. Only compatible parts are fitted. Mechanical settings stay in place.";
          it.kind = NCC_ItemKind.PartSwap;
          it.camPreset = wheelsOnly ? NCC_CamPreset.Wheels : NCC_CamPreset.Overview;
          if patrol {
            it.desc = "Factory blue bumper and tailgate finish with a white hood.";
          }
          if wheelsOnly { it.desc = look.lookLabel + " factory wheel kit. Body panels stay in place."; }
          it.price = NCC_Pricing.Round50(Cast<Float>(total) * 0.8);
          it.ownedKey = "pro|" + sig;
          if wheelsOnly { ArrayPush(wheelKits.children, it); }
          else { ArrayPush(root.children, it); }
        }
      }
      li += 1;
    }

    let zones: array<NCC_ZoneEntry> = NCC_Bodywork.LoadZones(NCC_PartsEngine.ModelKey(recordId));
    let strip: ref<NCC_MenuItem> = NCC_Bodywork.RemovalItem(veh, recordId, "pro_stripped", "Strip Panels",
      "Doors, hood and trunk off: a bare-shell street build.", NCC_CamPreset.Overview, zones,
      ["door_fl", "door_fr", "door_bl", "door_br", "hood", "trunk"], saved);
    if IsDefined(strip) {
      strip.sub = "No doors, hood or trunk";
      ArrayPush(root.children, strip);
    } else if Equals(veh.GetCurrentAppearanceName(), n"thorton_mackinaw_nomad_burnt_01") {

      let hatch: NCC_OrigCompState;
      let path: String = NCC_PartsEngine.MeshPathOf(1453);
      if NCC_Bodywork.OrigOf(origs, "roof_hatch", hatch) && NCC_PartsEngine.SameFactoryMesh(hatch, path) {
        let cover: ref<NCC_MenuItem> = new NCC_MenuItem();
        cover.id = "pro_hatch";
        cover.label = "Salvage Roof Kit";
        cover.sub = "Nomad steel hatch";
        cover.desc = "Close the open roof on the bare Mackinaw shell with a bolted steel hatch.";
        cover.kind = NCC_ItemKind.PartSwap;
        cover.camPreset = NCC_CamPreset.Overview;
        cover.price = NCC_Pricing.Round50(250.0 * NCC_Pricing.VehicleTierMult(recordId));
        cover.ownedKey = NCC_Pricing.IsOwned(saved, "remove|pro_stripped") ? "remove|pro_stripped" : "pro|salvage_hatch";
        let patch: NCC_PartPatch;
        patch.compName = "roof_hatch";
        patch.meshIdx = 1453;
        patch.meshPath = path;
        patch.meshApp = "default";
        patch.chunkMask = 9223372036854775807ul;
        ArrayPush(cover.patches, patch);
        let hidden: Bool = false;
        cover.installed = Equals(NCC_PartsEngine.GetSavedPartPath(saved, "roof_hatch", hidden), path) && !hidden;
        ArrayPush(root.children, cover);
      }
    }
    return root;
  }
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_PaintRow {
  public let app: String;
  public let colour: String;
  public let group: String;
  public let finish: String;
  public let hex: String;
  public let factory: Bool;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public class NCC_ParsedPanel extends IScriptable {
  public let rows: array<NCC_PaintRow>;
  public let apps: array<String>;
}

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public struct NCC_ZoneEntry {
  public let compName: String;
  public let zone: String;
  public let isLight: Bool;
}
