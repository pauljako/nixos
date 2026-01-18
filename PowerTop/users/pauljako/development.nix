{pkgs, ...}: {
  home.packages = with pkgs; [
    jetbrains.pycharm-community-bin
    jetbrains.idea-community-bin
    jetbrains.webstorm
    jetbrains-toolbox
    vscode
    zed-editor
    nil
    nixd
    alejandra
    qmk
    clang-tools
    pylint
    go
    luajitPackages.luarocks
  ];
}
