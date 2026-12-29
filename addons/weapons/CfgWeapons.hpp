class CfgWeapons {
    class H_HelmetSpecB;
    class launch_B_Titan_F;
    class launch_B_Titan_short_F;
    class launch_MRAWS_olive_F;
    class launch_MRAWS_olive_rail_F;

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

    class GVAR(MRAWS0Winter): launch_MRAWS_olive_rail_F {
        baseWeapon = QGVAR(MRAWS0Winter);
        displayName = CSTRING(AssetMRAWS0Winter);

        picture = QPATHTOF(data\icon_MRAWS0Winter_ca.paa);
        hiddenSelectionsTextures[] = {
            QPATHTOF(data\launch_MRAWS_winter_common_co.paa),
            "\A3\Weapons_F_Tank\Launchers\MRAWS\Data\launch_MRAWS_rail_02_F_co"
        };
    };

    class GVAR(MRAWS1Winter): launch_MRAWS_olive_F {
        baseWeapon = QGVAR(MRAWS1Winter);
        displayName = CSTRING(AssetMRAWS1Winter);

        picture = QPATHTOF(data\icon_MRAWS1Winter_ca.paa);
        hiddenSelectionsTextures[] = {
            QPATHTOF(data\launch_MRAWS_winter_common_co.paa),
            "\A3\Weapons_F_Tank\Launchers\MRAWS\Data\launch_MRAWS_02_F_co"
        };
    };
};
