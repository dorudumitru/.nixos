{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix

    ../../modules/nixos/boot.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/services.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/nix.nix
    ../../modules/nixos/packages.nix
    # ../../modules/nixos/hyprland.nix
    # ../../modules/nixos/niri.nix
    ../../modules/nixos/bluetooth.nix
    # ../../modules/nixos/dms.nix
    ../../modules/nixos/umbriel.nix
    ../../modules/nixos/noctalia.nix
    ../../modules/nixos/docker.nix
  ];

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
  };

  # services = {
  #   displayManager.dux-greeter = {
  #     enable = true;
  #     compositor = {
  #       name = "niri";
  #       customConfig = ''
  #         hotkey-overlay {
  #           skip-at-startup
  #         }
  #         environment {
  #           DMS_RUN_GREETER "1"
  #         }
  #         gestures {
  #           hot-corners {
  #             off
  #           }
  #         }
  #         output "DP-1" {
  #           mode "3840x2160@119.880"
  #           scale 1.5
  #           position x=0 y=0
  #         }
  #       '';
  #     };
  #     # compositor = {
  #     #   name = "hyprland";
  #     #   customConfig = ''
  #     #     hl.env("DMS_RUN_GREETER", "1")
  #     #     hl.config({ misc = { disable_hyprland_logo = true } })
  #     #     hl.monitor({
  #     #       output   = "DP-1",
  #     #       mode     = "3840x2160@119.880",
  #     #       position = "0x0",
  #     #       scale    = 1.5,
  #     #       vrr = 1
  #     #     })
  #     #   '';
  #     # };
  #     configHome = "/home/dorudumitru";
  #     configFiles = [
  #       "/home/dorudumitru/.config/DankMaterialShell/settings.json"
  #     ];
  #     logs = {
  #       save = true;
  #       path = "/tmp/dms-greeter.log";
  #     };
  #   };
  # };

  system.stateVersion = "26.05";
}
