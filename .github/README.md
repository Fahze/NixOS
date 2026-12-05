# NixOS configuration for a ThinkPad P14s Gen 5 (AMD)

Personal NixOS flake for my Lenovo ThinkPad P14s Gen 5 AMD (host `thinkpad-fahze`, user `fahze`).

Originally based on [Sly-Harvey/NixOS](https://github.com/Sly-Harvey/NixOS) (MIT), now maintained
independently and trimmed down to this single laptop. See [Credits](#credits).

## What it sets up

- **System:** NixOS (`nixos-unstable`), flakes, GRUB with os-prober, LUKS2 + btrfs.
- **Desktop:** Hyprland (Lua configuration), waybar, hyprlock/hypridle, swaync, rofi, SDDM.
- **Theme:** Catppuccin, driven by two variables (`catppuccinFlavor`, `catppuccinAccent`) through
  [`modules/themes/palette.nix`](../modules/themes/palette.nix). Currently Macchiato / mauve.
- **Laptop:** TLP tuned for AMD (amd-pstate, charge thresholds 82-90 %), lid and power key handling
  with logind, fingerprint reader (fprintd, also used by hyprlock), fwupd.
- **Dev:** Docker, Node.js and pnpm, Rust, `nix-ld`, VS Code / Zed / Neovim, tmux, lazygit.
- **Secrets:** [sops-nix](https://github.com/Mic92/sops-nix) with age. The user password is stored
  encrypted in `secrets/secrets.yaml`, `root` is locked and users are immutable.
- **Home:** home-manager as a NixOS module.

## Layout

| Path | Content |
| --- | --- |
| `flake.nix` | Inputs and the `thinkpad-fahze` host |
| `hosts/thinkpad-fahze/` | `variables.nix`, `configuration.nix`, `hardware-configuration.nix`, `host-packages.nix` |
| `modules/core/` | System basics: boot, users, secrets, network, shell, services |
| `modules/hardware/` | Laptop settings, AMD GPU |
| `modules/desktop/` | Hyprland: Lua config, waybar, swaync, rofi, hyprlock/hypridle, scripts |
| `modules/programs/` | Applications (browser, terminal, editors, file managers, CLI tools, media) |
| `modules/themes/` | Catppuccin palette, GTK/Qt theme, wallpapers |
| `modules/dev/` | Docker and language toolchains |
| `secrets/`, `.sops.yaml` | Encrypted secrets and their recipients |
| `docs/INSTALL.md` | Installation guide (French) |

Per-host settings live in [`hosts/thinkpad-fahze/variables.nix`](../hosts/thinkpad-fahze/variables.nix)
(default applications, keyboard layouts, locale, theme, wallpapers...).

## Install

Boot the NixOS live USB, clone this repository and run `sudo ./install.sh` (use `--dry-run` first to
see every command). It partitions the disk (ESP + LUKS2 + btrfs), sets up the sops machine key,
generates the hardware configuration, runs `nixos-install` and copies the repository to `~/NixOS`.
Full guide, including the manual steps: [`docs/INSTALL.md`](../docs/INSTALL.md) (French).

## Daily use

```bash
nh os build .                             # build without activating
nh os switch .                            # build and activate
nh os boot .                              # activate at next boot (kernel, initrd changes)
nix fmt                                   # format the tree
```

Nix only sees files tracked by git: `git add` new files before rebuilding.

## Credits

Based on [Sly-Harvey/NixOS](https://github.com/Sly-Harvey/NixOS) by Harvey Jacobs-Grant, released
under the MIT license (see [`LICENSE`](../LICENSE)). Catppuccin colors come from the
[Catppuccin](https://github.com/catppuccin/catppuccin) project.
