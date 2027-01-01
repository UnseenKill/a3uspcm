#include "\z\a3uspcm\addons\main\ui_define.hpp"
#define DEFAULT_FONT font = "RobotoCondensed"

class GVAR(ACE_gui_backgroundBase) {
    type = CT_STATIC;
    idc = -1;
    style = ST_PICTURE;
    colorBackground[] = {0, 0, 0, 0};
    colorText[] = {1, 1, 1, 1};
    DEFAULT_FONT;
    text = "";
    sizeEx = 0.032;
};

class GVAR(ACE_gui_editBase) {
    type = 2;
    x = 0;
    y = 0;
    h = 0.04;
    w = 0.2;
    colorBackground[] = {0, 0, 0, 1};
    colorText[] = {0.95, 0.95, 0.95, 1};
    colorSelection[] = {"(profileNamespace getVariable ['GUI_BCG_RGB_R',0.3843])", "(profileNamespace getVariable ['GUI_BCG_RGB_G',0.7019])", "(profileNamespace getVariable ['GUI_BCG_RGB_B',0.8862])", 1};
    autocomplete = "";
    text = "";
    size = 0.2;
    style = "0x00 + 0x40";
    font = "RobotoCondensed";
    shadow = 2;
    sizeEx = "(((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) * 1)";
    colorDisabled[] = {1, 1, 1, 0.25};
};

class GVAR(ACE_gui_buttonBase) {
    idc = -1;
    type = 16;
    style = ST_LEFT;
    text = "";
    action = "";
    x = 0;
    y = 0;
    w = 0.25;
    h = 0.04;
    size = 0.03921;
    sizeEx = 0.03921;
    color[] = {1, 1, 1, 1};
    color2[] = {1, 1, 1, 1};
    colorBackground[] = {1, 1, 1, 0.95};
    colorbackground2[] = {1, 1, 1, 0.95};
    colorDisabled[] = {1, 1, 1, 0.6};
    colorFocused[] = {1, 1, 1, 1};
    colorBackgroundFocused[] = {1, 1, 1, 1};
    periodFocus = 1.2;
    periodOver = 0.8;
    default = 0;

    class HitZone {
        left = 0;
        top = 0;
        right = 0;
        bottom = 0;
    };
    class ShortcutPos {
        left = 0;
        top = 0;
        w = 0;
        h = 0;
    };
    class TextPos {
        left = 0.002;
        top = 0.0004;
        right = 0;
        bottom = 0;
    };

    textureNoShortcut = "";
    animTextureNormal = "#(argb,8,8,3)color(0,0,0,0.9)";
    animTextureDisabled = "#(argb,8,8,3)color(0,0,0,0.8)";
    animTextureOver = "#(argb,8,8,3)color(1,1,1,1)";
    animTextureFocused = "#(argb,8,8,3)color(1,1,1,1)";
    animTexturePressed = "#(argb,8,8,3)color(1,1,1,1)";
    animTextureDefault = "#(argb,8,8,3)color(1,1,1,1)";
    period = 0.5;
    DEFAULT_FONT;
    soundClick[] = {"\A3\ui_f\data\sound\RscButton\soundClick", 0.09, 1};
    soundPush[] = {"\A3\ui_f\data\sound\RscButton\soundPush", 0, 0};
    soundEnter[] = {"\A3\ui_f\data\sound\RscButton\soundEnter", 0.07, 1};
    soundEscape[] = {"\A3\ui_f\data\sound\RscButton\soundEscape", 0.09, 1};

    class Attributes {
        DEFAULT_FONT;
        color = "#E5E5E5";
        align = "center";
        shadow = "true";
    };
    class AttributesImage {
        DEFAULT_FONT;
        color = "#E5E5E5";
        align = "left";
        shadow = "true";
    };
};

