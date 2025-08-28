{
  description = "valkyrie system flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
      home-manager = {
        url = "github:nix-community/home-manager";
        inputs.nixpkgs.follows = "nixpkgs";
      };
      nix-index-database = {
        url = "github:nix-community/nix-index-database";
	inputs.nixpkgs.follows = "nixpkgs";
      };
    };

  outputs = {nixpkgs, home-manager, nix-index-database, ...}: {
    homeConfigurations = {
      "valerie" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs { system = "aarch64-darwin"; };
        modules = [ 
	  ./home.nix
	  nix-index-database.homeModules.nix-index
	];
      };
    };
  };
}
