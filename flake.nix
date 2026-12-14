{
  description = "Home Assistant custom component: Monero Wallet RPC";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.xmr_wallet_rpc
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          xmr_wallet_rpc = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          xmr_wallet_rpc = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.xmr_wallet_rpc;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
