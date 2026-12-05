{ config, pkgs, ... }:

{
    home.packages = with pkgs; [
        (lutris.override { extraPkgs = pkgs: [ pkgs.gamescope ]; })
    ];
}
