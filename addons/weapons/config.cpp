#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = CSTRING(component);
        units[] = {};
        weapons[] = {
            QGVAR(H_HelmetSpecBWinter),
            QGVAR(TitanWinterAA),
            QGVAR(TitanWinterAT),
            QGVAR(MRAWS0Winter),
            QGVAR(MRAWS1Winter)
        };
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "A3USPCM_main",
            "A3USPCM_util",
            "A3_Weapons_F_Launchers_Titan",
            "A3_Weapons_F_Tank_Launchers_MRAWS"
        };
        author = "$STR_A3USPCM_Author";
        authors[] = {"goreSplatter"};
        url = "$STR_A3USPCM_URL";
        VERSION_CONFIG;
    };
};

#include "CfgAddon.hpp"
#include "CfgEventHandlers.hpp"
#include "CfgVehicles.hpp"
#include "CfgWeapons.hpp"
