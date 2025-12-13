{ pkgs, ... }:
{
  # Sound
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
    configPackages = [
      (pkgs.writeTextDir "share/pipewire/pipewire.conf.d/99-pulseaudio-native-tcp.conf" ''
        context.modules = [
          {
            name = libpipewire-module-zeroconf-discover
            args = {}
          }
          {
            name = libpipewire-module-raop-discover
            args = {}
          }
          {
            name = libpipewire-module-pulse-tunnel
            args = {
              tunnel.mode = sink
            }
          }
        ]
      '')
    ];
  };
}
