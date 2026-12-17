{
  description = "Nick's Nix Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-amd-ai.url = "github:noamsto/nix-amd-ai";

#    plasma-manager = {
#      url = "github:nix-community/plasma-manager";
#      inputs.nixpkgs.follows = "nixpkgs";
#      inputs.home-manager.follows = "home-manager";
#    };

    # neoshell.url = "git+file:///home/nick/code/neoshell";

    stylix.url = "github:danth/stylix";

    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }@inputs:
    let
      lib = nixpkgs.lib;
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      nixosConfigurations = {
        ntthinkpad = lib.nixosSystem {
          modules = [ ./hosts/ntthinkpad/configuration.nix ];
        };
        ntzenbook = lib.nixosSystem {
          modules = [ 
            inputs.nix-amd-ai.nixosModules.default
            ./hosts/ntzenbook/configuration.nix
          ];
        };
      };
      homeConfigurations = {
        "nick@ntthinkpad" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs; };
          modules = [
#            inputs.plasma-manager.homeManagerModules.plasma-manager
            inputs.stylix.homeModules.stylix
            inputs.neoshell.homeManagerModules.neoshell
            inputs.dms.homeModules.dank-material-shell
            inputs.noctalia.homeModules.default
            ./home/nick/ntthinkpad.nix
          ];
        };

        "nick@ntzenbook" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs; };
          modules = [
#            inputs.plasma-manager.homeManagerModules.plasma-manager
            inputs.stylix.homeModules.stylix
#            inputs.neoshell.homeManagerModules.neoshell
            inputs.dms.homeModules.dank-material-shell
            inputs.noctalia.homeModules.default
            ./home/nick/ntzenbook.nix
          ];
        };
      };
    };

    nixConfig = {
        extra-substituters = ["https://nix-amd-ai.cachix.org"];
        extra-trusted-public-keys = ["nix-amd-ai.cachix.org-1:F4OU4vw/lV2oiG6SBHZ+nqjl4EFJuqI4X9A7pvaBmhQ="];     
    };
}
