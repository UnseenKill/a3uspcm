#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_aafc_fnc_tabletRscOnOpen

Description:
    onLoad event handler coded into Rsc class.

Parameters:
    0: _display - Tablet display <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(tabletRscOnOpen),_this);

if !assert(params[
    ["_display", nil, [displayNull]]
]) exitWith {};

uiNamespace setVariable[QGVAR(events), []];

CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_OPENED,LINKFUNC(tabletEventOnOpen));
CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_TABSETUP,LINKFUNC(tabletOverviewSetup));
CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_TABSETUP,LINKFUNC(tabletTargetsSetup));
CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_TABSWITCH,LINKFUNC(tabletEventOnSwitchTab));
CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_TAB_FOCUS_BEFORE,LINKFUNC(tabletOverviewFocus));
CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_TAB_FOCUS_BEFORE,LINKFUNC(tabletTargetsFocus));
CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_TAB_FOCUS_AFTER,LINKFUNC(tabletEventOnAfterTabFocus));
CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_DIALOG_TAB_UNFOCUS_BEFORE,LINKFUNC(tabletTargetsUnfocus));

CBA_UI_SUBSCRIBE(CBA_EVENT_AAFC_SET_ROE_GLOBAL,LINKFUNC(tabletOverviewUpdate));

uiNamespace setVariable[QGVAR(display), _display];
CBA_EVENT_LOCAL(CBA_EVENT_AAFC_DIALOG_OPENED,[_display]);

setMousePosition[0.5, 0.5];

nil;
