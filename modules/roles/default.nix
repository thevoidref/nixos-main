{ pkgs, ... }: {

  programs.nix-index-database.comma.enable = true;
  programs.nix-ld.enable = true;
  programs.direnv = { enable = true; nix-direnv.enable = true; };
  programs.gpu-screen-recorder.enable = true;

  environment.systemPackages = with pkgs; [
    btop ncdu
    yazi ripgrep zoxide fd file
    curl git tmux
    fuzzel cliphist hyprpicker ghostty cmatrix
    vesktop notesnook onlyoffice-desktopeditors
    chromium
    rbw
    _7zip-zstd unzip zip
    rclone
    qpdf pdfarranger
    audacity ffmpeg playerctl tauon picard
    tor-browser
  ];

  imports = [
    ../shells

    ../programs/appimage
    ../programs/firefox
    ../programs/nvim
    ../programs/syncthing
    ../programs/docker
    ../programs/thunar
    ../programs/obs
    ../programs/founder
    ../programs/virt-manager
  ];
}