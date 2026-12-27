{
  description = "Unixteletype website";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/39b5f66b5e5b20ccd09f8bb68dfb44126068fe94";
    flake-parts.url = "github:hercules-ci/flake-parts/63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
  };
  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "aarch64-darwin" "x86_64-linux" ];
      perSystem = { pkgs, config, ... }: {
        packages.default = pkgs.runCommand "unixteletype-site" {} ''
          install -d "$out"
          cp -r ${./site}/. "$out/"
        '';
        checks.site = pkgs.runCommand "unixteletype-site-check" {} ''
          bash ${./tests/check-site.sh} ${config.packages.default}
          touch "$out"
        '';
        formatter = pkgs.nixfmt;
      };
    };
}
