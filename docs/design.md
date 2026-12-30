# Website architecture

The Next.js App Router serves the homepage and a dynamic health route.
The standalone package includes the static assets and discovery files.
The infrastructure flake pins this repository independently. Its source-only
platform input provides the build and tests without evaluating any hosts.

Experimental releases may advance automatically once both native checks and the composed host pass.

See [website operations](https://github.com/unixteletype/nixos/blob/main/docs/websites.md).
