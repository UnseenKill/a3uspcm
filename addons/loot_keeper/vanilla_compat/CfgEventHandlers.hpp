class Extended_InitPost_EventHandlers {
    class GVAR(LootKeeperBox) {
        class DOUBLES(ADDON,vanilla_compat) {
            clientInit = QUOTE(call FUNC(onLootKeeperBoxClientInit));
        };
    };
};
