# Mac サポート

## Apple Silicon 向け Omarchy

Apple Silicon 向け Omarchy は Omacom の公式ソリューションで、Omarchy 4.5 で初めてリリースされました。macOS と並べてインストールされ、Mac の起動時にどちらかを選択します。

Omarchy Mac に関する通知を受け取った場合は、[Omarchy Mac から移行する場合](#coming-from-omarchy-mac) を参照してください。

以下の Mac で動作します：

| Mac | チップ |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 以降の Mac はまだサポートされていません。M4 のサポートは edge チャンネルでテスト中で、次に提供されます。インストーラーは何かを変更する前に Mac をチェックします。

M4 以降を含むすべての Apple Silicon Mac では、[Try Omarchy](https://github.com/omacom/try-omarchy) を使って仮想マシンで Omarchy を実行できます。

### 必要なもの

- macOS 15 Sequoia 以降と管理者アカウント
- Omarchy 用の空きディスク容量。インストーラーがサイズを提案し、変更できます。
- Mac のバックアップ、電源、インターネット接続。インストールでは数ギガバイトをダウンロードします。

### インストール

インストールは macOS から行います。[Homebrew](https://brew.sh) で Omarchy Installer をインストールします：

```sh
brew install omacom/mac/omarchy
```

または、[omarchy.org](https://omarchy.org/#install) から Omarchy Installer をダウンロードして開いてください。

インストーラーは Mac をチェックし、計画を表示して、macOS パーティションを縮小することで Omarchy 用の空き容量を作ります。macOS はディスクに残り、USB ドライブは必要ありません。第 1 段階が完了すると、macOS Recovery でセットアップを完了する手順が案内されます：シャットダウンし、"Loading startup options" が表示されるまで電源ボタンを押し続け、Omarchy を選択して手順に従ってください。

初回起動時に、Omarchy はディスクを暗号化するパスワードを尋ねます。復旧キーはありません：パスワードを忘れると、Omarchy のファイルは復旧できません。

後で Omarchy と macOS を切り替えるには、シャットダウンしてから、スタートアップオプションが表示されるまで電源ボタンを押し続け、どちらかを選択します。

### Omarchy Mac から移行する場合

Omarchy Mac は現在 Apple Silicon 向け Omarchy の一部となり、それを実行していたすべての Mac がサポートされます。現在のインストールは動作し続け、システムパッケージも引き続き更新されますが、Omarchy の更新はもう受けられません。期限はなく、その場でアップグレードする方法もありません：バックアップを取り、古いインストールを削除し、新規にインストールして、復元します。手順 2 から 5 は macOS で行うため、再起動する前にこのページをスマートフォンで開いておいてください。

1. **Omarchy から、Mac の外へバックアップする。** 古いインストールを削除すると消去され、macOS は Omarchy ディスクを読み取れません。SSH 鍵と GPG 鍵、ブラウザプロファイル、プッシュしていない作業内容を含めて、ホームフォルダを外付けドライブまたは別のコンピュータにコピーしてください。`pacman -Qqe > ~/packages.txt` でパッケージリストを保存してください。削除とインストールのどちらでもディスクのサイズが変更されるため、macOS もバックアップしてください。
2. **Mac を macOS で起動する。** シャットダウンし、スタートアップオプションが表示されるまで電源ボタンを押し続け、macOS を選択します。
3. **[インストール](#installing) のとおり Omarchy Installer をインストールする。**
4. **古いインストールを削除する。** Omarchy Installer を開き、Installation > Remove Omarchy を選択します。削除する内容が表示され、容量が macOS に返されます。インストールが認識されない場合、ディスクを変更せずに停止します。手作業でパーティションを削除すると macOS を消去する恐れがあるため、そうするのではなく [Discord](https://discord.gg/tXFUdasqhY) で助けを求めてください。
5. **インストーラーで Apple Silicon 向け Omarchy をインストールする。**
6. **ファイルを復元する。** `~/.config` のすべてを新しいデフォルトの上にコピーするのではなく、設定を少しずつ戻してください。古い設定がデフォルトを上書きする恐れがあります。

### 知っておくとよいこと

- M1 および M2 MacBook では、蓋を開けるか電源ボタンを押してスリープから復帰させます。
- 質問や問題がある場合：[Discord](https://discord.gg/tXFUdasqhY) でお尋ねください。

[インストーラーの README](https://github.com/omacom/omarchy-mac-installer#readme) では、リリースチャンネル、インストーラーの更新、Omarchy の削除について説明しています。

## Intel Mac

簡単なテストでは、2019 年の MacBook Pro に Omarchy をインストールするだけで 36% のパフォーマンス向上を達成できました。

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Mac への Omarchy のインストール

Omarchy は現時点では、**唯一の** OS としてインストールされることだけをサポートします。インストール中、ドライブは消去され、MacOS は起動できなくなります。

後で Internet Recovery 経由で復元することもできます。

この部分については、すでに [はじめに](02-getting-started.md) を確認し、USB ドライブの準備ができているものとします。まだの場合は今すぐ行ってください。

#### セキュアブートを無効にする

起動可能な USB と OS の両方を起動するためには、Apple のセキュアブートを無効にする必要があります。無効にするには、以下を行ってください：

1. Mac の電源を切る
2. 電源を入れ、ローディング画面が表示されるまで _すぐに_ Command-R を押し続ける
3. ユーザーを選択し、求められたらパスワードを入力する
4. 復旧画面に入ったら、メニューバーから **Utilities > Startup Security Utility** を選択する
5. 求められたらパスワードを入力して認証する
6. セキュアブートのオプションから "No Security" を選択する
7. 外部ブートのオプションから "Allow booting from external or removable media" を選択する

#### インストールを開始する

1. USB ドライブを挿入する
2. Mac を再起動し、起動デバイスの画面が表示されるまで _すぐに_ Option を押し続ける
3. オレンジ色の EFI Boot デバイスを選択する
4. [通常どおりインストール](02-getting-started.md) を進める

インストーラーは Mac ハードウェアを検出し、必要な修正を自動で適用します：Broadcom Wi-Fi ドライバーとファームウェア、Broadcom 1570 を搭載したマシンの FaceTime HD カメラドライバー（インストーラーはオフラインで動作するため、そのファームウェアは Mac がオンラインになってから Apple からダウンロードされます）、必要な MacBook モデルの SPI キーボードドライバー、それらの同じモデルの NVMe サスペンド修正です。

### 既知の制限

コミュニティのメンバーがこれらの課題の解決策に常に取り組んでいるため、これらが問題になる場合は、[Discord](https://discord.gg/tXFUdasqhY) の #omarchy-on-other に参加し、解決するための最新情報がないか確認してください。

#### FaceTime HD カメラ

カメラドライバーは、Mac がハイバネートするときに読み込まれているとマシンをハングさせるため、先にアンロードされます。アプリがカメラを開いている間はアンロードできないため、ハイバネーションはアプリ名を示す通知とともにキャンセルされます：そのアプリを閉じて、もう一度ハイバネートしてください。これには、バッテリーが危機的な状態での自動ハイバネーションと、サスペンドする前に拒否される suspend-then-hibernate が含まれます。通常のサスペンドは、カメラが開いている間、通知なしでドライバー自体によって拒否されます。

カメラのファームウェアは Apple からダウンロードされるため、カメラは Mac がオンラインになってからでないと動作しません。ダウンロードは起動時に開始され、ネットワークが問題の間は 15 分ごとに再試行されます。Apple のファイルが変更されている場合は停止し、Omarchy の更新を待ちます。カメラが表示されない場合、`journalctl -u facetimehd-firmware-fetcher` が理由を示し、`sudo systemctl restart facetimehd-firmware-fetcher` が再試行し、ダウンロードが完了したのにカメラがまだ表示されない場合は再起動でドライバーが読み込まれます。

#### T1 チップ搭載デバイス

Apple T1 チップは 2016 年後半に導入され、Touch Bar 搭載の第 1 世代 MacBook Pro モデルでのみ使用されました。
- MacBook Pro 13-inch (2016, Thunderbolt 3 ポート 2 基) – モデル： A1706
- MacBook Pro 13-inch (2016, Thunderbolt 3 ポート 4 基) – モデル： A1708
- MacBook Pro 15-inch (2016) – モデル： A1707

#### 既知の問題

- Touch Bar が機能しない
- サウンドが機能しない

#### T2 チップ搭載デバイス

Apple T2 Security Chip は 2017 年に導入されました。T2 チップは、2020 年から始まった Apple silicon（M シリーズチップ）への移行に伴い廃止されました。

- iMac Pro (2017) – モデル： A1862
- MacBook Pro 13-inch (2018, Thunderbolt 3 ポート 4 基) – モデル： A1989
- MacBook Pro 15-inch (2018) – モデル： A1990
- MacBook Air (Retina, 13-inch, 2018) – モデル： A1932
- Mac mini (2018) – モデル： A1998
- MacBook Pro 13-inch (2019, Thunderbolt 3 ポート 2 基) – モデル： A2159
- MacBook Pro 13-inch (2019, Thunderbolt 3 ポート 4 基) – モデル： A2178
- MacBook Pro 15-inch (2019) – モデル： A1990
- iMac (Retina 5K, 27-inch, 2020) – モデル： A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, Thunderbolt 3 ポート 2 基) – モデル： A2265
- MacBook Pro 15-inch (2020) – モデル： A1990

これらのモデルでは、インストーラーがパッチ適用済みの `linux-t2` カーネル、T2 オーディオ設定、Apple の Broadcom Wi-Fi/Bluetooth ファームウェア、`t2fanrd` によるファン制御を自動でセットアップします。Touch Bar はカーネル組み込みの Boot Camp 方式のサポートで動作します。

#### iMac Retina 5K (2017)

2017 年の 27-inch iMac には T2 チップがないため、インストーラーは他の Intel Mac と同様にセットアップします。

- iMac (Retina 5K, 27-inch, 2017) – モデル： A1419

#### 既知の問題

- ディスプレイがネイティブの 5120×2880 で動作しない：パネルは 2 つのタイルで構成され、標準ドライバーは 1 つだけを点灯させる
- サウンドが機能しない
- 明るさの制御が効果がない
- スリープでマシンがハングする；電源を入れ直すことでのみ復旧する

このモデル向けのコミュニティパッチャーは、ディスプレイ、サウンド、明るさを修正します：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。
