{ config, pkgs, lib, ... }:

{
    programs.sway.enable = true;
    programs.sway.xwayland.enable = true;
    programs.sway.wrapperFeatures.base = true;
    programs.sway.wrapperFeatures.gtk = true;
    programs.sway.extraOptions = [ "--unsupported-gpu" ];

    services.displayManager.defaultSession = "sway";

    security.rtkit.enable = true;

    services.pipewire.enable = true;
    services.pipewire.alsa.enable = true;
    services.pipewire.alsa.support32Bit = true;
    services.pipewire.pulse.enable = true;

    services.gnome.gnome-keyring.enable = true;
    security.polkit.enable = true;

    xdg.portal.enable = true;
    xdg.portal.wlr.enable = true;

    xdg.portal.wlr.settings.screencast = {
        chooser_type = "simple";
        chooser_cmd = "${lib.getExe' pkgs.wlr-utils "wlr-chooser"}";
        # optional: nur Fenster anzeigen, 4x3-Raster
        # chooser_cmd = "${lib.getExe' pkgs.wlr-utils "wlr-chooser"} --windows --grid 4x3";
    };

    xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

    xdg.portal.config.sway = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
    };

    environment.systemPackages = [ pkgs.wlr-utils ];
}
