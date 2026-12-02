{ config, pkgs, ... }:
let
    baseDir = "${config.home.homeDirectory}/dotfiles/nix/nixosConfigurations/nixos/user1/kitty";
    link = file: config.lib.file.mkOutOfStoreSymlink "${baseDir}/${file}";
in
{
    home.packages = [ pkgs.kitty ];

    xdg.configFile."kitty/kitty.conf".source = link "kitty.conf";
    xdg.configFile."kitty/material-darker.conf".source = link "material-darker.conf";
}
