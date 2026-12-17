# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix

      # Users
      ./../common/users/nick

      # Common system
      ./../common/global

      # Login manager
      # ./../common/optional/sddm.nix

      # TLP
      ./../common/optional/tlp.nix

      # Hyprland
      # ./../common/optional/hyprland.nix

      # GNOME
      ./../common/optional/gnome.nix

      # Sway
      # ./../common/optional/sway.nix

      # KDE
      #./../common/optional/kde.nix

      # Virtualization
      ./../common/optional/virtualization.nix

      # Docker
      ./../common/optional/docker.nix

      # Flatpak
      ./../common/optional/flatpak.nix

      # GPG
      ./../common/optional/gpg.nix

      # Fingerprint sensor
      # ./../common/optional/fingerprint.nix

      # howdy camera
      ./../common/optional/howdy.nix

      # Weylus
      # commenting until build problems fixed
      ./../common/optional/weylus.nix

      # Ollama
      # ./../common/optional/ollama.nix

      # llama-cpp
      # ./../common/optional/llama-cpp.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # use newer kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  environment.systemPackages = with pkgs; [ git ];

  networking.hostName = "ntzenbook"; # Define your hostname.
  networking.firewall = {
    enable = true;
    checkReversePath = "loose";
  };

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Howdy settings specific to this device
  services.howdy.settings = {
    video = {
      device_path = "/dev/video2";
      dark_threshold = 80;
    };
  };

  # AMD NPU
  hardware.amd-npu = {
      enable = true;
      enableNPU = true;         # default; set false for GPU-only hosts (see "Other hardware")
      enableFastFlowLM = true;  # LLM inference on NPU (requires enableNPU)
# fastflowlm.package = pkgs.fastflowlm;  # swap in an flm-compatible runtime (see below)
      enableLemonade = true;    # OpenAI-compatible API server

      enableROCm = false;        # ROCm GPU backends (llamacpp + sd-cpp)
      enableVulkan = false;      # Vulkan GPU backends (llamacpp + whispercpp)
      enableImageGen = false;    # default true; set false to drop sd-cpp from closure
# rocmGpuTargets = ["gfx1103"];  # only to reach a GPU the shipped
#                                # gfx1150+gfx1151 build doesn't cover
      lemonade.user = "nick";
  }; 

  # sdr
  hardware.rtl-sdr.enable = true;

  # sof firmware
  hardware.firmware = with pkgs; [
    sof-firmware
  ];


  # Power key and lid
  services.logind.settings.Login = {
    HandlePowerKey = "suspend";
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
    LidSwitchIgnoreInhibited = "no";
  };

  # firmware updates
  services.fwupd.enable = true;

  # UPower
  services.upower = {
    enable = true;
    percentageLow = 20;
    percentageCritical = 5;
    criticalPowerAction = "PowerOff";
  };

  # graphics
  hardware.graphics = {
    enable = true;
  };

  # tlp config
  services.tlp.settings = {
    STOP_CHARGE_THRESH_BAT0 = 80;
  };

  # Auto optimise nix store
  nix.settings.auto-optimise-store = true;

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  services.xserver.enable = true;


  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  # services.pipewire = {
  #   enable = true;
  #   pulse.enable = true;
  # };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  # environment.systemPackages = with pkgs; [
  #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #   wget
  # ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}

