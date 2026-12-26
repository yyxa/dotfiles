{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    python312
    python312Packages.pip
    python312Packages.venvShellHook
    ffmpeg
    sox
    libsndfile
    stdenv.cc.cc.lib
  ];

  venvDir = "./.venv";

  shellHook = ''
    if [ -d .venv ]; then
      source .venv/bin/activate
    else
      python3.12 -m venv .venv
      source .venv/bin/activate
    fi
    export LD_LIBRARY_PATH="${pkgs.libsndfile.out}/lib:${pkgs.stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
    pip install voxcpm
  '';
}