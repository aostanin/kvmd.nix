{
  lib,
  pkgs,
  kvmdPackages,
  nixos-raspberrypi,
  ...
}: let
  patchDir = "${kvmdPackages.${pkgs.stdenv.hostPlatform.system}.pikvm-packages}/packages/linux-rpi-pikvm";
  # Share the official PiKVM patches across variants, as PiKVM OS does,
  # so all Pi 4 profiles use the same kernel build and cache entry.
  pikvmKernelPatches =
    map (name: {
      inherit name;
      patch = "${patchDir}/${name}.patch";
    }) [
      "1003-pikvm-msd-inquiry-for-flash-and-cdrom"
      "1004-pikvm-msd-dvd-support"
      "1005-pikvm-gadget-msd-Remove-string-IDs"
      "1006-pikvm-nbd-fine-tuning"
      "1007-pikvm-tc358743-lanes-diagnostics"
      "1008-pikvm-tc358743-better-lanes-calculation"
      "1009-pikvm-uac-fixed-uninitialized-set_audio"
      "1010-pikvm-uac-remove-string-ids"
      "1015-pikvm-hid-clean-set_report_buf-on-hidg-disabling"
      "1016-pikvm-hid-remote-wakeup-support"
      "1017-pikvm-gadget-hid-Remove-string-IDs"
      "1018-pikvm-gadget-hid-Revert-usb-gadget-f_hid-Fix-zero-le"
    ];
in {
  hardware = {
    raspberry-pi.config.all = {
      dt-overlays."dwc2" = {
        enable = true;
        params = {
          dr_mode = {
            enable = true;
            value = "peripheral";
          };
        };
      };
    };
  };

  boot.kernelModules = ["dwc2"];
  # Since nvmd/nixos-raspberrypi#216 the default kernel is built from the
  # consumer's pkgs, which misses the cache our CI fills. Priority 900 beats
  # that mkDefault while still letting hosts override.
  boot.kernelPackages = lib.mkOverride 900 nixos-raspberrypi.packages.${pkgs.stdenv.hostPlatform.system}.linuxPackages_rpi4;
  boot.kernelPatches = pikvmKernelPatches;

  # /dev/vcio defaults to root-only 0600; kvmd runs unprivileged and needs
  # it (via vcgencmd) for throttle/under-voltage health. Standard RPi OS rule.
  services.udev.extraRules = ''
    KERNEL=="vcio", GROUP="video", MODE="0660"
  '';
}
