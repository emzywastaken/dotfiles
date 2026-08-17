{pkgs, ...}: {
  modules = {
    lazygit.enable = true;
    fish = {
      enable = true;
      defaultInteractiveShell = true;
    };
  };

  # Shared packages
  programs = {
    firefox.enable = true;
    zsh.enable = true;
    nix-ld.enable = true;
    localsend.enable = true;
    obs-studio.enable = true;
    neovim = {
      enable = true;
      defaultEditor = true;
    };
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };

  xdg = {
    terminal-exec = {
      enable = true;
      settings.default = ["kitty.desktop"];
    };
    mime.defaultApplications = {
      "application/pdf" = ["org.pwmt.zathura-pdf-mupdf.desktop"];
      "image/png" = ["com.interversehq.qView.desktop"];
      "image/jpeg" = ["com.interversehq.qView.desktop"];
      "inode/directory" = ["thunar.desktop"];
      "video/mp4" = ["vlc.desktop"];
    };
  };
  services.asusd.enable = true;

  environment.systemPackages = with pkgs; [
    anki
    blender
    brightnessctl
    element-desktop
    fd
    flameshot
    fzf
    go
    helix
    nodejs_22
    pavucontrol
    psmisc # killall
    python3
    ripgrep
    rustup
    tradingview
    unzip
    vim
    vscode.fhs
    wget
    wl-clipboard

    # cc
    gcc
    gnumake
    cmake
    man-pages
  ];
}
