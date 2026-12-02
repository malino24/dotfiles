{ config, pkgs, ... }:

{
    home.packages = [ pkgs.ldns ];
}
