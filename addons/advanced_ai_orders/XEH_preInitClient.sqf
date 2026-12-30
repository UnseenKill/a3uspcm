#include "script_component.hpp"

[CBA_EVENT_AAIO_RADIO_EQUIPPED, LINKFUNC(onRadioEquipped)] call CBA_fnc_addEventHandler;
[CBA_EVENT_AAIO_RADIO_UNEQUIPPED, LINKFUNC(onRadioUnequipped)] call CBA_fnc_addEventHandler;
[CBA_EVENT_ADVANCE_FORWARD, LINKFUNC(advanceForward)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SAD_TERMINATE, LINKFUNC(sadTerminate)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SEARCH_AND_DESTROY, LINKFUNC(searchAndDestroy)] call CBA_fnc_addEventHandler;
[CBA_EVENT_ADVANCE_CYCLE_REFERENCE, LINKFUNC(securityCycleReference)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SECURITY_PULL360, LINKFUNC(securityPull360)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SECURITY_GUARD_FRONT, LINKFUNC(securityGuardFront)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SECURITY_GUARD_REAR, LINKFUNC(securityGuardRear)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SECURITY_RETURN_TO_POSITION, LINKFUNC(securityReturnToPosition)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SECURITY_RETURN_TO_VEHICLE, LINKFUNC(securityReturnToVehicle)] call CBA_fnc_addEventHandler;
[CBA_EVENT_SHOW_NOTIFICATION, LINKFUNC(showNotification)] call CBA_fnc_addEventHandler;
[CBA_EVENT_UPDATE_COMMS_MENU, LINKFUNC(updateCommsMenu)] call CBA_fnc_addEventHandler;

GVAR(haveGlobalKillEventHandler) = true;
GVAR(securityDistance) = 20;
GVAR(sadRallyDistance) = 100;
GVAR(sadSweepTime) = 240;
GVAR(sadStagingDistance) = 100;

[CBA_EVENT_SETTINGS_SET_SAD_RALLY_DISTANCE, {
    GVAR(sadRallyDistance) = _this;
    systemChat format[LLSTRING(Hint_SADRallyDistanceSet), GVAR(sadRallyDistance)];
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_SETTINGS_SET_SAD_STAGING_DISTANCE, {
    GVAR(sadStagingDistance) = _this;
    systemChat format[LLSTRING(Hint_SADStagingDistanceSet), GVAR(sadStagingDistance)];
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_SETTINGS_SET_SAD_SWEEP_TIME, {
    GVAR(sadSweepTime) = _this;
    systemChat format[LLSTRING(Hint_SADSweepTimeSet), GVAR(sadSweepTime)];
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_SETTINGS_SET_SECURITY_DISTANCE, {
    GVAR(securityDistance) = _this;
    systemChat format[LLSTRING(Hint_SecurityDistanceSet), GVAR(securityDistance)];
}] call CBA_fnc_addEventHandler;

[CBA_EVENT_SETTINGS_SET_SECURITY_REFERENCE, {
    params[["_pos", nil, [[]]]];

    switch true do {
        case !(isNull cursorTarget): {
            GVAR(securityReference) = cursorTarget;
            systemChat format[LLSTRING(Hint_SecurityReferenceSet_Vehicle), getText(configOf cursorTarget >> "displayName")];
        };
        case !(isNil "_pos"): {
            GVAR(securityReference) = _pos;
            systemChat format[LLSTRING(Hint_SecurityReferenceSet_Position), mapGridPosition _pos];
        };
        default {
            systemChat LLSTRING(Hint_SecurityReferenceSet_NoTarget);
        };
    };

    TRACE_1("Security reference set to %1",GVAR(securityReference));
}] call CBA_fnc_addEventHandler;

nil;
