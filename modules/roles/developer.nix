{ pkgs }: with pkgs; [
  eza bat jq
  claude-code
  restic
  nodejs_24
  (python3.withPackages (ps: [ ps.mutagen ]))
  deno ffmpeg
  vscodium
  nixd nixfmt
]