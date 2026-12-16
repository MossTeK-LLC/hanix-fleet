{ ... }:
{
  imports = [ ../../groups/common/configuration.nix ../../groups/slaves/configuration.nix ];
  networking.hostName = "sample-slave";
  fileSystems."/" = { device = "/dev/disk/by-label/nixos"; fsType = "ext4"; };
  boot.loader.grub.devices = [ "/dev/vda" ];
}
