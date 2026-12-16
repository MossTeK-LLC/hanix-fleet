{ ... }:
{
  imports = [ ../../groups/common/configuration.nix ../../groups/masters/configuration.nix ];
  services.hanixExample = { enable = true; port = 8080; };
  networking.hostName = "sample-master";
  fileSystems."/" = { device = "/dev/disk/by-label/nixos"; fsType = "ext4"; };
  boot.loader.grub.devices = [ "/dev/vda" ];
}
