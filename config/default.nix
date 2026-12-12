{ lib, pkgs, ... }:

{
  imports = [
    ./system
    ./packages
    ./peripherals
    ./home.nix
  ];

  nixpkgs = {
    config = {
      allowUnfree = true;
      permittedInsecurePackages = [ "ventoy-1.1.12" ];
      allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "steam" "steam-unwrapped" ];
    };

    overlays = [
      (self: super: {
        unstable = import <nixpkgs-unstable> {
          config.allowUnfree = true;
        };

        custom = {
          anytype = import ./packages/anytype.nix;
          thymer = import ./packages/thymer.nix;
          thymercli = super.callPackage ./packages/thymercli.nix { };
        };
      })
    ];
  };
}

