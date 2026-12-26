_:

{
  boot = {
    kernelParams = [ "i8042.nokbd" ];
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };
}
