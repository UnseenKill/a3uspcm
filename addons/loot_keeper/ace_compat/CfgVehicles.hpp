class CfgVehicles {
    class B_CargoNet_01_ammo_F;

    class GVAR(LootKeeperBox): B_CargoNet_01_ammo_F {
        class ACE_Actions {
            class ACE_MainActions {
                class GVAR(LootKeeperBox) {
                    displayName = CSTRING(TransferAction_DisplayName);
                    condition = QUOTE(LINKFUNCMAIN(utilVehicleHasCargo));
                    statement = QUOTE(call FUNC(transferStart));
                    icon = "\a3\ui_f\data\gui\cfg\communicationmenu\transport_ca.paa";
                };
            };
        };
    };
};
