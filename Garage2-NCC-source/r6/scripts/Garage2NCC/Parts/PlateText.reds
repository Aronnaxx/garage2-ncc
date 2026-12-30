module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_PlateText {
  public static func MaxLen() -> Int32 = 8
  public static func MeshIdx() -> Int32 = 800003
  public static func MeshPath() -> String = "ethan\\nccplates\\ncc_plate_text.mesh"
  public static func ItemId() -> String = "plates_text"
  public static func BgComp(plate: String) -> String = "ncc_pt_" + plate + "_bg"
  public static func CharComp(plate: String, i: Int32) -> String = "ncc_pt_" + plate + "_" + IntToString(i)

  public static func HasSlots(veh: wref<VehicleObject>, plate: String) -> Bool {
    return IsDefined(veh) && IsDefined(veh.FindComponentByName(StringToName(NCC_PlateText.BgComp(plate))));
  }

  public static func IsChar(ch: String) -> Bool {
    return StrLen(ch) == 1 && StrFindFirst("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-", ch) >= 0;
  }

  public static func Clean(raw: String) -> String {
    let up: String = StrUpper(raw);
    let out: String = "";
    let i: Int32 = 0;
    while i < StrLen(up) && StrLen(out) < NCC_PlateText.MaxLen() {
      let ch: String = StrMid(up, i, 1);
      if NCC_PlateText.IsChar(ch) || (Equals(ch, " ") && StrLen(out) > 0) { out += ch; }
      i += 1;
    }
    while StrLen(out) > 0 && Equals(StrMid(out, StrLen(out) - 1, 1), " ") { out = StrMid(out, 0, StrLen(out) - 1); }
    return out;
  }

  public static func AppOf(ch: String) -> String {
    if Equals(ch, "-") { return "c_dash"; }
    return "c_" + StrLower(ch);
  }
  public static func CharOfApp(app: String) -> String {
    if Equals(app, "c_dash") { return "-"; }
    if StrLen(app) == 3 && StrBeginsWith(app, "c_") { return StrUpper(StrMid(app, 2, 1)); }
    return "";
  }

  public static func HidePatch(comp: String) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = comp;
    p.meshIdx = -1;
    p.meshPath = "";
    p.hideComp = true;
    return p;
  }
  private static func PartPatch(comp: String, app: String) -> NCC_PartPatch {
    let p: NCC_PartPatch;
    p.compName = comp;
    p.meshIdx = NCC_PlateText.MeshIdx();
    p.meshPath = NCC_PlateText.MeshPath();
    p.meshApp = app;
    p.chunkMask = 2ul;
    return p;
  }

  public static func HidePatches(veh: wref<VehicleObject>, const plates: script_ref<array<String>>) -> array<NCC_PartPatch> {
    let out: array<NCC_PartPatch>;
    let ps: array<String> = Deref(plates);
    let k: Int32 = 0;
    while k < ArraySize(ps) {
      let plate: String = ps[k];
      if NCC_PlateText.HasSlots(veh, plate) {
        ArrayPush(out, NCC_PlateText.HidePatch(NCC_PlateText.BgComp(plate)));
        let i: Int32 = 0;
        while i < NCC_PlateText.MaxLen() {
          ArrayPush(out, NCC_PlateText.HidePatch(NCC_PlateText.CharComp(plate, i)));
          i += 1;
        }
      }
      k += 1;
    }
    return out;
  }

  public static func Patches(veh: wref<VehicleObject>, const plates: script_ref<array<String>>, text: String) -> array<NCC_PartPatch> {
    let out: array<NCC_PartPatch>;
    let t: String = NCC_PlateText.Clean(text);
    if StrLen(t) == 0 { return out; }
    let start: Int32 = (NCC_PlateText.MaxLen() - StrLen(t)) / 2;
    let ps: array<String> = Deref(plates);
    let k: Int32 = 0;
    while k < ArraySize(ps) {
      let plate: String = ps[k];
      if NCC_PlateText.HasSlots(veh, plate) {
        let mi: Int32 = NCC_Bodywork.PlateMeshIdx(NCC_Bodywork.MeshHashOf(veh, plate));
        if mi == 1 || mi == 2 {
          let fp: NCC_PartPatch;
          fp.compName = plate;
          fp.meshIdx = 800000;
          fp.meshPath = NCC_Bodywork.PlateMeshPath(0);
          fp.meshApp = "default";
          ArrayPush(out, fp);
        }
        ArrayPush(out, NCC_PlateText.PartPatch(NCC_PlateText.BgComp(plate), "bg"));
        let i: Int32 = 0;
        while i < NCC_PlateText.MaxLen() {
          let ch: String = (i >= start && i < start + StrLen(t)) ? StrMid(t, i - start, 1) : " ";
          if NCC_PlateText.IsChar(ch) {
            ArrayPush(out, NCC_PlateText.PartPatch(NCC_PlateText.CharComp(plate, i), NCC_PlateText.AppOf(ch)));
          } else {
            ArrayPush(out, NCC_PlateText.HidePatch(NCC_PlateText.CharComp(plate, i)));
          }
          i += 1;
        }
      }
      k += 1;
    }
    return out;
  }

  public static func SavedText(const car: script_ref<NCC_SavedCar>, plate: String) -> String {
    let parts: array<NCC_SavedPart> = Deref(car).parts;
    let bg: CName = StringToName(NCC_PlateText.BgComp(plate));
    let has: Bool = false;
    let chars: array<String>;
    let i: Int32 = 0;
    while i < NCC_PlateText.MaxLen() { ArrayPush(chars, " "); i += 1; }
    let k: Int32 = 0;
    while k < ArraySize(parts) {
      let sp: NCC_SavedPart = parts[k];
      if !sp.hideComp && sp.meshIdx == NCC_PlateText.MeshIdx() {
        if Equals(sp.compName, bg) {
          has = true;
        } else {
          let j: Int32 = 0;
          while j < NCC_PlateText.MaxLen() {
            if Equals(sp.compName, StringToName(NCC_PlateText.CharComp(plate, j))) { chars[j] = NCC_PlateText.CharOfApp(NameToString(sp.meshApp)); }
            j += 1;
          }
        }
      }
      k += 1;
    }
    if !has { return ""; }
    let out: String = "";
    for c in chars { out += (Equals(c, "") ? " " : c); }
    return NCC_PlateText.Clean(out);
  }

  public static func PlatesOf(veh: wref<VehicleObject>, const comps: script_ref<array<String>>) -> array<String> {
    let out: array<String>;
    let cs: array<String> = Deref(comps);
    let i: Int32 = 0;
    while i < ArraySize(cs) {
      let c: String = cs[i];
      if NCC_PlateText.HasSlots(veh, c) { ArrayPush(out, c); }
      i += 1;
    }
    return out;
  }

  public static func SubFor(text: String) -> String {
    return Equals(text, "") ? "Type up to 8 characters" : ("Fitted: " + text);
  }

  public static func BuildItems(veh: wref<VehicleObject>, recordId: String, const comps: script_ref<array<String>>,
                                const saved: script_ref<NCC_SavedCar>) -> array<ref<NCC_MenuItem>> {
    let out: array<ref<NCC_MenuItem>>;
    let plates: array<String> = NCC_PlateText.PlatesOf(veh, comps);
    if ArraySize(plates) == 0 { return out; }
    let cur: String = NCC_PlateText.SavedText(saved, plates[0]);
    let it: ref<NCC_MenuItem> = new NCC_MenuItem();
    it.id = NCC_PlateText.ItemId();
    it.label = "Custom Text";
    it.sub = NCC_PlateText.SubFor(cur);
    it.desc = "Your own text on a holo plate, on every plate of the car. Press ENTER, type (letters, digits, space, dash), ENTER fits it, ESC cancels.";
    it.kind = NCC_ItemKind.PartSwap;
    it.camPreset = NCC_CamPreset.Rear;
    it.price = NCC_Pricing.Round50(1200.0 * NCC_Pricing.VehicleTierMult(recordId));
    it.installed = NotEquals(cur, "");
    if it.installed {
      it.patches = NCC_PlateText.Patches(veh, plates, cur);
      it.ownedKey = "platetext|" + cur;
    }
    ArrayPush(out, it);
    let none: ref<NCC_MenuItem> = new NCC_MenuItem();
    none.id = "plates_text_none";
    none.label = "No Custom Text";
    none.sub = "The plate's own print";
    none.desc = "Take the custom text off.";
    none.kind = NCC_ItemKind.PartSwap;
    none.camPreset = NCC_CamPreset.Rear;

    none.isStock = false;
    none.ownedKey = "platetext|none";
    none.installed = Equals(cur, "");
    none.patches = NCC_PlateText.HidePatches(veh, plates);
    ArrayPush(out, none);
    return out;
  }
}
