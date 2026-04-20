<!--
SPDX-FileCopyrightText: 2026 Lord-Valen

SPDX-License-Identifier: CC0-1.0
-->

# nixpkgs-registry

A NixOS flake registry for all Nixpkgs channels, from 13.10 to the present. Once applied, channels are reachable by short name in flake inputs:

```nix
inputs.nixpkgs.url = "nixpkgs-unstable";
inputs.nixpkgs.url = "nixos-24_11";
```

## Usage

### With flakes

Add as a flake input and import the NixOS module:

```nix
{
  inputs.nixpkgs-registry.url = "github:Lord-Valen/nixpkgs-registry";
}
```

```nix
{ inputs, ... }:
{
  imports = [ inputs.nixpkgs-registry.nixosModules.default ];
}
```

Or reference the registry output directly:

```nix
nix.registry = inputs.nixpkgs-registry.registry;
```

### Without flakes

Import the NixOS module:

```nix
let nixpkgs-registry = import (fetchTarball "https://github.com/Lord-Valen/nixpkgs-registry/archive/main.tar.gz") { };
in { imports = [ nixpkgs-registry.nixosModules.default ]; }
```

Or reference the registry directly:

```nix
let nixpkgs-registry = import (fetchTarball "https://github.com/Lord-Valen/nixpkgs-registry/archive/main.tar.gz") { };
in { nix.registry = nixpkgs-registry.registry; }
```

## Development

```sh
nix fmt          # format
nix flake check  # run checks
cargo run        # regenerate nix/registry.json from the NixOS S3 bucket
```
