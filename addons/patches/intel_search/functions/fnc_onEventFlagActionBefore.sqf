#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_patches_intel_search_fnc_onEventFlagActionBefore

Description:
    CBA_EVENT_A3U_FLAGACTION_BEFORE event handler

    Look for intel events on squad leader and override intel gathering function

Parameters:
    0: _object - Flag object from initial `A3A_fnc_flagAction` call <OBJECT>
    1: _type - Flag action type <STRING>

Optional:

Returns:
    Boolean `true` when event should be aborted, `nil` otherwise <BOOL,ANY>

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventFlagActionBefore),_this);

if !assert(params[
    ["_object", nil, [objNull]],
    ["_type", nil, [""]]
]) exitWith {};

if (isNull _object || _type isNotEqualTo "Intel_Small") exitWith {
    LOG_3("%1(): ignoring type ""%2"" for %3",QFUNC(onEventFlagActionBefore),_type,_object);
    nil;
};

LOG_3("%1(): overriding type ""%2"" for %3",QFUNC(onEventFlagActionBefore),_type,_object);

// Hook into "Intel_Small" set on units to later on be able to reveal intel on map
if (_type isEqualTo "Intel_Small") then {
    _object setVariable[QEGVAR(menu,hasIntel), true];
};

call FUNC(overrideIntelSmallAction);

true;
