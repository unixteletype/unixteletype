# Unixteletype
Full Next.js App Router application for [`unixteletype`](https://unixteletype.xyz).

## Develop on your Mac
```sh
nix develop
npm ci
npm run dev
```
Edit app/page.tsx and app/globals.css. Development runs on localhost only.
Use npm only for project-local JavaScript dependencies; Node and the reproducible runtime are provided by Nix. Never commit node_modules, .next or secrets.

All authored web source and configuration must be TypeScript (.ts/.tsx). Strict type checking and the source guard are required for every build. Generated JavaScript is only build output.

## Test
```sh
nix develop -c npm run typecheck
nix flake check
nix build
```
When changing npm dependencies, regenerate package-lock.json and update npmDepsHash in flake.nix (Nix reports the expected hash on a deliberate fakeHash build). CI tests both architectures and the runtime HTTP health, canonical URL, assets and discovery files.

Production uses the standalone package and NixOS services, not npm install on the server. Submit changes to main through GitHub; tested website revisions are promoted by the infrastructure workflow. Keep /api/health available for deployment checks. Read the infrastructure repository for promotion status and rollback.

Open http://127.0.0.1:3100/ for the local editor preview. The server checks use a separate port, so they do not interrupt it.
