# Mac サポート

Omarchy は両方の種類の Mac で動作するが、2 つのインストールに共通点はほとんどない：

- **[Apple Silicon 搭載 Mac](#omarchy-for-apple-silicon)**（M1、M2、M3、MacBook Neo）は macOS からインストールし、Omarchy は macOS と共存する。
- **[Intel Mac](#intel-macs)** は PC のように USB スティックからインストールし、Omarchy が macOS を置き換える。

Omarchy Mac に関する通知を受け取った場合は、[Omarchy Mac から移行する場合](#coming-from-omarchy-mac)へ進むこと。

## Apple Silicon 向け Omarchy

Apple Silicon 向け Omarchy は Omacom の公式ソリューションだ。macOS の隣にインストールされ、Mac の起動時にどちらかを選択する。

以下の Mac で動作する：

| Mac | チップ |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 以降の Mac はまだサポートされていない。M4 のサポートは edge チャンネルでテスト中で、次に提供される。インストーラーは何かを変更する前に Mac をチェックする。

M4 以降を含むすべての Apple Silicon 搭載 Mac で、[Try Omarchy](https://github.com/omacom/try-omarchy) を使って仮想マシンで Omarchy を実行できる。

### 必要なもの

- macOS 15 Sequoia 以降と、管理者アカウント
- Omarchy 用の空きディスク容量。インストーラーがサイズを提案し、変更もできる。
- Mac のバックアップ、電源、インターネット接続。インストールでは数ギガバイトをダウンロードする。

### インストール

macOS からインストールする。macOS はディスクに残り、USB ドライブは不要だ。

1. Omarchy Installer を入手する。[Homebrew](https://brew.sh) でインストールする：

   ```sh
   brew install omacom/mac/omarchy
   ```

   または [omarchy.org](https://omarchy.org/#install) からダウンロードして開く。

2. インストーラーを実行する。Mac をチェックし、計画を表示し、macOS パーティションを縮小して Omarchy 用の空きを作る。
3. 第 1 段階が完了したら、インストーラーの案内に従って macOS Recovery でセットアップを完了する：シャットダウンし、「Loading startup options」が表示されるまで電源ボタンを長押しし、Omarchy を選択して手順に従う。
4. 初回起動時に、Omarchy のディスクを暗号化するパスワードを選択する。リカバリキーはない：パスワードを忘れると、Omarchy のファイルは復旧できない。

### Omarchy と macOS の切り替え

シャットダウンし、起動オプションが表示されるまで電源ボタンを長押しして、どちらかを選択する。

### 知っておくべきこと

- M1 および M2 MacBook では、蓋を開けるか電源ボタンを押してスリープから復帰させる。
- 新規インストールは edge [チャンネル](47-updates.md#four-channels) から始まる。他のすべての Omarchy マシンと同様に stable チャンネルもある：Omarchy メニューの _Update > Channel_ で切り替える。
- Apple Silicon 搭載 Mac ではハイバネーションと Secure Boot は利用できない。
- 質問や問題がある場合：[Discord](https://discord.gg/tXFUdasqhY) で尋ねること。

[インストーラーの README](https://github.com/omacom/omarchy-mac-installer#readme) では、リリースチャンネル、インストーラーの更新、Omarchy の削除について説明している。

## Intel Mac

簡単なテストでは、2019 年の MacBook Pro は Omarchy をインストールしただけで 36% パフォーマンスが向上した。

![同じテストスイートが macOS では 396 秒、Omarchy では 253 秒で終了する様子](images/macbook-omarchy.webp)

Intel Mac では、Omarchy がインストールされる**唯一**の OS でなければならない。インストール中にドライブは消去され、macOS は起動できなくなる。希望すれば、後で Internet Recovery 経由で macOS を復元できる。

### Intel Mac へのインストール

まず [Omarchy のインストール](02-getting-started.md) を読み、x86 ISO を入れた USB スティックを用意すること。その後、Mac 固有の 2 つの部分がある：Mac が USB から起動できるようにすることと、スティックから起動することだ。

#### 1. Secure Boot を無効にする

USB スティックと Omarchy 自体の両方を起動するには、Apple の Secure Boot をオフにしなければならない：

1. Mac の電源を切る。
2. 電源を入れ、読み込み画面が表示されるまで*直ちに* `Cmd + R` を長押しする。
3. ユーザーを選択し、求められたらパスワードを入力する。
4. リカバリ画面に入ったら、メニューバーから _Utilities > Startup Security Utility_ を選択する。
5. 認証を求められたらパスワードを入力する。
6. Secure Boot オプションから **No Security** を選択する。
7. External Boot オプションから **Allow booting from external or removable media** を選択する。

#### 2. インストールを開始する

1. USB スティックを挿入する。
2. Mac を再起動し、起動デバイスの画面が表示されるまで*直ちに* `Option` を長押しする。
3. オレンジ色の EFI Boot デバイスを選択する。
4. [通常どおりインストール](02-getting-started.md) を進める。

インストーラーは Mac ハードウェアを検出し、必要な修正を自動で適用する：

- Broadcom Wi-Fi ドライバーとファームウェア。
- Broadcom 1570 を搭載したマシンの FaceTime HD カメラドライバー。そのファームウェアは、インストーラーがオフラインで動作するため、Mac がオンラインになった後に Apple からダウンロードされる。
- 必要な MacBook モデル向けの SPI キーボードドライバーと、それらの同じモデル向けの NVMe サスペンド修正。

### どの Intel Mac が動作し、どの程度動作するか

何が動作するかは、主に Mac にどの Apple セキュリティチップが搭載されているかによって決まる。

| Mac | モデル | チップ | 期待できること |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | なし | 自動でセットアップされる |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar とサウンドが動作しない |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar とサウンドが動作しない |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar とサウンドが動作しない |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | なし | [以下](#imac-retina-5k-2017)を参照 |
| iMac Pro (2017) | A1862 | T2 | 自動でセットアップされる |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | 自動でセットアップされる |
| MacBook Pro 15-inch (2018) | A1990 | T2 | 自動でセットアップされる |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | 自動でセットアップされる |
| Mac mini (2018) | A1998 | T2 | 自動でセットアップされる |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | 自動でセットアップされる |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | 自動でセットアップされる |
| MacBook Pro 15-inch (2019) | A1990 | T2 | 自動でセットアップされる |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | 自動でセットアップされる |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | 自動でセットアップされる |
| MacBook Pro 15-inch (2020) | A1990 | T2 | 自動でセットアップされる |

T1 チップは、2016 年後半の Touch Bar 搭載 MacBook Pro の第 1 世代モデルでのみ使用された。T2 チップは 2017 年に続き、2020 年の Apple Silicon への移行まで続いた。

T2 モデルでは、インストーラーはパッチ適用済みの `linux-t2` カーネル、T2 オーディオ設定、Apple の Broadcom Wi-Fi/Bluetooth ファームウェア、`t2fanrd` によるファン制御を自動でセットアップする。Touch Bar はカーネル内蔵の Boot Camp 方式のサポートで動作する。

コミュニティは残りの不足部分に常に取り組んでいるので、どれかが問題になる場合は、[Discord](https://discord.gg/tXFUdasqhY) の #omarchy-on-other に参加し、最新の修正がないか確認すること。

#### iMac Retina 5K (2017)

2017 年の 27-inch iMac には T2 チップがないため、インストーラーは他の Intel Mac と同様にセットアップする。以下の既知の問題がある：

- ディスプレイがネイティブの 5120×2880 で動作しない：パネルは 2 つのタイルで構成され、標準ドライバーは片方しか点灯させない。
- サウンドが動作しない。
- 輝度コントロールに効果がない。
- スリープするとマシンがハングし、電源を入れ直すしか復旧できない。

このモデル向けのコミュニティパッチャーは、ディスプレイ、サウンド、輝度を修正する：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。

### FaceTime HD カメラ

Intel Mac の内蔵カメラについて知っておくべきことが 2 つある：

**Mac がオンラインになって初めて動作する。** カメラのファームウェアは Apple からダウンロードされる。ダウンロードは起動時に開始され、ネットワークが問題の間は 15 分ごとに再試行される；Apple のファイルが変更されている場合は停止し、Omarchy の更新を待つ。カメラが表示されない場合：

| コマンド | 動作 |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | ダウンロードが失敗した理由を表示する |
| `sudo systemctl restart facetimehd-firmware-fetcher` | ダウンロードを再試行する |

ダウンロードが完了してもカメラがまだ表示されない場合は、再起動してドライバーを読み込むこと。

**ハイバネーションする前にカメラアプリを閉じること。** Mac がハイバネーションする際にカメラドライバーが読み込まれているとマシンがハングするため、Omarchy は先にそれをアンロードするが、アプリがカメラを開いている間はアンロードできない。その場合、ハイバネーションはアプリ名を示す通知とともにキャンセルされる：アプリを閉じて再度ハイバネーションすること。これには、バッテリー残量が危機的になった際の自動ハイバネーションや、サスペンドする前に拒否される suspend-then-hibernate も含まれる。通常のサスペンドは、カメラが開いている間、通知なしにドライバー自体によって拒否される。

## Omarchy Mac から移行する場合

かつての Apple Silicon 搭載 Mac 向け Omarchy である Omarchy Mac は、今では Apple Silicon 向け Omarchy の一部となり、それを実行していたすべての Mac がサポートされる。現在のインストールは引き続き動作し、システムパッケージも引き続き更新されるが、Omarchy の更新はもう提供されない。

期限はなく、インプレースアップグレードもない：バックアップし、古いインストールを削除し、新規インストールして、復元する。手順 2 から 5 は macOS で行うため、再起動する前にこのページをスマートフォンで開いておくこと。

1. **Omarchy から、Mac の外部へバックアップする。** 古いインストールを削除するとそれが消去され、macOS は Omarchy ディスクを読み取れない。ホームフォルダーを外付けドライブか別のコンピューターにコピーし、SSH 鍵と GPG 鍵、ブラウザープロファイル、プッシュされていない作業を含めること。`pacman -Qqe > ~/packages.txt` でパッケージ一覧を保存する。削除とインストールの両方で macOS のディスクがリサイズされるため、macOS もバックアップすること。
2. **Mac を macOS で起動する。** シャットダウンし、起動オプションが表示されるまで電源ボタンを長押しして、macOS を選択する。
3. [インストール](#installing)に示されているように **Omarchy Installer をインストールする**。
4. **古いインストールを削除する。** Omarchy Installer を開き、_Installation > Remove Omarchy_ を選択する。削除される内容が表示され、容量が macOS に返される。インストールが認識されない場合は、ディスクを変更せずに停止する。手作業でパーティションを削除すると macOS が消去される可能性があるため、そうするのではなく [Discord](https://discord.gg/tXFUdasqhY) で助けを求めること。
5. インストーラーで **Apple Silicon 向け Omarchy をインストールする**。
6. **ファイルを復元する。** 古い設定が新しいデフォルトを上書きする可能性があるため、`~/.config` のすべてを新しいデフォルトの上にコピーするのではなく、設定を少しずつ戻すこと。
