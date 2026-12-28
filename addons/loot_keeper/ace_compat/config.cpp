#include "..\script_component.hpp"

class CfgPatches {
    class DOUBLES(ADDON,ace_compat) {
        addonRootClass = QADDON;
        requiredAddons[] = {QADDON, "ace_interaction"};
        skipWhenMissingDependencies = 1;

        units[] = {};
        weapons[] = {};
    };
};

#include "CfgVehicles.hpp"
