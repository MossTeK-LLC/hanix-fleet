{ pkgs, registry, ... }:

{
  name = "hanix-fleet-registry-reference";
  nodes = {
    eligible = { ... }: {
      imports = [ registry.nixosModules.default ];
      environment.systemPackages = [ pkgs.curl ];
      services.hanixExample.enable = true;
    };
    ineligible = { ... }: {
      imports = [ registry.nixosModules.default ];
      services.hanixExample.enable = false;
    };
  };
  testScript = ''
    eligible.succeed("! systemctl is-active hanix-example.service")
    eligible.succeed("systemctl start hanix-example.service")
    eligible.wait_for_unit("hanix-example.service")
    eligible.wait_for_open_port(8080)
    eligible.succeed("curl --fail http://127.0.0.1:8080/")
    eligible.succeed("systemctl stop hanix-example.service")
    eligible.succeed("! systemctl is-active hanix-example.service")
    ineligible.succeed("! systemctl is-active hanix-example.service")
  '';
}
