{...}: {
  services.roon-server = {
    enable = true;
    openFirewall = true;
  };
  services.avahi.enable = true;
  networking.firewall.allowedTCPPorts = [ 55002 ];
}