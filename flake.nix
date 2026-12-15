{
  description = "Private HaNix fleet fixture consuming a pinned registry";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
    registry.url = "path:/home/moss/workspace/hanix-registry";
  };

  outputs = { nixpkgs, registry, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
    in {
      nixosModules.default = registry.nixosModules.default;
      checks = nixpkgs.lib.genAttrs systems (system:
        let pkgs = import nixpkgs { inherit system; };
        in {
          registryIntegration = pkgs.nixosTest (import ./tests/reference.nix {
            inherit pkgs registry;
          });
        });
    };
}
