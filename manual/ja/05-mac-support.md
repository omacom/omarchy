# Macサポート

Omarchyはどちらの種類のMacでも動作しますが、2つのインストール方法に共通点はほとんどありません。

- **[Apple Silicon Mac](#omarchy-for-apple-silicon)**（M1、M2、M3、MacBook Neo）はmacOSからインストールし、OmarchyはmacOSの隣に共存します。
- **[Intel Mac](#intel-macs)**はPCと同じようにUSBスティックからインストールし、OmarchyがmacOSを置き換えます。

Omarchy Macに関する通知を受け取った場合は、[Omarchy Macから移行する場合](#coming-from-omarchy-mac)をご覧ください。

## Apple Silicon向けOmarchy

Apple Silicon向けOmarchyは、Omacom公式のソリューションです。macOSの隣にインストールされ、Macの起動時にどちらかを選択します。

対応するMacは以下のとおりです。

| Mac | チップ |
| --- | --- |
| MacBook Air | M1、M2、M3 |
| MacBook Pro | M1、M1 Pro、M1 Max、M2、M2 Pro、M2 Max、M3、M3 Pro、M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1、M2、M2 Pro |
| Mac Studio | M1 Max、M1 Ultra、M2 Max、M2 Ultra |
| iMac | M1、M3 |
| Mac Pro | M2 Ultra |

M4以降のMacにはまだ対応していません。M4への対応はedgeチャンネルでテスト中で、次に対応します。インストーラーは何かを変更する前に、お使いのMacを確認します。

M4以降を含むすべてのApple Silicon Macでは、[Try Omarchy](https://github.com/omacom/try-omarchy)を使って仮想マシンでOmarchyを実行できます。

### 必要なもの

- macOS 15 Sequoia以降と、管理者アカウント
- Omarchy用の空きディスク容量。インストーラーがサイズを提案し、変更もできます。
- Macのバックアップ、電源、インターネット接続。インストールでは数ギガバイトをダウンロードします。

### インストール

macOSからインストールします。macOSはディスクに残り、USBドライブは不要です。

1. Omarchy Installerを入手します。[Homebrew](https://brew.sh)でインストールする方法があります。

   ```sh
   brew install omacom/mac/omarchy
   ```

   または、[omarchy.org](https://omarchy.org/#install)からダウンロードして開きます。

2. インストーラーを実行します。インストーラーはお使いのMacを確認し、計画を表示して、macOSパーティションを縮小してOmarchy用のスペースを確保します。
3. 最初の段階が終わったら、インストーラーの案内に従ってmacOS Recoveryでセットアップを完了します。シャットダウンし、「Loading startup options」が表示されるまで電源ボタンを長押しして、Omarchyを選択し、手順に従います。
4. 初回起動時に、Omarchyのディスクを暗号化するパスワードを選択します。復旧キーはありません。パスワードを忘れると、Omarchyのファイルは復旧できません。

### OmarchyとmacOSの切り替え

シャットダウンし、起動オプションが表示されるまで電源ボタンを長押しして、どちらかを選択します。

### 知っておきたいこと

- M1およびM2 MacBookでは、蓋を開けるか電源ボタンを押してスリープから復帰します。
- 新規インストールはedge[チャンネル](47-updates.md#four-channels)から始まります。他のすべてのOmarchyマシンと同様にstableチャンネルもあります。Omarchyメニューの_Update > Channel_で切り替えます。
- Apple Silicon Macでは、ハイバネーションとSecure Bootは利用できません。
- 質問や問題がある場合は、[Discord](https://discord.gg/tXFUdasqhY)でお尋ねください。

[インストーラーのREADME](https://github.com/omacom/omarchy-mac-installer#readme)では、リリースチャンネル、インストーラーのアップデート、Omarchyの削除について説明しています。

## Intel Mac

簡単なテストでは、2019年製MacBook ProにOmarchyをインストールしただけで、パフォーマンスが36%向上しました。

![同じテストスイートがmacOSでは396秒、Omarchyでは253秒で終了する様子](images/macbook-omarchy.webp)

Intel Macでは、Omarchyがインストールされる**唯一**のOSでなければなりません。インストール中にドライブは消去され、macOSは起動できなくなります。希望すれば、後からInternet Recovery経由でmacOSを復元できます。

### Intel Macへのインストール

まず[Omarchyのインストール](02-getting-started.md)を読み、x86 ISOを入れたUSBスティックを用意します。次に、Mac固有の作業が2つあります。MacをUSBから起動できるようにすることと、スティックから起動することです。

#### 1. Secure Bootを無効にする

USBスティックとOmarchy自体の両方を起動するには、AppleのSecure Bootをオフにする必要があります。

1. Macの電源を切ります。
2. 電源を入れ、_すぐに_ローディング画面が表示されるまで`Cmd + R`を押し続けます。
3. ユーザーを選択し、求められたらパスワードを入力します。
4. 復旧画面に入ったら、メニューバーから_Utilities > Startup Security Utility_を選択します。
5. 認証を求められたらパスワードを入力します。
6. Secure Bootのオプションから**No Security**を選択します。
7. External Bootのオプションから**Allow booting from external or removable media**を選択します。

#### 2. インストールを開始する

1. USBスティックを挿入します。
2. Macを再起動し、起動デバイスの画面が表示されるまで_すぐに_`Option`を押し続けます。
3. オレンジ色のEFI Bootデバイスを選択します。
4. [通常どおりインストール](02-getting-started.md)を進めます。

インストーラーはMacのハードウェアを検出し、必要な修正を自動的に適用します。

- Broadcom Wi-Fiドライバーとファームウェア。
- Broadcom 1570を搭載したマシンのFaceTime HDカメラドライバー。インストーラーはオフラインで動作するため、そのファームウェアはMacがオンラインになってからAppleからダウンロードされます。
- 必要なMacBookモデル向けのSPIキーボードドライバーと、それらの同じモデル向けのNVMeサスペンド修正。

### 対応するIntel Macと動作の程度

何が動作するかは、主にMacに搭載されているAppleセキュリティチップによって異なります。

| Mac | モデル | チップ | 期待できること |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Barとサウンドは動作しません |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Barとサウンドは動作しません |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Barとサウンドは動作しません |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | なし | [下記](#imac-retina-5k-2017)を参照 |
| iMac Pro (2017) | A1862 | T2 | 自動でセットアップされます |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | 自動でセットアップされます |
| MacBook Pro 15-inch (2018) | A1990 | T2 | 自動でセットアップされます |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | 自動でセットアップされます |
| Mac mini (2018) | A1998 | T2 | 自動でセットアップされます |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | 自動でセットアップされます |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | 自動でセットアップされます |
| MacBook Pro 15-inch (2019) | A1990 | T2 | 自動でセットアップされます |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | 自動でセットアップされます |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | 自動でセットアップされます |
| MacBook Pro 15-inch (2020) | A1990 | T2 | 自動でセットアップされます |

T1チップは、2016年後半のTouch Bar搭載MacBook Proの初代モデルでのみ使用されました。T2チップは2017年に続き、2020年のApple Siliconへの移行まで使用されました。

T2モデルでは、インストーラーがパッチ適用済みの`linux-t2`カーネル、T2オーディオ設定、AppleのBroadcom Wi-Fi/Bluetoothファームウェア、`t2fanrd`によるファン制御を自動的にセットアップします。Touch Barは、カーネルに組み込まれたBoot Camp方式のサポートで動作します。

コミュニティは残りの問題への対応を常に行っているため、問題がある場合は[Discord](https://discord.gg/tXFUdasqhY)の#omarchy-on-otherに参加し、最新の修正がないか確認してください。

#### iMac Retina 5K（2017）

2017年製27-inch iMacにはT2チップがないため、インストーラーは他のIntel Macと同じようにセットアップします。既知の問題は以下のとおりです。

- ディスプレイがネイティブ解像度5120×2880で動作しません。パネルは2つのタイルで構成され、標準ドライバーはそのうち1つしか点灯させません。
- サウンドが動作しません。
- 明るさの調整が効果を持ちません。
- スリープするとマシンがハングし、電源を入れ直すしか復旧できません。

このモデル向けのコミュニティ製パッチャーは、ディスプレイ、サウンド、明るさを修正します。[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)

### FaceTime HDカメラ

Intel Macの内蔵カメラについて知っておくべきことが2つあります。

**Macが一度オンラインになって初めて動作します。** カメラのファームウェアはAppleからダウンロードされます。ダウンロードは起動時に開始され、ネットワークに問題がある間は15分ごとに再試行されます。Appleのファイルが変更されている場合は停止し、Omarchyのアップデートを待ちます。カメラが表示されない場合：

| コマンド | 動作 |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | ダウンロードが失敗した理由を表示します |
| `sudo systemctl restart facetimehd-firmware-fetcher` | ダウンロードを再試行します |

ダウンロードが完了してもカメラがまだ表示されない場合は、再起動してドライバーを読み込んでください。

**ハイバネーションする前にカメラアプリを閉じてください。** Macがハイバネーションするときにカメラドライバーが読み込まれているとマシンがハングするため、Omarchyは先にドライバーをアンロードしますが、アプリがカメラを開いている間はアンロードできません。その場合、ハイバネーションはキャンセルされ、アプリ名を示す通知が表示されます。アプリを閉じて、もう一度ハイバネーションしてください。これには、バッテリー残量が危機的になったときの自動ハイバネーションも含まれます。また、suspend-then-hibernateは、サスペンドする前に拒否されます。通常のサスペンドは、カメラが開いている間、通知なしにドライバー自体によって拒否されます。

## Omarchy Macから移行する場合

以前のApple Silicon Mac向けOmarchyであるOmarchy Macは、今ではApple Silicon向けOmarchyの一部となり、それを実行していたすべてのMacがサポートされています。現在のインストールは動作し続け、システムパッケージも引き続きアップデートされますが、Omarchyのアップデートはもう受け取れません。

期限はなく、インプレースアップグレードもありません。バックアップし、古いインストールを削除し、新規インストールして、復元します。手順2から5はmacOSで行うため、再起動する前にこのページをスマートフォンで開いておいてください。

1. **Omarchyから、Macの外にバックアップします。** 古いインストールを削除すると消去され、macOSはOmarchyディスクを読み取れません。ホームフォルダーを外付けドライブまたは別のコンピューターにコピーしてください。SSHキーとGPGキー、ブラウザープロファイル、プッシュしていない作業も含めてください。`pacman -Qqe > ~/packages.txt`でパッケージリストを保存します。削除とインストールのどちらもmacOSのディスクをリサイズするため、macOSもバックアップしてください。
2. **MacをmacOSで起動します。** シャットダウンし、起動オプションが表示されるまで電源ボタンを長押しして、macOSを選択します。
3. [インストール](#installing)に示されているとおり、**Omarchy Installerをインストールします**。
4. **古いインストールを削除します。** Omarchy Installerを開き、_Installation > Remove Omarchy_を選択します。削除する内容が表示され、スペースがmacOSに返されます。インストールを認識できない場合は、ディスクを変更せずに停止します。手作業でパーティションを削除するとmacOSを消去する恐れがあるため、そうするのではなく、[Discord](https://discord.gg/tXFUdasqhY)で助けを求めてください。
5. インストーラーで**Apple Silicon向けOmarchyをインストールします**。
6. **ファイルを復元します。** 古い設定が新しいデフォルトを上書きする可能性があるため、`~/.config`のすべてをコピーするのではなく、設定を少しずつ戻してください。
