# SPDX-FileCopyrightText: 2025 Lord Valen
#
# SPDX-License-Identifier: MIT

{
  inputs,
  config,
  ...
}:
{
  imports = [
    inputs.flake-parts.flakeModules.modules
    inputs.flake-file.flakeModules.default
  ];
  flake-file.description = "A NixOS Registry for Nixpkgs Channels";
  flake-file.inputs.flake-parts.url = "github:hercules-ci/flake-parts";
  flake-file.inputs.import-tree.url = "github:vic/import-tree";
  flake-file.inputs.flake-file.url = "github:vic/flake-file";
  flake-file.inputs.allfollow.url = "github:spikespaz/allfollow";
  flake-file.inputs.systems.url = "github:nix-systems/default";
  flake-file.outputs = ''
    inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules)
  '';
  systems = import inputs.systems;

  flake-file.inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz";
  flake-file.inputs.nixpkgs-lib =
    if config.flake-file.inputs ? nixpkgs then
      { follows = "nixpkgs"; }
    else
      { url = "github:nix-community/nixpkgs.lib"; };
}
