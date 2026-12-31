{ config, pkgs, ... }:
let
    baseDir = "${config.home.homeDirectory}/dotfiles/nix/nixosConfigurations/nixos/user1/sway";
    link = file: config.lib.file.mkOutOfStoreSymlink "${baseDir}/${file}";
in
{
    xdg.configFile."sway/config".source = link "config";
    xdg.configFile."wlr-utils/config.toml".source = link "wlr-utils.toml";

    home.packages = with pkgs; [
        brightnessctl

        # Wayland-specific
        wl-clipboard

        # wlroots-specific
        wlr-utils

        # Sway-specific
        swayidle
        swaylock-effects

        # Audio
        pavucontrol
        pamixer

        # Screenshot
        grim
        slurp

        # Screen annotation
        wayscriber

        # Application launcher
        bemenu
        fuzzel
        j4-dmenu-desktop
        raffi
        rofi
        tofi
        vicinae
        walker elephant
        wmenu
    ];
}
