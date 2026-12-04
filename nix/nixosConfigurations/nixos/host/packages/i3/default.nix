{ config, pkgs, ... }:

{
    services.xserver.enable = true;
    services.xserver.windowManager.i3.enable = true;

    services.xserver.windowManager.i3.extraPackages = with pkgs; [
        dex
        dmenu
        i3status
        i3lock
        maim
        networkmanagerapplet
        slop
        xclip
        xdotool
    ];

    services.picom.enable = true;
    services.picom.backend = "glx";
}
