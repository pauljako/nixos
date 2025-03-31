{pkgs, ...}: {
  home.packages = with pkgs; [
    jetbrains.pycharm-community-bin
    jetbrains.idea-community-bin
    vscode
    zed-editor
    nixd
    nil
    alejandra
    clang-tools
    go
    pylint
    luajitPackages.luarocks
  ];
}
