{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.zswap.enable = true;

  networking.hostName = "nixos33";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Santo_Domingo";

  # El módulo del proyecto reemplaza al de nixpkgs (declara la misma opción)
  disabledModules = [ "services/display-managers/noctalia-greeter.nix" ];

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      keyboard.layout = "us";
      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
        path = pkgs.bibata-cursors;
      };
    };
  };

  # Registrar la sesión de Umbriel en el greeter
  services.displayManager.sessionPackages = [
    inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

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

  boot.kernelParams = [
    "hid_apple.fnmode=2"
  ];

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
 
  services.libinput.enable = true;

  users.users.gxbbab = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ]; 
  nixpkgs.config.allowUnfree = true;

  programs.firefox.enable = true;

  virtualisation.docker.enable = true;
  
  environment.systemPackages = with pkgs; [
    vim
    wget
    neovim
    fastfetch
    btop
    kitty
    git
    spotify
    teams-for-linux
    vscode
    docker-compose
    dbeaver-bin
    claude-code
  ];
  

  programs.nix-ld = {      
  enable = true;        
  libraries = with pkgs; [
    stdenv.cc.cc.lib     
    zlib                 
    openssl            
    icu                 
    krb5                
  ];
};

  # Niri/Noctalia specific configs
  programs.niri.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  system.stateVersion = "26.11";
}

