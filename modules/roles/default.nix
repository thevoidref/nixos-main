{ pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # Core User Environment
    btop
    nvtopPackages.amd
    duf
    ncdu

    # File management
    thunar
    yazi
    ripgrep
    zoxide
    fd
    converseen

    audacity
    img2pdf
    qpdf
    pdfarranger
    curl
    wget
    git
    tmux
    fuzzel
    tree
    broot
    fastfetch
    vesktop
    ghostty
    hyprpicker
    cmatrix
    kooha

    # Data Sync & Cloud Storage Layers
    rclone

    # Universal Archives
    gzip 
    bzip2 
    xz
    unzip
    zip

    obsidian   
    onlyoffice-desktopeditors 

    tor-browser

    appimage-run
    steam-run
    xwayland
    xdpyinfo
    xeyes
    mesa-demos
    vulkan-tools
    gdb
    file

    # Stream
    deezer-desktop
    ffmpeg
    cava
    tauon
    playerctl
    picard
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
  ];
}