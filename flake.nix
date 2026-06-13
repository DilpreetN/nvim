{
  description = "Node";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          pkgs.nodejs_24
        ];

        shellHook = ''
          echo "Node env"
          echo "- Node.js:    $(node -v 2>/dev/null || echo 'not installed')"
        '';
      };
    };
}
