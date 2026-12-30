#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = CSTRING(component);
        units[] = {QGVAR(LootKeeperBox)};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "A3USPCM_main",
            "A3USPCM_util",
            "A3A_core", // for CfgUtilityItems
            "A3_Weapons_F_Ammoboxes" // for ReammoBox_F
        };
        author = "$STR_A3USPCM_Author";
        authors[] = {"goreSplatter"};
        url = "$STR_A3USPCM_URL";
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"
#include "CfgUtilityItems.hpp"
#include "CfgVehicles.hpp"
