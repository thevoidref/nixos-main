{ pkgs, ... }: {
  boot = {
    plymouth = {
      enable = true;
      theme = "cubes";
      themePackages = with pkgs; [
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "cubes" ];
        })
      ];
    };

    # Silent boot
    consoleLogLevel = 3;
    initrd.verbose = false;
    kernelParams = [
      "quiet"
      "udev.log_level=3"
      "rd.udev.log_level=3"
      "systemd.show_status=auto"
      "rd.systemd.show_status=false"
    ];

    loader.timeout = 0;
  };
}
