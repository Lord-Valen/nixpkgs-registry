# SPDX-FileCopyrightText: 2025 Lord Valen
#
# SPDX-License-Identifier: MIT

{
  flake.registry = builtins.fromJSON (builtins.readFile ./registry.json);
}
