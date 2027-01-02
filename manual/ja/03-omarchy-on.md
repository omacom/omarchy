# 対応ハードウェアと仮想マシン

Intel または AMD プロセッサを搭載した PC では、[Omarchy のインストール](02-getting-started.md) の説明どおり x86 ISO で Omarchy をインストールする。この章ではそれ以外、つまり Omarchy が対応する ARM マシンと Mac、そして仮想マシンで試す方法を扱う。

## 対応機種

| 機種 | インストール方法 | 備考 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3、MacBook Neo） | macOS から、macOS の隣に | [Apple Silicon 向け Omarchy](05-mac-support.md#omarchy-for-apple-silicon) を参照 |
| Intel Mac | x86 ISO | macOS を置き換える。[Intel Mac](05-mac-support.md#intel-macs) を参照 |
| NVIDIA RTX Spark ノート PC | ARM ISO | [以下](#nvidia-rtx-spark-laptops) を参照 |
| NVIDIA DGX Spark | ARM ISO | [以下](#nvidia-dgx-spark) を参照 |
| Snapdragon ノート PC | Snapdragon ISO | [以下](#snapdragon-laptops) を参照 |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth と最大 1440p のディスプレイ |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 と Dell XPS 16 Creator Edition は完全対応だ。[Omarchy のインストール](02-getting-started.md) のとおり、ARM ISO でインストールする。MSI、Lenovo、HP の RTX Spark 機も近日中に認証できるよう取り組んでいる。

まずノート PC のファームウェアを更新すること。プレリリース版ファームウェアでは NVIDIA GPU が起動できず、デスクトップは代わりにプロセッサで描画される。

### NVIDIA DGX Spark

DGX Spark は完全な Omarchy デスクトップが動くから、[ローカルモデル](32-ai.md#local-models) 用のマシンとしても、日常使いのコンピューターとしても使える。ARM ISO でインストールする。この機種ではサスペンドとハイバネーションは無効になっている。[電源、スリープ、ハイバネーション](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) を参照。

### Snapdragon laptops

Snapdragon ISO でインストールする。Omarchy は機種に合わせたサウンド、バッテリー、グラフィックスのファームウェアをインストールするから、Windows が一度も入ったことのないマシンでも動く。

旗艦級のおすすめは **ASUS Zenbook A14** と **Zenbook A16**、それに **Lenovo Yoga Slim 7x** だ。動作確認済みの全機種は次のとおり:

| 世代 | 機種 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) と Zenbook A16; HP OmniBook Ultra 14 と OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7、Yoga Slim 7x Gen 11 (14Q8Y11)、IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" と 15") と Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA)、Zenbook 14 (UX3480QA)、Vivobook S 14、S 15、S 16、ProArt PZ13; Dell XPS 13 9345 (Googlebook を含む) と Inspiron 14 5441; HP OmniBook X 14 (14-fe0)、OmniBook 5、OmniBook 3 (14-hz0 と 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9)、ThinkPad T14s Gen 6、IdeaPad Slim 5x、IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" と 15")、Surface Pro 11、Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" と 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

詳しくは [Are We ARM Yet?](https://arewearmyet.com/) を参照。

### Raspberry Pi 4

Raspberry Pi 4 Model B は ARM ISO から Omarchy が動き、Bluetooth と最大 1440p のディスプレイに対応する。

## 仮想マシン

仮想マシン（VM）を使えば、今使っているオペレーティングシステムの中で Omarchy を試せる。ディスクに何もインストールしなくていい。

| 場所 | 方法 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) は macOS 15 以降を搭載したすべての Apple Silicon Mac 上で仮想マシンとして Omarchy を動かす。パーティションを作る必要も、macOS の隣にインストールする必要もない |
| VirtualBox | [それでも Omarchy を動かせる](https://github.com/omacom/omarchy/discussions/176) が、パフォーマンスはおそらく良くない |
| VMware Workstation on Windows 11 | [その中にも Omarchy がセットアップされたことがある](https://github.com/omacom/omarchy/discussions/572) |

すでに Omarchy を使っているなら、Omamox を使えばその中でさらに Omarchy マシンを動かせる。何かを試したり、エージェントに専用のコンピューターを与えたりするのに便利だ。`omarchy pkg add omamox` でインストールして、`omarchy vm open` を実行する。

実物の PC でも、インストールせずに Omarchy を試せる。[Omarchy のインストール](02-getting-started.md) の説明どおり、インストーラーのウェルカム画面で `Space` を押す。

## それ以外！

ここで扱っていない構成で Omarchy を動かそうとしているなら、[コミュニティ Discord](https://discord.gg/tXFUdasqhY) の #omarchy-on-other チャンネルに参加しよう。
