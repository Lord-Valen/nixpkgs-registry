# SPDX-FileCopyrightText: 2026 Lord-Valen
#
# SPDX-License-Identifier: MIT-0

{
  description = "A NixOS Registry for Nixpkgs Channels";

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.partitions
        ./nix/flake-module.nix
      ];

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      partitions.dev = {
        extraInputsFlake = ./nix/dev;
        module = ./nix/dev/flake-module.nix;
      };
      partitionedAttrs = {
        checks = "dev";
        devShells = "dev";
        packages = "dev";
        apps = "dev";
      };

      flake =
        let
          nixosModules.default = import ./nix/module.nix;
        in
        {
          inherit nixosModules;
          nixosModule = nixosModules.default;
        };
    };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
  };
}
