{ config, lib, pkgs, inputs, outputs, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/installer/sd-card/sd-image-aarch64.nix")
    inputs.srvos.nixosModules.server
  ];

  nixpkgs.overlays = [
    (final: super: {
      makeModulesClosure = x:
        super.makeModulesClosure (x // { allowMissing = true; });
    })
  ];

  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;
  boot.kernelParams = [ "boot.shell_on_fail" ];
  boot.kernelPackages = pkgs.linuxPackages_5_10;
  srvos.boot.consoles = [ "ttyS2,115200" ];
  boot.supportedFilesystems = [
    "vfat"
    "btrfs"
    "tmpfs"
    "zfs"
  ];
  boot.initrd.availableKernelModules = [
    "sd_mod"
    "xhci_pci"
    "usb_storage"
    "uas"
    "ahci"
    "usbhid"
    "phy_rockchip_pcie"
    "pcie_rockchip_host"
  ];

  sdImage.compressImage = false;

  networking.hostName = "nixos-helios64";

  services.openssh.enable = true;
  security.sudo.wheelNeedsPassword = false;
  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    password = "nixos";
  };

  system.stateVersion = "23.11";
  nixpkgs.hostPlatform = "aarch64-linux";
}
