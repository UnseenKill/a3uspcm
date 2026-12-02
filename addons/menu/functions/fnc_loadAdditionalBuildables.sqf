#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_menu_fnc_loadAdditionalBuildables

Description:
    Load additional buildable objects

Parameters:
    0: _saveData - hashmap with custom modules' save data <HASHMAP>

Optional:

Example:

Returns:
    Nothing

Author:
    goreSplatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(loadAdditionalBuildables),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

if isNil(QGVAR(AdditionalBuildables)) then {
    LOG("loading additional buildable objects");

    if GVAR(additionalBuildablesStartEmpty) exitWith {
        LOG("not loading additional buildable objects, as instructed by setting");
        
        GVAR(AdditionalBuildables) = [];
    };

    GVAR(AdditionalBuildables) = _saveData get QGVAR(AdditionalBuildables);
    
    if ((isNil QGVAR(AdditionalBuildables)) || { !(GVAR(AdditionalBuildables) isEqualType []) }) then {
        LOG("No saved additional buildables found, initializing empty array");
        GVAR(AdditionalBuildables) = [];
    } else {
        LOG("Loading additional buildables from saved data");
    };
};

([GVAR(additionalBuildablesClassList)] call FUNCMAIN(utilParseAdditionalsList)) apply {
    GVAR(AdditionalBuildables) pushBackUnique _x;
};

publicVariable QGVAR(AdditionalBuildables);

nil;
