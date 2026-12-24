# セキュリティ

Omarchy はセキュリティを極めて真剣に考えている。これは _本物の仕事_ を _現実の世界_ で行うためのオペレーティングシステムであることを意図したもので、ノートパソコンを紛失してもセキュリティ上の緊急事態にはならないようにしている。箱から出してすぐ使え、自分で何も設定しなくても次のようになっている：

- **現在の Omarchy ISO はシステムとファイルを暗号化する。** 標準的な Linux ディスク暗号化である LUKS を使う。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを守る。古いインストールでは、暗号化なしでセットアップされた場合がある。
- **ファイアウォールが有効になっている。** 家庭内ネットワークに必要なわずかなものを除き、すべての受信トラフィックをブロックする。[ファイアウォール](#the-firewall) を参照。
- **セキュリティ修正がすぐに届く。** Omarchy のベースであるディストリビューション Arch はローリングディストリビューションなので、脆弱性への修正はパッケージ化され次第利用できる。`omarchy update` を実行すれば手に入る。
- **ソフトウェアの入手先は短いリストに限られている。** [ソフトウェアの入手元](#where-your-software-comes-from) を参照。

この章の残りは、変更できるものについてだ：パスワード、マシンがパスワードを求めるタイミング、マシンを譲り渡す方法、そして Secure Boot だ。指紋認証と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md) を参照。

## パスワードの変更

暗号化されたインストールには2つのパスワードがある：1つは起動時にドライブのロックを解除するもの、もう1つはログインと `sudo` 用だ。セットアップでは両方を同じにし、Omarchy メニュー（`Super + Space`）の _Update > Password_ で両方をまとめて変更するので、同じままに保てる。現在のドライブパスワード、次に新しいパスワードを求め、ドライブのパスワードを変更してから、それに合わせてログインパスワードを設定する。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更する。
- 変更が中断されたら、_Update > Password_ をもう一度実行する。現在ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行する。

## パスワードレス sudo

`sudo` にパスワードを聞かれるのをやめさせたい場合がある。最も多いのは、AI エージェントに長時間のシステム作業を任せているときだ。_Setup > Security > Passwordless Sudo_ でそれを有効にすると、オフにするまで、再起動をまたいでも有効なままになる。その間ずっと、トップバーの他のインジケーターの横に赤い警告アイコンが表示される。それをクリックするか、コマンドをもう一度実行すれば、パスワードレス sudo をオフにできる。ターミナルからは `omarchy security passwordless sudo` だ。

コマンドが認可エラーやクリーンアップエラーを報告した場合は、再試行する前に解決すること：エラーが出たからといって、パスワードレス sudo がオフになったわけではない。

これについては冷静に見ておくこと：有効な間は、自分のユーザーとして実行されるものなら何でも、聞かれることなく root として何でもできる。それがこの機能の目的そのものであり、リスクそのものでもある。

## ディスクロック

TPM 2.0 セキュリティチップを搭載したコンピューターでは、_Setup > Security > Disk Lock_ によって暗号化ディスクをこのコンピューターに結びつける。起動時には同じディスクパスワードを入力するが、それはチップと一緒でなければ機能しないので、ディスクを取り出したりコピーしたりした人物がパスワードだけで開くことはできない。新規インストールでは通常、コンピューターが対応していれば自動で有効になるが、自分で用意した暗号化ディスクではオフのままになる。

有効にすると、ディスクにすでにリカバリーキーがない限り、リカバリーキーが渡される。パスワードマネージャーに保存しておくこと：チップがリセットされたり交換されたりした場合に、それでディスクを開ける。オフにするには Disk Lock をもう一度選ぶ。ディスクを別のコンピューターに移す前やマザーボードを交換する前にはオフにすべきだ。ターミナルでは `omarchy security tpm` が同じことをする。

## パスワードレスログイン

ディスクパスワードを入力する人がそばにいなくても起動しなければならないマシンがある：リモートマシン、ホームサーバー、エージェントに任せたマシンだ。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れるので、マシンはデスクトップまでまっすぐ起動する。スリープから復帰したときもパスワードを求めなくなる。トップバーに赤い警告アイコンが表示されたまま有効になり、そのアイコンをクリックするか、もう一度実行してオフにするまで続く。オフにするとキーはディスクから削除される。

有効な間は、そのマシンを手に入れた人物に対して暗号化はもう守ってくれない：キーがマシンと一緒に付いてくるからだ。必要な間だけ有効にすること。（そうしたマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md) を参照。）

