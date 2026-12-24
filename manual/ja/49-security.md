# セキュリティ

Omarchy はセキュリティを極めて真剣に捉えています。これは、_本当の仕事_ を _現実の世界_ で行うために使えるオペレーティングシステムとして作られています。ノートパソコンを失っても、セキュリティ上の緊急事態にはなりません。何も設定する必要はなく、最初から次のようになっています：

- **現在の Omarchy ISO は、あなたのシステムとファイルを暗号化します。** 標準的な Linux ディスク暗号化である LUKS を使います。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを守ります。古いインストールでは、暗号化なしでセットアップされている場合があります。
- **ファイアウォールが有効になっています。** 家庭内ネットワークに必要なわずかなものを除き、受信トラフィックはすべてブロックされます。[ファイアウォール](#the-firewall) を参照してください。
- **セキュリティ修正がすばやく届きます。** Omarchy の基盤であるディストリビューション Arch はローリングリリースなので、脆弱性に対する修正はパッケージ化され次第利用できます。`omarchy update` を実行すれば入手できます。
- **ソフトウェアの入手元は、短いリストに限定されています。** [ソフトウェアの入手元](#where-your-software-comes-from) を参照してください。

この章の残りは、変更できるものについてです。パスワード、パスワードを求めるタイミング、マシンの譲渡方法、そして Secure Boot です。指紋と FIDO2 によるログインについては、[ハードウェア認証](38-hardware-authentication.md) を参照してください。

## パスワードの変更

暗号化されたインストールにはパスワードが 2 つあります。1 つは起動時にドライブのロックを解除するもの、もう 1 つはログインと `sudo` 用です。セットアップでは両方が同じに設定され、Omarchy メニュー (`Super + Space`) の _Update > Password_ を使うと両方を一緒に変更できるので、同じままに保てます。現在のドライブパスワード、続いて新しいパスワードの入力を求め、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定します。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更します。
- 変更が中断された場合は、_Update > Password_ をもう一度実行してください。現在ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行してください。

## パスワードなしの sudo

`sudo` にパスワードを求めさせたくない場合があります。AI エージェントに長時間のシステム作業を任せているときがその最たる例です。_Setup > Security > Passwordless Sudo_ でこれを有効にすると、オフにするまで、再起動後もずっと有効なままになります。その間ずっと、トップバーの他のインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行すると、パスワードなしの sudo をオフにできます。ターミナルからは `omarchy security passwordless sudo` です。

コマンドが認可エラーやクリーンアップエラーを報告した場合は、もう一度試す前にそれを解決してください。エラーが出たからといって、パスワードなしの sudo がオフになったわけではありません。

この機能についてははっきり理解しておいてください。有効な間は、あなたのユーザーで実行されているものなら何でも、求められることなく root として何でもできます。それがまさに目的であり、まさにリスクでもあります。

## パスワードなしのログイン

ディスクパスワードを入力する人がそばにいなくても起動しなければならないマシンもあります。リモートマシン、ホームサーバー、エージェントに渡したマシンなどです。_Setup > Security > Passwordless Login_ を使うと、ディスクのロックを解除するキーをブートイメージに入れるので、マシンはデスクトップまでまっすぐ起動します。スリープから復帰したときもパスワードを求めなくなります。トップバーに赤い警告アイコンが表示されたまま有効な状態が続き、そのアイコンをクリックするか、もう一度実行してオフにすると、キーがディスクから削除されます。

有効な間は、そのマシンを手に入れた相手に対して暗号化はもうマシンを守りません。キーがマシンと一緒に付いてくるからです。必要な期間だけ有効にしてください。（そうしたマシンを人の手を介さずにインストールする方法については、[無人インストール](06-unattended-installs.md) を参照してください。）

## SSH キー

TPM、つまり 2016 年以降のほとんどのノートパソコンに搭載されているセキュリティチップを搭載したコンピューターならどれでも、そのチップに紐付けられた独自の SSH キーを持てます。秘密のものがあなたのコンピューター間でコピーされることは決してなく、ノートパソコンを失ってもキーを 1 つ削除すれば済みます。このコンピューターの公開鍵を見るには `omarchy security ssh key` を実行してください。初めてのときはキーが作成されます。

キーはパスフレーズもプロンプトもなしで動作し、そのファイルは他のどのマシンでも役に立たないので、コピーして持ち出して他で使うことはできません。このコンピューター上であなたとして実行されているプログラムは、実行中にそのキーを使うことはできます。TPM キーは Ed25519 ではなく ECDSA で、GitHub と OpenSSH のどちらもそれを受け付けます。

Apple Silicon Mac のように TPM のないコンピューターは、Omarchy からキーを受け取りません。パスフレーズ付きで、自分のものを持ち込んでください。

コンピューター間でキーを使うには、`gh auth login` でサインインし、SSH メニューに Publish と Revoke を表示させてください。

1. 各コンピューターで _Setup > Security > SSH > Publish SSH Key to GitHub_ を選ぶか、`omarchy security ssh publish` を実行してください。キーがまだなければ作成し、コピーして、GitHub のキー追加ページを開きます。コンピューターの名前でタイトルを付けて、区別できるようにしてください。それで SSH 経由で `git push` もできるようになります。
2. ログイン対象にしたいコンピューターで、_Setup > Security > SSH > Allow SSH Logins_ を選び、GitHub からキーを取得することを選択してください。
3. コンピューターを追加したり退役させたりしたら、ログイン対象のコンピューターで _Setup > Security > SSH > Sync SSH Keys from GitHub_ を選ぶか（または `omarchy security ssh sync` を実行してください）。それ以降に公開されたキーを追加し、GitHub から削除したキーを取り除きます。手動で追加したキーはそのまま残ります。各アカウントは GitHub アカウント ID に固定されているので、誰かがあなたのユーザー名を乗っ取っても、同期は相手のキーを受け入れるのではなく拒否します。自分のアカウント名を変更した後は、新しい名前で同期してください。

コンピューターを退役させる、または紛失したコンピューターを締め出すには、_Setup > Security > SSH > Revoke SSH Key on GitHub_ を選ぶか（または `omarchy security ssh revoke` を実行してください）。GitHub のあなたのキーのページを開き、このコンピューターのフィンガープリントを表示するので、正しいものを削除できます。その後、手順 3 のように同期してください。GitHub アカウントの最後のキーを削除すると、締め出しを避けるため同期は拒否します。その場合は `~/.ssh/authorized_keys` からその `github:` 行を手動で削除してください。

同期されたアカウントのすべてのキーがすでにローカルで SSH 制限を持っている場合、同期はその GitHub アカウント ID を `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録します。制限付きキーを維持したまま同期を停止するには、そのコメントを削除してください。

GitHub は 1 年間 GitHub で使われていないキーを削除します。あなたの他のコンピューターへのログインにしか使わないコンピューターはそのようにして外れ、次の同期でそのアクセスが取り除かれます。

## SSH エージェント

TPM を搭載したコンピューターでは、Omarchy は最初から SSH エージェントを実行します。このコンピューターのキーを保持する TPM エージェントです。`ssh-add` で追加した他のキーは、その背後にある OpenSSH 独自のエージェントに渡るので、1 つのエージェントで両方に対応し、キーのパスフレーズはログインごとに 1 回入力すれば済みます。

かつて古い gcr エージェントをセットアップしていた場合、Omarchy はそれをそのままにしています。移行するには _Setup > Security > SSH > Switch SSH to TPM_ を選び、ログアウトして再度ログインしてください。このコンピューターのキーを作成し、`~/.ssh/config` が ssh を gcr に送っている場合は、その行を TPM エージェントに向けるよう変更し、古いファイルを `~/.ssh/config.bak` として保持します。gcr がキーリングからロックを解除していたキーをロック解除するには、ログインごとに `ssh-add path/to/private-key` を実行してください。

1Password を SSH に使っている場合、`~/.ssh/config` の `IdentityAgent` 行が ssh をこのコンピューターのキーを通さずに送り、`omarchy security ssh key` がその旨を表示します。TPM キーを使うにはその行を削除するか、両方を保持してください。`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` に、TPM エージェントが 1Password のキーにも到達できるようにする方法が示されています。

## ファイアウォール

ファイアウォールはデフォルトで有効で、いくつかの例外を除き、受信トラフィックをすべてブロックします：

| 許可される受信 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (port 5353) | プリンターやその他のデバイスがネットワーク上で互いを見つけられるようにします。そこにあなたのコンピューター名もアナウンスします。 |
| Ping, DHCP, and UPnP discovery | ルーターからアドレスを取得するなど、UFW の標準的な許可 |
| DNS queries from Docker containers | Docker ブリッジアドレス (172.17.0.1) でのみ受け付けられます。コンピューター自身のリゾルバーで、Docker がコンテナに与えるプライベートアドレス範囲からのものです |

さらに、開いていると思いがちだがロックダウンされているものが 2 つあります：

- **SSH はオフです。** _Setup > Security > SSH > Allow SSH Logins_ で有効にするまでそうで、この操作で SSH キーが認可され、パスワードログインがオフになり、それから初めてポート 22 が開きます（ブルートフォースに対してレート制限付き）。同じメニューの _Stop SSH Logins_ で再びオフにできます。
- **Docker が誤ってポートを世界に開くことはありません。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使い、コンテナが公開されないようにします。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 独自の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、独自の Omarchy Package Repository からのパッケージにのみ依存します。AUR からソフトウェアをインストールすることもできますが、基本インストールではそうしません。サードパーティ製ブラウザのような、少数のオプションインストールだけが AUR から取得します。

Omarchy の配布インフラ（ISO、Omarchy パッケージ、Arch ミラー）は Cloudflare の CDN 上にホストされ、その DDoS 保護の背後にあるため、利用可能な状態が保たれます。すべて署名されています。[署名キー](#signing-keys) を参照してください。

## 使用済みのマシンを譲渡する

他の人にマシンを譲渡する場合、再インストールする必要はありません。Omarchy メニューの _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力して、再起動してください。

それにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティも消去されます。ネットワーク接続、ホストキー、その他すべてです。次に起動するのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力できる状態です。そのパスワードで、暗号化されていればドライブのロックも解除できます。

先に知っておくべきことが 3 つあります：

- インストーラーが取得したベースラインの [スナップショット](48-system-snapshots.md) を復元することで動作するので、Omarchy ISO からインストールされたマシンでのみ利用できます。
- Factory Reset はセキュアな消去ではありません。暗号化されていないドライブではファイルが削除され、暗号化されたドライブでは、そこにあったものを再暗号化することなくパスワードが変更されます。データが機密性の高いものだった場合は、再インストールしてマシンを譲渡する前に、ドライブメーカーのセキュア消去手順を使ってください。
- Secure Boot を有効にしていた場合は、リセット前に [Secure Boot を無効にしてください](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るので、次の所有者は最初から Secure Boot をセットアップします。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものであることを確認できます。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` です（[openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更があなたのマシンに届く方法でもあります。

ISO リリースの署名は、その URL に `.sig` を追加することで見つけられます。たとえば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` です。中国版の ISO は代わりに `omarchy-cn` で始まります。たとえば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` です。

## Secure Boot

Secure Boot を使うと、コンピューターはブートローダー（Omarchy を起動する小さなプログラム）とカーネルが起動前に署名されていることを確認するので、改ざんされたものは起動時に読み込めません。日常的な使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite) のように必要とするゲームもあります。

ほとんどの Intel および AMD PC で動作し、TPM 2.0、ARM SMMU、署名済み ARM64 カーネル (`linux-omarchy-efi-signed`) を備えた UEFI ARM64 マシン（対応 Snapdragon ノートパソコンなど）でも動作します。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、または TPM 2.0 や UEFI Secure Boot キー管理のない ARM マシンでは利用できません。ZBook には Secure Boot と競合するスリープの回避策が必要です。

最も簡単なセットアップ方法は、Omarchy メニュー (`Super + Space`) の _Setup > Security > Secure Boot_ で、セットアップを案内し、再起動ごとに再び開きます。そのメニュー項目がない場合、このインストールでは Secure Boot は利用できません。以下の手順は、同じことを手動で行うものです。MSI ボードでは、[Secure Boot を有効にする](#turn-on-secure-boot) の手順 4 のファームウェアプリセットも確認してください。

いくつかの手順は UEFI 設定、かつて BIOS と呼ばれていたファームウェアセットアップ画面で行います。`systemctl reboot --firmware-setup` で直接そこへ再起動できます。

### 始める前に

諦めることになるものを理解してください：

- Secure Boot が有効な間は、ハイバネーションは動作しません。
- 一部の古いスナップショットは復元できません。

そして、次のそれぞれを確認してください：

- **Windows を BitLocker で使っていますか？** UEFI 設定で何かを変更する前に、[BitLocker を一時停止してください](#windows-and-bitlocker)。
- **最新の状態ですか？** `omarchy update` を実行し、求められたら再起動してください。
- **TPM 2.0 と IOMMU は有効ですか？** UEFI 設定で、**TPM 2.0**（あなたのコンピューターのセキュリティチップ、Intel PTT または AMD fTPM と呼ばれることが多い）と、**IOMMU**（デバイスがメモリ内で到達できる範囲を制限するもの、Intel VT-d または AMD-Vi）を有効にしてください。
- **Secure Boot キーを消去できますか？** UEFI 設定でそれが可能でなければなりません。多くの Razer Blade のような一部のノートパソコンではできず、まだ Secure Boot を使えません。
- **MBR ディスクで Limine をまだ使っていますか？** Omarchy が Secure Boot のために systemd-boot に切り替えられる前に、EFI システムパーティションがあるディスクは GPT を使っていなければなりません。切り替えでは、MBR (`dos`) が見つかると変更を行う前に停止します。
- **どのブートローダーですか？** `omarchy boot backend` を実行してください。`limine` と表示されたら、以下の手順ではなくメニューを使わなければなりません。まずコンピューターを、Secure Boot に必要なブートローダーである systemd-boot に移行するからです。それには再起動が 2 回必要で、元に戻せません。この移行で古いスナップショットが削除され、Windows がブートメニューから消える場合があるので、始める前に、コンピューター独自のブートメニューで Windows を起動できることを確認してください。

### Secure Boot を有効にする

1. コンピューターの準備ができているか確認します。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備完了です。問題が報告されたら、修正し（[トラブルシューティング](#troubleshooting) を参照）、チェックをもう一度実行してください。

2. すでに Omarchy Secure Boot をセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、手順 3 へ進んでください。他のカスタム Secure Boot キーに依存している場合は、ここで止めて、それらのキーを管理している人に確認してください。それらを消去すると、別のオペレーティングシステムが起動できなくなる場合があります。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下の表に示すようにすべての Secure Boot キーを消去して、保存して終了してください。

3. Omarchy に戻って、Secure Boot キーを登録します：

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で UEFI 設定に直接再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定してください。**Clear All Secure Boot Keys** の直後の初回起動時に、HP ファームウェアが新しく登録されたキーを一度消去する場合があります（UEFI に直接入った場合でも）。UEFI に **Platform Key: Not Enrolled** と表示されている場合は、保存せずに終了し、もう一度登録してから、UEFI で **Secure Boot** を有効にしてください。他のモデルでは、通常どおり再起動してください。

4. ほとんどのコンピューターはこの後、自動で Secure Boot を有効にします。そうならない場合は、UEFI 設定で有効にしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

   MSI ボードで、UEFI 設定に **Secure Boot Preset** オプションがある場合は、Secure Boot が自動で有効になった場合でも、**Maximum Security** に設定されていることを確認してください。BitLocker を一時停止していた場合は、再開する前にこれを行ってください。**Hardware/OS Compatibility** プリセットは、署名チェックに失敗するブートコンポーネントを許可する場合があります。

5. 動作していることを確認します。すべての行に `PASS` と表示されるはずです：

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止していた場合は、Windows を起動し、[再び有効にしてください](#windows-and-bitlocker)。

### Secure Boot キーを消去する

**すべて** のキーを消去するオプションを選択してください。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選択しないでください。メニュー名はモデルごとに異なるので、見つからない場合はコンピューターのマニュアルを確認してください。

| Brand | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にし、**Delete All Keys** を実行します。Custom Mode はオンのままにしてください。InsydeH2O の _Security_ メニューがあるモデル（XPS 13 DX13260 など）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、_Expert Key Management_ で **Custom Mode** を有効にして **Delete all Keys** を **YES** に設定します。再起動時に表示される確認コードがあれば受け入れてください。[トラブルシューティング](#troubleshooting) を参照してください。その後、グラフィックカードを搭載したデスクトップで起動時に画面が真っ黒なままになる場合は、モニターを代わりにマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべて消去されません。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、_Key Management > Clear Secure Boot Keys_ を実行します。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにして、_Key Management > Delete All Secure Boot Variables_ を実行します。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、_Key Management > Reset to Setup Mode_ を実行します。**Reset without saving** を提案されたら、いいえと答えてください。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、_Key Management > Clear Secure Boot Keys_ を実行します。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（または OmniBook の _Boot Options_）：**Clear All Secure Boot Keys** を実行し、再起動時に確認します。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにしてください。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、ブートセットアップが変更されると回復キーを要求する場合があります。そのため、Windows も BitLocker で使っている場合は、Secure Boot のセットアップ中は一時停止してください。（ここでは一時停止で十分です。Windows の隣に Omarchy をインストールするのは話が別で、その場合は BitLocker を [完全にオフにする](04-dual-boot-install.md#bitlocker) 必要があります。）

まず、48 桁の回復キーをこのコンピューター以外の場所に保存してください。そして、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、以下を実行してください：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再び有効にする準備ができたら、コンピューター独自のブートメニューから Windows を起動し、管理者ターミナルで以下を実行してください。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot を無効にする

1. Windows を BitLocker で使っている場合は、まず [一時停止してください](#windows-and-bitlocker)。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定します。
3. Omarchy に戻って、以下を実行してください：

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止していた場合は、Windows を起動し、[再び有効にしてください](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 修正 |
|---|---|
| チェックで DKMS モジュールに言及されている | DKMS モジュールはコンピューターが自分でビルドしたドライバーで、Secure Boot はそれらを読み込めません。それが名指しする `-dkms` パッケージと `/var/lib/dkms` に残ったフォルダーを削除するか、Omarchy の署名済みバージョンに置き換えてください。たとえば `nvidia-open-dkms` なら `linux-omarchy-nvidia-open` です。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行してください。署名済みドライバーには、`linux-omarchy` が唯一のカーネルで、更新が保留されていないことが必要です。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）を有効にしてください。PCR バンクの設定がある場合は、**SHA-256** を選択してください。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** を有効にしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行して再起動してください。 |
| 登録中に `immutable` キーエラーが出る | ファームウェアがキーを 1 つだけ消去した可能性があります。新しいキーでセットアップしている場合は、**すべて** の Secure Boot キーを消去するオプションを使ってください。 |
| セットアップで繰り返しキーを消去するよう求められる、または UEFI が **Audit Mode** しか提供しない | 影響を受ける Dell ファームウェアでは、すべての Secure Boot キーを消去し、UEFI で **Audit Mode** を選択してください。XPS 13 DX13260 の InsydeH2O ファームウェア（_Security_ タブ）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、_Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れてください。ファームウェアが Audit Mode の間は、Secure Boot の強制はオフのままです。Omarchy を起動し、_Setup > Security > Secure Boot_ を開いてください。提案されたら **Re-enroll Secure Boot keys** を選択し、**Enable Secure Boot now?** を確認して、ウィザードの再起動手順に従ってください。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** を有効にしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルに再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使ってください。エラーがカーネルを名指しする場合は、`sudo pacman -S linux-omarchy` で再インストールしてください。ローダーを名指しする場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行してください。そして `sudo omarchy boot rebuild` を実行してください。Omarchy のファイルに対して `sbctl sign` を使わないでください。 |
| Factory Reset やスナップショットの復元が実行を拒否する | まず [Secure Boot を無効にしてください](#turn-off-secure-boot)。 |
