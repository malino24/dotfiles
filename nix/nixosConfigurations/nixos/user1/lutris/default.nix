{ config, pkgs, ... }:

{
    home.packages = with pkgs; [
        (lutris-unstable.override {
            # List of additional system libraries
            extraLibraries = pkgs: [ ];

            # List of additional system packages
            extraPkgs = pkgs: [ pkgs.adwaita-icon-theme ];
        })
    ];
}
