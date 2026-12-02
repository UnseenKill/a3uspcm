#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_menu_fnc_loadMarkerSizes

Description:
    Restore changed markers

Parameters:
    0: _saveData - hashmap with custom modules' save data <HASHMAP>

Optional:

Example:

Returns:
    Nothing

Author:
    goreSplatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(loadMarkerSizes),_this);

if !assert(params[
    ["_saveData", nil, [createHashMap]]
]) exitWith {};

if isNil(QGVAR(MarkerSizes)) then {
    LOG("loading changed markers");

    GVAR(MarkerSizes) = _saveData get QGVAR(MarkerSizes);
    
    if ((isNil QGVAR(MarkerSizes)) || { !(GVAR(MarkerSizes) isEqualType []) }) then {
        LOG("No saved markers found, initializing empty array");
        GVAR(MarkerSizes) = createHashMap;
    } else {
        LOG("Loading changed markers from saved data");

        GVAR(MarkerSizes) = createHashMapFromArray GVAR(MarkerSizes);
        GVAR(MarkerSizes) apply {
            TRACE_2(QFUNC(loadMarkerSizes),_x,_y);
            _x setMarkerSize[_y, _y];
        };
    };
};

nil;
