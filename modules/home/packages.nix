{
  pkgs,
  inputs,
  ...
}:

let
  # Get the latest URL: curl -s 'https://data.services.jetbrains.com/products/releases?code=IIU&latest=true' | jq '.IIU[0].downloads.linux.link'
  # Get the hash: nix store prefetch-file --hash-type sha256 <url>
  # TODO: comment this override and the two `idea-2026_3` usages below
  # once nixpkgs unstable ships jetbrains.idea >= 2026.3
  idea-2026_3 = pkgs.intellij-idea.overrideAttrs (_: rec {
    version = "2026.3.1";
    src = pkgs.fetchurl {
      url = "https://download.jetbrains.com/idea/idea-${version}.tar.gz";
      hash = "sha256-TH0mvZJB4Yj2pBnCLSLOCFEP0KdpSJVzYmmHvtFepPU=";
    };
  });
in
{
  home.packages = with pkgs; [
    _7zip-zstd
    bat
    bitwarden-desktop # needs to be started with --enable-features=UseOzonePlatform --ozone-platform=wayland to fix pixelated/blurred font
    btop
    bubblewrap
    caligula
    claude-code
    clang-tools
    cliamp
    delta
    docker
    duf
    eza
    fastfetch
    fd
    gcc
    ghostty
    github-cli
    gnome-calculator
    gnome-characters
    gnumake
    handy
    herdr-core
    herdr-desktop
    idea-2026_3
    jq
    k9s
    kitty
    kubectl
    kubernetes-helm
    lazydocker
    lazygit
    localsend
    lsof
    nautilus
    neovim
    opencode
    openssl
    pipx
    protobuf
    ripgrep
    rustlings
    rustup
    sqlit-tui
    stremio-linux-shell
    tealdeer
    tmux
    tree-sitter
    unzip
    uv
    visualvm
    vscode # needs to be started with --enable-features=UseOzonePlatform --ozone-platform=wayland to fix pixelated/blurred font
    wayscriber
    whatsapp-electron # needs to be started with --enable-features=UseOzonePlatform --ozone-platform=wayland to fix pixelated/blurred font
    wl-clipboard
    wtype
    xarchiver
    xdg-utils
    xournalpp
    yazi
    yubioath-flutter
    zathura
    zip

    inputs.codex-cli-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.nuvio.packages.${pkgs.stdenv.hostPlatform.system}.default

    (pkgs.writeShellApplication {
      name = "ns";
      runtimeInputs = with pkgs; [
        fzf
        nix-search-tv
      ];
      text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
    })

    (pkgs.writeShellApplication {
      name = "zmk-battery";
      runtimeInputs = [ (pkgs.python3.withPackages (ps: [ ps.dbus-next ])) ];
      text = ''exec python "$HOME/.local/bin/zmk-battery.py" "$@"'';
    })

    (pkgs.writeShellScriptBin "idea" ''
      exec ${idea-2026_3}/intellij-idea/bin/idea "$@" >/dev/null 2>&1 </dev/null &
    '')
  ];
}
