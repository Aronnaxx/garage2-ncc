module Garage2NCC

import NightCityCustoms.*

// This stock sweeper has no NCC family catalog. Keep the definition scoped
// to the exact record, using only components and finishes from its own .app.
public class NccGarageAras extends NCC_VehicleSpec {
  public func Configure() -> Void {
    this.Id("v_kaukaz_z71_aras");
    this.Record(t"Vehicle.v_kaukaz_z71_aras");
    this.Name("Z71 Aras");
    this.Maker("Kaukaz");
    this.StructuralBases(["body_01"]);
  }

  public func ConfigureParts() -> Void {
    this.Slot("aras_shell", "bodywork", "Body finish", "Factory shell finishes", NCC_CamPreset.Side);
    this.Option("aras_distraction", "Distraction", "Alternate factory body finish", 1200);
    this.Paint("body_01", "distraction");
    this.Option("aras_standard", "Standard", "Standard body finish", 1200);
    this.Paint("body_01", "default");
    this.Slot("aras_sweeper", "bodywork", "Sweeping equipment", "Roller and intake", NCC_CamPreset.Front);
    this.Option("aras_no_roller", "Remove roller", "Keep the intake in place", 300);
    this.Hide("roller");
    this.Option("aras_clear", "Remove sweeper", "Remove the roller and intake assembly", 650);
    this.Hide("roller");
    this.Hide("vacuum");
    this.Hide("vacuum_shadow");
  }
}
