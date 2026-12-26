{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "shifter-780m-env";

  nativeBuildInputs = with pkgs; [
    git
    gnumake
    gcc14
    pkg-config
    shaderc
  ];

  buildInputs = with pkgs; [
    vulkan-loader
    vulkan-headers
    vulkan-tools
    python312
    uv
    curl
    wget
  ];

  shellHook = ''
    # 1. Vulkan Loader (for the engine)
    # 2. stdenv.cc.cc.lib (provides libstdc++.so.6 for numpy/PyPI wheels)
    # 3. zlib (sometimes needed by pre-compiled python packages)
    export LD_LIBRARY_PATH="${pkgs.vulkan-loader}/lib:${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.zlib}/lib:$LD_LIBRARY_PATH"
    
    # OPTIONAL: Force Mesa RADV if your system defaults to the wrong GPU
    # export VK_ICD_FILENAMES=/run/opengl-driver/etc/vulkan/icd.d/radeon_icd.x86_64.json
    
    echo "------------------------------------------------"
    echo " shifter-780m environment ready!"
    echo " Run './scripts/serve-qwen4.sh' to start."
    echo "------------------------------------------------"
  '';
}