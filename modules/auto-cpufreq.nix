{ ... }:

{
  # Conflicto con auto-cpufreq
  services.power-profiles-daemon.enable = false;

  services.auto-cpufreq = {
    enable = true;
    settings = {
      charger = {
        governor = "powersave";
        energy_performance_preference = "balance_performance";
        turbo = "never";
        platform_profile = "performance"; # rojo
        enforce_platform_profile = false;
      };
      battery = {
        governor = "powersave";
        energy_performance_preference = "power";
        turbo = "never";
        platform_profile = "low-power"; # azul
        enforce_platform_profile = false;
      };
    };
  };
}
