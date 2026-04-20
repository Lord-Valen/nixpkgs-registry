# SPDX-FileCopyrightText: 2026 Lord-Valen
#
# SPDX-License-Identifier: MIT-0

{ ... }:
{
  nix.registry = builtins.fromJSON (builtins.readFile ./registry.json);
}
