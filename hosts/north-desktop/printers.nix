{ pkgs, ... }:

let
  epsonscan2-net = pkgs.epsonscan2.override {
    withNonFreePlugins = true;
  };
in
{
  nixpkgs.config.allowUnfree = true;

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      epson-escpr2
      cups-filters
    ];
  };

  hardware.sane = {
    enable = true;
    extraBackends = [
      epsonscan2-net
      pkgs.sane-airscan
    ];
  };

  environment.systemPackages = [
    epsonscan2-net
    pkgs.kdePackages.skanpage
  ];

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}