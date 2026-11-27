{ config, pkgs, ... }:

{
    programs.chromium.enable = true;

    programs.chromium.package = pkgs.vivaldi.override {
        commandLineArgs = "--password-store=kwallet6";
    };

    # TODO: delete tab switches to the right tab
    # TODO: switching tab switches in order
    # TODO: default zoom 120%
    # TODO: start new browser with last session
    # TODO: theme to dark
    # TODO: disallow mouse gestures

    # TODO: search DuckDuckGo Yes AI
    # TODO: search DuckDuckGo No AI
    # TODO: search dict.cc
    # TODO: search youtube.com
    # TODO: search np / no / hmo (Nix Search)
    # TODO: search ...

    programs.chromium.extensions = [
        # https://chromewebstore.google.com/detail/lastpass-free-password-ma/hdokiejnpimakedhajhdlcegeplioahd
        { id = "cjpalhdlnbpafiamejdnhcphjbkeiagm"; }

        # https://chromewebstore.google.com/detail/dark-reader/eimadpbcbfnmbkopoojfekhnkhdbieeh
        { id = "eimadpbcbfnmbkopoojfekhnkhdbieeh"; }
    ];
}
