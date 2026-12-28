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

#define RESTORE_INVENTORY(type,function) if true then {\
    private _keyValues = _data get(type); \
    TRACE_1(type,_keyValues); \
    ((_keyValues select 0) createHashMapFromArray (_keyValues select 1)) apply { \
        TRACE_2(QFUNC(dataUnserialize_)+type,_x,_y); \
        _box function[_x, _y]; \
    }; \
}

RESTORE_INVENTORY(QUOTE(backpack),addBackpackCargoGlobal);
RESTORE_INVENTORY(QUOTE(items),addItemCargoGlobal);
RESTORE_INVENTORY(QUOTE(magazines),addMagazineCargoGlobal);
#undef RESTORE_INVENTORY

_data get "weapons" apply {
    TRACE_1(QFUNC(dataUnserialize),_x);
    _box addWeaponWithAttachmentsCargoGlobal[_x, 1];
};

nil;
