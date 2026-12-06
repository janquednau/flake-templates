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

        shellPackages = with pkgs; {
          haskellPackages = haskellPackages.ghcWithPackages (
            hp: with hp; [
              # HASKELL PACKAGES HERE
            ]
          );

          sysLibs = [
            # LIBRARY DEPENDENCIES HERE
          ];

          otherTools = [
            # OTHER TOOLS HERE
          ];
        };

      in
      {
        devShells.default = pkgs.mkShell {
          packages = pkgs.lib.flatten (builtins.attrValues shellPackages);

          env = pkgs.lib.optionalAttrs (shellPackages.sysLibs != [ ]) {
            LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath shellPackages.sysLibs;
          };

          shellHook = ''
            echo "Haskell DevShell ($(ghc --version))"
          '';
        };
      }
    );
}
