#include "script_component.hpp"

class CfgPatches {
    class SUBADDON {
        addonRootClass = QUOTE(DOUBLES(PREFIX,patches));
        requiredAddons[] = {QUOTE(MAIN_ADDON)};
        units[] = {};
        weapons[] = {};
    };
};

#include "CfgEventHandlers.hpp"
