{
  description = "Heretic Nix";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-25.11";

  outputs = { self, nixpkgs, systems }:
  let
    eachSystem = f: nixpkgs.lib.genAttrs (import systems) (system: f nixpkgs.legacyPackages.${system});
  in
  {
    legacyPackages = eachSystem (pkgs: rec {
      buildGoModule = pkgs.callPackage ./heretic-go-module.nix { };

      sample = buildGoModule {
        pname = "sample";
        version = "0";
        src = ./sample;
      };
    });
  };
}
