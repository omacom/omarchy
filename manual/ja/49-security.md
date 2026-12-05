# セキュリティ

Omarchy はセキュリティを極めて真剣に考えています。これは _現実の仕事_ を _現実の世界_ で行うために使えるオペレーティングシステムを目指したもので、ノートパソコンを紛失してもセキュリティ上の緊急事態にはつながらないようにしています。箱から出してそのまま、何も設定しなくても、次のようになっています:

- **現在の Omarchy ISO はシステムとファイルを暗号化します。** 標準的な Linux ディスク暗号化である LUKS を使用します。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを守ります。古いインストールでは暗号化なしでセットアップされている場合があります。
- **ファイアウォールがオンになっています。** 家庭内ネットワークに必要なわずかなものを除き、着信トラフィックはすべてブロックされます。[ファイアウォール](#the-firewall) を参照してください。
- **セキュリティ修正が素早く届きます。** Omarchy のベースである Arch はローリングリリースのディストリビューションなので、あらゆる脆弱性に対する修正がパッケージ化され次第利用可能になります。`omarchy update` を実行すれば手に入ります。
- **ソフトウェアは短いリストの入手元からのみ来ます。** [ソフトウェアの入手元](#where-your-software-comes-from) を参照してください。

この章の残りは、変更できる内容についてです: パスワード、マシンがパスワードを求めるタイミング、マシンの譲渡方法、そして Secure Boot です。指紋認証と FIDO2 ログインについては [hardware authentication](38-hardware-authentication.md) を参照してください。

## パスワードの変更

暗号化されたインストールには 2 つのパスワードがあります: 1 つは起動時にドライブのロックを解除するもの、もう 1 つはログインと `sudo` 用です。セットアップでは両者を同じにし、Omarchy メニュー（`Super + Space`）の _Update > Password_ で両者をまとめて変更するので、同じまま維持されます。現在のドライブパスワードを求め、次に新しいパスワードを求め、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定します。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更します。
- 変更が中断された場合は、もう一度 _Update > Password_ を実行してください。現在ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行してください。

## パスワードなしの sudo

`sudo` に問い合わせをやめてほしい場合があります。最も多いのは、AI エージェントが長時間のシステム作業をあなたのために行っているときです。_Setup > Security > Passwordless Sudo_ では、アクセスを許可する期間を尋ねます: **15分**、**1時間**、**1日**、または **永続** です。アクセスが有効な間は、トップバーの他のインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行するとアクセスをオフにできます。`omarchy sudo passwordless 30` で独自の分数（1 から 1440 まで）を渡すことも、`omarchy sudo passwordless permanent` を使うこともできます。

時間指定のアクセスは自動的に期限切れになります。期限をまたいだサスペンドからの復帰直後も含まれます。コンピューターを再起動すると早めに終了します。永続アクセスは再起動後も存続し、無効化するまで有効なままです。

Omarchy のアップデートで時間指定のアクセスが早めに終了する場合があります。また、コマンドが認可エラーやクリーンアップエラーを報告した場合は、再試行する前にそれを解決してください: エラーはパスワードなしアクセスがオフであることを意味しません。

この点は冷静に理解してください: オンになっている間、あなたのユーザーで実行されているものはすべて、尋ねられることなく root として何でもできます。それがまさに目的であり、同時にまさにリスクでもあります。

## パスワードなしのログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもあります: リモートマシン、ホームサーバー、またはエージェントに任せたマシンです。_Setup > Security > Passwordless Login_ はディスクのロックを解除するキーをブートイメージに入れるので、マシンはデスクトップまでまっすぐ起動します。期間は **次の起動**、**次の3回の起動**、または **常時** です。スリープから目覚めたときもパスワードを求めなくなります。もう一度実行するとオフになり、キーがディスクから削除されます。

オンになっている間、暗号化はマシンを奪った相手からマシンを守らなくなります: キーが一緒に付いてくるからです。必要な期間だけオンにしてください。（そのようなマシンのハンズオフインストールについては [無人インストール](06-unattended-installs.md) を参照してください。）

## SSH エージェント

SSH キーにパスフレーズがある場合、`ssh` や `git push` をするたびに求められます。SSH エージェントはロック解除されたキーを保持してくれるので、パスフレーズは一度入力するだけです。Omarchy は最初からは実行しませんが、有効化は 1 ステップです:

1. Omarchy メニューで _Setup > Security > SSH Agent_ を選びます。
2. ログアウトして再度ログインし、すべてのアプリに伝わるようにします。

パスフレーズ付きのキーを初めて使うとき、ダイアログがパスフレーズを求め、キーリングに記憶して次回から尋ねられないようにするオプションがあります。

オフにするには _Remove > Services > SSH Agent_ を選び、ログアウトして再度ログインしてください。

SSH キーに 1Password を使っている場合は、これは必要ありません。1Password には独自のエージェントがあります。

## ファイアウォール

ファイアウォールはデフォルトでオンになっており、着信トラフィックをすべてブロックしますが、いくつか例外があります:

| 許可される受信 | 理由 |
| --- | --- |
| ポート 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| マルチキャスト DNS（ポート 5353） | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにします。そこにあなたのコンピューターの名前も通知します。 |
| Ping、DHCP、および UPnP discovery | ルーターからアドレスを取得することを含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス（172.17.0.1）、つまりコンピューター自身のリゾルバーでのみ、Docker がコンテナに与えるプライベートアドレス範囲から受け付けます |

開いていると思いがちですがロックダウンされているものがあと 2 つあります:

- **SSH はオフ** で、_Setup > Security > SSHD_ でオンにするまでそのままです。これにより SSH キーが認可され、パスワードログインがオフになり、その後でのみポート 22 が開きます（ブルートフォースに対してレート制限付き）。
- **Docker がうっかり世界にポートを開くことはできません。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) のセットアップを使用して、コンテナが公開されないようにします。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 独自の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と独自の Omarchy Package Repository のパッケージのみに頼ります。AUR からソフトウェアをインストールすることはできますが、ベースインストールはそうしません。サードパーティブラウザーのようないくつかのオプションのインストールだけが AUR から取得します。

Omarchy の配布インフラ（ISO、Omarchy パッケージ、Arch ミラー）は Cloudflare の CDN 上にホストされ、その DDoS 保護の背後にあるため、可用性が保たれます。すべて署名されています。[署名キー](#signing-keys) を参照してください。

## 使用済みのマシンを譲渡する

マシンを他の人に譲る場合、再インストールする必要はありません。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力して、再起動してください。

これにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティがクリアされます: ネットワーク接続、ホストキー、その他すべてです。戻ってくるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、ドライブが暗号化されている場合はそれでロックも解除されます。

まず知っておくべきことが 3 つあります:

- インストーラーが取得するベースラインの [スナップショット](48-system-snapshots.md) を復元することで動作するため、Omarchy ISO からインストールされたマシンでのみ利用できます。
- ファクトリーリセットはセキュアイレースではありません。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは再暗号化せずにパスワードを変更します。データが機密性の高いものだった場合は、マシンを譲渡する前に、ドライブメーカーのセキュアイレース手順を使用してから再インストールしてください。
- Secure Boot をオンにしていた場合は、リセットの前に [オフにしてください](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るので、次の所有者は Secure Boot を最初からセットアップします。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものかどうかを確認できます。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` です（[openpgp.org で検証](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来の鍵変更があなたのマシンに届く仕組みです。

任意の ISO リリースの署名は、その URL に `.sig` を追加することで見つけられます。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` です。中国版の ISO は代わりに `omarchy-cn` で始まります。例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` です。

## Secure Boot

Secure Boot により、コンピューターはブートローダー（Omarchy を起動する小さなプログラム）とカーネルを起動する前に、それらが署名されていることを確認するので、改ざんされたものが起動時に読み込まれることはありません。日常的な使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite) のようないくつかのゲームには必要です。

ほとんどの Intel および AMD PC で動作します。ARM マシン（RTX Spark ノートパソコン、DGX Spark、Snapdragon ノートパソコン、Raspberry Pi）、Mac、Steam Deck、HP ZBook Ultra G3a 16 では利用できません。ZBook には Secure Boot と競合するスリープ回避策が必要です。

最も簡単なセットアップ方法は Omarchy メニュー（`Super + Space`）の _Setup > Security > Secure Boot_ で、以下のすべてを案内し、再起動ごとに再度開きます。そのメニュー項目がない場合、このインストールでは Secure Boot は利用できません。以下の手順は同じことを手作業で行うものです。

いくつかの手順は UEFI 設定、かつて BIOS と呼ばれていたファームウェア設定画面で行います。`systemctl reboot --firmware-setup` を実行すると、まっすぐそこへ再起動します。

### 始める前に

諦めるものを理解してください:

- Secure Boot がオンの間はハイバネーションが動作しません。
- 一部の古いスナップショットは復元できません。

次に、これらをそれぞれ確認してください:

- **BitLocker 付きの Windows ですか？** UEFI 設定で何かを変更する前に [BitLocker を一時停止](#windows-and-bitlocker) してください。
- **最新ですか？** `omarchy update` を実行し、求められたら再起動してください。
- **TPM 2.0 と IOMMU はオンですか？** UEFI 設定で、コンピューター内のセキュリティチップである **TPM 2.0**（Intel PTT または AMD fTPM と呼ばれることが多い）と、デバイスがメモリ内で到達できる範囲を区切る **IOMMU**（Intel VT-d または AMD-Vi）をオンにしてください。
- **Secure Boot キーをクリアできますか？** UEFI 設定でできなければなりません。多くの Razer Blade のようないくつかのノートパソコンではできず、まだ Secure Boot を使用できません。
- **どのブートローダーですか？** `omarchy boot backend` を実行してください。`limine` と表示された場合は、以下の手順ではなくメニューを使用しなければなりません。なぜなら、まずコンピューターを Secure Boot が必要とするブートローダーである systemd-boot に移行するからです。これには 2 回の再起動が必要で、元に戻すことはできません。この移行により古いスナップショットが削除され、Windows がブートメニューから消える場合があるので、開始する前にコンピューター自体のブートメニューで Windows を起動できることを確認してください。

### Secure Boot をオンにする

1. コンピューターの準備ができているか確認します。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も表示されなければ、準備完了です。問題が報告された場合は、それを修正し（[トラブルシューティング](#troubleshooting) を参照）、チェックをもう一度実行してください。

2. すでに Omarchy Secure Boot をセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、ステップ 3 に進んでください。他のカスタム Secure Boot キーに頼っている場合は、ここで止めて、それらのキーを管理している人に確認してください。それらをクリアすると、別のオペレーティングシステムが起動できなくなる場合があります。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、下の表に示すようにすべての Secure Boot キーをクリアしてから、保存して終了してください。

3. Omarchy に戻り、Secure Boot をオンにして再起動します:

   ```bash
   sudo omarchy boot secure enable
   ```

4. ほとんどのコンピューターはこの後、自動的に Secure Boot をオンにします。そうならない場合は、UEFI 設定でオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

5. 動作していることを確認します。すべての行が `PASS` と表示されるはずです:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止した場合は、Windows で起動し、[再びオンにしてください](#windows-and-bitlocker)。

### Secure Boot キーのクリア

**すべて** のキーをクリアするオプションを選んでください。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選ばないでください。メニュー名はモデルによって異なるので、見つからない場合はコンピューターのマニュアルを確認してください。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** を有効にし、次に **Delete All Keys**。Custom Mode はオンのままにします。その後デスクトップでグラフィックカード付きで起動時に画面が真っ黒なままの場合は、モニターをマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされません。 |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_。**Reset without saving** を提案された場合は「いいえ」と答えてください。 |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**、次に再起動時に確認します。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにします。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、ブートセットアップが変更されると回復キーを要求する場合があります。したがって、BitLocker 付きの Windows も使用している場合は、Secure Boot をセットアップする間、それを一時停止してください。（ここでは一時停止で十分です。Windows の隣に Omarchy をインストールするのは話が別です: その場合は BitLocker を [完全にオフにしなければなりません](04-dual-boot-install.md#bitlocker)。）

まず、48 桁の回復キーをこのコンピューター以外の場所に保存してください。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、次を実行します:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピューター自体のブートメニューから Windows を起動し、管理者ターミナルでこれを実行します。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. BitLocker 付きの Windows を使用している場合は、まず [一時停止してください](#windows-and-bitlocker)。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定します。
3. Omarchy に戻り、次を実行します:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止した場合は、Windows で起動し、[再びオンにしてください](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックで DKMS モジュールに言及される | DKMS モジュールはコンピューターが自分でビルドしたドライバーで、Secure Boot はそれらを読み込めません。名前が挙がった `-dkms` パッケージと `/var/lib/dkms` 内のその残りのフォルダーを削除するか、例えば `nvidia-open-dkms` に対して `linux-omarchy-nvidia-open` のような Omarchy の署名済みバージョンに置き換えてください。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行してください。署名済みドライバーには `linux-omarchy` が唯一のカーネルであり、アップデートから除外されていないことが必要です。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）をオンにしてください。PCR バンク設定がある場合は、**SHA-256** を選んでください。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行して再起動してください。 |
| 登録中に `immutable` キーエラーが出る | ファームウェアが 1 つのキーしかクリアしていない可能性があります。新しいキーでセットアップしている場合は、**すべて** の Secure Boot キーをクリアするオプションを使用してください。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルを再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行にリストされた各パスに対して `sudo sbctl remove-file <path>` を使用してください。エラーでカーネルの名前が挙がっている場合は、`sudo pacman -S linux-omarchy` で再インストールしてください。ローダーの名前が挙がっている場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行してください。次に `sudo omarchy boot rebuild` を実行してください。Omarchy のファイルに `sbctl sign` を使用しないでください。 |
| ファクトリーリセットやスナップショット復元が実行を拒否する | まず [Secure Boot をオフにしてください](#turn-off-secure-boot)。 |
