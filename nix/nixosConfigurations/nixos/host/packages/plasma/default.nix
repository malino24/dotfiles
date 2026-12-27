{ config, pkgs, ... }:

{
    # TODO: monitor arrangement
    # TODO: mouse sense
    # TODO: dark mode
    # TODO: wallpaper
    # TODO: remove audio icons on taskbar (Icons Only Manager)
    # TODO: hovering an taskbar icon shows all frames
    # TODO: taskbar icon order (which are pinned and in which order)

    # Enable Plasma
    services.desktopManager.plasma6.enable = false;

    # Optionally enable xserver
    services.xserver.enable = true;
}
