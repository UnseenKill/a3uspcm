class CfgVehicles {
    class ReammoBox_F;

    class GVAR(LootKeeperBox): ReammoBox_F {
        displayName = CSTRING(AssetLootKeeperBox_DisplayName);
        editorPreview = QPATHTOEF(assets,ui\assets-LootKeeperBox.jpg);

        A3A_core_denyEmptyIntoArsenal = 1;
        A3A_core_saveDataGetter = QUOTE(call FUNC(saveDataGetter));
        A3A_core_saveDataSetter = QUOTE(call FUNC(saveDataSetter));

        hiddenSelections[] = {"Camo_1","Camo_2"};
        hiddenSelectionsTextures[] = {
            QPATHTOEF(assets,ui\assets-lootkeeper_co.paa),
            "\A3\Weapons_F\Ammoboxes\Data\AmmoBox_signs_CA.paa"
        };

        accuracy = 0.5;
        ace_cargo_canLoad = 1;
        ace_cargo_size = 6;
        ace_dragging_canCarry = 0;
        ace_dragging_canDrag = 0;
        ace_dragging_dragPosition[] = {0,1.2,0};
        icon = "iconObject_1x1";
        mapSize = 1.65;
        maximumLoad = 22000;
        memoryPointSupply = "Supply_pos";
        model = "\A3\Supplies_F_Heli\CargoNets\CargoNet_01_ammo_F.p3d";
        scope = 2;
        scopeCurator = 2;
        slingLoadCargoMemoryPoints[] = {"SlingLoadCargo1","SlingLoadCargo2","SlingLoadCargo3","SlingLoadCargo4"};
        vehicleClass = "Ammo";

        class TransportItems {};
        class TransportMagazines {};
        class TransportWeapons {};

        class A3A_logistics_Cargo {
            offset[] = {0,0,0.81};
            rotation[] = {0,1,0};
            size = 2;
            recoil = 0;
            isWeapon = 0;
            blackList[] = {};
        };
    };
};
