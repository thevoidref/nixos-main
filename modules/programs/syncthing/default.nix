{ pkgs, ... }: {
  services.syncthing = {
    enable = true;
    openDefaultPorts = true;

    user = "void";
    dataDir = "/home/void/Share";
    configDir = "/home/void/.config/syncthing";
  };

  networking.firewall.allowedTCPPorts = [ 8384 ];
}