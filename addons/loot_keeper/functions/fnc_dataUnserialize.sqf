#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_dataUnserialize

Description:
    Unserialize inventory data for loot keeper box

Parameters:
    0: _box - Loot keeper box object <OBJECT>
    1: _data - Serialized inventory data <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dataUnserialize),_this);

if !assert(params[
    ["_box", nil, [objNull]],
    ["_data", nil, [createHashMap]]
]) exitWith {};
if !assert(!isNull _box) exitWith {};

clearBackpackCargoGlobal _box;
clearMagazineCargoGlobal _box;
clearItemCargoGlobal _box;
clearWeaponCargoGlobal _box;

_box addBackpackCargoGlobal(_data get "backpack");
_box addItemCargoGlobal(_data get "items");
_box addMagazineCargoGlobal(_data get "magazines");

_data get "weapons" apply {
    TRACE_1(QFUNC(dataUnserialize),_x);
    _box addWeaponWithAttachmentsCargoGlobal[_x, 1];
};

nil;
