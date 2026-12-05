{ config, pkgs, ... }:

{
    home.packages = with pkgs; [
        kdePackages.dolphin
        kdePackages.breeze
        kdePackages.breeze-icons
        kdePackages.plasma-integration
    ];
}
