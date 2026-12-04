# Mac サポート

## Apple Silicon 向け Omarchy

Omarchy for Apple Silicon は Omarchy 4.5 で初めてリリースされた、Omacom 公式のソリューションです。macOS と並べてインストールされ、Mac の起動時にどちらかを選択します。

Omarchy Mac に関するお知らせが届きましたか？ [Omarchy Mac から移行する場合](#coming-from-omarchy-mac) をご覧ください。

次の Mac で動作します:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 以降の Mac にはまだ対応していません。M4 対応は edge チャンネルでテスト中で、次に登場します。インストーラーは何も変更する前に、お使いの Mac をチェックします。

M4 以降を含む、あらゆる Apple Silicon Mac では、[Try Omarchy](https://github.com/omacom/try-omarchy) を使って仮想マシンで Omarchy を実行できます。

### 必要なもの

- macOS 15 Sequoia 以降、および管理者アカウント
- Omarchy 用の空きディスク容量。インストーラーが容量を提案し、変更できます。
- Mac のバックアップ、電源、インターネット接続。インストールでは数ギガバイトをダウンロードします。

### インストール

macOS からインストールします。[Homebrew](https://brew.sh) を使って Omarchy Installer をインストールします:

```sh
brew install omacom/mac/omarchy
```

または、[omarchy.org](https://omarchy.org/#install) から Omarchy Installer をダウンロードして開きます。

インストーラーはお使いの Mac をチェックし、計画を表示し、macOS パーティションを縮小して Omarchy 用の空き容量を作ります。macOS はディスク上に残り、USB ドライブは不要です。最初の段階が完了すると、macOS Recovery でセットアップを完了する手順を案内します: シャットダウンし、「Loading startup options」が表示されるまで電源ボタンを長押しし、Omarchy を選び、手順に従ってください。

初回起動時に、Omarchy はディスクを暗号化するパスワードを求めます。リカバリキーはありません: パスワードを忘れると、Omarchy のファイルは復旧できません。

後で Omarchy と macOS を切り替える場合は、シャットダウンし、起動オプションが表示されるまで電源ボタンを長押しして、どちらかを選択します。

### Omarchy Mac から移行する場合

Omarchy Mac は Omarchy for Apple Silicon の一部となり、それを実行できたすべての Mac に対応しています。現在のインストールは動作し続け、システムパッケージも更新されますが、Omarchy の更新はもう受け取れません。期限もインプレースアップグレードもありません: バックアップし、古いインストールを削除し、新規インストールし、復元します。手順 2 から 5 は macOS で行うため、再起動する前にこのページをスマートフォンで開いておいてください。

1. **Omarchy から、Mac の外へバックアップします。** 古いインストールを削除するとそれが消去され、macOS は Omarchy ディスクを読み取れません。ホームフォルダーを外付けドライブか別のコンピューターへコピーしてください。SSH キーと GPG キー、ブラウザーのプロファイル、push していない作業も含めます。`pacman -Qqe > ~/packages.txt` でパッケージリストを保存します。削除もインストールもディスクのサイズを変更するため、macOS もバックアップしてください。
2. **Mac を macOS で起動します。** シャットダウンし、起動オプションが表示されるまで電源ボタンを長押しして、macOS を選択します。
3. **[インストール](#installing) で示したように Omarchy Installer をインストールします。**
4. **古いインストールを削除します。** Omarchy Installer を開き、Installation > Remove Omarchy を選択します。何を削除するかを表示し、容量を macOS に返します。インストールを認識できない場合は、ディスクを変更せずに停止します。手動でパーティションを削除すると macOS が消える可能性があるため、そうするのではなく、[Discord](https://discord.gg/tXFUdasqhY) で助けを求めてください。
5. **インストーラーを使って Omarchy for Apple Silicon をインストールします。**
6. **ファイルを復元します。** 古い設定が新しいデフォルトを上書きする可能性があるため、`~/.config` すべてを新しいデフォルトの上にコピーするのではなく、設定を少しずつ戻してください。

### 知っておくとよいこと

- M1 および M2 の MacBook では、蓋を開けるか電源ボタンを押してスリープから復帰させます。
- Omarchy for Apple Silicon には、他のすべての Omarchy マシンと同様に stable チャンネルがあります。Omarchy メニューの _Update > Channel_ で切り替えます。
- 質問や問題がある場合は、[Discord](https://discord.gg/tXFUdasqhY) でお尋ねください。

[インストーラーの README](https://github.com/omacom/omarchy-mac-installer#readme) では、リリースチャンネル、インストーラーの更新、Omarchy の削除について説明しています。

## Intel Mac

簡単なテストでは、2019 年の MacBook Pro に Omarchy をインストールするだけで、36% のパフォーマンス向上を達成できました。

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Mac に Omarchy をインストールする

現時点では、Omarchy は **唯一** の OS としてインストールすることにのみ対応しています。インストール中、ドライブは消去され、MacOS は起動できなくなります。

必要であれば、後で Internet Recovery 経由で復元できます。

このパートでは、すでに [はじめに](02-getting-started.md) を確認し、USB ドライブを用意済みであると想定します。まだ用意していない場合は、今すぐ用意してください。

#### Secure Boot を無効化する

起動可能な USB と OS の両方を起動するには、Apple の Secure Boot を無効化する必要があります。無効化するには、次の手順を行います:

1. Mac の電源を切ります
2. 電源を入れ、ローディング画面が表示されるまで _すぐに_ Command-R を長押しします
3. ユーザーを選択し、求められたらパスワードを入力します
4. リカバリ画面に入ったら、メニューバーから **Utilities > Startup Security Utility** を選択します
5. 認証を求められたらパスワードを入力します
6. Secure Boot オプションから "No Security" を選択します
7. External Boot オプションから "Allow booting from external or removable media" を選択します

#### インストールを開始する

1. USB ドライブを挿入します
2. Mac を再起動し、起動デバイスの一覧画面が表示されるまで _すぐに_ Option を長押しします
3. オレンジ色の EFI Boot デバイスを選択します
4. [通常どおりインストール](02-getting-started.md) を進めます

インストーラーは Mac のハードウェアを検出し、必要な修正を自動的に適用します: Broadcom Wi-Fi ドライバーとファームウェア、Broadcom 1570 を搭載したマシン向けの FaceTime HD カメラドライバー（インストーラーはオフラインで動作するため、そのファームウェアは Mac がオンラインになった後に Apple からダウンロードされます）、必要とする MacBook モデル向けの SPI キーボードドライバー、およびそれらと同じモデル向けの NVMe サスペンド修正です。

### 既知の制限

コミュニティのメンバーはこれらの課題の解決に常に取り組んでいるため、これらが問題になる場合は、[Discord](https://discord.gg/tXFUdasqhY) の #omarchy-on-other に参加し、最新の解決方法がないか確認してください。

#### FaceTime HD Camera

カメラドライバーは、Mac がハイバネートする際に読み込まれているとマシンをハングさせるため、先にアンロードされます。アプリがカメラを開いている間はアンロードできないため、ハイバネーションはキャンセルされ、アプリ名を示す通知が表示されます: そのアプリを閉じ、再度ハイバネートしてください。これには、バッテリー残量が危機的な状態での自動ハイバネーションと、サスペンドする前に拒否される suspend-then-hibernate が含まれます。通常のサスペンドは、カメラが開いている間、ドライバー自体によって通知なしに拒否されます。

カメラのファームウェアは Apple からダウンロードされるため、カメラは Mac がオンラインになった後にのみ動作します。ダウンロードは起動時に開始され、ネットワークに問題がある間は 15 分ごとに再試行されます; Apple のファイルが変更されている場合は停止し、Omarchy の更新を待ちます。カメラが表示されない場合、`journalctl -u facetimehd-firmware-fetcher` で理由が分かり、`sudo systemctl restart facetimehd-firmware-fetcher` で再試行でき、ダウンロードが完了したのにカメラがまだ表示されない場合は再起動するとドライバーが読み込まれます。

#### T1 チップ搭載デバイス

Apple T1 チップは 2016 年後半に導入され、Touch Bar 搭載の第 1 世代 MacBook Pro モデルでのみ使用されました。
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### 既知の問題

- Touch Bar は機能しません
- サウンドは機能しません

#### T2 チップ搭載デバイス

Apple T2 Security Chip は 2017 年に導入されました。T2 チップは、2020 年に始まった Apple silicon（M シリーズチップ）への移行に伴い廃止されました。

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

これらのモデルでは、インストーラーはパッチ適用済みの `linux-t2` カーネル、T2 オーディオ設定、Apple の Broadcom Wi-Fi/Bluetooth ファームウェア、および `t2fanrd` によるファン制御を自動的にセットアップします。Touch Bar はカーネルに組み込まれた Boot Camp 方式のサポートで動作します。

#### iMac Retina 5K (2017)

2017 年の 27-inch iMac には T2 チップがないため、インストーラーは他の Intel Mac と同様にセットアップします。

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### 既知の問題

- ディスプレイが本来の 5120×2880 で動作しません: パネルは 2 つのタイルで構成されており、標準ドライバーは片方しか点灯させません
- サウンドは機能しません
- 明るさの制御が効果を持ちません
- スリープするとマシンがハングします; 電源の入れ直しでしか復旧できません

このモデル向けのコミュニティ製パッチャーは、ディスプレイ、サウンド、明るさを修正します: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。
