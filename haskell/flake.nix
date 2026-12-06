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
        meta = {
          projectName = "";
          entryPoint = null;
          ghcVersion = null;
        };

        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };

        hsPkgs =
          if meta.ghcVersion != null then pkgs.haskell.packages.${meta.ghcVersion} else pkgs.haskellPackages;

        haskellLibs =
          hp: with hp; [
            # HASKELL PACKAGES HERE
          ];

        haskellEnv = hsPkgs.ghcWithPackages haskellLibs;

        shellPackages = with pkgs; {
          inherit haskellEnv;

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
            echo ""
            echo "Haskell DevShell ($(ghc --version))"
            echo ""
          '';
        };

        packages.default =
          let

            hsFiles = builtins.filter (pkgs.lib.hasSuffix ".hs") (builtins.attrNames (builtins.readDir ./.));

            buildEntryPoint =
              if meta.entryPoint != null then
                meta.entryPoint
              else if builtins.elem "Main.hs" hsFiles then
                ./Main.hs
              else if hsFiles != [ ] then
                ./${builtins.head hsFiles}
              else
                null;

            binName =
              if meta.projectName != null && meta.projectName != "" then
                meta.projectName
              else
                pkgs.lib.removeSuffix ".hs" (baseNameOf (toString buildEntryPoint));

          in
          pkgs.writers.writeHaskellBin binName {
            ghc = hsPkgs.ghc;
            libraries = haskellLibs hsPkgs;
          } buildEntryPoint;
      }
    );
}
