module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_EngineLookData {

  public static func CoversHash(h: Uint64) -> Bool {
    switch h {
      case 14577543473801154ul:
      case 403485201864859137ul:
      case 987368239196675179ul:
      case 1191634893124111955ul:
      case 1621662213608927047ul:
      case 1754475860683675958ul:
      case 2151599324389629286ul:
      case 2475854962807628140ul:
      case 2640452917581420370ul:
      case 2843519054426247182ul:
      case 3061933033431533178ul:
      case 3554366712600588680ul:
      case 3687712898367196364ul:
      case 4406611778252544018ul:
      case 6165144643275138306ul:
      case 6303357320097621843ul:
      case 7107172242261002424ul:
      case 7224325915968294861ul:
      case 7278066701747671580ul:
      case 7406048418368252497ul:
      case 7572759043198427641ul:
      case 8712050049393280400ul:
      case 10114267518793662443ul:
      case 10523444768888017843ul:
      case 10603096796960292414ul:
      case 10669674748171339977ul:
      case 10841492156251413717ul:
      case 11398046085536690382ul:
      case 11602156612739925118ul:
      case 12197297230260279233ul:
      case 12276371630459188214ul:
      case 12884896082645604498ul:
      case 13443628600652230659ul:
      case 13616857752277831634ul:
      case 13874799850498956653ul:
      case 14227913101481344982ul:
      case 14469416435611055756ul:
      case 14522820388203317614ul:
      case 14860030888045072185ul:
      case 14907154508596425227ul:
      case 15649387170635882093ul:
      case 15940943519808435802ul:
      case 17966372994033200223ul:
        return true;
      default:
        return false;
    }
  }

  public static func ExactApps(h: Uint64) -> String {
    switch h {
      case 14577543473801154ul: return "poor_01";
      case 403485201864859137ul: return "default";
      case 987368239196675179ul: return "default";
      case 1191634893124111955ul: return "default;player";
      case 1621662213608927047ul: return "default";
      case 1754475860683675958ul: return "urban_01";
      case 2151599324389629286ul: return "default";
      case 2475854962807628140ul: return "default";
      case 2640452917581420370ul: return "default";
      case 2843519054426247182ul: return "default";
      case 3061933033431533178ul: return "default;mox_01";
      case 3554366712600588680ul: return "default";
      case 3687712898367196364ul: return "default";
      case 4406611778252544018ul: return "engine_poor_01";
      case 6165144643275138306ul: return "suburban_01";
      case 6303357320097621843ul: return "default";
      case 7107172242261002424ul: return "default";
      case 7224325915968294861ul: return "default";
      case 7278066701747671580ul: return "avenger_03";
      case 7406048418368252497ul: return "urban_01";
      case 7572759043198427641ul: return "default";
      case 8712050049393280400ul: return "default;poor_01";
      case 10114267518793662443ul: return "default";
      case 10523444768888017843ul: return "default";
      case 10603096796960292414ul: return "default";
      case 10669674748171339977ul: return "default";
      case 10841492156251413717ul: return "default";
      case 11398046085536690382ul: return "default";
      case 11602156612739925118ul: return "default";
      case 12197297230260279233ul: return "default";
      case 12276371630459188214ul: return "default;q000";
      case 12884896082645604498ul: return "default";
      case 13443628600652230659ul: return "premium_07";
      case 13616857752277831634ul: return "default";
      case 13874799850498956653ul: return "default";
      case 14227913101481344982ul: return "default";
      case 14469416435611055756ul: return "default";
      case 14522820388203317614ul: return "engine_poor";
      case 14860030888045072185ul: return "default";
      case 14907154508596425227ul: return "default";
      case 15649387170635882093ul: return "poor_01";
      case 15940943519808435802ul: return "default";
      case 17966372994033200223ul: return "default";
      default: return "";
    }
  }

  public static func Levels(h: Uint64) -> String {
    switch h {
      case 14577543473801154ul: return "worn;clean;show";
      case 403485201864859137ul: return "worn;clean;show";
      case 987368239196675179ul: return "worn;clean;show";
      case 1191634893124111955ul: return "worn;clean;show";
      case 1621662213608927047ul: return "worn;clean";
      case 1754475860683675958ul: return "worn;clean;show";
      case 2151599324389629286ul: return "worn;clean;show";
      case 2475854962807628140ul: return "worn;clean;show";
      case 2640452917581420370ul: return "worn;clean;show";
      case 2843519054426247182ul: return "worn;clean";
      case 3061933033431533178ul: return "worn;clean;show";
      case 3554366712600588680ul: return "worn;clean";
      case 3687712898367196364ul: return "worn;clean";
      case 4406611778252544018ul: return "worn;clean";
      case 6165144643275138306ul: return "worn;clean;show";
      case 6303357320097621843ul: return "worn;clean;show";
      case 7107172242261002424ul: return "worn;clean";
      case 7224325915968294861ul: return "worn;clean;show";
      case 7278066701747671580ul: return "worn;clean;show";
      case 7406048418368252497ul: return "show";
      case 7572759043198427641ul: return "worn;clean";
      case 8712050049393280400ul: return "worn;clean;show";
      case 10114267518793662443ul: return "worn;clean;show";
      case 10523444768888017843ul: return "worn;clean;show";
      case 10603096796960292414ul: return "worn;clean;show";
      case 10669674748171339977ul: return "worn;clean;show";
      case 10841492156251413717ul: return "worn;clean;show";
      case 11398046085536690382ul: return "worn;clean;show";
      case 11602156612739925118ul: return "worn;clean;show";
      case 12197297230260279233ul: return "worn;clean;show";
      case 12276371630459188214ul: return "worn;clean";
      case 12884896082645604498ul: return "worn;clean;show";
      case 13443628600652230659ul: return "worn;show";
      case 13616857752277831634ul: return "worn;clean;show";
      case 13874799850498956653ul: return "worn;clean";
      case 14227913101481344982ul: return "worn;clean;show";
      case 14469416435611055756ul: return "worn;clean;show";
      case 14522820388203317614ul: return "worn;clean;show";
      case 14860030888045072185ul: return "worn;clean;show";
      case 14907154508596425227ul: return "worn;clean";
      case 15649387170635882093ul: return "worn;clean;show";
      case 15940943519808435802ul: return "worn;clean";
      case 17966372994033200223ul: return "worn;show";
      default: return "";
    }
  }

  public static func VariantApps(h: Uint64) -> String {
    switch h {
      case 14577543473801154ul: return "default:worn,clean,show;q000:worn,clean,show";
      case 403485201864859137ul: return "wraiths_01:worn,clean,show";
      case 1754475860683675958ul: return "default:worn,clean,show;poor_01:worn,clean,show;suburban_01:worn,clean,show";
      case 2475854962807628140ul: return "engine_dirty:worn,clean,show";
      case 2640452917581420370ul: return "wraiths_01:worn,clean,show";
      case 3687712898367196364ul: return "dusty:worn,clean";
      case 4406611778252544018ul: return "default:worn,clean;engine_clean_01:clean";
      case 6165144643275138306ul: return "default:worn,clean,show;poor_01:worn,clean,show;urban_01:worn,clean,show";
      case 7278066701747671580ul: return "avenger_01:worn,clean,show;avenger_02:worn,clean,show;avenger_04:worn,clean,show;avenger_05:worn,clean,show;avenger_06:worn,clean,show;default:worn,clean,show";
      case 7406048418368252497ul: return "poor_01:show;suburban_01:show";
      case 10114267518793662443ul: return "aldecados_01:worn,clean,show";
      case 10841492156251413717ul: return "engine_dirty:worn,clean,show";
      case 12884896082645604498ul: return "wraiths_01:worn,clean,show";
      case 13443628600652230659ul: return "default:worn,clean,show;premium_01:worn,show;premium_02:worn,show;premium_03:worn,show;premium_04:worn,show;premium_05:worn,show";
      case 13616857752277831634ul: return "aldecados:worn,clean,show";
      case 13874799850498956653ul: return "dusty_01:worn,clean";
      case 14227913101481344982ul: return "bandit_02:worn,clean,show";
      case 14522820388203317614ul: return "engine_01:worn,clean,show";
      case 14907154508596425227ul: return "poor_01:worn,clean,show";
      case 15649387170635882093ul: return "default:worn,clean,show;poor_02:worn,clean,show;suburban_01:worn,clean,show;urban_01:worn,clean,show";
      case 17966372994033200223ul: return "black_red:worn,show;carbon_fiber:worn,show";
      default: return "";
    }
  }

  public static func BrakeApps(h: Uint64) -> String {
    switch h {
      case 96515889812489443ul: return "red_brakes";
      case 700603858808418454ul: return "yellow_brakes";
      case 2234386564532995334ul: return "blue_brakes;red_brakes;yellow_brakes";
      case 2637296069357024634ul: return "blue_brakes;red_brakes";
      case 2786529001941718609ul: return "red_brakes";
      case 3192141020713945845ul: return "blue_brakes;red_brakes";
      case 3488165098442990532ul: return "red_brakes;yellow_brakes";
      case 3726770936219061387ul: return "red_brakes;yellow_brakes";
      case 4724909709855380422ul: return "yellow_brakes";
      case 7982682002467088798ul: return "blue_brakes;yellow_brakes";
      case 9733616995378238678ul: return "red_brakes";
      case 11027997224332173974ul: return "red_brakes";
      case 12435196046567395836ul: return "red_brakes;yellow_brakes";
      case 12623772379936203856ul: return "red_brakes;yellow_brakes";
      case 13851673456599794281ul: return "blue_brakes;yellow_brakes";
      case 15965554623624442649ul: return "red_brakes;yellow_brakes";
      default: return "";
    }
  }
}
