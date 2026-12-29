{ pkgs, ... }: {
  nixpkgs.hostPlatform = "aarch64-darwin";   # "x86_64-darwin" on Intel
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.enable = false;                      # uncomment if using Determinate Nix

  programs.zsh = {
    enable = true;
  }; 

  environment = {
    variables = {
        OBJC_DISABLE_INITIALIZE_FORK_SAFETY = "YES";
    };
    shellAliases = {
      rebuild = "sudo darwin-rebuild switch --flake $HOME/.config/nix-configuration/.#\$(hostname -s)";
      ls = "gls --color=auto --hyperlink=auto";
    };
    systemPackages = with pkgs; [ 
      git 
      vim
      coreutils-prefixed
    ];
  };

  homebrew = {
    enable = true;
    enableZshIntegration = true;
    onActivation = { 
      cleanup = "uninstall"; 
      autoUpdate = true;   
      upgrade = true;
    };
    taps = [
      {
       name = "d12frosted/emacs-plus";
       trusted = true;
      }
      {
        name = "docker/tap";
        trusted = true;
      }
    ];
    brews = [
      "composer"
      "duckdb"
      "autoconf"
      "automake"
      "bison"
      "re2c"
      "gd"
      "gettext"
      "icu4c"
      "php"
      "krb5"
      "libedit"
      "pkg-config"
      "openssl"
      "readline"
      "libxml2"
      "libzip"
      "curl"
      "libjpeg"
      "libpng"
      "bzip2"
      "libiconv"
      "icu4c"
      "libzip"
      "freetype"
      "zlib"
      "sbx"
    ];
    casks = [
      "orion"
      "signal"
      "steam"
      "1password-cli"
      "github"
      "copilot-cli"
      "kitty"
      "emacs-plus-app"
      "fluor"
      "inkscape"
      "visual-studio-code"
      "librewolf"
      "marta"
      "basictex"
      "fluor"
      "viscosity"
      "hammerspoon"
      "remember-the-milk"
      "wireshark-app"
      "discord"
      "zotero"
      "obsidian"
      "claude-code"
      "utm"
    ];
  };

  system.defaults.dock.autohide = false;      # example macOS default
  system.defaults.screencapture.target = "clipboard";
  system.defaults.NSGlobalDomain.AppleShowAllFiles = false;
  system.defaults.finder.AppleShowAllExtensions = true; 
  system.defaults.dock.orientation = "left";
  system.stateVersion = 7;
  security.pam.services.sudo_local.touchIdAuth = true;
}
