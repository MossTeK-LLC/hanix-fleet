{ ... }:
{
  imports = [
    ../../groups/common/configuration.nix
    ../../groups/slaves/configuration.nix
  ];
  networking.hostName = "replace-me";
}
