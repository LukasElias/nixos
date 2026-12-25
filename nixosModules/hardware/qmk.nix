{
  config,
  lib,
  ...
}: {
  options.myNixos.hardware.qmk = {
    enable = lib.mkEnableOption "qmk";
  };

  config = lib.mkIf config.myNixos.hardware.qmk.enable {
    hardware.keyboard.qmk = {
      enable = true;
      keychronSupport = true;
    };
  };
}
