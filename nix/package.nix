{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/xmr_wallet_rpc/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "xmr_wallet_rpc";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Monero Wallet RPC";
    homepage = "https://github.com/pschmitt/homeassistant-xmr-wallet-rpc";
    changelog = "https://github.com/pschmitt/homeassistant-xmr-wallet-rpc/releases";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
