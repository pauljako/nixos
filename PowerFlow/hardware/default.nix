{
  lib,
  modulesPath,
  ...
}: {
  imports = [
    ./sound.nix
    ./network.nix
    ./boot.nix
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/69a7c141-c8fe-4651-a085-92049926ca46";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/9D81-12A7";
    fsType = "vfat";
    options = ["fmask=0022" "dmask=0022"];
  };

  fileSystems."/data" = {
    device = "/dev/disk/by-uuid/0a8e4c13-42c1-46ff-87fb-d50f1563e45b";
    fsType = "ext4";
  };

  swapDevices = [];

  hardware.asahi = {
    withRust = true;
    # addEdgeKernelConfig = true;
    useExperimentalGPUDriver = true;
    experimentalGPUInstallMode = "overlay";
    #setupAsahiSound = true;
  };

  # Enable Bluetooth
  hardware.bluetooth.enable = true;

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
}
