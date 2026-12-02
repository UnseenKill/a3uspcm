#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_menu_fnc_loadAdditionalUndercoverVehicles

Description:
    Loads additional undercover vehicles from the save file.

Parameters:
    0: _saveData - hashmap with custom modules' save data <HASHMAP>

Optional:

Example:

Returns:
    Nothing

Author:
    goreSplatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(loadAdditionalUndercoverVehicles),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

if isNil(QGVAR(AdditionalUndercoverVehicles)) then {
    LOG("loading additional vehicles");

    GVAR(AdditionalUndercoverVehicles) = _saveData get QGVAR(AdditionalUndercoverVehicles);
    
    if ((isNil QGVAR(AdditionalUndercoverVehicles)) || { !(GVAR(AdditionalUndercoverVehicles) isEqualType []) }) then {
        LOG("No saved additional undercover vehicles found, initializing empty array");
        GVAR(AdditionalUndercoverVehicles) = [];
    } else {
        LOG("Loading additional undercover vehicles from saved data");

        GVAR(AdditionalUndercoverVehicles) apply {
            undercoverVehicles pushBack _x;
        };
    };
};

publicVariable "undercoverVehicles";

nil;
