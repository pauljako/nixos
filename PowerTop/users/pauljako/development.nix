{pkgs, ...}: {
  home.packages = with pkgs; [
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
