# セキュリティ

Omarchy はセキュリティを極めて真剣に考えている。これは _Real Work_ を _Real World_ で行うために使えるオペレーティングシステムであるべきで、ノートパソコンを失うことがセキュリティ上の緊急事態につながってはならない。何も設定しなくても、標準で次のようになっている。

- **現在の Omarchy ISO はシステムとファイルを暗号化する。** 標準的な Linux ディスク暗号化である LUKS を使う。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを守る。古いインストールでは暗号化なしでセットアップされている場合がある。
- **ファイアウォールはオンになっている。** 家庭内ネットワークに必要な少しの通信を除き、着信トラフィックはすべてブロックされる。[ファイアウォール](#the-firewall) を参照。
- **セキュリティ修正は素早く届く。** Omarchy の土台であるディストリビューション Arch はローリングリリースなので、脆弱性への修正はパッケージ化され次第利用できる。`omarchy update` を実行すれば手に入る。
- **ソフトウェアは短いリストの入手元からのみ来る。** [ソフトウェアの入手元](#where-your-software-comes-from) を参照。

この章の残りは変更できることについてだ。パスワード、それらが求められるタイミング、マシンの譲渡方法、そして Secure Boot だ。指紋と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md) を参照。

## パスワードの変更

暗号化されたインストールにはパスワードが 2 つある。1 つは起動時にドライブのロックを解除するもの、もう 1 つはログインと `sudo` 用だ。セットアップでは両方が同じになり、Omarchy メニュー (`Super + Space`) の _Update > Password_ が両方を一緒に変更するので、同じ状態が保たれる。現在のドライブパスワードを聞き、次に新しいものを聞き、ドライブのものを変更してから、ログインパスワードをそれに合わせて設定する。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更する。
- 変更が中断されたら、_Update > Password_ をもう一度実行する。今ドライブのロックを解除するパスワードを聞き、変更を完了して、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行する。

## パスワードなしの sudo

`sudo` に聞かれるのをやめてほしい場合がある。最も多いのは、AI エージェントが長時間のシステム作業を代わりに行っているときだ。_Setup > Security > Passwordless Sudo_ がそれをオンにし、オフにするまで、再起動をまたいでもオンのままになる。ずっとトップバーの他のインジケーターの横に赤い警告アイコンが表示される。それをクリックするか、コマンドをもう一度実行すれば、パスワードなしの sudo をオフにできる。ターミナルからは `omarchy security passwordless sudo` だ。

コマンドが認可またはクリーンアップのエラーを報告したら、再試行する前に解決すること。エラーはパスワードなしの sudo がオフになっていることを意味しない。

この点ははっきり理解しておくこと。オンの間、あなたのユーザーとして実行されているものはすべて、聞かれることなく root として何でもできる。それがまさに目的であり、同時にまさにリスクでもある。

## ディスクロック

TPM 2.0 セキュリティチップを搭載したコンピューターでは、_Setup > Security > Disk Lock_ が暗号化ディスクをこのコンピューターに結びつける。起動時に同じディスクパスワードを入力するが、それはチップと一緒でなければ機能しないので、ディスクを取り出したりコピーしたりした者は、パスワードだけでは開けない。新しいインストールでは通常、コンピューターが対応していれば自動的にオンになるが、自分で用意した暗号化ディスクではオフのままになる。

オンにすると、ディスクにすでに存在しない限り、リカバリーキーが得られる。パスワードマネージャーに保存すること。チップがリセットされたり交換されたりした場合にディスクを開ける。オフにするには Disk Lock をもう一度選ぶ。ディスクを別のコンピューターに移したり、マザーボードを交換したりする前にそうすべきだ。ターミナルでは `omarchy security tpm` が同じことをする。

## パスワードなしのログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもある。リモートマシン、家庭用サーバー、エージェントに渡したマシンだ。_Setup > Security > Passwordless Login_ はドライブのロックを解除するキーをブートイメージに入れるので、マシンはデスクトップまで直行して起動する。スリープから復帰したときもパスワードを聞かなくなる。赤い警告アイコンがトップバーに表示されたままオンが続き、そのアイコンをクリックするか、もう一度実行してオフにすると、キー がディスクから削除される。

オンの間、暗号化はそのマシンを手にする者からもう守らない。キーが一緒に移動するからだ。必要な間だけオンにすること。（そのようなマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md) を参照。）

