{ pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; lib.flatten [
    # utilities
    custom.anytype
    custom.thymer
    custom.thymercli
    # (with unstable; [
    #   anytype
    # ])

    # spacedrive # global filesystem
    google-chrome
    vicinae
    # discord

    # secondary utilities
    vlc
    sly # photoeditor
    ventoy-full

    # system + config
    neohtop # system monitor
    logiops # MX Master 3S settings
    solaar

    # dev environment
    unstable.ghostty
    tmux
    fish
    starship
    helix
    # vscode
    git
    git-lfs
    license-generator
    live-server
    turbo

    # cli environment
    eza # ls
    zoxide # cd
    xcp # cp
    rm-improved # rm
    bat # cat
    ripgrep # grep
    delta # diff
    fd # find
    sd # sed
    btop # top
    dust # du
    procs # ps
    tlrc # man
    tailspin # tail
    viu # see images in terminal
    nushell
    zip
    unzip
    unrar
    curl
    wget
    httpie
    jq
    xclip
    xsel
    entr
    tokei
    hyperfine
    grex
    fzf
    fastfetch
    clipman
    yazi

    # programming languages, libraries, ...
    (with unstable; [
      # rust
      rustc
      cargo
      clippy
      gcc

      # crystal & ruby
      ruby
      # crystal # throwing error when building

      # go
      go

      # js/ts
      nodejs
      pnpm
      bun

      # python
      (python3.withPackages (ps: with ps; [
        pip

        numpy
        pandas
        # polars
        xlsx2csv
        matplotlib

        # manim
        # scienceplots
        # ipython
      ]))

      # other
      ffmpeg
      # manim
      # cbqn

      # data related
      # qgis-ltr

      # game dev
      aseprite
      godot

      # ai
      antigravity-ide
      antigravity-cli
      codex
    ])

    # latex
    (texlive.combine {
      inherit (pkgs.texlive) scheme-full biblatex csquotes;
    })
  ];

  programs.steam.enable = true;
}
