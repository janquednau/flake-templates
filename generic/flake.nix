{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      utils,
    }:

    utils.lib.eachDefaultSystem (
      system:
      let

        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };

        shellPackages = with pkgs; [
          # PACKAGES HERE
        ];

      in
      {
        devShells.default = pkgs.mkShell {
          packages = shellPackages;

          shellHook = ''
            echo "Nix DevShell"
          '';
        };
      }
    );
}
