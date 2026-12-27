# Unixteletype

The standalone, Nix-packaged source of https://www.unixteletype.xyz/.

- `nix build`: produce static website files in `result/`.
- `nix flake check`: check the canonical URL and discovery files.
- `nix develop` is not required; edit files in `site/`.

NixOS consumes the pinned package; this repository contains no server credentials.