class GVAR(promptMenu) {
    idd = 314555;
    movingEnable = 0;
    onLoad = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(menuDisplay),_this select 0)]);
    onUnload = QUOTE(uiNamespace setVariable [ARR_2(QQGVAR(menuDisplay),nil)]);
    class controlsBackground {
        class HeaderBackground: GVAR(ACE_gui_backgroundBase) {
            idc = -1;
            SizeEx = "(((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) * 1)";
            x = "13 * (((safeZoneW / safeZoneH) min 1.2) / 40) + (safeZoneX + (safeZoneW - ((safeZoneW / safeZoneH) min 1.2))/2)";
            y = "1 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) + (safeZoneY + (safeZoneH - (((safeZoneW / safeZoneH) min 1.2) / 1.2))/2)";
            w = "13 * (((safeZoneW / safeZoneH) min 1.2) / 40)";
            h = "1 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25)";
            text = "#(argb,8,8,3)color(0,0,0,0)";
        };
        class CenterBackground: HeaderBackground {
            y = "2.1 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) + (safeZoneY + (safeZoneH - (((safeZoneW / safeZoneH) min 1.2) / 1.2))/2)";
            h = "2.9 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25)";
            text = "#(argb,8,8,3)color(0,0,0,0.8)";
            colorText[] = {0, 0, 0, "(profilenamespace getVariable ['GUI_BCG_RGB_A',0.9])"};
            colorBackground[] = {0, 0, 0, "(profilenamespace getVariable ['GUI_BCG_RGB_A',0.9])"};
        };
    };

    class controls {
        class HeaderName {
            idc = 1;
            type = CT_STATIC;
            x = "13 * (((safeZoneW / safeZoneH) min 1.2) / 40) + (safeZoneX + (safeZoneW - ((safeZoneW / safeZoneH) min 1.2))/2)";
            y = "1 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) + (safeZoneY + (safeZoneH - (((safeZoneW / safeZoneH) min 1.2) / 1.2))/2)";
            w = "13 * (((safeZoneW / safeZoneH) min 1.2) / 40)";
            h = "1 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25)";
            style = QUOTE(ST_LEFT + ST_SHADOW);
            font = "RobotoCondensed";
            SizeEx = "(((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) * 1)";
            colorText[] = {0.95, 0.95, 0.95, 0.75};
            colorBackground[] = {"(profilenamespace getVariable ['GUI_BCG_RGB_R',0.69])", "(profilenamespace getVariable ['GUI_BCG_RGB_G',0.75])", "(profilenamespace getVariable ['GUI_BCG_RGB_B',0.5])", "(profilenamespace getVariable ['GUI_BCG_RGB_A',0.9])"};
            text = QUOTE(empty);
            onLoad = QUOTE((_this select 0) ctrlSetText (GVAR(promptMenu) get 'caption'));
        };
        class edit: GVAR(ACE_gui_editBase) {
            onLoad = QUOTE(call FUNC(promptInitEdit));
            idc = 100;
            canModify = 1;
            x = "13.1 * (((safeZoneW / safeZoneH) min 1.2) / 40) + (safeZoneX + (safeZoneW - ((safeZoneW / safeZoneH) min 1.2))/2)";
            y = "2.3 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) + (safeZoneY + (safeZoneH - (((safeZoneW / safeZoneH) min 1.2) / 1.2))/2)";
            w = "12.8 * (((safeZoneW / safeZoneH) min 1.2) / 40)";
            h = "1.5 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25)";
            SizeEx = "1.5 * (((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) * 0.7)";
        };
        class btnCancel: GVAR(ACE_gui_buttonBase) {
            text = "$STR_DISP_CANCEL";
            idc = 11;
            x = "13.1 * (((safeZoneW / safeZoneH) min 1.2) / 40) + (safeZoneX + (safeZoneW - ((safeZoneW / safeZoneH) min 1.2))/2)";
            y = "3.9 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) + (safeZoneY + (safeZoneH - (((safeZoneW / safeZoneH) min 1.2) / 1.2))/2)";
            w = "5 * (((safeZoneW / safeZoneH) min 1.2) / 40)";
            h = "1 * ((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25)";
            size = "(((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) * 1)";
            SizeEx = "(((((safeZoneW / safeZoneH) min 1.2) / 1.2) / 25) * 0.7)";
            animTextureNormal = "#(argb,8,8,3)color(0,0,0,0.9)";
            animTextureDisabled = "#(argb,8,8,3)color(0,0,0,0.8)";
            animTextureOver = "#(argb,8,8,3)color(1,1,1,1)";
            animTextureFocused = "#(argb,8,8,3)color(1,1,1,1)";
            animTexturePressed = "#(argb,8,8,3)color(1,1,1,1)";
            animTextureDefault = "#(argb,8,8,3)color(1,1,1,1)";
            color[] = {1, 1, 1, 1};
            color2[] = {0, 0, 0, 1};
            colorBackgroundFocused[] = {1, 1, 1, 1};
            colorBackground[] = {1, 1, 1, 1};
            colorbackground2[] = {1, 1, 1, 1};
            colorDisabled[] = {1, 1, 1, 1};
            colorFocused[] = {0, 0, 0, 1};
            periodFocus = 1;
            periodOver = 1;
            action = QUOTE(closeDialog 2);
        };
        class btnSave: btnCancel {
            text = "$STR_DISP_OK";
            idc = 12;
            x = "20.9 * (((safeZoneW / safeZoneH) min 1.2) / 40) + (safeZoneX + (safeZoneW - ((safeZoneW / safeZoneH) min 1.2))/2)";
            action = QUOTE(closeDialog 1; call FUNC(promptReturn));
        };
    };
};
