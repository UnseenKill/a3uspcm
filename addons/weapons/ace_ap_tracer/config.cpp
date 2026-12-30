#define SUBCOMPONENT ace_ap_tracer
#include "..\script_component.hpp"

class CfgPatches {
    class SUBADDON {
        addonRootClass = QUOTE(DOUBLES(PREFIX,weapons));
        requiredAddons[] = {"ace_ballistics"};
        skipWhenMissingDependencies = 1;
        units[] = {};
        weapons[] = {};
    };
};

class CfgAmmo {
    class ACE_556x45_Ball_M995_AP;

    class GVAR(ACE_556x45_Ball_M995_AP_TracerGreen) : ACE_556x45_Ball_M995_AP {
        model = "\A3\Weapons_f\Data\bullettracer\tracer_green";
        nvgOnly = 0;
    };

    class GVAR(ACE_556x45_Ball_M995_AP_TracerRed) : ACE_556x45_Ball_M995_AP {
        model = "\A3\Weapons_f\Data\bullettracer\tracer_red";
        nvgOnly = 0;
    };

    class GVAR(ACE_556x45_Ball_M995_AP_TracerYellow) : ACE_556x45_Ball_M995_AP {
        model = "\A3\Weapons_f\Data\bullettracer\tracer_yellow";
        nvgOnly = 0;
    };
};

class CfgMagazines {
    class ACE_30Rnd_556x45_Stanag_M995_AP_mag;

    class GVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerGreen) : ACE_30Rnd_556x45_Stanag_M995_AP_mag {
        ammo = QGVAR(ACE_556x45_Ball_M995_AP_TracerGreen);
        displayName = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerGreen_mag_Name);
        displayNameShort = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerGreen_mag_NameShort);
        descriptionShort = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerGreen_mag_Description);
        tracersEvery = 1;
    };

    class GVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerRed) : ACE_30Rnd_556x45_Stanag_M995_AP_mag {
        ammo = QGVAR(ACE_556x45_Ball_M995_AP_TracerRed);
        displayName = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerRed_mag_Name);
        displayNameShort = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerRed_mag_NameShort);
        descriptionShort = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerRed_mag_Description);
        tracersEvery = 1;
    };

    class GVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerYellow) : ACE_30Rnd_556x45_Stanag_M995_AP_mag {
        ammo = QGVAR(ACE_556x45_Ball_M995_AP_TracerYellow);
        displayName = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerYellow_mag_Name);
        displayNameShort = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerYellow_mag_NameShort);
        descriptionShort = CSTRING(30Rnd_556x45_Stanag_M995_AP_TracerYellow_mag_Description);
        tracersEvery = 1;
    };
};

class CfgMagazineWells {
    class CBA_556x45_STANAG {
        SUBADDON[] = {
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerGreen),
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerRed),
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerYellow)
        };
    };

    class CBA_556x45_SCAR_EGLM {
        SUBADDON[] = {
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerGreen),
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerRed),
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerYellow)
        };
    };

    class STANAG_556x45 { //Vanilla magwell
        SUBADDON[] = {
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerGreen),
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerRed),
            QGVAR(ACE_30Rnd_556x45_Stanag_M995_AP_TracerYellow)
        };
    };
};
