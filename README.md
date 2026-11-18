# NixOS — TLDR

Nov 18, 2026 · @Andre

## Workflow quotidien

Une règle : tout passe par le repo `~/Code/Nixos/main`, jamais d'install à la main.

1. Modifier un `.nix`
2. `git add -A` (un flake ignore les fichiers non suivis par git)
3. `nh os switch .` (rebuild + activation, avec le diff des paquets)
4. Ça marche → `git commit -m "..."`

| Besoin | Commande |
| --- | --- |
| Rebuild + activer | `nh os switch .` |
| Tester sans garder au reboot | `nh os test .` |
| Activer seulement au prochain boot | `nh os boot .` |
| Mettre à jour nixpkgs + inputs | `nix flake update` puis `nh os switch .` |
| Mettre à jour juste nixpkgs | `nix flake update nixpkgs` |
| Revenir à la génération précédente | `sudo nixos-rebuild switch --rollback` |
| Choisir une génération au boot | maintenir Espace au démarrage (menu caché, timeout 0) |
| Lister les générations | `nh os info` |

Après un `nix flake update`, commit aussi `flake.lock` : c'est lui qui fige les versions.

## Nouveaux outils

Les 4 à connaître absolument : comma, nh, direnv, rbw.

| Outil | Sert à | Commandes clés |
| --- | --- | --- |
| comma | Lancer n'importe quel paquet sans l'installer | `, nmap -sn 192.168.1.0/24` · `, testdisk` · `, magick in.png out.webp` |
| nh | Rebuild et nettoyage lisibles | `nh os switch .` · `nh clean all --keep 3` · `nh search <paquet>` |
| direnv + nix-direnv | Outils par projet, chargés en entrant dans le dossier | `echo "use flake" > .envrc` puis `direnv allow` |
| nix-ld | Lancer des binaires précompilés (non-Nix) | rien à faire, ça marche |
| rbw | Bitwarden en CLI, avec agent (remplace bitwarden-cli) | `rbw config set email <mail>` · `rbw login` · `rbw get <nom>` · `rbw ls` · `rbw sync` |
| zoxide | `cd` intelligent | `z <bout de nom>` · `zi` (choix interactif) |
| yazi | Explorateur de fichiers terminal | `yazi` |
| ripgrep / fd | Chercher dans / des fichiers | `rg <texte>` · `fd <nom>` |
| eza / bat | `ls` et `cat` en mieux | `eza -la --tree` · `bat fichier` |
| fwupd | Mises à jour firmware / BIOS | `fwupdmgr refresh` puis `fwupdmgr update` |
| n8n | Automatisations (service) | http://localhost:5678 |
| PostgreSQL | Base de données (service) | `sudo -u postgres psql` |
| Imprimantes | Ajout auto + choix par priorité | `lpstat -d` · `journalctl -u printer-failover` |
| Ollama (dell) | IA locale sur le GPU AMD | `ollama run <modèle>` |

Retirés car rarement utilisés : nmap, testdisk, ddrescue, terraform, ansible, etc. → `, <outil>` quand tu en as besoin.

Nouveau projet de dev : `nix flake init -t github:the-nix-way/dev-templates#node` (ou `#python`, `#c-cpp`), puis `echo "use flake" > .envrc; and direnv allow`. Les compilateurs n'existent que dans ce dossier.

## Ancien vs nouveau paradigme

Avant : tout installer « au cas où », config dupliquée par machine. Maintenant : une base commune, le minimum installé, le reste à la demande.

| Sujet | Avant | Maintenant |
| --- | --- | --- |
| Outils rares | Installés en global | `, outil` (comma), rien d'installé |
| Compilateurs, toolchains | gcc, cmake… en global | Par projet : `flake.nix` + direnv |
| Config commune | Seulement dans north-desktop, dell cassé | `modules/common/`, importé par tous les hosts |
| Un host | Tout : boot, locale, réseau… | Juste matériel + GPU + imprimantes |
| Services (n8n, postgres) | Paquets dans un rôle | Modules `services.*` (démarrés par systemd) |
| Imprimantes | Script dell + module desktop désactivé | `my.printers = [ … ]` par host, ordre = priorité |
| noctalia | Input flake + cache cachix | Paquet nixpkgs `noctalia` |
| CUDA / ROCm | Global (compilation locale) | Seulement sur le host qui a le GPU |
| Noyau | `linuxPackages_latest` | Noyau LTS par défaut (compatible NVIDIA) |
| Nettoyage | `nix.gc` sur le desktop seulement | `nh clean` auto sur tous les hosts |

```
flake.nix               inputs: nixpkgs 26.05, nix-index-database
hosts/
  registry.nix          liste des machines (system, users, envs)
  setup.nix             importe common + display + envs
  north-desktop/        hardware, graphics (NVIDIA, OBS CUDA), uinput, imprimante
  dell-laptop/          hardware, graphics (AMD, ollama), power, imprimantes
modules/
  common/               boot, nix, locale, clavier, réseau, audio, impression, zram, fwupd
  display/              sddm, polices, curseurs, gtk
  environment/          niri, gnome
  programs/             firefox, nvim, obs, docker, syncthing, founder (n8n + postgres)
  roles/                default (pour tous) + admin, developer, designer (paquets par user)
users/                  registry (users + rôles), lists, setup
```

Ajouter une machine : `nixos-generate-config` → copier `hardware.nix` dans `hosts/<nom>/`, créer `default.nix` (stateVersion, imports, `my.printers`), ajouter l'entrée dans `hosts/registry.nix`.

## Store : nettoyage et optimisation

Tout est automatique : tu n'as rien à lancer en temps normal.

| Mécanisme | Quand | Ce qu'il fait |
| --- | --- | --- |
| `nh clean` (timer systemd) | Chaque semaine | Supprime les vieilles générations : garde au moins les 3 dernières + toutes celles de moins de 7 jours, puis garbage collect du store |
| `auto-optimise-store` | À chaque build | Fichiers identiques dans le store = un seul fichier sur disque (hardlinks) |
| systemd-boot `configurationLimit = 10` | À chaque rebuild | Max 10 entrées dans le menu de boot (/boot ne déborde pas) |
| nix-direnv | En continu | Protège les environnements de tes projets du garbage collect (pas de re-téléchargement) |

À la main, si besoin de place tout de suite :

- `nh clean all --keep 3` : nettoyage immédiat
- `nix store optimise` : dédoublonne ce qui existait avant `auto-optimise-store`, à faire une fois
- `du -sh /nix/store` : taille du store
- `systemctl list-timers | grep nh` : prochain nettoyage auto

Une génération supprimée = rollback impossible vers elle. Les 3 dernières restent toujours disponibles.

## Dépannage rapide

| Symptôme | Cause probable | Solution |
| --- | --- | --- |
| `undefined variable` sur un paquet | `flake.lock` trop vieux | `nix flake update nixpkgs` |
| Fichier ignoré au build | Pas ajouté à git | `git add -A` |
| `corrupt patch` | Patch copié-collé | Utiliser le fichier téléchargé |
| Module NVIDIA ne compile pas | Noyau trop récent | Rester sur le noyau LTS par défaut |
| Build très long | Paquet non libre ou override (OBS CUDA) compilé localement | Normal au 1er build, ensuite en cache local |
| Le système ne démarre plus | Mauvaise génération | Espace au boot → génération précédente |
| Commande introuvable | Outil retiré | `, <commande>` |
| Imprimante absente | Hors réseau ou éteinte | `journalctl -u printer-failover` |
