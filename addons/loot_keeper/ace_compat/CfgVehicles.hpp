class CfgVehicles {
    //class CargoNet_01_ammo_base_F;
    /*
    "ThingX","ReammoBox_F","Slingload_base_F","CargoNet_01_base_F","CargoNet_01_ammo_base_F","B_CargoNet_01_ammo_F"
    */
    class ThingX;

    class ReammoBox_F: ThingX {
        class ACE_Actions {
            class ACE_MainActions;
        };
    };

    class GVAR(LootKeeperBox): ReammoBox_F {
        class ACE_Actions: ACE_Actions {
            class ACE_MainActions: ACE_MainActions {
                class GVAR(LootKeeperBox) {
                    displayName = CSTRING(TransferAction_DisplayName);
                    condition = QUOTE(call FUNCMAIN(utilVehicleHasCargo));
                    statement = QUOTE(call FUNC(transferStart));
                    icon = "\a3\ui_f\data\gui\cfg\communicationmenu\transport_ca.paa";
                };
            };
        };
    };
};
