# Omarchy を動かせる環境...

### Apple Silicon Mac

Apple Silicon 版 Omarchy は M1、M2、M3 搭載 Mac と MacBook Neo で動作し、macOS の隣にインストールできます。Mac サポートの章の [Apple Silicon 版 Omarchy](44-mac-support.md#omarchy-for-apple-silicon) を参照してください。

### Mac で Omarchy を試す

[Try Omarchy](https://github.com/omacom/try-omarchy) は、macOS 15 以降を搭載したすべての Apple Silicon Mac 上の仮想マシンで Omarchy を実行します。パーティションを作成したり、macOS の隣にインストールしたりする必要はありません。

### NVIDIA RTX Spark ノート PC

ASUS ProArt P14 と Dell XPS 16 Creator Edition は完全対応しています。[はじめに](02-getting-started.md) のとおり、ARM ISO でインストールしてください。まずノート PC のファームウェアを更新してください：プレリリース版ファームウェアでは NVIDIA GPU が起動できず、代わりにプロセッサがデスクトップを描画します。

### NVIDIA DGX Spark

DGX Spark は完全な Omarchy デスクトップを実行できるため、[ローカルモデル](17-ai.md#local-models) 用のマシンとしてだけでなく、日常使いのコンピューターとしても使えます。ARM ISO でインストールしてください。

### Snapdragon ノート PC

Snapdragon ISO でインストールしてください。ASUS Zenbook A14 と Zenbook A16 が最もよくサポートされており、Lenovo Yoga Slim 7x がそれに続きます。これらも動作します：ASUS Zenbook 14、Vivobook S 15 と S 16、ProArt PZ13；Lenovo IdeaPad Slim 5x と IdeaCentre Mini；Microsoft Surface Laptop 7、Surface Laptop 8、Surface Pro 11；HP OmniBook X 14 と OmniBook 3；Acer Aspire 16 AI；Samsung Galaxy Book4 Edge 14；Anduril BlueChip。詳細は [Are We ARM Yet?](https://arewearmyet.com/) を参照してください。

Omarchy はお使いのモデル用のサウンド、バッテリー、グラフィックスのファームウェアをインストールするため、Windows が一度もインストールされたことのないマシンでも動作します。

### Raspberry Pi 4

Raspberry Pi 4 Model B は ARM ISO から Omarchy を実行でき、Bluetooth と最大 1440p のディスプレイに対応します。

### VirtualBox

VirtualBox は人気のある VM ランナーです。[その中で Omarchy を実行することもできます](https://github.com/omacom/omarchy/discussions/176)。ただし、パフォーマンスはおそらくあまり良くないでしょう。

### VMware Workstation on Windows 11

Windows 向けのもう一つの人気 VM ランナーです。[その中で Omarchy をセットアップした例もあります](https://github.com/omacom/omarchy/discussions/572)。

### Steam Deck

Steam Deck は Arch で動作しているため、Steam Deck で Omarchy を実行できます。Altynbek Orumbayev が[完全なセットアップスクリプトとその方法の説明](https://github.com/aorumbayev/deckarchy) を公開しています。すごいですよね！

### NixOS

Omarchy は実質 Arch + Hyprland ですが、Henry Sipp が[そのセットアップのエッセンスを NixOS に移植しました](https://github.com/henrysipp/omarchy-nix)。nix の虜になっているなら、良い出発点になるでしょう。最新の Omarchy の変更に追従し続けるかどうかは分かりませんが、それでもかなりクールです！

### その他！

デフォルトではない構成で Omarchy を動かそうとしているなら、[コミュニティ Discord](https://discord.gg/tXFUdasqhY) の #omarchy-on-other チャンネルに参加してください。
