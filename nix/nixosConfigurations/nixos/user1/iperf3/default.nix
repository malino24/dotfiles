{ config, pkgs, ... }:

{
    home.packages = [ pkgs.iperf3 ];
}