## SSH キー

2016 年以降のほとんどのノートパソコンに組み込まれているセキュリティチップである TPM を搭載したコンピューターはすべて、そのチップに結びつけられた独自の SSH キーを持てる。秘密の情報があなたのコンピューター間でコピーされることは決してなく、ノートパソコンを失うことは 1 つのキーを取り除くことを意味する。このコンピューターの公開鍵を見るには `omarchy security ssh key` を実行する。初めてのときは 1 つ作成する。

キーはパスフレーズやプロンプトなしで機能し、そのファイルは他のどのマシンでも役に立たないので、コピーして持ち出し、別の場所で使うことはできない。このコンピューター上であなたとして実行されているプログラムは、実行中にそれを使える。TPM キーは Ed25519 ではなく ECDSA で、GitHub と OpenSSH の両方が受け入れる。

Apple Silicon Mac のような TPM のないコンピューターは、Omarchy からキーを受け取らない。パスフレーズ付きで自分のものを持ち込むこと。

コンピューター間でキーを使うには、`gh auth login` でサインインして、SSH メニューに Publish と Revoke を表示させる。

1. 各コンピューターで _Setup > Security > SSH > Publish Key to GitHub_ を選ぶか、`omarchy security ssh publish` を実行する。まだキーがなければ作成し、コピーして、追加するための GitHub のページを開く。コンピューターの名前でタイトルを付け、区別できるようにする。それによって SSH 経由で `git push` もできるようになる。
2. ログインしたいコンピューターで _Setup > Security > SSH > Allow Logins_ を選び、GitHub からキーを取得することを選択する。
3. コンピューターを追加または引退させるときは、ログインするコンピューターで _Setup > Security > SSH > Sync Keys from GitHub_ を選ぶ（または `omarchy security ssh sync` を実行する）。その後に公開されたキーを追加し、GitHub から削除したキーを取り除く。手動で追加したキーはそのまま残される。各アカウントはその GitHub アカウント ID に固定されているので、誰かがあなたのユーザー名を乗っ取っても、同期はその者のキーの侵入を許可するのではなく拒否する。自分のアカウント名を変更した後は、新しい名前を同期すること。

コンピューターを引退させるか、紛失したものを切り離すには、_Setup > Security > SSH > Revoke Key on GitHub_ を選ぶ（または `omarchy security ssh revoke` を実行する）。あなたのキーの GitHub ページを開き、このコンピューターのフィンガープリントを表示するので、正しいものを削除できる。そして手順 3 と同様に同期する。GitHub アカウントの最後のキーを削除すると、同期はあなたを締め出すのではなく拒否するので、`~/.ssh/authorized_keys` からその `github:` 行を手動で取り除くこと。

