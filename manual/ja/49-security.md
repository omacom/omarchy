# セキュリティ

Omarchy はセキュリティを極めて真剣に考えています。これは、_現実の世界_で _本当の仕事_ をするために使えるオペレーティングシステムとして設計されており、ノートパソコンを紛失してもセキュリティ上の緊急事態にはなりません。初期状態で、あなたが何も設定しなくても：

- **現在の Omarchy ISO はシステムとファイルを暗号化します。** 標準的な Linux ディスク暗号化である LUKS を使用します。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを守ります。古いインストールでは、暗号化なしでセットアップされている場合があります。
- **ファイアウォールがオンになっています。** ホームネットワークに必要なわずかなものを除き、すべての受信トラフィックをブロックします。[ファイアウォール](#the-firewall)を参照してください。
- **セキュリティ修正が素早く届きます。** Omarchy の基盤であるディストリビューションの Arch はローリングディストリビューションなので、脆弱性への修正はパッケージ化され次第利用できます。`omarchy update` を実行すれば入手できます。
- **ソフトウェアは短いリストの入手元からのみ提供されます。** [ソフトウェアの入手元](#where-your-software-comes-from)を参照してください。

この章の残りは、あなたが変更できる事項です：パスワード、マシンがいつパスワードを求めるか、マシンを譲渡する方法、そして Secure Boot です。指紋認証と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md)を参照してください。

## パスワードの変更

暗号化されたインストールには 2 つのパスワードがあります：一つは起動時にドライブのロックを解除するもの、もう一つはログインと `sudo` のためのものです。セットアップでは両方が同じに設定され、Omarchy メニュー（`Super + Space`）の _Update > Password_ で両方を一緒に変更するので、同じまま保たれます。現在のドライブパスワード、次に新しいパスワードを尋ね、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定します。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更します。
- 変更が中断された場合は、_Update > Password_ をもう一度実行してください。現在ドライブのロックを解除するパスワードを尋ね、変更を完了し、ログインパスワードをそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行してください。

## パスワードなしの sudo

`sudo` に尋ねられるのを止めたい場合があります。AI エージェントに長時間のシステム作業を任せているときが最も多いでしょう。_Setup > Security > Passwordless Sudo_ では、アクセスを許可する期間を尋ねます：**15 minutes**、**1 Hour**、**1 Day**、または **Permanently**。アクセスが有効な間、トップバーの他のインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行するとアクセスをオフにできます。`omarchy security passwordless sudo 30` で独自の分数（1 から 1440 まで）を渡すことも、`omarchy security passwordless sudo permanent` を使うこともできます。

時間制限付きアクセスは自動的に期限切れになります。期限を跨いだサスペンドからの復帰直後も同様です。コンピューターを再起動すると早期に終了します。永続的なアクセスは再起動後も存続し、無効にするまで有効なままです。

Omarchy のアップデートで時間制限付きアクセスが早期に終了する場合があります。また、コマンドが認可エラーやクリーンアップエラーを報告した場合は、再試行する前に解決してください：エラーはパスワードなしアクセスがオフであることを意味しません。

この点ははっきり理解してください：オンになっている間、あなたのユーザーとして実行されるものは何でも、尋ねられることなく root として何でもできます。それがまさに目的であり、同時にまさにリスクです。

## パスワードなしのログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもあります：リモートマシン、ホームサーバー、エージェントに任せたマシンなどです。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除する鍵をブートイメージに入れるので、マシンは **Next boot**、**Next 3 boots**、または **Always** の間、デスクトップまでまっすぐ起動します。スリープから目覚めたときもパスワードを尋ねられなくなります。もう一度実行するとオフになり、鍵がディスクから削除されます。

オンになっている間、暗号化はマシンを奪った相手からマシンを守らなくなります：鍵も一緒に付いてくるからです。必要な期間だけオンにしてください。（そのようなマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md)を参照してください。）

## SSH エージェント

SSH 鍵にパスフレーズがある場合、`ssh` や `git push` のたびに尋ねられます。SSH エージェントはロック解除された鍵を保持してくれるので、パスフレーズを一度入力すれば済みます。Omarchy は初期状態では実行しませんが、オンにするのは一手順です：

1. Omarchy メニューで _Setup > Security > SSH Agent_ を選択します。
2. ログアウトして再度ログインし、すべてのアプリがそれを認識するようにします。

パスフレーズ付きの鍵を初めて使用するとき、ダイアログがパスフレーズを尋ね、キーリングに記憶して再度尋ねられないようにするオプションがあります。

オフにするには、_Remove > Services > SSH Agent_ を選択し、ログアウトして再度ログインしてください。

1Password を SSH 鍵に使用している場合は、これは不要です。1Password には独自のエージェントがあります。

## ファイアウォール

ファイアウォールはデフォルトでオンで、すべての受信トラフィックをブロックしますが、いくつか例外があります：

