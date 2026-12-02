{ config, pkgs, ... }:

{
    home.packages = [ pkgs.dnsutils ];
}
