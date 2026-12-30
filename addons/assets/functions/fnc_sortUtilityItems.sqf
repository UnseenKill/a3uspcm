#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_assets_fnc_sortUtilityItems

Description:
    Sort the list of utility items available for purchase.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(sortUtilityItems),_this);

private _result = waitUntil[{
    (!isNil { missionNamespace getVariable "A3A_utilityItemList" }) &&
    {!isNil { missionNamespace getVariable "A3A_utilityItemHM" }}
}, 20, 5];

// Can't happen
if (isNil "_result") exitWith {
    ERROR("Failed to sort utility items: A3A_utilityItemList or A3A_utilityItemHM is not initialized.");
};

private _config = configFile >> "A3A" >> "UtilityItems";
private _index = (A3A_utilityItemList find(A3A_faction_reb get "lootCrate")) + 1;
private _constantPart = A3A_utilityItemList select[0, _index];
private _variablePart = A3A_utilityItemList select[_index];

{
    _variablePart set[_foreachIndex, [_foreachIndex, _x]];
} forEach _variablePart;

_variablePart = _variablePart apply {
    _x params["_originalIndex", "_className"];
    A3A_utilityItemHM get _className params["", "_price", "_displayName"];

    // Sort criteria: sortPriority, original index, display name, price, class name
    [
        -1 * ([_config >> _className >> "sortPriority", "NUMBER", 0] call CBA_fnc_getConfigEntry),
        _originalIndex, _displayName, _price, _className
    ]
};

_variablePart sort true;
_variablePart = _variablePart apply { _x select -1 };

A3A_utilityItemList = _constantPart + _variablePart;

nil;
