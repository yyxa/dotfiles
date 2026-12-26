{
  description = "NixOS configuration with Pi Agent";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    pi.url = "github:earendil-works/pi/stable";

    llm-agents.url = "github:numtide/llm-agents.nix";

    driftwm.url = "github:malbiruk/driftwm";
    driftwm.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, pi, llm-agents, driftwm, ... }@inputs:
    let
      system = "x86_64-linux";
      hostname = "yyxa";
    in
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          driftwm.nixosModules.default
          ./configuration.nix
        ];
      };
    };
}