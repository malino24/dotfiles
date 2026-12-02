{ config, pkgs, ... }:

{
    home.packages = [ pkgs.pciutils ];
}
