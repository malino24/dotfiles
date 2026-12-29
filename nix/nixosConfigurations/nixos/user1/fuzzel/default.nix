{ config, pkgs, ... }:
let
    baseDir = "${config.home.homeDirectory}/dotfiles/nix/nixosConfigurations/nixos/user1/fuzzel";
    link = file: config.lib.file.mkOutOfStoreSymlink "${baseDir}/${file}";
in
{
    home.packages = [ pkgs.fuzzel ];

    xdg.configFile."fuzzel/fuzzel.ini".source = link "fuzzel.ini";
}
