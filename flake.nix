{
  description = "Unixteletype website";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/39b5f66b5e5b20ccd09f8bb68dfb44126068fe94";
    flake-parts.url = "github:hercules-ci/flake-parts/63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    platform = {
      url = "github:unixteletype/nixos/f6e07235eb39afaceb3f8d212e3318c05f121566";
      flake = false;
    };
  };
  outputs =
    inputs@{ flake-parts, platform, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        (import (platform + "/platform/next") {
          npmDepsHash = "sha256-KoEEOKjZk3f98O7G0ZkSgtz/mdxrEc+B4+Rgg4wszbQ=";
        })
      ];
    };
}