## SSH キー

2016年以降のほとんどのノートパソコンに組み込まれているセキュリティチップである TPM を搭載したコンピューターはすべて、そのチップに結びついた独自の SSH キーを持つことができる。秘密のものがコンピューター間でコピーされることは決してなく、ノートパソコンを紛失したらキーを1つ削除すればよい。このコンピューターの公開鍵を見るには `omarchy security ssh key` を実行する。初めてのときはキーが作成される。

このキーはパスフレーズもプロンプトもなしで機能し、そのファイルは他のどのマシンでも役に立たないので、コピーして持ち出して他で使うことはできない。このコンピューター上で自分のユーザーとして実行されるプログラムは、実行中はそれでも使える。TPM キーは Ed25519 ではなく ECDSA で、GitHub と OpenSSH の両方が受け付ける。

Apple Silicon Mac のような TPM のないコンピューターには、Omarchy からキーは渡されない。パスフレーズ付きで自分のものを持ち込むこと。

コンピューター間でキーを使うには、`gh auth login` でサインインして SSH メニューに Publish と Revoke を表示させる。

1. 各コンピューターで _Setup > Security > SSH > Publish SSH Key to GitHub_ を選ぶか、`omarchy security ssh publish` を実行する。キーがまだなければ作成し、コピーして、GitHub のキー追加ページを開く。コンピューターの名前をタイトルにするので、見分けがつく。これで SSH 経由で `git push` もできるようになる。
2. ログインしたいコンピューターで _Setup > Security > SSH > Allow SSH Logins_ を選び、GitHub からキーを取得することを選択する。
3. コンピューターを追加したり引退させたりしたら、ログインする側のコンピューターで _Setup > Security > SSH > Sync SSH Keys from GitHub_ を選ぶ（または `omarchy security ssh sync` を実行する）。それ以降に公開されたキーを追加し、GitHub から削除したキーを削除する。手作業で追加したキーはそのまま残される。各アカウントはその GitHub アカウント ID に固定されているので、誰かがあなたのユーザー名を乗っ取っても、同期はその人物のキーを受け入れるのではなく拒否する。自分のアカウント名を変更した後は、新しい名前で同期すること。

コンピューターを引退させる場合や、紛失したコンピューターを切り離す場合は、_Setup > Security > SSH > Revoke SSH Key on GitHub_ を選ぶ（または `omarchy security ssh revoke` を実行する）。GitHub のあなたのキーのページを開き、このコンピューターのフィンガープリントを表示するので、正しいものを削除でき、その後ステップ3のように同期する。GitHub アカウントの最後のキーを削除すると、同期は締め出されることを避けるために拒否するので、`~/.ssh/authorized_keys` からその `github:` 行を手作業で削除すること。

同期されたアカウントのすべてのキーにすでにローカル SSH 制限がある場合、同期はその GitHub アカウント ID を `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録する。制限付きキーを保持したまま同期を停止するには、そのコメントを削除すること。

GitHub は、1年間 GitHub で使われていないキーを削除する。他のコンピューターにログインするためだけに使われるコンピューターはそうやって外れ、次の同期でそのアクセスが削除される。

## SSH エージェント

TPM を搭載したコンピューターでは、Omarchy はデフォルトで SSH エージェントを実行する：このコンピューターのキーを保持する TPM エージェントだ。`ssh-add` で追加した他のキーは、その背後にある OpenSSH 自身のエージェントに渡されるので、1つのエージェントで両方を処理し、キーのパスフレーズはログインごとに1回入力するだけだ。

以前に古い gcr エージェントをセットアップしていた場合、Omarchy はそれをそのままにしている。移行するには _Setup > Security > SSH > Switch SSH to TPM_ を選び、ログアウトして再度ログインする。このコンピューターのキーが作成され、`~/.ssh/config` が ssh を gcr に送っている場合は、その行を TPM エージェントに向けるよう変更し、古いファイルを `~/.ssh/config.bak` として保持する。gcr がキーリングからロックを解除していたキーを解除するには、ログインのたびに `ssh-add path/to/private-key` を実行すること。

SSH に 1Password を使う場合、`~/.ssh/config` の `IdentityAgent` 行が ssh をこのコンピューターのキーを素通りさせるので、`omarchy security ssh key` がそう知らせる。TPM キーを使うにはその行を削除するか、両方を保持すること：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` に、TPM エージェントが 1Password のキーにも到達できるようにする方法が示されている。

