{
  description = "A flake providing a wrapped nvim package";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    wrappers = {
      url = "github:nix-community/nix-wrapper-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      wrappers,
      self,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      wrappedModule = (
        {
          config,
          lib,
          wlib,
          pkgs,
          options,
          ...
        }:
        {
          imports = [ wlib.wrapperModules.neovim ];

          options.devProfile = lib.mkOption {
            description = "pure vs impure path for the config files";
            default = false;
            type = lib.types.bool;
          };

          config = {
            settings = {
              config_directory = if config.devProfile then "/home/martin/wrappers/nvim" else ./.;
              aliases = [
                "v"
                "test-v"
                "abc"
              ];
            };

            # copiado de nix flake init -t github:nix-community/nix-wrapper-modules#neovim permite tener runtimePkgs en cada spec
            specMods =
              { ... }:
              {
                options.runtimePkgs = options.runtimePkgs // {
                  description = ''
                    A runtimePkgs spec field to put packages on the PATH.
                    If the spec is disabled, this value will not be included in the resulting neovim derivation.
                  '';
                };
              };
            runtimePkgs = config.specCollect (acc: v: acc ++ (v.runtimePkgs or [ ])) [ ];

            specs.general = {
              data = with pkgs.vimPlugins; [
                conform-nvim
                blink-cmp
                nvim-lspconfig
                (nvim-treesitter.withPlugins (
                  p: with p; [
                    c
                    lua
                    nix
                  ]
                ))
              ];
              runtimePkgs = with pkgs; [ tree-sitter ];
            };
            specs.nix = {
              data = null;
              runtimePkgs = with pkgs; [
                nixd
                nixfmt
              ];
            };
            specs.lua = {
              data = null;
              runtimePkgs = with pkgs; [
                stylua
                lua-language-server
              ];
            };
            specs.c = {
              data = null;
              runtimePkgs = with pkgs; [
                clang-tools
                # is this runtime?
                gcc
              ];
            };
          };
        }
      );

      packages.${system} = {
        default = wrappers.lib.evalPackage [
          { inherit pkgs; }
          self.wrappedModule
        ];
        dev = wrappers.lib.evalPackage [
          { inherit pkgs; }
          self.wrappedModule
          { config.devProfile = true; }
        ];
      };

      nixosModules.default = {
        environment.systemPackages = [
          self.packages.${pkgs.stdenv.hostPlatform.system}.default
          pkgs.gcc
        ];
      };
    };
}
