#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_patches_intel_search_fnc_overrideIntelSmall

Description:
    Provide a better way of intel searching on downed squad leaders

Parameters:
    0: _unit - Downed unit <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(overrideIntelSmall),_this);

if !assert(params[
    ["_unit", nil, [objNull]]
]) exitWith {};

/* ... */

nil;
