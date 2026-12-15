#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = CSTRING(component);
        magazines[] = {};
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {"A3USPCM_main","A3USPCM_store","ace_irlight","ace_medical_statemachine"};
        skipWhenMissingDependencies = 1;
        author = "$STR_A3USPCM_Author";
        authors[] = {"goreSplatter"};
        url = "$STR_A3USPCM_URL";
        VERSION_CONFIG;
    };
};

#include "AceMedicalStatemachine.hpp"
#include "CfgEventHandlers.hpp"
#include "CfgHalsStore.hpp"
#include "CfgVehicles.hpp"
#include "CfgWeapons.hpp"
