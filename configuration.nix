{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./modules/kde.nix
      ./modules/auto-cpufreq.nix
      ./modules/nvidia.nix
      ./modules/audio.nix
      ./modules/bluetooth.nix
      ./modules/docker.nix
      ./modules/gaming.nix
      ./modules/nix-ld.nix
      ./modules/packages.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.zswap.enable = true;

  boot.kernelParams = [
    "hid_apple.fnmode=2"
    # El evento ACPI en GPIO 4 se dispara al suspender con monitor externo
    # (HDMI en la dGPU) y despierta la laptop de inmediato.
    "gpiolib_acpi.ignore_wake=AMDI0030:00@4"
  ];

  networking.hostName = "nixos33";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Santo_Domingo";

  programs.zsh.enable = true;
  users.users.gxbbab = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    packages = with pkgs; [
      tree
    ];
    shell = pkgs.zsh;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.11";
}
