{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    (rWrapper.override {
      packages = with rPackages; [
        chatterbox
      ];
    })

    ffmpeg
    libsndfile
    sox
  ];

  shellHook = ''
    echo "R + chatterbox готов."
    echo "Запусти: R"
    echo "Внутри R: library(chatterbox)"
  '';
}