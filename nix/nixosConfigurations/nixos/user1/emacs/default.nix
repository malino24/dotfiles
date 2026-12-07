{ config, pkgs, ... }:
let
    baseDir = "${config.home.homeDirectory}/dotfiles/nix/nixosConfigurations/nixos/user1/emacs";
    link = file: config.lib.file.mkOutOfStoreSymlink "${baseDir}/${file}";
in
{
    services.emacs.enable = false;
    services.emacs.client.enable = true;

    programs.emacs = {
        enable = true;
        package = pkgs.emacs-pgtk;

        extraPackages = epkgs: [
            epkgs.base16-theme
            epkgs.company
            epkgs.direnv
            epkgs.envrc
            epkgs."ido-completing-read+"
            epkgs.ido-vertical-mode
            epkgs.go-mode
            epkgs.haskell-mode
            epkgs.lsp-mode
            epkgs.lua-mode
            epkgs.magit
            epkgs.move-text
            epkgs.multiple-cursors
            epkgs.nerd-icons-dired
            epkgs.nim-mode
            epkgs.nix-mode
            epkgs.pdf-tools
            epkgs.rust-mode
            epkgs.smex
            epkgs.use-package
            epkgs.tuareg # OCaml
            epkgs.vterm
            epkgs.which-key
            epkgs.zig-mode
        ];
    };

    home.packages = with pkgs; [
        # LSPs
        llvmPackages.clang-tools

        # Fonts
        nerd-fonts.jetbrains-mono
        nerd-fonts.caskaydia-cove
    ];

    xdg.configFile."emacs/init.el".source = link "init.el";
    xdg.configFile."emacs/lisp".source = link "lisp";

    home.shellAliases = {
        "ec" = "emacsclient -nc";
    };
}
