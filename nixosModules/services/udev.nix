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

      extraRules = ''
        SUBSYSTEM=="usb|tty|hidraw", ATTRS{idVendor}=="0d28", ATTRS{idProduct}=="0204", MODE="0660", GROUP="plugdev", TAG+="uaccess"
      '';
    };
  };
}
