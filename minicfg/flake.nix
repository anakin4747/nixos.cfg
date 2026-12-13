{
  description = "Neovim environment with LSPs and tools";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
    kconfig-language-server = {
      url = "github:anakin4747/kconfig-language-server";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wksls = {
      url = "github:anakin4747/wksls";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dtls = {
      url = "github:anakin4747/anakins-dtls";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    bpfls = {
      url = "git+https://github.com/anakin4747/bpfls?submodules=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, neovim-nightly-overlay, ... }:
    let
      inherit (inputs) kconfig-language-server wksls dtls bpfls;
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ neovim-nightly-overlay.overlays.default ];
      };

      language-server-bitbake = pkgs.callPackage ./language-server-bitbake/package.nix {};
      make-ls = pkgs.callPackage ./make-ls/package.nix {};

      scripts = pkgs.stdenv.mkDerivation {
        name = "scripts";
        src = ./scripts;
        installPhase = ''
          mkdir -p $out/bin
          find . -maxdepth 1 -type f -executable -exec ln -s $src/{} $out/bin/{} \;
        '';
      };
    in {
      packages.${system}.default = pkgs.buildEnv {
        name = "nvim-env";
        paths = with pkgs; [
          scripts
          (pkgs.neovim.overrideAttrs (old: {
            patches = (old.patches or []) ++ [
              ../patches/0001-jump-on-one-item-for-references-and-implementation.patch
              ../patches/0001-runtime-compiler-No-compiler-plugin-for-oelint-adv.patch
              ../patches/0001-feat-terminal-enable-folding-in-the-terminal-emulato.patch
            ];
          }))
          autotools-language-server
          awk-language-server
          bash-language-server
          clang-tools
          neocmakelsp
          cscope
          docker-language-server
          dot-language-server
          fzf
          gcc
          gopls
          kconfig-language-server.packages.${system}.default
          wksls.packages.${system}.default
          language-server-bitbake
          dtls.packages.${system}.default
          bpfls.packages.${system}.default
          lazygit
          lsof
          lua-language-server
          make-ls
          jq
          nil
          nodejs_24
          oelint-adv
          psmisc
          python3
          pyright
          rust-analyzer
          shellcheck
          shfmt
          systemd-language-server
          texlab
          tinymist
          tree-sitter
          typescript-language-server
          ripgrep
          universal-ctags
          wl-clipboard
          xdg-utils
          yaml-language-server
          zuban
        ];
      };
    };
}
