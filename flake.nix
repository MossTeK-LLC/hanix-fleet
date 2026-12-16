{
  description = "Canonical HaNix fleet template";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
    hanix.url = "github:MossTeK-LLC/hanix/5ff559137793625e5ab8d4580a235e3312881d29";
    registry.url = "github:MossTeK-LLC/hanix-registry/4aed50ad17a30b269b4cb368931ba1884ea8fbe9";
    sops-nix.url = "github:Mic92/sops-nix";
  };

  outputs = { nixpkgs, hanix, registry, sops-nix, ... }:
    let
      system = "x86_64-linux";
      nodeNames = builtins.filter (name: builtins.pathExists (./nodes + "/${name}/configuration.nix"))
        (builtins.attrNames (builtins.readDir ./nodes));
      nodeConfiguration = name: nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          (hanix + "/nix/modules/agent.nix")
          (hanix + "/nix/modules/application.nix")
          (hanix + "/nix/modules/etcd.nix")
          (hanix + "/nix/modules/nfs.nix")
          sops-nix.nixosModules.sops
          (./nodes + "/${name}/configuration.nix")
          (if name == "sample-master" then registry.nixosModules.default else { }) ];
      };
    in {
      nixosConfigurations = builtins.listToAttrs (map (name: {
        inherit name;
        value = nodeConfiguration name;
      }) nodeNames);
      templates.default = {
        description = "Canonical HaNix fleet template";
        path = ./.;
      };
      nixosModules.registry = registry.nixosModules.default;
      packages.${system}.hanix = hanix.packages.${system}.default;
      checks.${system}.template-layout = nixpkgs.legacyPackages.${system}.runCommand "hanix-fleet-template-layout" { } ''
        test -f ${./groups/common/configuration.nix}
        test -f ${./groups/masters/configuration.nix}
        test -f ${./groups/slaves/configuration.nix}
        test -f ${./templates/node/configuration.nix}
        test ! -e configuration.nix
        touch $out
      '';
    };
}
