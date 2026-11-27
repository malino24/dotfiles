{ config, pkgs, pkgs-unstable, ... }:

{
    home.packages = with pkgs-unstable; [
        (lutris.override {
            # List of additional system libraries
            extraLibraries = pkgs: [ ];

            # List of additional system packages
            extraPkgs = pkgs: [ pkgs.adwaita-icon-theme ];
        })
    ];
}
