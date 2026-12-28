class Extended_InitPost_EventHandlers {
    class GVAR(LootKeeperBox) {
        class ADDON {
            serverInit = QUOTE(call FUNC(onLootKeeperBoxServerInit));
        };
    };
};

class Extended_PostInit_EventHandlers {
    class ADDON {
        serverInit = QUOTE(call COMPILE_SCRIPT(XEH_postInitServer));
    };
};

class Extended_PreInit_EventHandlers {
    class ADDON {
        init = QUOTE(call COMPILE_SCRIPT(XEH_preInit));
        serverInit = QUOTE(call COMPILE_SCRIPT(XEH_preInitServer));
    };
};
