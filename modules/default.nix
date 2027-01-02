{ pkgs, ... }:

{
  imports = [
    ./containers.nix
    ./development.nix
    ./kanata.nix
    ./nix.nix
  ];

  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Tokyo";

  # Enables wireless support via wpa_supplicant.
  # networking.wireless.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ja_JP.UTF-8";
    LC_IDENTIFICATION = "ja_JP.UTF-8";
    LC_MEASUREMENT = "ja_JP.UTF-8";
    LC_MONETARY = "ja_JP.UTF-8";
    LC_NAME = "ja_JP.UTF-8";
    LC_NUMERIC = "ja_JP.UTF-8";
    LC_PAPER = "ja_JP.UTF-8";
    LC_TELEPHONE = "ja_JP.UTF-8";
    LC_TIME = "ja_JP.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Plasma6 Desktop environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Define user accounts.
  users.users = {
    memphis = {
      description = "memphisthemau";
      extraGroups = [
        "docker"
        "networkmanager"
        "wheel"
      ];
      isNormalUser = true;
      shell = pkgs.zsh;
    };
  };

  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };

  programs = {
    # Enable Zsh as login shell.
    zsh.enable = true;

    # Install LocalSend and permit receiving files from the local network.
    localsend = {
      enable = true;
      openFirewall = true;
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
}