| 許可される受信 | 理由 |
| --- | --- |
| ポート 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| マルチキャスト DNS（ポート 5353） | プリンターやその他のデバイスがネットワーク上で互いを見つけられるようにします。そこにコンピューターの名前も通知します。 |
| Ping、DHCP、UPnP 探索 | ルーターからアドレスを取得することを含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス（172.17.0.1）、コンピューター自身のリゾルバーでのみ、Docker がコンテナに与えるプライベートアドレス範囲からのみ受け付けます |

開いていると期待するかもしれない 2 つのものが、さらにロックダウンされています：

- **SSH はオフです**。_Setup > Security > SSHD_ でオンにするまでです。これにより SSH 鍵が認可され、パスワードログインがオフになり、その後でのみポート 22 が開かれます（ブルートフォースに対してレート制限付き）。
- **Docker が誤ってポートを世界に開くことはありません。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使用して、コンテナが公開されないようにします。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 独自の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、独自の Omarchy Package Repository のパッケージのみに依存します。AUR からソフトウェアをインストールできますが、ベースインストールはそうしません。サードパーティブラウザーのような一部のオプショナルインストールだけが AUR から取得します。

Omarchy の配布インフラ（ISO、Omarchy パッケージ、Arch ミラー）は Cloudflare の CDN 上にホストされ、その DDoS 保護の背後にあるため、利用可能性が保たれます。すべて署名されています。[署名鍵](#signing-keys)を参照してください。

## 既に使用したマシンを譲渡する

マシンを他の人に譲る場合、再インストールする必要はありません。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力し、再起動します。

これにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティがクリアされます：ネットワーク接続、ホスト鍵、その他すべてです。再び起動するのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、暗号化されている場合はドライブのロックも解除します。

まず知っておくべき 3 点：

- インストーラーが取得するベースラインの[スナップショット](48-system-snapshots.md)を復元することで動作するので、Omarchy ISO からインストールされたマシンでのみ利用できます。
- 工場出荷時リセットはセキュアイレースではありません。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは再暗号化せずにパスワードを変更します。データが機密性の高いものだった場合は、再インストールしてマシンを譲渡する前に、ドライブメーカーのセキュアイレース手順を使用してください。
- Secure Boot をオンにしていた場合は、リセット前に[オフにしてください](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行されたマシンは元のブートローダーに戻るので、次の所有者は Secure Boot を最初からセットアップします。

## 署名鍵

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものかどうかを確認できます。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` です（[openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来の鍵変更がマシンに届く方法でもあります。

任意の ISO リリースの署名は、その URL に `.sig` を追加することで見つけられます。例：`https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版の ISO は代わりに `omarchy-cn` で始まります。例：`https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot は、コンピューターがブートローダー（Omarchy を起動する小さなプログラム）とカーネルを起動する前に、それらが署名されていることを確認するので、改ざんされたものは起動時に読み込めません。日常使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite) のような一部のゲームには必要です。

ほとんどの Intel および AMD PC で動作し、TPM 2.0、ARM SMMU、署名済み ARM64 カーネル（`linux-omarchy-efi-signed`、サポート対象の Snapdragon ノートパソコンなど）を備えた UEFI ARM64 マシンでも動作します。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、TPM 2.0 や UEFI Secure Boot 鍵管理のない ARM マシンでは利用できません。ZBook には Secure Boot と競合するスリープ回避策が必要です。

セットアップする最も簡単な方法は、Omarchy メニュー（`Super + Space`）の _Setup > Security > Secure Boot_ です。以下のすべてを案内し、各再起動後に再度開きます。そのメニュー項目がない場合、Secure Boot はこのインストールでは利用できません。以下の手順は、同じことを手動で行うものです。

いくつかの手順は UEFI 設定、かつて BIOS と呼ばれたファームウェアセットアップ画面で行います。`systemctl reboot --firmware-setup` で直接再起動して入ります。

### 始める前に

諦めるものを理解してください：

- Secure Boot がオンの間、ハイバネーションは動作しません。
- 一部の古いスナップショットは復元できません。

次に、それぞれを確認してください：

- **BitLocker 付き Windows ですか？** UEFI 設定で何かを変更する前に、[BitLocker を一時停止](#windows-and-bitlocker)してください。
- **最新ですか？** `omarchy update` を実行し、求められたら再起動してください。
- **TPM 2.0 と IOMMU はオンですか？** UEFI 設定で、コンピューター内のセキュリティチップである **TPM 2.0**（Intel PTT または AMD fTPM と呼ばれることが多い）と、デバイスがメモリ内で到達できる範囲を隔離する **IOMMU**（Intel VT-d または AMD-Vi）をオンにしてください。
- **Secure Boot 鍵をクリアできますか？** UEFI 設定でできなければなりません。多くの Razer Blade のような一部のノートパソコンではできず、まだ Secure Boot を使用できません。
- **どのブートローダーですか？** `omarchy boot backend` を実行してください。`limine` と表示されたら、以下の手順ではなくメニューを使用しなければなりません。なぜなら、まずコンピューターを Secure Boot が必要とするブートローダーである systemd-boot に移行するからです。これには 2 回の再起動が必要で、元に戻せません。移行により古いスナップショットが削除され、Windows がブートメニューから消える場合があるので、開始前にコンピューター自身のブートメニューで Windows を起動できることを確認してください。

### Secure Boot をオンにする

1. コンピューターの準備ができているか確認します。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備完了です。問題が報告されたら、修正し（[トラブルシューティング](#troubleshooting)を参照）、チェックをもう一度実行してください。

2. 既に Omarchy Secure Boot をセットアップしてその鍵を保持している場合、または `sbctl` で鍵を管理している場合は、ステップ 3 にスキップしてください。他のカスタム Secure Boot 鍵に依存している場合は、ここで止めて、その鍵を管理している人に確認してください。それらをクリアすると、別のオペレーティングシステムが起動できなくなる場合があります。そうでなければ、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下の表に示すようにすべての Secure Boot 鍵をクリアし、保存して終了してください。

3. Omarchy に戻り、Secure Boot 鍵を登録します：

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で UEFI 設定に直接再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定してください。**Clear All Secure Boot Keys** の直後の初回起動では、HP ファームウェアが新しく登録された鍵を一度消去する場合があります（UEFI に直接入った場合でも）。UEFI にまだ **Platform Key: Not Enrolled** と表示される場合は、保存せずに終了し、もう一度登録し直してから、UEFI で **Secure Boot** を有効にしてください。その他のモデルでは、通常どおり再起動してください。

4. ほとんどのコンピューターはこの後、自動的に Secure Boot をオンにします。そうならない場合は、UEFI 設定でオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

5. 動作しているか確認します。すべての行で `PASS` と表示されるはずです：

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止した場合は、Windows に起動し、[再びオンにしてください](#windows-and-bitlocker)。

### Secure Boot 鍵のクリア

**すべて**の鍵をクリアするオプションを選択してください。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選択しないでください。メニュー名はモデルによって異なるので、見つからない場合はコンピューターのマニュアルを確認してください。

| ブランド | 見つけられる場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にし、次に **Delete All Keys**。Custom Mode はオンのままにしてください。その後デスクトップとグラフィックスカードで起動時に画面が黒いままになる場合は、モニターをマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされません。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_。**Reset without saving** を提案されたら、いいえと答えてください。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（または OmniBook では _Boot Options_）：**Clear All Secure Boot Keys**、次に再起動時に確認してください。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにしてください。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、起動セットアップが変更されると回復キーを要求する場合があります。したがって、BitLocker 付き Windows も使用している場合は、Secure Boot をセットアップする間、一時停止してください。（ここでは一時停止で十分です。Omarchy を Windows の隣にインストールする場合は異なります：その場合は、BitLocker を[完全にオフにする](04-dual-boot-install.md#bitlocker)必要があります。）

まず、48 桁の回復キーをこのコンピューター以外の場所に保存してください。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、実行します：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピューター自身のブートメニューから Windows を起動し、管理者ターミナルでこれを実行します。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. Windows を BitLocker と共に使用している場合は、まず[一時停止](#windows-and-bitlocker)してください。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定します。
3. Omarchy に戻り、実行します：

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止した場合は、Windows に起動し、[再びオンにしてください](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 修正 |
|---|---|
| チェックで DKMS モジュールが言及される | DKMS モジュールはコンピューターが自身でビルドしたドライバーで、Secure Boot はそれらを読み込めません。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` に残ったフォルダーを削除するか、Omarchy の署名済みバージョンに置き換えてください。たとえば `nvidia-open-dkms` に対して `linux-omarchy-nvidia-open` などです。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行してください。署名済みドライバーには `linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要です。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）をオンにしてください。PCR バンク設定がある場合は、**SHA-256** を選択してください。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行し、再起動してください。 |
| 登録中の `immutable` キーエラー | ファームウェアが一つの鍵だけをクリアした可能性があります。新しい鍵でセットアップする場合は、**すべて**の Secure Boot 鍵をクリアするオプションを使用してください。 |
| 再起動後の `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルを再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使用してください。エラーがカーネルを名指しする場合は、`sudo pacman -S linux-omarchy` で再インストールしてください。ローダーを名指しする場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行してください。次に `sudo omarchy boot rebuild` を実行してください。Omarchy のファイルに `sbctl sign` を使用しないでください。 |
| 工場出荷時リセットまたはスナップショット復元が実行を拒否する | まず[Secure Boot をオフにしてください](#turn-off-secure-boot)。 |
