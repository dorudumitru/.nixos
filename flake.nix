{
  description = "NixOS";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dms-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # umbriel = {
    #   url = "github:noctalia-dev/umbriel";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    oniri = {
      url = "github:Antiz96/oniri";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    codex-cli-nix = {
      url = "github:sadjow/codex-cli-nix";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nuvio = {
      url = "github:adamcolwell/NuvioDesktop/Dev";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      mkHost =
        {
          hostname,
          system ? "x86_64-linux",
        }:

        nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit inputs hostname;
          };

          modules = [
            ./hosts/${hostname}/configuration.nix

            home-manager.nixosModules.home-manager

            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.dorudumitru = import ./hosts/${hostname}/home.nix;
                backupFileExtension = "backup";
                extraSpecialArgs = { inherit inputs; };
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        desktop = mkHost {
          hostname = "desktop";
        };

        # laptop = mkHost {
        #   hostname = "laptop";
        # };
      };
    };
}
