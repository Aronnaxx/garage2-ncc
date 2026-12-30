module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_BoltPaint {

  public static func IsSlot(comp: String) -> Bool {
    let c: array<String> = NCC_CrossParts.BoltOnComps();
    return NCC_PartsEngine.ArrayContainsStr(c, comp);
  }

  private static func Comp(veh: wref<VehicleObject>, comp: String) -> ref<IComponent> {
    if !IsDefined(veh) || Equals(comp, "") { return null; }
    let c: ref<IComponent> = veh.FindComponentByName(StringToName(comp));
    return NCC_PartsEngine.IsMeshComp(c) ? c : null;
  }

  private static func Drawn(veh: wref<VehicleObject>, comp: String) -> Bool {
    let c: ref<IComponent> = NCC_BoltPaint.Comp(veh, comp);
    return IsDefined(c) && c.IsEnabled() && NCC_PartsEngine.MeshCompHash(c) != 0ul;
  }

  private static func FirstDrawn(veh: wref<VehicleObject>, cands: array<String>) -> String {
    for c in cands { if NCC_BoltPaint.Drawn(veh, c) { return c; } }
    return "";
  }

  public static func ModelFor(veh: wref<VehicleObject>) -> Int32 {
    if !IsDefined(veh) { return -1; }
    let rec: String = NCC_PartsEngine.RecordIdOf(veh);
    let model: Int32 = NCC_CrossParts.BoltModelOf(rec);
    if model == 1 && NCC_BoltPaint.Drawn(veh, "body_02") { return 5; }
    if model == 0 {
      let lowRec: String = StrLower(rec);
      let app: String = StrLower(NameToString(veh.GetCurrentAppearanceName()));
      if StrContains(lowRec, "avenger") || StrBeginsWith(app, "quadra_type66_vtech") { return NCC_CrossParts.BoltModelIndex("quadra_type66_vtech"); }
      if StrContains(lowRec, "nomad") || StrBeginsWith(app, "quadra_type66_nomad") { return NCC_CrossParts.BoltModelIndex("quadra_type66_nomad"); }
    }
    return model;
  }

  public static func HostOf(veh: wref<VehicleObject>, comp: String) -> String {
    if Equals(comp, "ncc_conv_bed_frame") { return "body_01"; }
    if Equals(comp, "ncc_conv_armor_fl") { return "door_fl_a"; }
    if Equals(comp, "ncc_conv_armor_fr") { return "door_fr_a"; }
    if Equals(comp, "ncc_conv_bed") { return "trunk_a"; }
    let model: Int32 = NCC_BoltPaint.ModelFor(veh);
    let body: String = NCC_BoltPaint.FirstDrawn(veh, ["body_01", "body_01_a", "body_a", "body", "body_02"]);
    if model == 5 { body = "body_02"; }
    if StrBeginsWith(comp, "ncc_flare") { return body; }
    if Equals(comp, "ncc_bike_bars") {
      return NCC_BoltPaint.FirstDrawn(veh, ["v_sportbike1_yaiba_kusanagi__ext01_body_011080", "v_sportbike3_brennan_apollo__ext01_body_a_01", "body_01", "body_a_01", "body"]);
    }
    if Equals(comp, "ncc_lip_f_std") { return "bumper_f_02"; }
    if Equals(comp, "ncc_lip_f") {
      if model == 0 && NCC_BoltPaint.Drawn(veh, "bumper_f_deathrace_03") { return "bumper_f_deathrace_03"; }
      let bump: String = NCC_BoltPaint.FirstDrawn(veh, ["bumper_f_01", "bumper_f_a", "bumper_f", "bumper_f_02", "bumper_f_a_01",
                                                         "bumper_front", "bumper_f_01_a", "bumper_a_01", "bumper_01"]);
      return Equals(bump, "") ? body : bump;
    }
    if Equals(comp, "ncc_spoiler_duck") {
      let trunk: String = NCC_BoltPaint.FirstDrawn(veh, ["trunk_a", "trunk_01", "trunk", "trunk_01_a", "trunk_a_01", "trunk_b"]);
      return Equals(trunk, "") ? body : trunk;
    }
    return body;
  }

  public static func HostApp(veh: wref<VehicleObject>, comp: String) -> String {
    let h: ref<IComponent> = NCC_BoltPaint.Comp(veh, NCC_BoltPaint.HostOf(veh, comp));
    if !IsDefined(h) { return ""; }
    let n: CName = NCC_PartsEngine.MeshCompApp(h);
    return IsNameValid(n) ? NameToString(n) : "";
  }

  public static func Usable(h: Uint64, app: String) -> Bool {
    if Equals(app, "") || h == 0ul { return false; }
    if StrBeginsWith(app, "ncc_") { return NCC_Palette.BoltOnCovers(h); }
    return true;
  }

  public static func SyncList(veh: wref<VehicleObject>, comps: array<String>) -> Int32 {
    let n: Int32 = 0;
    for c in comps {
      let mc: ref<IComponent> = NCC_BoltPaint.Comp(veh, c);
      if IsDefined(mc) && mc.IsEnabled() {
        let app: String = NCC_BoltPaint.HostApp(veh, c);
        let cur: CName = NCC_PartsEngine.MeshCompApp(mc);
        if NCC_BoltPaint.Usable(NCC_PartsEngine.MeshCompHash(mc), app) && !Equals(NameToString(cur), app) {
          if NCC_Bodywork.ApplyPaintToComp(veh, c, app) { n += 1; }
        }
      }
    }
    return n;
  }

  public static func FitApp(veh: wref<VehicleObject>, const car: script_ref<NCC_SavedCar>, p: NCC_PartPatch) -> String {
    if p.hideComp || p.meshIdx < 300000 || Equals(p.meshPath, "") || !NCC_BoltPaint.IsSlot(p.compName) { return p.meshApp; }
    let h: Uint64 = ResRef.GetHash(ResRef.FromString(p.meshPath));
    let own: String = NCC_Bodywork.SavedPaintOf(car, p.compName);
    if NCC_BoltPaint.Usable(h, own) { return own; }
    let host: String = NCC_BoltPaint.HostApp(veh, p.compName);
    if NCC_BoltPaint.Usable(h, host) { return host; }
    return p.meshApp;
  }

  public static func StockApp(veh: wref<VehicleObject>, comp: String, dflt: String) -> String {
    if !NCC_BoltPaint.IsSlot(comp) { return dflt; }
    let host: String = NCC_BoltPaint.HostApp(veh, comp);
    return Equals(host, "") ? dflt : host;
  }

  public static func PaintableSlots(veh: wref<VehicleObject>) -> array<String> {
    let out: array<String>;
    let model: Int32 = NCC_BoltPaint.ModelFor(veh);
    let comps: array<String> = NCC_CrossParts.BoltOnComps();
    let i: Int32 = 0;
    while i < ArraySize(comps) {
      let c: String = comps[i];
      let mc: ref<IComponent> = NCC_BoltPaint.Comp(veh, c);
      if IsDefined(mc) {
        let h: Uint64 = NCC_PartsEngine.MeshCompHash(mc);
        if h == 0ul && model >= 0 {
          let path: String = NCC_CrossParts.BoltOnPath(model * 100 + i);
          if NotEquals(path, "") { h = ResRef.GetHash(ResRef.FromString(path)); }
        }
        if NCC_Palette.BoltOnCovers(h) { ArrayPush(out, c); }
      }
      i += 1;
    }
    return out;
  }

  public static func BuildZone(veh: wref<VehicleObject>, recordId: String, const saved: script_ref<NCC_SavedCar>) -> ref<NCC_MenuItem> {
    let comps: array<String> = NCC_BoltPaint.PaintableSlots(veh);
    if ArraySize(comps) == 0 { return null; }
    let rows: array<NCC_PaintRow> = NCC_Bodywork.ParsePaintRows(NCC_Palette.Rows());
    if ArraySize(rows) == 0 { return null; }
    let cam: NCC_CamPreset = NCC_CamPreset.Overview;
    let root: ref<NCC_MenuItem> = new NCC_MenuItem();
    root.id = "paint_boltons";
    root.label = "Bolt-On Kits";
    root.sub = IntToString(ArraySize(rows)) + " paints  //  " + IntToString(ArraySize(comps)) + " kit part" + (ArraySize(comps) == 1 ? "" : "s");
    root.desc = "Paint flares, splitters, spoilers and armour in their own colour. Unpainted kits follow the panel they sit on.";
    root.kind = NCC_ItemKind.Submenu;
    root.camPreset = cam;

    let st: ref<NCC_MenuItem> = new NCC_MenuItem();
    st.id = "paint_boltons_factory";
    st.label = "Match Car";
    st.sub = "Kits follow their panels";
    st.desc = "Drop the kit colour: every kit part takes the paint of the panel it is bolted to, now and after a respray.";
    st.kind = NCC_ItemKind.PartPaint;
    st.camPreset = cam;
    st.isStock = true;
    let anyOwn: Bool = false;
    for c in comps {
      let p: NCC_PartPatch;
      p.compName = c;
      p.meshIdx = -1;
      p.meshApp = NCC_BoltPaint.StockApp(veh, c, "default");
      ArrayPush(st.patches, p);
      if NotEquals(NCC_Bodywork.SavedPaintOf(saved, c), "") { anyOwn = true; }
    }
    st.installed = !anyOwn;
    ArrayPush(root.children, st);

    let go: array<String> = NCC_Bodywork.GroupOrder();
    let g: Int32 = 0;
    while g < ArraySize(go) {
      let grp: String = go[g];
      let tab: ref<NCC_MenuItem> = new NCC_MenuItem();
      tab.id = "paint_boltons_tab_" + IntToString(g + 1);
      tab.label = grp;
      tab.kind = NCC_ItemKind.Submenu;
      tab.camPreset = cam;
      let r: Int32 = 0;
      while r < ArraySize(rows) {
        let row: NCC_PaintRow = rows[r];
        if Equals(row.group, grp) {
          let opt: ref<NCC_MenuItem> = new NCC_MenuItem();
          opt.id = "paint_boltons_" + row.app;
          opt.label = row.colour + "  " + row.finish;
          opt.sub = "#" + StrUpper(row.hex) + "  //  " + row.app;
          opt.desc = row.finish + " " + row.colour + " on the bolt-on kits only. Live preview; Back to cancel.";
          opt.badge = row.finish;
          opt.kind = NCC_ItemKind.PartPaint;
          opt.camPreset = cam;
          opt.price = NCC_Bodywork.PaintPrice(recordId, row.finish, 0.25);
          opt.ownedKey = "paint|boltons|" + row.app;
          let allHave: Bool = true;
          for c2 in comps {
            let pp: NCC_PartPatch;
            pp.compName = c2;
            pp.meshIdx = -1;
            pp.meshApp = row.app;
            ArrayPush(opt.patches, pp);
            if !Equals(NCC_Bodywork.SavedPaintOf(saved, c2), row.app) { allHave = false; }
          }
          opt.installed = allHave;
          ArrayPush(tab.children, opt);
        }
        r += 1;
      }
      if ArraySize(tab.children) > 0 {
        tab.sub = IntToString(ArraySize(tab.children)) + " colours";
        tab.desc = grp + " paints for the bolt-on kits.";
        ArrayPush(root.children, tab);
      }
      g += 1;
    }
    return root;
  }

}
