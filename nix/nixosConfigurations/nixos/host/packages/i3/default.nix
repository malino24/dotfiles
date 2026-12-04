{ config, pkgs, ... }:

{
    services.xserver.enable = true;
    services.xserver.windowManager.i3.enable = true;

    services.xserver.windowManager.i3.extraPackages = with pkgs; [
        dmenu
        i3status
        i3lock
    ];
}
