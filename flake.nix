{
  description = "Dev environment for C# Web API + Vite React frontend";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          name = "cs-react-devshell";

          buildInputs = [
            # --- Backend ---
            pkgs.dotnet-sdk_9

            # --- Frontend ---
            pkgs.nodejs_22
            pkgs.nodePackages.npm   # or pkgs.nodePackages.pnpm / yarn
          ];

          # Optional extras:
          shellHook = ''
            echo "Dev shell ready!"
            echo "- dotnet: $(dotnet --version)"
            echo "- node:   $(node --version)"
          '';
        };
      });
}
