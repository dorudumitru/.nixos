{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vim
    tree
    wget
    curl
    git
    adw-gtk3
    catppuccin-papirus-folders
    bibata-cursors
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.symbols-only
    nerd-fonts.fira-code
    nerd-fonts.lilex
    nerd-fonts.jetbrains-mono
    inter
    lilex
    jetbrains-mono
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      icu
    ];
  };
}
