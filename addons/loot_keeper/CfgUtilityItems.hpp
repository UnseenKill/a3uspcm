class A3A {
    class UtilityItems {
        class Base;

        class GVAR(LootKeeperBox): Base {
            scope = 1;
            displayName = CSTRING(AssetLootKeeperBox_DisplayName);
            flags[] = {"place", "move", "loot", "save"};
            price = 2750;
            // Put at the top of the list (once feature implemented in A3U...)
            sortAfter = "";
        };
    };
};
