# SPDX-FileCopyrightText: 2026 Lord-Valen
#
# SPDX-License-Identifier: MIT-0

let
  nixosModules.default = import ./nix/module.nix;
  registry = builtins.fromJSON (builtins.readFile ./nix/registry.json);
in
{
  inherit nixosModules registry;
  nixosModule = nixosModules.default;
}
