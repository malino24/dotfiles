{ config, pkgs, ... }:

{
    # TODO: monitor arrangement
    # TODO: mouse sense

    # Enable Plasma
    services.desktopManager.plasma6.enable = true;

    # Optionally enable xserver
    services.xserver.enable = true;
}
