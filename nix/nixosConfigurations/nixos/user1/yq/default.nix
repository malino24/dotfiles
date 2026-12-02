{ config, pkgs, ... }:

{
    home.packages = [ pkgs.yq-go ];
}
