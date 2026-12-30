# Develop

```sh
nix run .#dev
```

Work on a short branch. Use strict TypeScript, the npm lockfile and the
[Engineering workflow](https://github.com/unixteletype/nixos/blob/main/CONTRIBUTING.md).
Run `nix fmt`, `nix flake check --no-update-lock-file` and `nix build` before review.
Keep the homepage, canonical URL and health contract covered by tests.
