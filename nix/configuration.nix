{ config, pkgs, lib, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  nix.gc = { automatic = true; dates = "weekly"; options = "--delete-older-than 14d"; };
  nix.optimise.automatic = true;

  boot.kernelParams = [
    "ttm.pages_limit=8388608"    # Allows up to 32GB of pages for TTM (8388608 * 4KB)
    "ttm.page_pool_size=8388608" # Pre-allocates the page pool
    "amdgpu.gttsize=28000"       # Allows up to 28GB of system RAM for GPU buffers
  ];

  networking.hostName = "yyxa";
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Yekaterinburg";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings.default_session = {
      command = "${lib.getExe pkgs.tuigreet} --time --remember --remember-session --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
      user = "greeter";
    };
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."yyxa" = {
    isNormalUser = true;
    description = "yyxa";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  programs.amnezia-vpn.enable = true;
  programs.driftwm.enable = true;
  programs.dconf.enable = true;
  programs.nm-applet.enable = true;
  programs.nix-ld.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  nixpkgs.config.allowUnfree = true;

  nixpkgs.overlays = [
    inputs.pi.overlays.default
    inputs.llm-agents.overlays.shared-nixpkgs
    
    (final: prev: {
      amnezia-vpn = prev.amnezia-vpn.overrideAttrs (oldAttrs: {
        preConfigure =
          (oldAttrs.preConfigure or "")
          + ''
            export PROD_AGW_PUBLIC_KEY="$(printf '%s' "$PROD_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
            export DEV_AGW_PUBLIC_KEY="$(printf '%s' "$DEV_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
          '';
      });
    })
  ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    git
    vivaldi
    vscode
    pi
    kitty
    rofi
    stow
    obsidian
    flameshot

    rustup
    topgrade
    mise

    deltachat-desktop
    telegram-desktop
    pkgs.llm-agents.orca

    brightnessctl playerctl grim slurp wl-clipboard
    swaylock swayidle
    mako
    waybar
    pavucontrol
    polkit_gnome
    adwaita-icon-theme
    nautilus
    wlr-randr wayland-utils
  ];

  systemd.user.services.polkit-gnome-agent = {
    description = "polkit authentication agent";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
    };
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    dejavu_fonts
    nerd-fonts.symbols-only
  ];

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    extra-substituters = [ "https://cache.numtide.com" ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
    trusted-users = [ "root" "@wheel" ];
  };
  system.stateVersion = "26.11";

}
