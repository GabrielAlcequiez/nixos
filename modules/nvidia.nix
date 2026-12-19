{config, ...}:

{
  # NVIDIA Drivers and Config
  services.xserver.videoDrivers = [ "nvidia" "amdgpu"];

  # Evita que el puerto PCIe de la dGPU (GPP0, donde va el HDMI) despierte la laptop
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="pci", KERNEL=="0000:00:01.1", ATTR{power/wakeup}="disabled"
  '';
  hardware = {
    graphics.enable = true;

    nvidia = {
      package = config.boot.kernelPackages.nvidiaPackages.production;
      open = true;
      dynamicBoost.enable = true;
      nvidiaPersistenced = false;
      modesetting.enable = true;

      powerManagement = {
	      enable = true;
  	    finegrained = true;
      };

      prime = {
        offload = {
	      enable = true;
	      enableOffloadCmd = true;
        };

        nvidiaBusId = "PCI:1:0:0";
        amdgpuBusId = "PCI:5:0:0";
      };
    };
  };
}