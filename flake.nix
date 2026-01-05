{
  description = "NixOS installer for Raspberry Pi 4";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs = { self, nixpkgs, ... }@inputs: let
    inherit (self) outputs;
  in {
    nixosConfigurations = {
      nixos-pi-installer = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs outputs; };
        modules = [ ./nixos-pi-installer.nix ];
      };
    };
  };
}
