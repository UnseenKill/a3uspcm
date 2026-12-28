#include "..\script_component.hpp"

class CfgPatches {
    class DOUBLES(ADDON,vanilla_compat) {
        addonRootClass = QADDON;
        requiredAddons[] = {QADDON};
        skipWhenAnyAddonPresent[] = {"ace_interaction"};

        units[] = {};
        weapons[] = {};
    };
};

#include "CfgEventHandlers.hpp"
