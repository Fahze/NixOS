{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # obsidian
    # ludusavi
    # godot
    proton-vpn
    gitkraken
    # github-desktop

    libreoffice
    onlyoffice-desktopeditors
    hunspell
    hunspellDicts.fr-any
    hunspellDicts.en_GB-ise
    prismlauncher # Minecraft
    claude-code
    parsec-bin
  ];
}
