{ config, pkgs, ... }:
let
    baseDir = "${config.home.homeDirectory}/dotfiles/nix/nixosConfigurations/nixos/user1/sway";
    link = file: config.lib.file.mkOutOfStoreSymlink "${baseDir}/${file}";
in
{
    xdg.configFile."sway/config".source = link "config";
    xdg.configFile."wlr-utils/config.toml".source = link "wlr-utils.toml";

    home.packages = with pkgs; [
        kdePackages.breeze

        brightnessctl
        grim
        pavucontrol
        pamixer
        slurp
        swayidle
        swaylock
        wayscriber
        wl-clipboard
        wlr-utils
        wmenu
    ];
}
