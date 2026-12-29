#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_util_fnc_initClientDoneHandler

Description:
    Wait for A3U signaling client initialization, then execute callbacks.

Parameters:

Optional:

Example:

Returns:
    Nothing

Author:
    goreSplatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(initClientDoneHandler),_this);

_this spawn {
    LOG("waiting for A3U client init");
    waitUntil { !isNil "initClientDone" };
    LOG("running client init callbacks");

    GVAR(ClientInitCallbacks) apply {
        [_x, []] call CBA_fnc_directCall;
    };

    GVAR(initClientDone) = true;
};

nil;
