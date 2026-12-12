{
  config,
  lib,
  pkgs,
  ...
}: {
  options.myNixos.services.udev = {
    enable = lib.mkEnableOption "udev";
  };

  config = lib.mkIf config.myNixos.services.udev.enable {
    services.udev = {
      enable = true;
      packages = [
        pkgs.probe-rs-tools
      ];
    };
  };
}
