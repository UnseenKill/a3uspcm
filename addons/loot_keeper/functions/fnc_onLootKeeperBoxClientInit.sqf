#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3USPCM_loot_keeper_fnc_onLootKeeperBoxClientInit

Description:
    CBA InitPost event handler for client-side initialization

Parameters:
    0: _box - Loot keeper box object <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onLootKeeperBoxClientInit),_this);

if !assert(params[
    ["_box", nil, [objNull]]
]) exitWith {};

if !assert(!isNull _box) exitWith {};

private _actionId = _box addAction[
    LLSTRING(AssetLootKeeperBox_DisplayName),
    LINKFUNC(transferStart),
    [], 10, true, true, "",
    QUOTE(isNull objectParent _this && simulationEnabled _originalTarget), 8
];

_box setUserActionText[
    _actionId,
    format["<img image=""\a3\ui_f\data\gui\cfg\communicationmenu\transport_ca.paa"" size=""1.6"" shadow=""2"" /> %1", LLSTRING(TransferAction_DisplayName)],
    format["<img size=""2"" image=""\a3\ui_f\data\gui\cfg\communicationmenu\transport_ca.paa"" /> %1", LLSTRING(TransferAction_DisplayName)]
];

nil;
