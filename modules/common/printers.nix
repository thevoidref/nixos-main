{ config, lib, pkgs, ... }:

# Network printers by priority: the first reachable one is added to CUPS
# (IPP Everywhere) and set as default. Runs at boot and every 2 min,
# never blocks nixos-rebuild.
let
  cfg = config.my.printers;
  list = lib.concatMapStringsSep " " (p: "${p.name}:${p.ip}") cfg;

  failover = pkgs.writeShellScript "printer-failover" ''
    set -u
    current="$(lpstat -d 2>/dev/null | awk '{print $NF}' || true)"

    for printer in ${list}; do
      name="''${printer%%:*}"
      ip="''${printer##*:}"
      ping -c1 -W1 "$ip" >/dev/null 2>&1 || continue

      lpstat -p "$name" >/dev/null 2>&1 \
        || lpadmin -p "$name" -E -v "ipp://$ip/ipp/print" -m everywhere

      if [ "$current" != "$name" ]; then
        echo "Default printer: $current -> $name"
        lpadmin -d "$name"
      fi
      exit 0
    done
  '';
in
{
  options.my.printers = lib.mkOption {
    type = lib.types.listOf (lib.types.submodule {
      options = {
        name = lib.mkOption { type = lib.types.str; };
        ip   = lib.mkOption { type = lib.types.str; };
      };
    });
    default = [];
    description = "Network printers, highest priority first.";
  };

  config = lib.mkIf (cfg != []) {
    systemd.services.printer-failover = {
      description = "Printer setup and priority selection";
      after = [ "cups.service" "network-online.target" ];
      wants = [ "network-online.target" ];
      path = with pkgs; [ cups iputils gawk ];
      serviceConfig.Type = "oneshot";
      script = "${failover}";
    };

    systemd.timers.printer-failover = {
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnBootSec = "30s";
        OnUnitActiveSec = "2min";
      };
    };
  };
}