## ファイアウォール

ファイアウォールはデフォルトで有効で、すべての受信トラフィックをブロックするが、いくつか例外がある：

| 許可される受信 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (port 5353) | プリンターやネットワーク上の他のデバイスが互いを見つけられるようにする。そこにコンピューターの名前も通知する。 |
| Ping、DHCP、UPnP discovery | ルーターからアドレスを取得することも含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker がコンテナに与えるプライベートアドレス範囲から、コンピューター自身のリゾルバーである Docker ブリッジアドレス (172.17.0.1) でのみ受け付ける |

開いていると思いがちな次の2つもロックダウンされている：

- **SSH はオフ** で、_Setup > Security > SSH > Allow SSH Logins_ で有効にするまでそうだ。これにより SSH キーが認可され、パスワードログインがオフになり、その後でのみ port 22 が開かれる（ブルートフォースに対してレート制限付き）。同じメニューの _Stop SSH Logins_ で再びオフになる。
- **Docker がうっかりポートを世界に開くことはできない。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) のセットアップを使い、コンテナが公開されないようにしている。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 自身の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、自身の Omarchy Package Repository のパッケージだけに依存する。AUR からソフトウェアをインストールすることはできるが、ベースインストールはそうしない。サードパーティのブラウザーのような、ごく一部のオプションインストールだけが AUR から取得する。

