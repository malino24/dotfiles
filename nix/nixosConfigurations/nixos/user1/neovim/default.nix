{ config, pkgs, ... }:
let
    baseDir = "${config.home.homeDirectory}/dotfiles/nix/nixosConfigurations/nixos/user1/neovim";
    link = file: config.lib.file.mkOutOfStoreSymlink "${baseDir}/${file}";
in
{
    programs.neovim.enable = true;
    programs.neovim.viAlias = false;
    programs.neovim.vimAlias = false;

    programs.neovim.extraPackages = with pkgs; [
        gcc
        tree-sitter
        ripgrep
        fd

        # Lua
        stylua
        lua-language-server

        # Nix
        nil
        nixfmt
    ];

    xdg.configFile."nvim/init.lua".source = link "init.lua";
    xdg.configFile."nvim/lua".source = link "lua";
}
