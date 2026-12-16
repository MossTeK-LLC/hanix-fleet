{ lib, ... }:
{
  system.stateVersion = "24.11";
  networking.useDHCP = false;
  environment.etc."hanix/fleet-template".text = "canonical";
  users.groups.hanix-agent = { };
  users.groups.hanix-controller = { };
  users.users.hanix-agent = {
    isSystemUser = true;
    group = "hanix-agent";
    shell = "/run/current-system/sw/bin/nologin";
  };
  users.users.hanix-controller = {
    isSystemUser = true;
    group = "hanix-controller";
    shell = "/run/current-system/sw/bin/nologin";
  };
  virtualisation.vmVariant = {
    fileSystems."/" = lib.mkForce { device = "/dev/vda"; fsType = "ext4"; };
    boot.loader.grub.devices = lib.mkForce [ "/dev/vda" ];
    virtualisation.qemu.networkingOptions = [
      "-netdev bridge,id=vmnet,br=virbr0"
      "-device virtio-net-pci,netdev=vmnet"
    ];
  };
}
