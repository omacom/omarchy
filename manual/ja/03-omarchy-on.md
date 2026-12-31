# 対応ハードウェアと仮想マシン

Intel または AMD プロセッサを搭載した PC では、[Omarchy のインストール](02-getting-started.md) の説明のとおり、x86 ISO で Omarchy をインストールします。この章ではそれ以外すべてを取り上げます。Omarchy が対応する ARM マシンと Mac、仮想マシンで試す方法、そしてさらに一歩進めたコミュニティプロジェクトです。

## 対応マシン

| マシン | インストール方法 | 備考 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3、MacBook Neo） | macOS から、macOS の隣に | [Apple Silicon 向け Omarchy](05-mac-support.md#omarchy-for-apple-silicon) を参照 |
| Intel Mac | x86 ISO | macOS を置き換えます。[Intel Mac](05-mac-support.md#intel-macs) を参照 |
| NVIDIA RTX Spark ノートPC | ARM ISO | [下記](#nvidia-rtx-spark-laptops) を参照 |
| NVIDIA DGX Spark | ARM ISO | [下記](#nvidia-dgx-spark) を参照 |
| Snapdragon ノートPC | Snapdragon ISO | [下記](#snapdragon-laptops) を参照 |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth と最大 1440p のディスプレイ |

### NVIDIA RTX Spark ノートPC

ASUS ProArt P14 と Dell XPS 16 Creator Edition は完全に対応しています。[Omarchy のインストール](02-getting-started.md) のとおり、ARM ISO でインストールしてください。

まずノートPC のファームウェアを更新してください。プレリリース版ファームウェアでは NVIDIA GPU が起動できず、代わりにプロセッサがデスクトップを描画します。

### NVIDIA DGX Spark

DGX Spark では完全な Omarchy デスクトップが動作するので、[ローカルモデル](32-ai.md#local-models) 用のマシンとしてだけでなく、日常使いのコンピュータとしても使えます。ARM ISO でインストールしてください。このマシンではサスペンドとハイバネーションが無効になっています。[電源、スリープ、ハイバネーション](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) を参照してください。

### Snapdragon ノートPC

Snapdragon ISO でインストールしてください。Omarchy はお使いのモデル向けのサウンド、バッテリー、グラフィックスのファームウェアをインストールするので、Windows が一度も入ったことのないマシンでも動作します。

旗艦のおすすめは **ASUS Zenbook A14** と **Zenbook A16** で、そのすぐ後ろに **Lenovo Yoga Slim 7x** が続きます。動作確認済みの全モデル：

| 世代 | モデル |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) と Zenbook A16; HP OmniBook Ultra 14 と OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 と Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" と 15") と Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA)、Zenbook 14 (UX3480QA)、Vivobook S 14、S 15、S 16、ProArt PZ13; Dell XPS 13 9345（Googlebook を含む）と Inspiron 14 5441; HP OmniBook X 14 (14-fe0)、OmniBook 5、OmniBook 3; Lenovo Yoga Slim 7x、ThinkPad T14s Gen 6、IdeaPad Slim 5x、IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" と 15")、Surface Pro 11、Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" と 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

詳細は [Are We ARM Yet?](https://arewearmyet.com/) を参照してください。

### Raspberry Pi 4

Raspberry Pi 4 Model B では ARM ISO から Omarchy が動作し、Bluetooth と最大 1440p のディスプレイに対応します。

## 仮想マシン

仮想マシン（VM）を使えば、ディスクに何もインストールせずに、今使っているオペレーティングシステムの中で Omarchy を試せます。

| 場所 | 方法 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) は、macOS 15 以降を搭載したすべての Apple Silicon Mac 上の仮想マシンで Omarchy を動作させます。パーティションを作る必要も、macOS の隣にインストールする必要もありません |
| VirtualBox | [その中でも Omarchy を実行できます](https://github.com/omacom/omarchy/discussions/176) が、パフォーマンスはおそらくあまり良くありません |
| Windows 11 上の VMware Workstation | [その中でも Omarchy がセットアップされています](https://github.com/omacom/omarchy/discussions/572) |

実機の PC にインストールせずに Omarchy を試すこともできます。[Omarchy のインストール](02-getting-started.md) の説明のとおり、インストーラのウェルカム画面で `Space` を押してください。

## コミュニティプロジェクト

これらは Omarchy 自身ではなく、コミュニティのメンバーによって作られたものです。

### Steam Deck

Steam Deck は Arch で動作しているので、Steam Deck 上で Omarchy を実行できます。Altynbek Orumbayev が[完全なセットアップスクリプトとそのやり方の説明](https://github.com/aorumbayev/deckarchy) を公開しています。最高でしょう！

### NixOS

Omarchy は実のところ Arch + Hyprland ですが、Henry Sipp が[そのセットアップの本質を NixOS に移植しました](https://github.com/henrysipp/omarchy-nix)。だから nix-pilled になってしまった人には、良い出発点になるでしょう。最新の Omarchy の変更に追随し続けるかどうかは分かりませんが、それでもかなりイケています！

## それ以外！

ここで取り上げていない構成で Omarchy を動かそうとしているなら、[コミュニティ Discord](https://discord.gg/tXFUdasqhY) の #omarchy-on-other チャンネルに参加してください。
