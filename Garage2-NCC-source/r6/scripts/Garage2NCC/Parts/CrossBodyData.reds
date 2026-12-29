module GarageVehicleParts

@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))
public abstract class NCC_CrossBodyData {
  public static func MeshPath(id: Int32) -> String {
    switch id {
      case 0: return "base\\vehicles\\standard\\v_standard2_thorton_colby\\entities\\meshes\\v_standard2_thorton_colby__ext01_hood_01.mesh";
      case 1: return "base\\vehicles\\standard\\v_standard2_archer_quartz_nomad\\entities\\meshes\\v_standard2_archer_quartz_nomad__ext01_door_fl_01.mesh";
      case 2: return "base\\vehicles\\standard\\v_standard2_archer_quartz_nomad\\entities\\meshes\\v_standard2_archer_quartz_nomad__ext01_door_fr_01.mesh";
      case 3: return "base\\vehicles\\standard\\v_standard25_thorton_colby_pickup\\entities\\meshes\\v_standard25_thorton_colby_pickup__ext01_hood_01.mesh";
      default: return "";
    }
  }

  public static func Offset(id: Int32) -> String {
    switch id {
      case 0: return "0,0,-23";
      case 3: return "0,0,23";
      default: return "0,0,0";
    }
  }

  public static func Rows(modelKey: String) -> array<String> {
    let r: array<String>;
    switch modelKey {
      case "v_standard25_thorton_colby":
        ArrayPush(r, "bonnet|hood_a|13563033244239333438|ext01_hood_valentino_01,v_standard2_thorton_colby_kurtz_hood_scoop_01|0|Thorton Colby Hood|Thorton Colby|A|0,0,0|0,0,-23");
        ArrayPush(r, "bonnet|hood_a|14286312879792231357|v_standard2_thorton_colby_kurtz_hood_scoop_01|0|Thorton Colby Hood|Thorton Colby|A|0,0,0|0,0,-23");
        break;
      case "v_standard2_archer_bandit":
        ArrayPush(r, "door_fl|door_fl_a|836591123159101912|door_fl__sticker_01|1|Nomad Front Left Door|Archer Quartz Nomad|A|0,0,0|0,0,0");
        ArrayPush(r, "door_fr|door_fr_a|4985515586789120578|door_fr_sticker_01|2|Nomad Front Right Door|Archer Quartz Nomad|A|0,0,0|0,0,0");
        break;
      case "v_standard2_thorton_colby":
        ArrayPush(r, "bonnet|hood_a|1260481362343487942|sticker_valentinos_01|3|Thorton Colby Pickup Hood|Thorton Colby Pickup|A|0,0,0|0,0,23");
        break;
      default: break;
    }
    return r;
  }
}
