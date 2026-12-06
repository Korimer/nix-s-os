{ config, presets, ... }:
{
  imports = [ presets.vpn ];
  my.secretGroups = [ "csu-vpn" ];

  vpnNamespaces.csu-vpn = {
    enable = true;
    namespaceAddress = "192.168.15.3"; # default is 192.168.15.1
    wireguardConfigFile = config.age.secrets."wg-csu-conf".path;
    allowedIngress = [];
    allowedEgress = [];
    portMappings = [];
    vpn.allowedTCPPorts = [];
    vpn.allowedUDPPorts = [];
  };
}
