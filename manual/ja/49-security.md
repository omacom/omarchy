# セキュリティ

Omarchy はセキュリティを極めて真剣に考えています。これは、ノートパソコンを紛失してもセキュリティ上の緊急事態にならないよう、_本当の仕事_ に _現実の世界_ で使えるオペレーティングシステムを目指したものです。箱から出してそのまま、何も設定しなくても、以下の状態になっています。

- **現在の Omarchy ISO は、システムとファイルを暗号化します。** 標準的な Linux ディスク暗号化である LUKS を使用します。コンピュータを紛失したり盗まれたりしても、ディスクのパスワードがファイルを守ります。古いインストールでは、暗号化なしでセットアップされている場合があります。
- **ファイアウォールは有効になっています。** 家庭内ネットワークに必要なわずかなものを除き、受信トラフィックはすべてブロックされます。[ファイアウォール](#the-firewall) を参照してください。
- **セキュリティ修正は迅速に届きます。** Omarchy の基盤である Arch はローリングディストリビューションなので、脆弱性に対する修正はパッケージ化され次第すぐに利用できます。`omarchy update` を実行すれば入手できます。
- **ソフトウェアは、短いリストに載った入手元からのみ取得します。** [ソフトウェアの入手元](#where-your-software-comes-from) を参照してください。

この章の残りの部分は、変更できる内容についてです。パスワード、コンピュータがパスワードを求めるタイミング、コンピュータを譲渡する方法、そして Secure Boot です。指紋認証と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md) を参照してください。

## パスワードの変更

暗号化されたインストールには 2 つのパスワードがあります。1 つは起動時にドライブのロックを解除するもの、もう 1 つはログインと `sudo` 用のものです。セットアップでは両者は同じに設定され、Omarchy メニュー (`Super + Space`) の _Update > Password_ で両方を一緒に変更するので、同じ状態が保たれます。現在のドライブのパスワード、次に新しいパスワードを求められ、ドライブのパスワードを変更してから、ログイン用パスワードもそれに一致するよう設定します。

- ドライブ暗号化のないコンピュータでは、ログイン用パスワードだけを変更します。
- 変更が中断された場合は、もう一度 _Update > Password_ を実行してください。現在ドライブのロックを解除するパスワードを求められ、変更を完了して、ログイン用パスワードもそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行します。

## パスワードなしの sudo

`sudo` にパスワードを聞かれるのをやめさせたい場合があります。AI エージェントに長時間のシステム作業を任せているときが最も多いでしょう。_Setup > Security > Passwordless Sudo_ では、アクセスを許可する期間を尋ねられます。**15分**、**1時間**、**1日**、または **永続的** です。アクセスが有効な間は、トップバーの他のインジケーターの横に赤い警告アイコンが表示されます。クリックするか、もう一度コマンドを実行すると、アクセスを無効にできます。`omarchy security passwordless sudo 30` で任意の分数 (1 から 1440) を渡すことも、`omarchy security passwordless sudo permanent` を使うこともできます。

時間指定のアクセスは自動的に期限切れになります。期限を過ぎたサスペンドから復帰した直後も含まれます。再起動すると早期に終了します。永続的なアクセスは再起動後も存続し、無効にするまで有効なままです。

Omarchy のアップデートによって、時間指定のアクセスが早期に終了する場合があります。また、コマンドが認証エラーまたはクリーンアップエラーを報告した場合は、再試行する前に解決してください。エラーが発生しても、パスワードなしのアクセスが無効になったことを意味しません。

この点については冷静に理解してください。有効な間は、あなたのユーザーとして実行されているものはすべて、パスワードを求められることなく root として何でもできます。それがこの機能の目的であり、同時にリスクでもあります。

## パスワードなしのログイン

ディスクのパスワードを入力する人がそばにいなくても起動しなければならないコンピュータもあります。リモートコンピュータ、ホームサーバー、エージェントに任せたコンピュータなどです。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れるので、コンピュータはデスクトップまでまっすぐ起動します。**Next boot**、**Next 3 boots**、または **Always** を選べます。スリープから復帰したときも、パスワードは求められなくなります。もう一度実行すると無効になり、ディスクからキーが削除されます。

有効な間は、暗号化はコンピュータを奪った者からコンピュータを守らなくなります。キーがコンピュータと一緒に移動するからです。必要な期間だけ有効にしてください。(このようなコンピュータの無人インストールについては、[無人インストール](06-unattended-installs.md) を参照してください。)

## SSH エージェント

SSH キーにパスフレーズが設定されていると、`ssh` や `git push` を実行するたびに求められます。SSH エージェントはロック解除されたキーを保持してくれるので、パスフレーズは 1 回入力するだけで済みます。Omarchy は初期状態では SSH エージェントを実行しませんが、有効にするのは 1 ステップだけです。

1. Omarchy メニューで _Setup > Security > SSH Agent_ を選びます。
2. すべてのアプリが認識できるよう、ログアウトして再ログインします。

パスフレーズ付きのキーを初めて使用すると、ダイアログでパスフレーズを求められます。キーリングに記憶して次回から求められないようにするオプションもあります。

無効にするには、_Remove > Services > SSH Agent_ を選び、ログアウトして再ログインします。

SSH キーに 1Password を使っている場合は、これは不要です。1Password には独自のエージェントがあります。

## ファイアウォール

ファイアウォールはデフォルトで有効になっており、受信トラフィックはすべてブロックされますが、いくつかの例外があります。

| 許可される受信 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (port 5353) | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにします。そこにコンピュータの名前も通知します。 |
| Ping、DHCP、UPnP 探索 | ルーターからアドレスを取得することなどを含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス (172.17.0.1)、つまりコンピュータ自身のリゾルバーでのみ、Docker がコンテナに割り当てるプライベートアドレス範囲から受け入れられます |

開いていると思いがちな次の 2 つもロックダウンされています。

- **SSH は無効です。** _Setup > Security > SSHD_ で有効にするまでは無効です。これにより SSH キーが承認され、パスワードログインが無効化され、その後に初めて port 22 が開かれます (ブルートフォース対策のレート制限付き)。
- **Docker が誤ってポートを世界に公開することはありません。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使用して、コンテナが公開されないようにします。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 独自の core/extra/multilib リポジトリ (ARM コンピュータでは Arch Linux ARM のもの) と、Omarchy 独自のパッケージリポジトリのパッケージのみに依存します。AUR からソフトウェアをインストールすることはできますが、基本インストールでは行いません。サードパーティのブラウザなど、少数の任意インストールだけが AUR から取得します。

Omarchy の配布インフラ (ISO、Omarchy パッケージ、Arch ミラー) は Cloudflare の CDN 上でホストされ、その DDoS 防護の背後にあるため、可用性が保たれています。すべてに署名されており、[署名キー](#signing-keys) を参照してください。

## 使用済みのマシンを譲渡する

コンピュータを他の人に譲渡する場合、再インストールする必要はありません。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化のパスワードを入力して、再起動します。

これにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に加えたすべてのパッケージとシステムの変更が破棄され、コンピュータの ID がクリアされます。ネットワーク接続、ホストキー、その他すべてです。再起動後に表示されるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力できる状態になっています。そのパスワードで、暗号化されている場合はドライブのロックも解除されます。

まず知っておくべき 3 つのことがあります。

- これは、インストーラーが取得するベースラインの [snapshot](48-system-snapshots.md) を復元することで動作するため、Omarchy ISO からインストールしたコンピュータでのみ利用できます。
- 工場出荷時リセットは安全な消去ではありません。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは、そこにあった内容を再暗号化せずにパスワードを変更します。データが機密性の高いものだった場合は、再インストールしてコンピュータを譲渡する前に、ドライブの製造元の安全な消去手順を使用してください。
- Secure Boot を有効にした場合は、リセット前に [Secure Boot を無効に](#turn-off-secure-boot) してください。Secure Boot のために systemd-boot に移行したコンピュータは元のブートローダーに戻るため、次の所有者は Secure Boot を最初からセットアップします。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものであることを確認できます。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` です ([openpgp.org で検証](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更はこの方法でコンピュータに届きます。

任意の ISO リリースの署名は、その URL に `.sig` を追加することで取得できます。たとえば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` です。中国版の ISO は代わりに `omarchy-cn` で始まります。たとえば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` です。

## Secure Boot

Secure Boot は、コンピュータが起動する前に、ブートローダー (Omarchy を起動する小さなプログラム) とカーネルに署名があることを確認するので、改ざんされたものは起動時に読み込まれることがありません。日常的な使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite) のような一部のゲームには必要です。

ほとんどの Intel および AMD PC で動作し、TPM 2.0、ARM SMMU、および署名済み ARM64 カーネル (`linux-omarchy-efi-signed`、対応する Snapdragon ノートパソコンなど) を備えた UEFI ARM64 コンピュータでも動作します。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、または TPM 2.0 や UEFI Secure Boot キー管理を備えていない ARM コンピュータでは利用できません。ZBook には Secure Boot と競合するスリープの回避策が必要です。

セットアップする最も簡単な方法は、Omarchy メニュー (`Super + Space`) の _Setup > Security > Secure Boot_ です。以下のすべてを案内し、再起動のたびに再び開きます。そのメニュー項目がない場合は、このインストールでは Secure Boot は利用できません。以下のステップは、同じことを手作業で行う方法です。

いくつかのステップは UEFI 設定、かつて BIOS と呼ばれていたファームウェア設定画面で実行します。`systemctl reboot --firmware-setup` で直接そこに再起動します。

### 始める前に

諦めるものを理解しておいてください。

- Secure Boot が有効な間、休止状態は動作しません。
- 一部の古いスナップショットは復元できません。

次に、以下をそれぞれ確認してください。

- **BitLocker 付きの Windows ですか？** UEFI 設定で何かを変更する前に、[BitLocker を一時停止](#windows-and-bitlocker) してください。
- **最新の状態ですか？** `omarchy update` を実行し、求められたら再起動してください。
- **TPM 2.0 と IOMMU は有効ですか？** UEFI 設定で、コンピュータ内のセキュリティチップである **TPM 2.0** (Intel PTT または AMD fTPM と呼ばれることが多い) と、デバイスがメモリ内で到達できる範囲を制限する **IOMMU** (Intel VT-d または AMD-Vi) を有効にしてください。
- **Secure Boot キーをクリアできますか？** UEFI 設定がそれを可能にする必要があります。多くの Razer Blades のような一部のノートパソコンではできず、まだ Secure Boot を使用できません。
- **まだ MBR ディスクで Limine を使用していますか？** Omarchy が Secure Boot のために systemd-boot に切り替える前に、EFI システムパーティションのあるディスクは GPT を使用しなければなりません。切り替えでは、MBR (`dos`) が見つかった場合、変更を加える前に停止します。
- **どのブートローダーですか？** `omarchy boot backend` を実行してください。`limine` と表示される場合は、以下のステップではなくメニューを使用しなければなりません。まずコンピュータを Secure Boot が必要とするブートローダーである systemd-boot に移行するためです。これには 2 回の再起動が必要で、元に戻すことはできません。移行により古いスナップショットが削除され、Windows がブートメニューから消える場合があるため、開始する前に、コンピュータ独自のブートメニューで Windows を起動できることを確認してください。

### Secure Boot を有効にする

1. コンピュータが準備できているか確認します。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備完了です。問題が報告された場合は、修正して ([トラブルシューティング](#troubleshooting) を参照)、もう一度チェックを実行してください。

2. Omarchy Secure Boot を既にセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、ステップ 3 に進んでください。他のカスタム Secure Boot キーに依存している場合は、ここで停止し、それらのキーを管理している人に確認してください。それらをクリアすると、別のオペレーティングシステムが起動できなくなる場合があります。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下の表に示すようにすべての Secure Boot キーをクリアしてから、保存して終了します。

3. Omarchy に戻ったら、Secure Boot キーを登録します。

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で UEFI 設定に直接再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定してください。**Clear All Secure Boot Keys** の直後の初回起動時、HP ファームウェアは新しく登録したキーを 1 回消去する場合があります (UEFI に直接入った場合でも)。UEFI にまだ **Platform Key: Not Enrolled** と表示される場合は、保存せずに終了し、もう一度登録してから、UEFI で **Secure Boot** を有効にしてください。ほかのモデルでは、通常通り再起動します。

4. ほとんどのコンピュータは、この後に自分で Secure Boot を有効にします。そうならない場合は、UEFI 設定で有効にしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

5. 動作しているか確認します。すべての行に `PASS` と表示されるはずです。

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止した場合は、Windows を起動して [再び有効に](#windows-and-bitlocker) してください。

### Secure Boot キーのクリア

**すべて** のキーをクリアするオプションを選択してください。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選択しないでください。メニュー名はモデルによって異なるため、見つからない場合はコンピュータのマニュアルを確認してください。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にしてから、**Delete All Keys** を実行します。Custom Mode は有効のままにします。その後、グラフィックカードを搭載したデスクトップで起動時に画面が真っ黒のままになる場合は、モニターをマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされません。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定してから、_Key Management > Clear Secure Boot Keys_ を実行します。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** を無効にしてから、_Key Management > Delete All Secure Boot Variables_ を実行します。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定してから、_Key Management > Reset to Setup Mode_ を実行します。**Reset without saving** を提案された場合は、いいえと答えます。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定してから、_Key Management > Clear Secure Boot Keys_ を実行します。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (OmniBook では _Boot Options_)：**Clear All Secure Boot Keys** を実行し、再起動時に確認します。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** は有効のままにします。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化であり、ブートセットアップが変更されると回復キーを要求する場合があります。そのため、Windows と BitLocker を併用している場合は、Secure Boot をセットアップする間、BitLocker を一時停止してください。(ここでは一時停止で十分です。Omarchy を Windows の隣にインストールする場合は異なります。その場合は、BitLocker を [完全に無効に](04-dual-boot-install.md#bitlocker) しなければなりません。)

まず、48 桁の回復キーをこのコンピュータ以外の場所に保存してください。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、以下を実行します。

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再び有効にする準備ができたら、コンピュータ独自のブートメニューから Windows を起動し、管理者ターミナルで以下を実行します。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot を無効にする

1. Windows と BitLocker を使用している場合は、まず [一時停止](#windows-and-bitlocker) してください。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定します。
3. Omarchy に戻ったら、以下を実行します。

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止した場合は、Windows を起動して [再び有効に](#windows-and-bitlocker) してください。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックで DKMS モジュールに言及される | DKMS モジュールは、コンピュータが自らビルドしたドライバーであり、Secure Boot では読み込むことができません。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` 内の残りのフォルダーを削除するか、`nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` など、Omarchy の署名済みバージョンに置き換えてください。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行します。署名済みドライバーには、`linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要です。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0** (Intel PTT または AMD fTPM) を有効にしてください。PCR バンク設定がある場合は、**SHA-256** を選択します。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** を有効にしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行して再起動します。 |
| 登録中の `immutable` キーエラー | ファームウェアが 1 つのキーだけをクリアした可能性があります。新しいキーでセットアップする場合は、**すべて** の Secure Boot キーをクリアするオプションを使用してください。 |
| 再起動後の `SecureBoot=0` | UEFI 設定で **Secure Boot** を有効にしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` などの別のツールが Omarchy のブートファイルに再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に記載された各パスに対して `sudo sbctl remove-file <path>` を使用します。エラーがカーネルを名指しする場合は、`sudo pacman -S linux-omarchy` で再インストールします。ローダーを名指しする場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行します。次に `sudo omarchy boot rebuild` を実行します。Omarchy のファイルに `sbctl sign` を使用しないでください。 |
| 工場出荷時リセットまたはスナップショットの復元が実行を拒否する | まず [Secure Boot を無効に](#turn-off-secure-boot) してください。 |
