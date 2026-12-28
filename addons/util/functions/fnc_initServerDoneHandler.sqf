#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_util_fnc_initServerDoneHandler

Description:
    Wait for A3U signaling server initialization, then execute callbacks.

Parameters:

Optional:

Example:

Returns:
    Nothing

Author:
    goreSplatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(initServerDoneHandler),_this);

_this spawn {
    LOG("waiting for A3U server init");
    waitUntil { !isNil "serverInitDone" };
    LOG("running server init callbacks");

    GVAR(ServerInitCallbacks) apply {
        [_x, []] call CBA_fnc_directCall;
    };

    GVAR(initServerDone) = true;
    publicVariable QGVAR(initServerDone);
};

nil;
