{ config, ... }:

{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
    recommendedServices.enable = true;
  };

  systemd.services.greetd.environment.XDG_DATA_DIRS =
    "${config.services.displayManager.sessionData.desktops}/share:${config.system.path}/share";
}
