{ ... }:
{
  system.stateVersion = "24.11";
  networking.useDHCP = false;
  environment.etc."hanix/fleet-template".text = "canonical";
}
