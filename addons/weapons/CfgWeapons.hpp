class CfgWeapons {
    class H_HelmetSpecB;
    class launch_B_Titan_F;
    class launch_B_Titan_short_F;

    class GVAR(H_HelmetSpecBWinter): H_HelmetSpecB {
        displayName = CSTRING(AssetHelmetSpecBWinter);

        picture = QPATHTOF(data\icon_H_HelmetSpecBWinter_ca.paa);
        hiddenSelectionsTextures[] = {
            QPATHTOF(data\equip1_winter_co.paa)
        };
    };

    class GVAR(TitanWinterAA): launch_B_Titan_F {
        displayName = CSTRING(AssetTitanWinterAA);

        picture = QPATHTOF(data\icon_TitanWinterAA_ca.paa);
        hiddenSelectionsTextures[] = {
            QPATHTOF(data\titan_winter_co.paa),
            QPATHTOF(data\titan_winter_tube.paa)
        };
    };

    class GVAR(TitanWinterAT): launch_B_Titan_short_F {
        displayName = CSTRING(AssetTitanWinterAT);

        picture = QPATHTOF(data\icon_TitanWinterAT_ca.paa);
        hiddenSelectionsTextures[] = {
            QPATHTOF(data\titan_winter_co.paa),
            QPATHTOF(data\titan_winter_tube.paa)
        };
    };
};

