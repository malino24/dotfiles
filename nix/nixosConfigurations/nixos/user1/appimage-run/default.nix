{ config, pkgs, ... }:

{
    home.packages = [ pkgs.appimage-run ];
}
