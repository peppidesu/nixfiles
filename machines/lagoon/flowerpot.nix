{ inputs, pkgs, ... }:
let
  port = 3001;
in
{
  users.users.flowerpot = {
    isSystemUser = true;
    group = "flowerpot";
  };
  users.groups.flowerpot = { };

  systemd.services.flowerpot = {
    description = "Flowerpot retro board";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];
    environment = {
      FLOWERPOT_ADDR = "127.0.0.1:${toString port}";
      FLOWERPOT_DB = "/var/lib/flowerpot/flowerpot.db";
    };
    serviceConfig = {
      ExecStart = "${inputs.flowerpot.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/flowerpot";
      User = "flowerpot";
      Group = "flowerpot";
      StateDirectory = "flowerpot";
      Restart = "on-failure";
      NoNewPrivileges = true;
      ProtectSystem = "strict";
      ProtectHome = true;
      PrivateTmp = true;
    };
  };

  peppidesu.caddy.publicServices.flowerpot.proxy = "http://127.0.0.1:${toString port}";
}