Omarchy の配布インフラ（ISO、Omarchy パッケージ、Arch ミラー）は Cloudflare の CDN 上でホストされ、その DDoS 保護の背後にあるので、利用可能な状態が保たれる。すべてに署名されており、[署名キー](#signing-keys) を参照。

## 使用済みのマシンを譲り渡す

マシンを他の誰かに譲る場合、再インストールする必要はない。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力して、再起動する。

これにより、すべてのユーザーアカウントと `/home` のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティがクリアされる：ネットワーク接続、ホストキー、その他すべて。次に立ち上がるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力できる状態になっている。そのパスワードで、暗号化されている場合はドライブのロックも解除される。

先に知っておくべきことが3つある：

- これはインストーラーが取得したベースライン [スナップショット](48-system-snapshots.md) を復元することで機能するので、Omarchy ISO からインストールされたマシンでのみ利用できる。
- ファクトリーリセットはセキュアイレースではない。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは、そこにあったものを再暗号化することなくパスワードを変更する。データが機密性の高いものだった場合は、再インストールしてマシンを譲る前に、ドライブメーカーのセキュアイレース手順を使うこと。
- Secure Boot を有効にしていた場合は、リセット前に [オフにする](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るので、次の所有者は Secure Boot を最初からセットアップする。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものかどうかを確認できる。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ（[openpgp.org で検証](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更はこの経路でマシンに届く。

ISO リリースの署名は、その URL に `.sig` を追加すれば見つけられる。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` のように。中国版の ISO は代わりに `omarchy-cn` で始まり、例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` のようになる。

## Secure Boot

Secure Boot により、コンピューターはブートローダー（Omarchy を起動する小さなプログラム）とカーネルを起動する前に、それらが署名されていることを確認するので、改ざんされたものが起動時に読み込まれることはない。日常的な使用には必要ないが、[Fortnite](23-gaming.md#fortnite) のような一部のゲームには必要だ。

ほとんどの Intel および AMD PC で機能し、TPM 2.0、ARM SMMU、署名された ARM64 カーネル（`linux-omarchy-efi-signed`、対応 Snapdragon ノートパソコンなど）を備えた UEFI ARM64 マシンでも機能する。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、または TPM 2.0 や UEFI Secure Boot キー管理のない ARM マシンでは利用できない。ZBook には Secure Boot と競合するスリープの回避策が必要だ。

最も簡単なセットアップ方法は Omarchy メニュー（`Super + Space`）の _Setup > Security > Secure Boot_ で、セットアップを案内し、再起動のたびに再び開く。そのメニュー項目がない場合、 Secure Boot はこのインストールでは利用できない。以下の手順は、同じことを手作業で行うものだ。MSI ボードでは、[Secure Boot をオンにする](#turn-on-secure-boot) のステップ4にあるファームウェアプリセットも確認すること。

いくつかの手順は UEFI 設定、かつて BIOS と呼ばれていたファームウェアセットアップ画面で行う。`systemctl reboot --firmware-setup` で直接そこへ再起動できる。

### 始める前に

諦めることになるものを知っておくこと：

- Secure Boot が有効な間は、ハイバネーションは機能しない。
- 一部の古いスナップショットは復元できない。

次に、次の各項目を確認すること：

- **BitLocker 付きの Windows があるか？** UEFI 設定で何かを変更する前に、[BitLocker を一時停止する](#windows-and-bitlocker)。
- **最新の状態か？** `omarchy update` を実行し、求められたら再起動する。
- **TPM 2.0 と IOMMU が有効か？** UEFI 設定で、コンピューターのセキュリティチップである **TPM 2.0**（Intel PTT や AMD fTPM と呼ばれることが多い）と、デバイスがメモリ内で到達できる範囲を区切る **IOMMU**（Intel VT-d または AMD-Vi）を有効にする。
- **Secure Boot キーをクリアできるか？** UEFI 設定でできなければならない。一部のノートパソコン、例えば多くの Razer Blades はできず、まだ Secure Boot を使えない。
- **MBR ディスクでまだ Limine を使っているか？** Omarchy が Secure Boot のために systemd-boot に切り替える前に、EFI システムパーティションのあるディスクは GPT を使わなければならない。切り替えでは、MBR（`dos`）が見つかった場合、変更を加える前に停止する。
- **どのブートローダーか？** `omarchy boot backend` を実行する。`limine` と表示されたら、以下の手順ではなくメニューを使わなければならない。最初にコンピューターを Secure Boot が必要とするブートローダーである systemd-boot に移行するからだ。これには2回の再起動が必要で、元に戻すことはできない。移行すると古いスナップショットが削除され、Windows がブートメニューから消える場合があるので、始める前にコンピューター自体のブートメニューで Windows を起動できることを確認すること。

### Secure Boot をオンにする

1. コンピューターの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も表示されなければ、準備はできている。問題が報告されたら、修正し（[トラブルシューティング](#troubleshooting) を参照）、チェックをもう一度実行する。

2. すでに Omarchy Secure Boot をセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、ステップ3へ進む。他のカスタム Secure Boot キーに依存している場合は、ここで停止し、それらのキーを管理している人物に確認すること。それらをクリアすると、別のオペレーティングシステムが起動しなくなる場合がある。そうでない場合は、`systemctl reboot --firmware-setup` で UEFI 設定へ再起動し、下の表に示すようにすべての Secure Boot キーをクリアして、保存して終了する。

3. Omarchy に戻り、Secure Boot キーを登録する：

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で UEFI 設定へ直接再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定する。**Clear All Secure Boot Keys** の直後の初回起動では、HP ファームウェアが新たに登録されたキーを1回消去する場合がある（UEFI に直接入った場合でも）。UEFI にまだ **Platform Key: Not Enrolled** と表示されたら、保存せずに終了し、もう一度登録してから、UEFI で **Secure Boot** を有効にする。他のモデルでは通常どおり再起動する。

4. ほとんどのコンピューターはこれで Secure Boot を自動で有効にする。そうならない場合は、UEFI 設定で有効にする。ASUS ボードでは、**OS Type** を **Windows UEFI Mode** にも設定する。

   MSI ボードでは、UEFI 設定に **Secure Boot Preset** オプションがある場合、Secure Boot が自動で有効になった場合でも、**Maximum Security** に設定されていることを確認する。BitLocker を一時停止していた場合は、再開する前にこれを行う。**Hardware/OS Compatibility** プリセットでは、署名チェックに失敗するブートコンポーネントが許可される場合がある。

5. 機能しているか確認する。すべての行が `PASS` と表示されるはずだ：

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止していた場合は、Windows で起動して [再び有効にする](#windows-and-bitlocker)。

### Secure Boot キーのクリア

**すべて** のキーをクリアするオプションを選ぶこと。**Restore Factory Keys**、**Reset All Keys**、**Reset BIOS Defaults** は選ばないこと。メニュー名はモデルによって異なるので、見つからない場合はコンピューターのマニュアルを確認すること。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にし、次に **Delete All Keys** を選ぶ。Custom Mode はオンのままにしておく。InsydeH2O の _Security_ メニューがあるモデル（XPS 13 DX13260 など）では、**Secure Boot** を **Enabled** に設定し、**Select Secure Mode** を **Audit Mode** に設定し、_Expert Key Management_ で **Custom Mode** を有効にして **Delete all Keys** を **YES** に設定する；再起動時に表示される確認コードを受け入れる。[トラブルシューティング](#troubleshooting) を参照。その後、グラフィックカードを搭載したデスクトップで起動時に画面が真っ黒なままになる場合は、モニターをマザーボードに接続すること。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされない。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を選ぶ。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_ を選ぶ。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_ を選ぶ。**Reset without saving** を提案されたら、いいえと答える。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を選ぶ。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBook では _Boot Options_）：**Clear All Secure Boot Keys** を選び、再起動時に確認する。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにしておく。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、ブート構成が変わるとリカバリーキーを要求する場合がある。そのため、BitLocker 付きの Windows も使う場合は、Secure Boot のセットアップ中は一時停止しておく。（ここでは一時停止で十分だ。Windows の隣に Omarchy をインストールするのは話が別で、その場合は BitLocker を[完全にオフにする](04-dual-boot-install.md#bitlocker) 必要がある。）

まず、48桁のリカバリーキーをこのコンピューター以外の場所に保存する。次に、UEFI 設定を何か変更する前に、Windows で管理者としてターミナルを開き、次を実行する：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再び有効にする準備ができたら、コンピューター自体のブートメニューから Windows を起動し、管理者ターミナルでこれを実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. BitLocker 付きの Windows を使う場合は、まず [一時停止する](#windows-and-bitlocker)。
2. `systemctl reboot --firmware-setup` で UEFI 設定へ再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchy に戻って、次を実行する：

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止していた場合は、Windows で起動して [再び有効にする](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックで DKMS モジュールに言及される | DKMS モジュールはコンピューター自体がビルドしたドライバーで、Secure Boot はそれらを読み込めない。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` の残ったフォルダーを削除するか、Omarchy の署名済みバージョンに置き換える。例えば `nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` のように。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行する。署名済みドライバーには、`linux-omarchy` が唯一のカーネルで、アップデートから保留されていないことが必要だ。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）を有効にする。PCR バンク設定がある場合は、**SHA-256** を選ぶ。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** を有効にする。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行して再起動する。 |
| 登録時の `immutable` キーエラー | ファームウェアがキーを1つだけクリアした可能性がある。新しいキーでセットアップしている場合は、**すべて** の Secure Boot キーをクリアするオプションを使う。 |
| セットアップが何度もキーのクリアを求める、または UEFI が **Audit Mode** しか提供しない | 影響を受ける Dell ファームウェアでは、すべての Secure Boot キーをクリアし、UEFI で **Audit Mode** を選ぶ。XPS 13 DX13260 の InsydeH2O ファームウェア（_Security_ タブ）では、**Secure Boot** を **Enabled** に設定し、**Select Secure Mode** を **Audit Mode** に設定し、_Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れる。ファームウェアが Audit Mode の間は Secure Boot の強制はオフのままだ。Omarchy を起動し、_Setup > Security > Secure Boot_ を開く。提案されたら **Re-enroll Secure Boot keys** を選び、次に **Enable Secure Boot now?** を確認し、ウィザードの再起動指示に従う。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** を有効にする。ASUS ボードでは、**OS Type** を **Windows UEFI Mode** にも設定する。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルを再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列記された各パスに対して `sudo sbctl remove-file <path>` を使う。エラーがカーネルを指す場合は、`sudo pacman -S linux-omarchy` で再インストールする。ローダーを指す場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行する。次に `sudo omarchy boot rebuild` を実行する。Omarchy のファイルに対して `sbctl sign` は使わないこと。 |
| ファクトリーリセットやスナップショット復元が実行を拒否する | まず [Secure Boot をオフにする](#turn-off-secure-boot)。 |
