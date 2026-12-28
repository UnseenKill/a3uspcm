class CfgVehicles {
    class B_CargoNet_01_ammo_F;

    class GVAR(LootKeeperBox): B_CargoNet_01_ammo_F {
        displayName = CSTRING(AssetLootKeeperBox_DisplayName);
        editorPreview = QPATHTOEF(assets,ui\assets-LootKeeperBox.jpg);

        A3A_core_saveDataGetter = QUOTE(LINKFUNC(saveDataGetter));
        A3A_core_saveDataSetter = QUOTE(LINKFUNC(saveDataSetter));

        hiddenSelectionsTextures[] = {
            QPATHTOEF(assets,ui\assets-lootkeeper_co.paa),
            "\A3\Weapons_F\Ammoboxes\Data\AmmoBox_signs_CA.paa"
        };
    };
};
