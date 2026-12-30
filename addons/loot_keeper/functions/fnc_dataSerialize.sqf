#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_dataSerialize

Description:
    Serialize inventory of box for save persistence

Parameters:
    0: _box - Loot keeper box object <OBJECT>

Optional:

Returns:
    Serialized inventory data <HASHMAP>

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dataSerialize),_this);

if !assert(params[
    ["_box", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _box) exitWith {};

createHashMapFromArray[
    ["backpack", getBackpackCargo _box],
    ["items", getItemCargo _box],
    ["magazines", getMagazineCargo _box],
    ["weapons", weaponsItemsCargo _box]
];
