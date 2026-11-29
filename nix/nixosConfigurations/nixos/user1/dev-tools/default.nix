{ config, pkgs, lib, ... }:

{
    home.packages = with pkgs; [
        universal-ctags

        # C/C++
        pkg-config
        ccache
        (lib.hiPrio gcc)
        (lib.lowPrio clang)
        gdb
        clang-tools
        cmake
        gnumake
        meson
        ninja

        # C#
        dotnet-sdk
        csharp-ls
        netcoredbg

        # Go
        go
        gopls
        delve
        golangci-lint

        # Haskell
        ghc
        cabal-install
        haskell-language-server

        # Java
        jdk21
        maven
        gradle
        jdt-language-server

        # Node
        nodejs
        pnpm
        typescript-language-server

        # Lua
        lua
        lua-language-server

        # Nim
        nim
        nimble
        nimlangserver

        # OCaml
        ocaml
        dune_3
        ocamlPackages.ocaml-lsp

        # Python
        python3
        uv

        # Rust
        cargo
        rustc
        rustfmt
        clippy
        rust-analyzer

        # Zig
        zig
        zls
    ];

    # C#
    home.sessionVariables.DOTNET_CLI_TELEMETRY_OPTOUT = "1";
    home.sessionVariables.DOTNET_NO_LOGO = "1";

    # Rust
    home.sessionVariables.RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
}
