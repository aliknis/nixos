{ ... }:
{
  flake.nixosModules.packages = { pkgs, inputs, ... }: {
    programs.localsend.enable = true; # Local Send

    fonts.packages = with pkgs; [ nerd-fonts.jetbrains-mono ]; # Font

    environment.variables.QT_QPA_PLATFORM = "wayland"; # for keepassxc
    xdg.mime.defaultApplications."application/pdf" = "org.pwmt.zathura.desktop"; # Default PDF viewer

    programs.direnv.enable = true;
    programs.direnv.nix-direnv.enable = true;
    # silent = true; # optional: stop direnv from printing its "loading..." diff on every cd

    environment.systemPackages =
      with pkgs;
      [
        kitty
        mpv
        imv
        zathura

        yazi

        # CLI tools
        aria2
        wl-clipboard
        zoxide
        eza
        bat
        fzf
        tldr
        curl
        wget
        ffmpeg

        keepassxc

        qutebrowser

        opentofu
        # opencode

        libreoffice

        # University
        camunda-modeler

        wf-recorder

      ]
      ++ [
        inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.yt-dlp
        inputs.metrolist.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
  };
}