同期されたアカウントのすべてのキーがすでにローカルの SSH 制限を持っている場合、同期はその GitHub アカウント ID を `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録する。制限されたキーを保持したまま同期を停止するには、そのコメントを取り除くこと。

GitHub は 1 年間使われていないキーを削除する。他のコンピューターへのログインにしか使われないコンピューターはそのように脱落し、次の同期でそのアクセスが取り除かれる。

## SSH エージェント

TPM を搭載したコンピューターでは、Omarchy は標準で SSH エージェントを実行する。このコンピューターのキーを保持する TPM エージェントだ。`ssh-add` で追加する他のキーはその後ろにある OpenSSH 自身のエージェントに渡るので、1 つのエージェントが両方を処理し、キーのパスフレーズはログインごとに 1 回入力する。

以前に古い gcr エージェントをセットアップしていた場合、Omarchy はそれをそのままにした。_Setup > Security > SSH > Switch to TPM_ を選んで移行し、ログアウトして再度ログインする。このコンピューターのキーを作成し、`~/.ssh/config` が ssh を gcr に送っている場合は、その行を TPM エージェントに向けて、古いファイルを `~/.ssh/config.bak` として保持する。gcr がキーリングからロック解除していたキーをロック解除するには、ログインごとに `ssh-add path/to/private-key` を実行する。

SSH に 1Password を使う場合、`~/.ssh/config` のその `IdentityAgent` 行は ssh をこのコンピューターのキーを越えて送り、`omarchy security ssh key` がそう伝える。TPM キーを使うにはその行を取り除くか、両方を保持すること。`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` が、TPM エージェントが 1Password のキーにも到達できるようにする方法を示している。

## ファイアウォール

ファイアウォールはデフォルトでオンで、着信トラフィックをすべてブロックするが、いくつかの例外がある。

| 許可する受信 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (port 5353) | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにする。そこにあなたのコンピューターの名前も通知する。 |
| Ping、DHCP、および UPnP discovery | ルーターからアドレスを取得することを含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス (172.17.0.1)、コンピューター自身のリゾルバーでのみ受け入れられ、Docker がそのコンテナに与えるプライベートアドレス範囲からのもの |

開いていると予想しがちな、さらに 2 つがロックダウンされている。

- **SSH はオフ** で、_Setup > Security > SSH > Allow Logins_ 経由でオンにするまではそうだ。それはあなたの SSH キーを認可し、パスワードログインをオフにして、その後でのみ port 22 を開く（ブルートフォースに対してレート制限される）。同じメニューの _Stop Logins_ が再びオフにする。
- **Docker は偶然に世界に向けてポートを開けない。** Omarchy はコンテナが公開されないように [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使う。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 自身の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と自身の Omarchy Package Repository からのパッケージのみに依存する。AUR からソフトウェアをインストールできるが、ベースインストールはそうしない。サードパーティのブラウザのような、少数の任意のインストールだけが AUR から取得する。

Omarchy の配布インフラストラクチャー（ISO、Omarchy パッケージ、Arch ミラー）は Cloudflare の CDN 上でホストされ、その DDoS 保護の背後にあるため、利用可能性が保たれる。すべて署名されている。[署名キー](#signing-keys) を参照。

## 使ったマシンを譲渡する

マシンを他の誰かに渡す場合、再インストールする必要はない。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められればドライブ暗号化パスワードを入力して、再起動する。

それはすべてのユーザーアカウントと `/home` 内のすべてを抹消し、インストール以来行ったすべてのパッケージとシステム変更を捨て、マシンのアイデンティティをクリアする。ネットワーク接続、ホストキー、すべてだ。戻ってくるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、それによって暗号化されていればドライブのロックも解除される。

まず知っておくべき 3 つのこと。

- これはインストーラーが取得するベースラインの [スナップショット](48-system-snapshots.md) を復元することで機能するので、Omarchy ISO からインストールされたマシンでのみ利用できる。
- ファクトリリセットはセキュアイレースではない。暗号化されていないドライブではファイルを削除し、暗号化されたドライブではそこにあったものを再暗号化することなくパスワードを変更する。データが機密であった場合は、再インストールしてマシンを渡す前に、ドライブメーカーのセキュアイレース手順を使うこと。
- Secure Boot をオンにしていた場合は、リセット前に [オフにする](#turn-off-secure-boot) こと。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るので、次の所有者は Secure Boot を最初からセットアップする。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものだと確認できる。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ（[openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更があなたのマシンに届く方法でもある。

どの ISO リリースの署名も、その URL に `.sig` を追加することで見つけられる。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` だ。中国版の ISO は代わりに `omarchy-cn` で始まる。例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` だ。

## Secure Boot

Secure Boot は、ブートローダー（Omarchy を起動する小さなプログラム）とカーネルが起動する前に署名されていることをコンピューターに確認させ、改ざんされたものが起動時に読み込まれないようにする。日常的な使用には必要ないが、[Fortnite](23-gaming.md#fortnite) のようないくつかのゲームには必要だ。

ほとんどの Intel および AMD PC で機能し、TPM 2.0、ARM SMMU、および署名された ARM64 カーネル (`linux-omarchy-efi-signed`、対応する Snapdragon ノートパソコンなど) を備えた UEFI ARM64 マシンでも機能する。Mac、Raspberry Pi、Steam Deck、または TPM 2.0 や UEFI Secure Boot キー管理のない ARM マシンでは利用できない。

セットアップする最も簡単な方法は、Omarchy メニュー (`Super + Space`) の _Setup > Security > Secure Boot_ で、セットアップを案内し、再起動ごとに再び開く。そのメニュー項目がなければ、このインストールでは Secure Boot は利用できない。以下の手順は手動で同じことを行うものだ。MSI ボードでは、[Secure Boot をオンにする](#turn-on-secure-boot) の手順 4 のファームウェアプリセットも確認すること。

いくつかの手順は UEFI 設定、以前 BIOS と呼ばれていたファームウェアセットアップ画面で行われる。`systemctl reboot --firmware-setup` は直接そこに再起動する。

### 始める前に

諦めるものを知っておくこと。

- Secure Boot がオンの間、休止状態は機能しない。
- 一部の古いスナップショットは復元できない。

次に次の各項目を確認すること。

- **Windows と BitLocker？** UEFI 設定で何かを変更する前に [BitLocker を一時停止](#windows-and-bitlocker) すること。
- **最新の状態か？** `omarchy update` を実行し、求められれば再起動する。
- **TPM 2.0 と IOMMU はオンか？** UEFI 設定で、コンピューター内のセキュリティチップである **TPM 2.0**（Intel PTT または AMD fTPM と呼ばれることが多い）と、デバイスがメモリ内で到達できる範囲を隔てる **IOMMU**（Intel VT-d または AMD-Vi）をオンにする。
- **Secure Boot キーをクリアできるか？** UEFI 設定がそうできなければならない。多くの Razer Blades のような一部のノートパソコンはできず、まだ Secure Boot を使えない。
- **MBR ディスクでまだ Limine を使っているか？** Omarchy が Secure Boot のために systemd-boot に切り替える前に、EFI システムパーティションを保持するディスクは GPT を使わなければならない。切り替えは MBR (`dos`) を見つけると、変更を加える前に停止する。
- **どのブートローダーか？** `omarchy boot backend` を実行する。`limine` と表示されたら、以下の手順ではなくメニューを使わなければならない。最初にあなたのコンピューターを Secure Boot が必要とするブートローダーである systemd-boot に移行するからだ。それには 2 回の再起動が必要で、元に戻せない。この移行は古いスナップショットを削除し、Windows がブートメニューから脱落する可能性があるので、始める前にあなたのコンピューター自身のブートメニューが Windows を起動できることを確認すること。

### Secure Boot をオンにする

1. あなたのコンピューターの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備ができている。問題が報告されたら、修正し（[トラブルシューティング](#troubleshooting) を参照）、チェックをもう一度実行する。

2. Omarchy Secure Boot をすでにセットアップし、そのキーを保持している場合、または `sbctl` でキーを管理している場合は、手順 3 へスキップする。他のカスタム Secure Boot キーに依存している場合は、ここで停止し、それらのキーを管理する者に確認すること。それらをクリアすると、別のオペレーティングシステムが起動できなくなる可能性がある。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下の表に示すようにすべての Secure Boot キーをクリアしてから、保存して終了する。

3. Omarchy に戻り、Secure Boot キーを登録する。

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で直接 UEFI 設定に再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定する。**Clear All Secure Boot Keys** の直後の初回起動では、HP ファームウェアが新しく登録されたキーを一度消去することがある（UEFI に直接入った場合でも）。UEFI にまだ **Platform Key: Not Enrolled** と表示されている場合は、保存せずに終了し、もう一度登録してから、UEFI で **Secure Boot** を有効にする。他のモデルでは、通常通り再起動する。

4. ほとんどのコンピューターはこの後、自動的に Secure Boot をオンにする。そうならない場合は、UEFI 設定でオンにする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。

   MSI ボードでは、UEFI 設定に **Secure Boot Preset** オプションがある場合、Secure Boot が自動的にオンになった場合でも、**Maximum Security** に設定されていることを確認する。一時停止していた場合は、BitLocker を再開する前にこれを行うこと。**Hardware/OS Compatibility** プリセットは、署名チェックに失敗するブートコンポーネントを許可する可能性がある。

5. 機能しているか確認する。すべての行に `PASS` と表示されるべきだ。

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止していた場合は、Windows を起動し、[再びオンにする](#windows-and-bitlocker)。

### Secure Boot キーのクリア

**すべて** のキーをクリアするオプションを選ぶこと。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** を選んではならない。メニュー名はモデルによって異なるので、見つけられない場合はコンピューターのマニュアルを確認すること。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_： **Custom Mode** を有効にし、次に **Delete All Keys**。Custom Mode はオンのままにする。InsydeH2O _Security_ メニューを備えたモデル（XPS 13 DX13260 など）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を有効にして **Delete all Keys** を **YES** に設定する。再起動時に表示される確認コードがあれば受け入れる。[トラブルシューティング](#troubleshooting) を参照。その後、グラフィックスカードを備えたデスクトップで起動時に画面が真っ暗なままになる場合は、モニターを代わりにマザーボードに接続する。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_： **Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされない。 |
| **ASUS** | _Boot > Secure Boot_： **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_： **Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにして、次に _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_： **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_。**Reset without saving** を提案されたら、いいえと答える。 |
| **ASRock** | _Security > Secure Boot_： **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（または OmniBook では _Boot Options_）： **Clear All Secure Boot Keys**、次に再起動時に確認する。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにする。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、ブートセットアップが変更されると回復キーを要求することがある。だから Windows を BitLocker と一緒に使っているなら、Secure Boot をセットアップする間は一時停止すること。（ここでは一時停止で十分だ。Omarchy を Windows の隣にインストールする場合は異なる。その場合は BitLocker を [完全にオフにする](04-dual-boot-install.md#bitlocker) 必要がある。）

まず、48 桁の回復キーをこのコンピューター以外の場所に保存する。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、次を実行する。

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、あなたのコンピューター自身のブートメニューから Windows を起動し、管理者ターミナルでこれを実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. Windows を BitLocker と一緒に使っている場合は、まず [一時停止する](#windows-and-bitlocker)。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchy に戻り、次を実行する。

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止していた場合は、Windows を起動し、[再びオンにする](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処 |
|---|---|
| チェックが DKMS モジュールに言及する | DKMS モジュールはあなたのコンピューターが自分でビルドしたドライバーで、Secure Boot はそれらを読み込めない。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` にあるその残りのフォルダーを取り除くか、`nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` のように、Omarchy の署名されたバージョンに置き換える。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行する。署名されたドライバーには `linux-omarchy` があなたの唯一のカーネルであり、アップデートから保留されていないことが必要だ。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）をオンにする。PCR バンク設定がある場合は、**SHA-256** を選択する。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにする。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行し、再起動する。 |
| 登録時の `immutable` キーエラー | あなたのファームウェアは 1 つのキーだけをクリアした可能性がある。新しいキーでセットアップしている場合は、**すべて** の Secure Boot キーをクリアするオプションを使うこと。 |
| セットアップがキーのクリアを繰り返し求める、または UEFI が **Audit Mode** しか提供しない | 影響を受ける Dell ファームウェアでは、すべての Secure Boot キーをクリアし、UEFI で **Audit Mode** を選択する。XPS 13 DX13260 InsydeH2O ファームウェア（_Security_ タブ）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れる。ファームウェアが Audit Mode の間、Secure Boot の強制はオフのままになる。Omarchy を起動し、_Setup > Security > Secure Boot_ を開く。提案されたら **Re-enroll Secure Boot keys** を選択し、次に **Enable Secure Boot now?** を確認して、ウィザードの再起動手順に従う。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルに再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行にリストされた各パスに `sudo sbctl remove-file <path>` を使う。エラーがカーネルを名指ししている場合は、`sudo pacman -S linux-omarchy` で再インストールする。ローダーを名指ししている場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行する。次に `sudo omarchy boot rebuild` を実行する。Omarchy のファイルに `sbctl sign` を使わないこと。 |
| ファクトリリセットまたはスナップショットの復元が実行を拒否する | まず [Secure Boot をオフにする](#turn-off-secure-boot)。 |
