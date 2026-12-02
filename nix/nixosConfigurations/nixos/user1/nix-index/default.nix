{ config, pkgs, ... }:

{
    home.packages = [ pkgs.nix-index ];
}
