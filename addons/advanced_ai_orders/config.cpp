#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = CSTRING(component);
        units[] = {};
        weapons[] = { QGVAR(ItemRadio) };
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"A3USPCM_main","A3USPCM_util"};
        author = "$STR_A3USPCM_Author";
        authors[] = {"goreSplatter"};
        url = "$STR_A3USPCM_URL";
        VERSION_CONFIG;
    };
};

#include "CfgAddon.hpp"
#include "CfgCommunicationMenu.hpp"
#include "CfgEventHandlers.hpp"
#include "CfgWeapons.hpp"
