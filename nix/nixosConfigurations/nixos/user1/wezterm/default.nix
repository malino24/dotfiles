{ config, pkgs, ... }:
let
    baseDir = "${config.home.homeDirectory}/dotfiles/nix/nixosConfigurations/nixos/user1/wezterm";
    link = file: config.lib.file.mkOutOfStoreSymlink "${baseDir}/${file}";
in
{
    home.packages = with pkgs; [
        wezterm
        fish
        nerd-fonts.jetbrains-mono
    ];

    xdg.configFile."wezterm/wezterm.lua".source = link "wezterm.lua";
}
