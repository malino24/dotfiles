{ config, pkgs, ... }:

{
    programs.discord.enable = true;
    programs.discord.package = pkgs.discord-unstable;

    programs.discord.settings = {
        "MINIMIZE_TO_TRAY" = false;
    };

    home.file."${config.xdg.configHome}/discord/settings.json".force = true;
}
