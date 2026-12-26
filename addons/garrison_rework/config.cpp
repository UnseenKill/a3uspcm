#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = CSTRING(component);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"A3USPCM_util", "A3USPCM_util_ui_builder"};
        skipWhenAnyAddonPresent[] = {"a3a_ultimate_garrison_manager"};
        author = "$STR_A3USPCM_Author";
        authors[] = {"goreSplatter"};
        url = "$STR_A3USPCM_URL";
        VERSION_CONFIG;
    };
};

#include "RscDefine.hpp"
#include "CfgAddon.hpp"
#include "CfgEventHandlers.hpp"
