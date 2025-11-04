# SPDX-FileCopyrightText: 2025 Lord Valen
#
# SPDX-License-Identifier: MIT

{
  inputs,
  ...
}:
{
  imports = [ inputs.devshell.flakeModule ];
  flake-file.inputs.devshell.url = "github:numtide/devshell";
  perSystem =
    { lib, ... }:
    {
      devshells.default = {
        commands =
          let
            mkCategory = category: attrs: attrs // { inherit category; };
            nixCategory = mkCategory "nix";
          in
          lib.map nixCategory [
            {
              name = "write-files";
              help = "Run write-files script";
              command = ''nix run "$PRJ_ROOT#write-files" "$@"'';
            }
            {
              name = "write-flake";
              help = "Run write-flake script";
              command = ''nix run "$PRJ_ROOT#write-flake" "$@"'';
            }
          ];
      };
    };
}
