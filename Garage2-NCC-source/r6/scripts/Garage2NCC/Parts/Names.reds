module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_Names {

  public static func IsRaw(s: String) -> Bool {
    if StrLen(s) == 0 { return false; }
    if StrContains(s, "_") { return true; }
    return Equals(s, StrLower(s)) && !StrContains(s, " ") && StrLen(s) > 2;
  }

  private static func Word(low: String) -> String {
    switch low {
      case "f": return "Front";
      case "b": return "Rear";
      case "bck": return "Rear";
      case "back": return "Rear";
      case "fl": return "Front Left";
      case "fr": return "Front Right";
      case "bl": return "Rear Left";
      case "rl": return "Rear Left";
      case "br": return "Rear Right";
      case "rr": return "Rear Right";
      case "l": return "Left";
      case "r": return "Right";
      case "int": return "Interior";
      case "ext": return "";
      case "ext01": return "";
      case "int01": return "Interior";
      case "player": return "";
      case "basic": return "";
      case "default": return "Factory";
      case "a": return "";
      case "mesh": return "";
      case "aldecados": return "Aldecaldos";
      case "aldecaldos": return "Aldecaldos";
      case "6th": return "6th Street";
      case "tygerclaws": return "Tyger Claws";
      case "tygerclaw": return "Tyger Claws";
      case "valentinos": return "Valentinos";
      case "maelstrom": return "Maelstrom";
      case "militech": return "Militech";
      case "arasaka": return "Arasaka";
      case "kangtao": return "Kang Tao";
      case "ncpd": return "NCPD";
      case "nusa": return "NUSA";
      case "kb": return "KB";
      case "av": return "AV";
      case "led": return "LED";
      case "hud": return "HUD";
      case "vtech": return "V-Tech";
      case "deathrace": return "Deathrace";
      case "steering": return "Steering";
      case "trim": return "Trim";
      case "bonnet": return "Hood";
      case "spoiler": return "Spoiler";
      case "cage": return "Roll Cage";
      case "rollcage": return "Roll Cage";
      case "attachment": return "";
      case "attachments": return "";
      case "lights": return "Lights";
      case "light": return "Light";
      case "plate": return "Plate";
      case "plates": return "Plates";
      case "sticker": return "Decal";
      case "stickers": return "Decals";
      case "window": return "Window";
      case "windows": return "Windows";
      case "shadow": return "";
      default: return "";
    }
  }

  private static func IsPos(w: String) -> Bool {
    return Equals(w, "Front") || Equals(w, "Rear") || Equals(w, "Left") || Equals(w, "Right") || Equals(w, "Front Left")
      || Equals(w, "Front Right") || Equals(w, "Rear Left") || Equals(w, "Rear Right");
  }

  private static func IsNumber(t: String) -> Bool {
    let d: String = "0123456789";
    let i: Int32 = 0;
    while i < StrLen(t) { if !StrContains(d, StrMid(t, i, 1)) { return false; } i += 1; }
    return StrLen(t) > 0;
  }

  public static func Pretty(raw: String) -> String {
    if !NCC_Names.IsRaw(raw) { return raw; }
    let pos: array<String>;
    let words: array<String>;
    let num: String = "";
    for t in StrSplit(StrReplaceAll(StrReplaceAll(raw, "-", "_"), " ", "_"), "_") {
      let low: String = StrLower(t);
      if StrLen(low) > 0 {
        if NCC_Names.IsNumber(low) {
          let v: Int32 = StringToInt(low, 0);
          if v > 1 { num = IntToString(v); }
        } else {
          let w: String = NCC_Names.Word(low);
          let skip: Bool = false;
          if Equals(w, "") {
            skip = Equals(low, "a") || Equals(low, "ext") || Equals(low, "ext01") || Equals(low, "player") || Equals(low, "basic")
              || Equals(low, "mesh") || Equals(low, "attachment") || Equals(low, "attachments") || Equals(low, "shadow");
            w = StrUpper(StrLeft(low, 1)) + StrRight(low, StrLen(low) - 1);
          }
          if !skip {
            if NCC_Names.IsPos(w) { if !ArrayContains(pos, w) { ArrayPush(pos, w); } } else { ArrayPush(words, w); }
          }
        }
      }
    }
    let out: String = "";
    for p in pos { out += (StrLen(out) > 0 ? " " : "") + p; }
    for w in words { out += (StrLen(out) > 0 ? " " : "") + w; }
    if NotEquals(num, "") { out += (StrLen(out) > 0 ? " " : "") + num; }
    return StrLen(out) > 0 ? out : raw;
  }

  public static func Tidy(items: array<ref<NCC_MenuItem>>) -> Void {
    NCC_Names.TidyLevel(items);
    NCC_Names.Unique(items);
  }

  private static func Unique(items: array<ref<NCC_MenuItem>>) -> Void {
    let seen: array<String>;
    let counts: array<Int32>;
    for it in items {
      if IsDefined(it) && StrLen(it.label) > 0 {
        let i: Int32 = 0;
        let found: Int32 = -1;
        while i < ArraySize(seen) { if Equals(seen[i], it.label) { found = i; } i += 1; }
        if found < 0 {
          ArrayPush(seen, it.label);
          ArrayPush(counts, 1);
        } else {
          counts[found] += 1;
          let letters: array<String> = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P"];
          let n: Int32 = counts[found];
          it.label = it.label + " " + (n <= ArraySize(letters) ? letters[n - 1] : IntToString(n));
        }
      }
      if IsDefined(it) && ArraySize(it.children) > 0 { NCC_Names.Unique(it.children); }
    }
  }

  private static func TidyLevel(items: array<ref<NCC_MenuItem>>) -> Void {
    for it in items {
      if IsDefined(it) {
        if NCC_Names.IsRaw(it.label) { it.label = NCC_Names.Pretty(it.label); }
        if NCC_Names.IsRaw(it.sub) && !StrContains(it.sub, " ") { it.sub = NCC_Names.Pretty(it.sub); }
        if ArraySize(it.children) > 0 { NCC_Names.TidyLevel(it.children); }
      }
    }
  }
}
