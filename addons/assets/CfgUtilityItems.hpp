class A3A {
    class UtilityItems {
        class Base;

        class GVAR(SupplyBoxSmall): Base {
            scope = 1;
            displayName = CSTRING(SupplyBoxSmall_DisplayName);
            flags[] = {"place", "move", "loot", "save"};
            price = 250;
            sortPriority = 20;
        };

        class GVAR(SupplyBoxMedium): GVAR(SupplyBoxSmall) {
            displayName = CSTRING(SupplyBoxMedium_DisplayName);
            price = 500;
        };

        class GVAR(SupplyBoxLarge): GVAR(SupplyBoxMedium) {
            displayName = CSTRING(SupplyBoxLarge_DisplayName);
            flags[] = {"place", "loot", "save"};
            price = 1000;
        };
    };
};
