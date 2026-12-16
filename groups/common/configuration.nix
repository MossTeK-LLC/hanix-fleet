{ ... }:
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
}
