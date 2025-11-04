# SPDX-FileCopyrightText: 2025 Lord Valen
#
# SPDX-License-Identifier: MIT

{ inputs, ... }:
{
  imports = [
    inputs.treefmt-nix.flakeModule
  ];
  flake-file.inputs.treefmt-nix.url = "github:numtide/treefmt-nix";

  perSystem =
    { config, ... }:
    {
      treefmt = {
        programs = {
          nixfmt.enable = true;
          deadnix.enable = true;
        };
        settings.global.excludes = [
          "LICENSES/"
          "*.lock"
          ".envrc"
        ];
      };

      devshells.default = {
        packages = [ config.treefmt.build.wrapper ];
      };
    };
}
