{ config, pkgs, ... }:

{
    environment.systemPackages = [ pkgs.ntfs3g pkgs.ntfsprogs ];
}
