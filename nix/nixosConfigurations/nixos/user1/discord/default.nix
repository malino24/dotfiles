{ inputs, config, pkgs, ... }:
let
    pkgs-unstable = import inputs.nixpkgs-unstable {
        inherit (pkgs.stdenv.hostPlatform) system;
        config.allowUnfree = true;
    };
in
{
    programs.discord.enable = true;
    programs.discord.package = pkgs-unstable.discord;

    programs.discord.settings = {
        "MINIMIZE_TO_TRAY" = false;
    };

    home.file."${config.xdg.configHome}/discord/settings.json".force = true;
}
