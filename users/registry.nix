{
  void = {
    description = "Andre";
    roles       = [ "dev" "admin" "designer" ];
    extraGroups = [ "wheel" "networkmanager" "video" "render" "lp" "scanner" "docker" "input" "uinput"];
    shell       = "fish";

    dotfilesUrl = "https://github.com/thevoidref/dotfiles.git";
    gitName     = "thevoidref";
    gitEmail    = "thevoidref@gmail.com";
  };
  # Insert other users here
}
