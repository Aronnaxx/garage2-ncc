"""Vehicle Core boxes in metres. Angles and lenses come from Garage."""
# Half width, half length, roof height, and nominal origin above ground.
# Rounded by body family from vehicle_slots and the parked test captures.
sizes={
    'Galena':       (.88,1.99,1.44,.33),
    'MaiMai':       (.80,1.43,1.47,.30),
    'Type66':       (1.02,2.64,1.38,.39),
    'R7':           (1.03,2.85,1.30,.37),
    'Turbo':        (1,2.34,1.23,.34),
    'Riptide':      (.98,2.23,1.16,.34),
    'Outlaw':       (1.05,2.83,1.35,.37),
    'Aerondight':   (1.04,3.12,1.36,.39),
    'Caliburn':     (1.04,2.61,1.26,.38),
    'Semimaru':     (1.02,2.42,1.33,.37),
    'Shion':        (1.03,2.75,1.39,.38),
    'Porsche':      (.91,2.22,1.32,.33),
    'Alvarado':     (1.08,3.22,1.48,.4),
    'Deleon':       (1.03,2.66,1.4,.36),
    'Hella':        (1.02,2.88,1.52,.37),
    'Quartz':       (.87,2.23,1.34,.33),
    'Thrax':        (1.08,3.16,1.53,.39),
    'Hozuki':       (.98,2.24,1.47,.33),
    'Colby':        (.99,2.57,1.55,.36),
    'Cortes':       (1.05,2.78,1.49,.37),
    'Supron':       (.99,2.29,1.94,.37),
    'Merrimac':     (1.06,2.85,1.88,.41),
    'Columbus':     (1.09,2.71,2.06,.4),
    'Emperor':      (1.13,2.85,2.15,.47),
    'Tanishi':      (.95,2.22,1.97,.37),
    'Hellhound':    (1.14,2.8,2.05,.51),
    'Mackinaw':     (1.11,2.87,2.04,.46),
    'Bike':         (.37,1.18,1.24,.34),
    'Heavy':        (1.42,4.55,3.12,.69),
    'Zeya':         (1.2,2.64,2.71,.47),
    'Armored':      (1.35,3.67,2.87,.65),
    'Coach':        (1.33,5.57,3.24,.62),
}
# Quest aliases that have no model name in either the record or the template.
specials={
    'ps_interceptor':'Emperor','q104_tracking_vehicle_01':'Columbus',
    'sts_std_arr_12_autonomous_truck':'Emperor','q204_bus':'Coach',
    'q104_airstrip_destroyed_nomad':'Columbus','q104_crash_site_destroyed_nomad':'Shion',
    'q104_crash_site_destroyed_nomad_2':'Colby','q104_crash_site_destroyed_nomad_3':'Galena',
    'q301_distract_car':'Mackinaw','q301_skybridge_guard_car':'Mackinaw','q305_kaukaz_containter':'Heavy'
}
aliases={'911':'Porsche','bandit':'Quartz','type66':'Type66','sport_r7':'R7',
         'delamain':'Cortes','centurion':'Armored','legatus':'Armored','z71_aras':'Zeya','type-66':'Type66',
         'bratsk':'Heavy','behemoth':'Heavy','mt28':'Coach','missle':'Heavy'}
def profile(x):
    if x['kind']=='Bike':return 'Bike'
    record=x['record'][8:]
    if record in specials:return specials[record]
    for value in [x['template'],x['appearance'],x['label'],record]:
        name=value.lower()
        for key,style in aliases.items():
            if key in name:return style
        for style in sizes:
            if style.lower() in name:return style
    raise ValueError(x['record'])

def box(style):
    w,l,h,r=sizes[style]
    return (w,l,round(h/2,3),round(h/2-r,3))

def registration(style):
    w,l,z,offset=box(style)
    return f'    this.Box({w:.3f}, {l:.3f}, {z:.3f}, new Vector3(0.0, 0.0, {offset:.3f}));'
