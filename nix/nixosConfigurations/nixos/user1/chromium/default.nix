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

    programs.chromium.extensions = [
        # https://chromewebstore.google.com/detail/lastpass-free-password-ma/hdokiejnpimakedhajhdlcegeplioahd
        { id = "hdokiejnpimakedhajhdlcegeplioahd"; }

        # https://chromewebstore.google.com/detail/dark-reader/eimadpbcbfnmbkopoojfekhnkhdbieeh
        { id = "eimadpbcbfnmbkopoojfekhnkhdbieeh"; }

        # https://chromewebstore.google.com/detail/ublock/epcnnfbjfcgphgdmggkamkmgojdagdnn
        { id = "epcnnfbjfcgphgdmggkamkmgojdagdnn"; }

        # https://chromewebstore.google.com/detail/betterttv/ajopnjidmegmdimjlfnijceegpefgped
        { id = "ajopnjidmegmdimjlfnijceegpefgped"; }
    ];
}
