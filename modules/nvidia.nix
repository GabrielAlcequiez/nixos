{config, ...}:

{
  # NVIDIA Drivers and Config
  services.xserver.videoDrivers = [ "nvidia" "amdgpu"];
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