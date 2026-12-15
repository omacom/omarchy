# セキュリティ

Omarchy はセキュリティを極めて真剣に考えています。これは _Real Work_ を _Real World_ で行うために使えるオペレーティングシステムを目指したものであり、ノートパソコンを失うことがセキュリティ上の緊急事態につながってはなりません。箱から出してすぐに、何も設定しなくても、以下の状態になっています。

- **現在の Omarchy ISO は、システムとファイルを暗号化します。** 標準的な Linux ディスク暗号化である LUKS を使用します。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを保護します。古いインストールでは、暗号化なしでセットアップされた場合があります。
- **ファイアウォールがオンになっています。** ホームネットワークに必要なわずかなものを除き、すべての受信トラフィックをブロックします。[ファイアウォール](#the-firewall) を参照してください。
- **セキュリティ修正が迅速に届きます。** Omarchy のベースである Arch はローリングディストリビューションであるため、脆弱性に対する修正はパッケージ化され次第すぐに利用できます。`omarchy update` を実行すれば入手できます。
- **ソフトウェアは短いリストの入手先から取得されます。** [ソフトウェアの入手先](#where-your-software-comes-from) を参照してください。

この章の残りは、変更できる内容についてです。パスワード、パスワードを求めるタイミング、マシンを譲る方法、そして Secure Boot です。指紋認証と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md) を参照してください。

## パスワードの変更

暗号化されたインストールには 2 つのパスワードがあります。1 つは起動時にドライブのロックを解除するもので、もう 1 つはログインと `sudo` 用です。セットアップでは両者を同じにし、Omarchy メニュー（`Super + Space`）の _更新 > パスワード_ が両方を一緒に変更します。そのため、両者は同じままになります。現在のドライブパスワードを求め、次に新しいパスワードを求め、ドライブのパスワードを変更し、次にログインパスワードをそれに合わせて設定します。

- ドライブ暗号化のないマシンでは、ログインパスワードのみを変更します。
- 変更が中断された場合は、_更新 > パスワード_ をもう一度実行してください。現在ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行してください。

## パスワードなしの sudo

`sudo` に尋ねられるのを止めたい場合があります。最も多いのは、AI エージェントが長時間のシステム作業をあなたのために行っている場合です。_設定 > セキュリティ > パスワードなし sudo_ は、アクセスを許可する期間を尋ねます。**15 分**、**1 時間**、**1 日**、または **永続** です。アクセスが有効な間、トップバーの他のインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行すると、アクセスをオフにできます。`omarchy security passwordless sudo 30` で独自の分数（1 から 1440 まで）を渡すことも、`omarchy security passwordless sudo permanent` を使用することもできます。

時間指定のアクセスは自動的に期限切れになります。期限を跨いだサスペンドから復帰した直後も含まれます。コンピューターを再起動すると早期に終了します。永続アクセスは再起動を越えて存続し、無効にするまで有効なままです。

Omarchy のアップデートにより、時間指定アクセスが早期に終了することがあります。そして、コマンドが承認またはクリーンアップのエラーを報告した場合は、再試行する前にそれを解決してください。エラーはパスワードなしアクセスがオフであることを意味しません。

これについてははっきり理解してください。有効な間、あなたのユーザーとして実行されるものはすべて、尋ねられることなく root として何でもできます。それが目的のすべてであり、リスクのすべてでもあります。

## パスワードなしのログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもあります。リモートマシン、ホームサーバー、またはエージェントに渡したマシンです。_設定 > セキュリティ > パスワードなしログイン_ は、ディスクのロックを解除するキーをブートイメージに入れます。そのため、マシンは **次回起動のみ**、**次回から 3 回の起動**、または **常時**、デスクトップまでまっすぐ起動します。スリープからの復帰でもパスワードを求めなくなります。もう一度実行するとオフになり、キーがディスクから削除されます。

有効な間、暗号化はそのマシンを手にする人からマシンを保護しなくなります。キーがマシンと一緒に移動するためです。必要な期間だけオンにしてください。（そのようなマシンの手放しインストールについては、[無人インストール](06-unattended-installs.md) を参照してください。）

## SSH キー

2016 年以降のほとんどのノートパソコンに組み込まれたセキュリティチップである TPM を搭載したすべてのコンピューターは、そのチップに紐付けられた独自の SSH キーを持つことができます。秘密のものがあなたのコンピューター間でコピーされることは決してなく、ノートパソコンを失うことは 1 つのキーを削除することです。`omarchy security ssh key` を実行すると、このコンピューターの公開キーが表示されます。初めてのときは、キーが作成されます。

キーはパスフレーズやプロンプトなしで動作し、そのファイルは他のどのマシンでも役に立たないため、コピーして他の場所で使うことはできません。このコンピューター上であなたとして実行されるプログラムは、実行中に引き続きそれを使用できます。TPM キーは Ed25519 ではなく ECDSA であり、GitHub と OpenSSH の両方が受け入れます。

Apple Silicon Mac のような TPM のないコンピューターは、Omarchy からキーを受け取りません。パスフレーズ付きで、自分のキーを持ち込んでください。

コンピューター間でキーを使用するには、`gh auth login` でサインインして、SSH メニューに Publish と Revoke を表示します。

1. 各コンピューターで _設定 > セキュリティ > SSH > SSH キーを GitHub に公開_ を選ぶか、`omarchy security ssh publish` を実行してください。キーがまだない場合は作成し、コピーし、追加するための GitHub のページを開きます。コンピューターの名前でタイトルを付け、区別できるようにしてください。それにより SSH 経由で `git push` もできるようになります。
2. ログインしたいコンピューターで、_設定 > セキュリティ > SSH > SSH ログインを許可_ を選び、GitHub からキーを取得することを選択してください。
3. コンピューターを追加または引退させる場合は、ログインするコンピューターで _設定 > セキュリティ > SSH > GitHub から SSH キーを同期_ を選ぶ（または `omarchy security ssh sync` を実行する）してください。その後公開されたキーを追加し、GitHub から削除したキーを削除します。手で追加したキーはそのまま残ります。各アカウントは GitHub アカウント ID に固定されるため、他の誰かがあなたのユーザー名を引き継いだ場合でも、同期は彼らのキーを受け入れるのではなく拒否します。自分のアカウント名を変更した後は、新しい名前で同期してください。

コンピューターを引退させる場合、または紛失したコンピューターを切り離す場合は、_設定 > セキュリティ > SSH > GitHub 上の SSH キーを失効_ を選ぶ（または `omarchy security ssh revoke` を実行する）してください。あなたのキーの GitHub ページを開き、このコンピューターのフィンガープリントを表示します。そのため正しいものを削除でき、次に手順 3 のように同期します。GitHub アカウント上の最後のキーを削除した場合、同期はあなたを締め出すのではなく拒否します。そのため、`~/.ssh/authorized_keys` からその `github:` 行を手で削除してください。

同期されたアカウント上のすべてのキーに既にローカル SSH 制限がある場合、同期はその GitHub アカウント ID を `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録します。制限されたキーを保持したまま同期を停止するには、そのコメントを削除してください。

GitHub は、1 年間 GitHub で使用されていないキーを削除します。他のコンピューターにログインするためだけに使われるコンピューターはそのように脱落し、次の同期でそのアクセスが削除されます。

## SSH エージェント

TPM を搭載したコンピューターでは、Omarchy はすぐに使える SSH エージェントを実行します。このコンピューターのキーを保持する TPM エージェントです。`ssh-add` で追加した他のキーは、その背後にある OpenSSH 独自のエージェントに渡ります。そのため、1 つのエージェントが両方を提供し、ログインごとにキーのパスフレーズを 1 回入力します。

以前に古い gcr エージェントをセットアップした場合、Omarchy はそれをそのままにしました。_設定 > セキュリティ > SSH > SSH を TPM に切り替え_ を選んで移行し、ログアウトして再びログインしてください。このコンピューターのキーが作成され、`~/.ssh/config` が ssh を gcr に送信している場合は、その行を TPM エージェントに向け、古いファイルを `~/.ssh/config.bak` として保持します。gcr がキーリングからロックを解除していたキーを解除するには、ログインのたびに `ssh-add path/to/private-key` を実行してください。

SSH に 1Password を使用する場合、`~/.ssh/config` の `IdentityAgent` 行は ssh をこのコンピューターのキーを越えて送信し、`omarchy security ssh key` はその旨を表示します。TPM キーを使うにはその行を削除するか、両方を保持してください。`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` は、TPM エージェントが 1Password のキーにも到達できるようにする方法を示しています。

## ファイアウォール

ファイアウォールはデフォルトでオンになっており、すべての受信トラフィックをブロックし、いくつかの例外があります。

| 許可する受信 | 理由 |
| --- | --- |
| ポート 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| マルチキャスト DNS（ポート 5353） | ネットワーク上のプリンターやその他のデバイスが互いを見つけられるようにします。そこにコンピューターの名前も通知します。 |
| Ping、DHCP、および UPnP ディスカバリ | ルーターからアドレスを取得することを含む、UFW の標準的な許可 |
| Docker コンテナーからの DNS クエリ | Docker ブリッジアドレス（172.17.0.1）、コンピューター自身のリゾルバーでのみ受け入れられ、Docker がそのコンテナーに与えるプライベートアドレス範囲から送信されます |

開いていると予想されるかもしれない 2 つのものもロックダウンされています。

- **SSH はオフ** で、_設定 > セキュリティ > SSH > SSH ログインを許可_ でオンにするまでそのままです。これにより SSH キーが承認され、パスワードログインがオフになり、その後に初めてポート 22 が開きます（ブルートフォースに対してレート制限されます）。同じメニューの _SSH ログインを停止_ で再びオフになります。
- **Docker が誤ってポートを世界に開くことはできません。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使用して、コンテナーが露出しないようにします。

## ソフトウェアの入手先

デフォルトでは、Omarchy は Arch 自身の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、自身の Omarchy Package Repository からのパッケージのみに依存します。AUR からソフトウェアをインストールできますが、ベースインストールはそうしません。サードパーティのブラウザのような、わずかなオプションのインストールのみが AUR から取得します。

Omarchy の配布インフラストラクチャ（ISO、Omarchy パッケージ、Arch ミラー）は、DDoS 保護の背後にある Cloudflare の CDN でホストされており、利用可能性を維持します。すべて署名されています。[署名キー](#signing-keys) を参照してください。

## 既に使用したマシンを譲る

マシンを他の誰かに渡す場合、再インストールする必要はありません。Omarchy メニューで _削除 > 工場出荷時リセット_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力し、再起動してください。

これにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティがクリアされます。ネットワーク接続、ホストキー、その他すべてです。再び起動するのは、初回起動時のセットアップウィザードであり、新しい所有者が自分の名前とパスワードを入力する準備ができています。それにより、暗号化されている場合はドライブのロックも解除されます。

まず知っておくべき 3 つのことがあります。

- インストーラーが取得するベースラインの[スナップショット](48-system-snapshots.md) を復元することで動作するため、Omarchy ISO からインストールされたマシンでのみ利用できます。
- 工場出荷時リセットはセキュアイレースではありません。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは再暗号化することなくパスワードを変更します。データが機密であった場合は、再インストールしてマシンを渡す前に、ドライブメーカーのセキュアイレース手順を使用してください。
- Secure Boot をオンにした場合は、リセット前に[オフにしてください](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るため、次の所有者は最初から Secure Boot をセットアップします。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているため、ダウンロードしたものが Omarchy が公開したものであることを確認できます。すべての ISO 署名と Omarchy リポジトリパッケージの公開キーは `40DFB630FF42BCFFB047046CF0134EE680CAC571` です（[openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更があなたのマシンに届く方法です。

任意の ISO リリースの署名は、その URL に `.sig` を追加することで見つけることができます。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` です。中国版の ISO は代わりに `omarchy-cn` で始まります。例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` です。

## Secure Boot

Secure Boot は、コンピューターがブートローダー（Omarchy を起動する小さなプログラム）とカーネルが起動前に署名されていることを確認するようにします。そのため、改ざんされたものが起動時に読み込まれることはありません。日常的な使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite) のようないくつかのゲームには必要です。

ほとんどの Intel および AMD PC、そして TPM 2.0、ARM SMMU、および署名された ARM64 カーネル（`linux-omarchy-efi-signed`、対応する Snapdragon ノートパソコンなど）を備えた UEFI ARM64 マシンで動作します。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、または TPM 2.0 や UEFI Secure Boot キー管理のない ARM マシンでは利用できません。ZBook には Secure Boot と競合するスリープの回避策が必要です。

セットアップする最も簡単な方法は、Omarchy メニュー（`Super + Space`）の _設定 > セキュリティ > Secure Boot_ であり、以下のすべてを案内し、再起動のたびに再び開きます。そのメニュー項目がない場合、Secure Boot はこのインストールでは利用できません。以下の手順は、同じことを手で行うものです。

いくつかの手順は、かつて BIOS と呼ばれたファームウェア設定画面である UEFI 設定で行います。`systemctl reboot --firmware-setup` は直接そこに再起動します。

### 始める前に

何を諦めるのかを知ってください。

- Secure Boot がオンの間、休止状態は機能しません。
- 一部の古いスナップショットは復元できません。

次に、以下のそれぞれを確認してください。

- **BitLocker を使った Windows ですか？** UEFI 設定で何かを変更する前に、[BitLocker を一時停止](#windows-and-bitlocker) してください。
- **最新ですか？** `omarchy update` を実行し、求められたら再起動してください。
- **TPM 2.0 と IOMMU がオンですか？** UEFI 設定で、コンピューターのセキュリティチップである **TPM 2.0**（Intel PTT または AMD fTPM と呼ばれることが多い）と、デバイスがメモリ内で到達できるものを隔てる **IOMMU**（Intel VT-d または AMD-Vi）をオンにしてください。
- **Secure Boot キーをクリアできますか？** UEFI 設定でできなければなりません。多くの Razer Blade のようないくつかのノートパソコンではできず、まだ Secure Boot を使用できません。
- **MBR ディスクを備えた Limine のままですか？** Omarchy が Secure Boot のために systemd-boot に切り替える前に、EFI システムパーティションを持つディスクは GPT を使用しなければなりません。切り替えは MBR（`dos`）が見つかった場合、変更を加える前に停止します。
- **どのブートローダーですか？** `omarchy boot backend` を実行してください。`limine` と表示される場合は、以下の手順ではなくメニューを使用しなければなりません。まずコンピューターを、Secure Boot に必要なブートローダーである systemd-boot に移行するためです。これには 2 回の再起動が必要で、元に戻すことはできません。移行により古いスナップショットは削除され、Windows がブートメニューから脱落する可能性があるため、始める前にコンピューター自身のブートメニューで Windows を起動できることを確認してください。

### Secure Boot を有効にする

1. コンピューターの準備ができているかどうかを確認してください。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備ができています。問題が報告された場合は、それを修正し（[トラブルシューティング](#troubleshooting) を参照）、チェックをもう一度実行してください。

2. 既に Omarchy Secure Boot をセットアップし、そのキーを保持している場合、または `sbctl` でキーを管理している場合は、手順 3 に進んでください。他のカスタム Secure Boot キーに依存している場合は、ここで停止し、それらのキーを管理する人に確認してください。それらをクリアすると、別のオペレーティングシステムが起動できなくなる可能性があります。そうでない場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下の表に示すようにすべての Secure Boot キーをクリアし、保存して終了してください。

3. Omarchy に戻り、Secure Boot キーを登録してください。

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で UEFI 設定に直接再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定してください。**Clear All Secure Boot Keys** の直後の初回起動時、HP ファームウェアは新しく登録されたキーを 1 回消去することがあります（UEFI に直接入った場合でも）。UEFI にまだ **Platform Key: Not Enrolled** と表示される場合は、保存せずに終了し、もう一度登録し、次に UEFI で **Secure Boot** を有効にしてください。他のモデルでは、通常通り再起動してください。

4. ほとんどのコンピューターはこの後、自分で Secure Boot をオンにします。そうでない場合は、UEFI 設定でオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

5. 動作しているかどうかを確認してください。すべての行に `PASS` と表示されるはずです。

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止した場合は、Windows で起動し、[再びオンにしてください](#windows-and-bitlocker)。

### Secure Boot キーのクリア

**すべて** のキーをクリアするオプションを選択してください。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選択しないでください。メニュー名はモデルによって異なるため、見つからない場合はコンピューターのマニュアルを確認してください。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にし、次に **Delete All Keys** を実行します。Custom Mode はオンのままにしてください。InsydeH2O の _Security_ メニューを持つモデル（XPS 13 DX13260 など）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ の下で **Custom Mode** を有効にし、**Delete all Keys** を **YES** に設定します。再起動時に表示される確認コードを受け入れてください。[トラブルシューティング](#troubleshooting) を参照してください。その後、グラフィックスカードを備えたデスクトップで起動時に画面が真っ黒なままの場合は、モニターを代わりにマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** はすべてをクリアしません。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を実行します。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_ を実行します。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_ を実行します。**Reset without saving** を提案された場合は、いいえと答えてください。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を実行します。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBook では _Boot Options_）：**Clear All Secure Boot Keys** を実行し、次に再起動時に確認します。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにしてください。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化であり、ブート設定が変更されると回復キーを要求することがあります。そのため、Windows を BitLocker で併用する場合は、Secure Boot をセットアップする間、一時停止してください。（ここでは一時停止で十分です。Windows の隣に Omarchy をインストールするのは別です。その場合は、BitLocker を[完全にオフにする](04-dual-boot-install.md#bitlocker) 必要があります。）

まず、48 桁の回復キーをこのコンピューター以外の場所に保存してください。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、以下を実行してください。

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピューター自身のブートメニューから Windows を起動し、管理者ターミナルでこれを実行してください。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. Windows を BitLocker で使用する場合は、まず[一時停止](#windows-and-bitlocker) してください。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定してください。
3. Omarchy に戻り、以下を実行してください。

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止した場合は、Windows で起動し、[再びオンにしてください](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処 |
|---|---|
| チェックで DKMS モジュールに言及される | DKMS モジュールは、コンピューター自身がビルドしたドライバーであり、Secure Boot はそれらを読み込むことができません。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` に残ったフォルダーを削除するか、`nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` のような Omarchy の署名されたバージョンに置き換えてください。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行してください。署名されたドライバーには `linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要です。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）をオンにしてください。PCR バンク設定がある場合は、**SHA-256** を選択してください。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行し、再起動してください。 |
| 登録中の `immutable` キーエラー | ファームウェアが 1 つのキーしかクリアしていない可能性があります。新しいキーでセットアップする場合は、**すべて** の Secure Boot キーをクリアするオプションを使用してください。 |
| セットアップがキーのクリアを求め続けたり、UEFI が **Audit Mode** しか提供しなかったりする | 影響を受ける Dell ファームウェアでは、すべての Secure Boot キーをクリアし、UEFI で **Audit Mode** を選択してください。XPS 13 DX13260 の InsydeH2O ファームウェア（_Security_ タブ）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ の下で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れてください。ファームウェアが Audit Mode にある間、Secure Boot の強制はオフのままです。Omarchy を起動し、_設定 > セキュリティ > Secure Boot_ を開いてください。提案された場合は **Re-enroll Secure Boot keys** を選択し、次に **Enable Secure Boot now?** を確認し、ウィザードの再起動の指示に従ってください。 |
| 再起動後の `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが、Omarchy のブートファイルに再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使用してください。エラーでカーネルの名前が挙げられている場合は、`sudo pacman -S linux-omarchy` で再インストールしてください。ローダーの名前が挙げられている場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行してください。次に `sudo omarchy boot rebuild` を実行してください。Omarchy のファイルに `sbctl sign` を使用しないでください。 |
| 工場出荷時リセットまたはスナップショットの復元が実行を拒否する | まず[Secure Boot をオフにしてください](#turn-off-secure-boot)。 |
