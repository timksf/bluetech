{
  description = "Capture and replay build environment";

  nixConfig = {
    extra-substituters = [ "https://nix-cache.fossi-foundation.org" ];
    extra-trusted-public-keys = [
      "nix-cache.fossi-foundation.org:3+K59iFwXqKsL7BNu6Guy0v+uTlwsxYQxjspXzqLYQs="
    ];
  };

  inputs = {
    librelane.url = "github:librelane/librelane/3.1.0.dev6";
    nixpkgs.follows = "librelane/nix-eda/nixpkgs";

    bsvtools = {
      url = "github:timksf/BSVTools/9a44b2f16becb253e78a0890b6ab1d9124354adf";
      flake = false;
    };

    ihp-pdk = {
      url = "github:IHP-GmbH/IHP-Open-PDK/4c4880da10fbbf7d4db2911c6e20c8464dc5c38f";
      flake = false;
    };
  };

  outputs = { nixpkgs, librelane, bsvtools, ihp-pdk, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = [
          pkgs.bluespec
          pkgs.gnumake
          pkgs.iverilog
          pkgs.python3
          pkgs.which
          librelane.packages.${system}.default
        ];

        BSV_TOOLS = "${bsvtools}";
        PDK_ROOT = "${ihp-pdk}";
      };
    };
}
