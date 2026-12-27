{
  description = "system flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    musnix = {
      url = "github:musnix/musnix";
    };

    nixpkgs-plugdata.url = "github:NixOS/nixpkgs/0849a96b0e08194e4c5a029f2a0801924dc5e5d9"; # TODO: remove, temporary fix
    nixpkgs-hyprpicker.url = "github:NixOS/nixpkgs/nixos-26.05"; # TODO: remove after ext-image-copy-capture-v1 is supported by niri

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs-unstable";
        home-manager.follows = "home-manager";
      };
    };

    gopxl-shell = {
      url = "./dev-shells/gopxl";
      inputs.nixpkgs-unstable.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      chaotic,
      home-manager,
      gopxl-shell,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs-stable = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      tars-globals = import ./globals/tars.nix;
      case-globals = import ./globals/case.nix;
    in
    {
      # nixos tars config
      nixosConfigurations.tars = nixpkgs-unstable.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs;
          stable = pkgs-stable;
          globals = tars-globals;
        };
        modules = [
          ./hosts/tars/configuration.nix
          home-manager.nixosModules.home-manager
          inputs.musnix.nixosModules.musnix
          chaotic.nixosModules.default
          (
            { ... }:
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = {
                  stable = pkgs-stable;
                  inherit inputs;
                  globals = tars-globals;
                };
                users.${tars-globals.user} = {
                  imports = [
                    ./users/riki/home.nix
                    ./users/riki/tars/home.nix
                  ];
                };
              };
            }
          )

        ];
      };

      # nixos case config
      nixosConfigurations.case = nixpkgs-unstable.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs;
          stable = pkgs-stable;
          globals = case-globals;
        };
        modules = [
          ./hosts/case/configuration.nix
          home-manager.nixosModules.home-manager
          inputs.musnix.nixosModules.musnix
          chaotic.nixosModules.default
          (
            { ... }:
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = {
                  stable = pkgs-stable;
                  inherit inputs;
                  globals = case-globals;
                };
                users.${case-globals.user} = {
                  imports = [
                    ./users/riki/home.nix
                    ./users/riki/case/home.nix
                  ];
                };
              };
            }
          )

        ];
      };

      devShells.${system} = {
        gopxlDev = gopxl-shell.devShells.${system}.default;
      };

    };
}
