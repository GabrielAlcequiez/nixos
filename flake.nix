{
  description = "Flakes with Disko and Home-Manager";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcord.url = "github:4evy/nixcord";

    noctalia = {
      url = "github:noctalia-dev/noctalia";
    };

    umbriel = {
      url = "github:noctalia-dev/umbriel";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  }; 

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, disko, noctalia, helium, ... }@inputs:
  let
    pkgs-unstable = import nixpkgs-unstable {
        system = "x86_64-linux";
        config.allowUnfree = true;
    };
  in {
    nixosConfigurations.nixos33 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs pkgs-unstable; };
      modules = [
        disko.nixosModules.disko
        ./disko.nix
        ./configuration.nix
        inputs.noctalia-greeter.nixosModules.default
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.gxbbab = import ./home/home.nix;
            backupFileExtension = "backup";
            extraSpecialArgs = { inherit inputs pkgs-unstable; };
          };
        }
      ];
    };
  };
}
