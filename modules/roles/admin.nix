{ pkgs }: with pkgs; [
  wev rsync
  gptfdisk cryptsetup smartmontools nvme-cli
  pciutils usbutils lsof
  mtr
]