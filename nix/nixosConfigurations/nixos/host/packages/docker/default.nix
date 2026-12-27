{ config, pkgs, ... }:

{
    virtualisation.docker = {
        enable = true;
    };

    users.users."user1".extraGroups = [ "docker" ];
}
