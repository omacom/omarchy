# セキュリティ

Omarchy はセキュリティを極めて真剣に考えている。これは _Real Work_ を _Real World_ で行うために使えるオペレーティングシステムを目指したもので、ノートパソコンを失ってもセキュリティ上の緊急事態にならないようにするためだ。箱から出してすぐ、何も設定しなくても次のようになっている:

- **現在の Omarchy ISO はシステムとファイルを暗号化する。** これは標準的な Linux ディスク暗号化である LUKS を使う。コンピュータを紛失したり盗まれたりしても、ディスクパスワードがファイルを守る。古いインストールでは暗号化なしでセットアップされている場合がある。
- **ファイアウォールが有効になっている。** すべての受信トラフィックは、家庭内ネットワークに必要なわずかなものを除いてブロックされる。[ファイアウォール](#the-firewall) を参照。
- **セキュリティ修正が速く届く。** Omarchy のベースである Arch はローリングディストリビューションなので、脆弱性への修正はパッケージ化され次第利用できる。`omarchy update` を実行すれば手に入る。
- **ソフトウェアは短いリストの提供元からのみ入手する。** [ソフトウェアの入手元](#where-your-software-comes-from) を参照。

この章の残りは、変更できる内容についてだ: パスワード、いつマシンがパスワードを求めるか、マシンを引き渡す方法、そして Secure Boot。指紋認証と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md) を参照。

## パスワードの変更

暗号化されたインストールには2つのパスワードがある: 1つは起動時にドライブのロックを解除し、もう1つはログインと `sudo` 用だ。セットアップでは両方を同じにし、Omarchy メニュー (`Super + Space`) の _Update > Password_ で両方をまとめて変更できるため、同じ状態が保たれる。現在のドライブのパスワード、次に新しいパスワードを尋ね、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定する。

- ドライブ暗号化がないマシンでは、ログインパスワードだけを変更する。
- 変更が中断されたら、_Update > Password_ をもう一度実行する。現在ドライブのロックを解除するパスワードを尋ね、変更を完了し、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行する。

## パスワードなしの sudo

`sudo` に尋ねられるのを止めたいときがある。最も多いのは、AI エージェントに長時間のシステム作業を任せているときだ。_Setup > Security > Passwordless Sudo_ でこれを有効にでき、再起動後も、オフにするまで有効なままになる。警告アイコンは、ほとんどのテーマでは赤く、ずっとトップバーの他のインジケーターの横に表示される。それをクリックするか、コマンドをもう一度実行すると、パスワードなしの sudo をオフにできる。ターミナルからは `omarchy security passwordless sudo` だ。

コマンドが認証エラーやクリーンアップエラーを報告したら、再試行する前に解決すること: エラーが出ても、パスワードなしの sudo がオフになったわけではない。

この点は冷静に見てほしい: 有効な間は、自分のユーザーとして実行されるものはすべて、尋ねられることなく root として何でもできる。それがまさに目的であり、同時にまさにリスクでもある。

## ディスクロック

TPM 2.0 セキュリティチップを搭載したコンピュータでは、_Setup > Security > Disk Lock_ によって暗号化されたディスクがこのコンピュータに結び付けられる。起動時に同じディスクパスワードを入力する点は変わらないが、それはチップと組み合わさって初めて機能するため、ディスクを取り出したりコピーしたりした人物は、パスワードだけでは開けない。新規インストールでは通常、コンピュータが対応していれば自動で有効になるが、自分で用意した暗号化ディスクでは無効のままになる。

有効にすると、ディスクにまだリカバリキーがない場合はリカバリキーが得られる。パスワードマネージャーに保存すること: チップがリセットされたり交換されたりした場合に、ディスクを開ける。オフにするにはもう一度 Disk Lock を選び、ディスクを別のコンピュータに移す前やマザーボードを交換する前にはそうすべきだ。ターミナルでは `omarchy security tpm` が同じことをする。

## パスワードなしのログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもある: リモートマシン、家庭用サーバー、エージェントに任せたマシンだ。_Setup > Security > Passwordless Login_ は、ドライブのロックを解除するキーをブートイメージに入れるため、マシンはデスクトップまでまっすぐ起動する。スリープやアイドル画面からの復帰でもパスワードは求められなくなるため、尋ねられるのは自分で画面をロックしたときだけになる。トップバーの警告アイコンをクリックするか、もう一度実行してオフにするまで有効なままになり、オフにするとキーがディスクから削除される。

有効な間は、暗号化はそのマシンを持ち去る人物からマシンを守らなくなる: キーが一緒に付いてくるからだ。必要な間だけ有効にすること。(そうしたマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md) を参照。)

## SSH キー

2016年以降のほとんどのノートパソコンに内蔵されているセキュリティチップである TPM を搭載したすべてのコンピュータは、そのチップに結び付けられた独自の SSH キーを持てる。秘密のものがコンピュータ間でコピーされることは決してなく、ノートパソコンを失ってもキーを1つ削除するだけで済む。このコンピュータの公開鍵を見るには `omarchy security ssh key` を実行する。初回はキーが作成される。

このキーはパスフレーズもプロンプトもなしで機能し、そのファイルは他のどのマシンでも役に立たないため、コピーして持ち出し、別の場所で使うことはできない。このコンピュータ上で自分のユーザーとして実行されるプログラムは、実行中にそれを使える。TPM キーは Ed25519 ではなく ECDSA で、GitHub と OpenSSH の両方が受け入れる。

Apple Silicon Mac のような TPM のないコンピュータには、Omarchy からキーは得られない。パスフレーズ付きのものを自分で用意すること。

コンピュータ間でキーを使うには、`gh auth login` でサインインして、SSH メニューに Publish と Revoke を表示させる。

1. 各コンピュータで _Setup > Security > SSH > Publish Key to GitHub_ を選ぶか、`omarchy security ssh publish` を実行する。キーがまだなければ作成し、コピーし、GitHub のキー追加ページを開く。コンピュータの名前をタイトルにして、見分けられるようにすること。それにより SSH 経由で `git push` もできるようになる。
2. ログインしたいコンピュータで、_Setup > Security > SSH > Allow Logins_ を選び、GitHub からキーを取得することを選ぶ。
3. コンピュータを追加または引退させるときは、ログインするコンピュータで _Setup > Security > SSH > Sync Keys from GitHub_ を選ぶ (または `omarchy security ssh sync` を実行する)。それ以降に公開されたキーを追加し、GitHub から削除したキーを除去する。手作業で追加したキーはそのまま残される。各アカウントは GitHub アカウント ID に固定されるため、誰かがあなたのユーザー名を乗っ取っても、同期はその人物のキーを入れるのではなく拒否する。自分のアカウント名を変更した後は、新しい名前で同期すること。

コンピュータを引退させるか、失ったコンピュータを遮断するには、_Setup > Security > SSH > Revoke Key on GitHub_ を選ぶ (または `omarchy security ssh revoke` を実行する)。GitHub のあなたのキーのページを開き、このコンピュータのフィンガープリントを表示するので、適切なものを削除でき、その後ステップ3のように同期する。GitHub アカウントの最後のキーを削除すると、同期は締め出されることを避けるために拒否するので、`~/.ssh/authorized_keys` からその `github:` 行を手作業で削除すること。

同期されたアカウントのすべてのキーがすでにローカルの SSH 制限を持っている場合、同期はその GitHub アカウント ID を `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録する。そのコメントを削除すると、制限付きキーを保持したまま同期を停止できる。

GitHub は1年間使われていないキーを削除する。他のコンピュータへのログインにしか使われないコンピュータはそのようにして外れ、次の同期でそのアクセスが除去される。

## SSH エージェント

TPM を搭載したコンピュータでは、Omarchy は箱から出してすぐ SSH エージェントを実行する: このコンピュータのキーを保持する TPM エージェントだ。`ssh-add` で追加する他のキーはその背後にある OpenSSH 独自のエージェントへ行き、1つのエージェントで両方を扱い、キーのパスフレーズはログインごとに一度入力すれば済む。

以前に古い gcr エージェントをセットアップしていた場合、Omarchy はそのままにしている。移行するには _Setup > Security > SSH > Switch to TPM_ を選び、ログアウトして再ログインする。このコンピュータのキーが作成され、`~/.ssh/config` が ssh を gcr に送っている場合は、その行を TPM エージェントに向けるよう変更し、古いファイルを `~/.ssh/config.bak` として保持する。gcr がキーリングからロック解除していたキーを解放するには、ログインごとに `ssh-add path/to/private-key` を実行する。

SSH に 1Password を使う場合、`~/.ssh/config` の `IdentityAgent` 行が ssh をこのコンピュータのキーを経由せずに送り、`omarchy security ssh key` がその旨を表示する。その行を削除すれば TPM キーを使えるし、両方を保持することもできる: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` に、TPM エージェントが 1Password のキーにも到達できるようにする方法が示されている。

## ファイアウォール

ファイアウォールはデフォルトで有効で、すべての受信トラフィックをブロックするが、いくつかの例外がある:

| 受信を許可するもの | 理由 |
| --- | --- |
| ポート 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (ポート 5353) | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにする。そこではコンピュータの名前も通知される。 |
| Ping、DHCP、UPnP discovery | ルーターからアドレスを取得することなど、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス (172.17.0.1)、つまりコンピュータ独自のリゾルバーでのみ、Docker がコンテナに与えるプライベートアドレス範囲から受け入れる |

開いていると思いがちな次の2つもロックダウンされている:

- **SSH はオフ** で、_Setup > Security > SSH > Allow Logins_ で有効にするまでそうだ。これにより SSH キーが承認され、パスワードログインがオフになり、その後でのみポート22が開く (ブルートフォースに対してレート制限付き)。同じメニューの _Stop Logins_ で再びオフになる。
- **Docker がうっかりポートを世界に開くことはない。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使って、コンテナが公開されないようにする。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 独自の core/extra/multilib リポジトリ (ARM マシンでは Arch Linux ARM のもの) と独自の Omarchy Package Repository からのパッケージのみに依存する。内蔵のブラウザとエディタのインストーラーもこれらのリポジトリを使う。_Install > AUR_ を使えば AUR からソフトウェアをインストールすることもできる。

Omarchy の配布インフラ (ISO、Omarchy パッケージ、Arch ミラー) は Cloudflare の CDN 上にホストされ、その DDoS 保護の背後にあるため、利用可能性が保たれる。すべてに署名されており、[署名キー](#signing-keys) を参照。

## すでに使ったマシンの引き渡し

マシンを他人に引き渡す場合、再インストールする必要はない。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められればドライブ暗号化パスワードを入力し、再起動する。

これにより、すべてのユーザーアカウントと `/home` のすべてが消去され、インストール以来行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティが消去される: ネットワーク接続、ホストキー、そのすべてだ。再び起動するのは初回ブート時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、それにより暗号化されている場合はドライブのロックも解除される。

事前に知っておくべきことが3つある:

- これはインストーラーが取るベースライン [スナップショット](48-system-snapshots.md) を復元することで機能するため、Omarchy ISO からインストールされたマシンでのみ利用できる。
- ファクトリーリセットはセキュアイレースではない。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは再暗号化せずにパスワードを変更する。データが機密だった場合は、再インストールしてマシンを引き渡す前に、ドライブメーカーのセキュアイレース手順を使うこと。
- Secure Boot を有効にしていた場合は、リセット前に[オフにする](#turn-off-secure-boot)こと。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るため、次の所有者は Secure Boot を最初からセットアップする。

## 署名キー

すべての Omarchy ISO とパッケージに署名されているため、ダウンロードしたものが Omarchy が公開したものかを確認できる。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ ([openpgp.org で検証](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更がマシンに届く方法でもある。

任意の ISO リリースの署名は、その URL に `.sig` を追加すると見つけられる。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` だ。中国版の ISO は代わりに `omarchy-cn` で始まる。例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` だ。

## Secure Boot

Secure Boot により、コンピュータはブートローダー (Omarchy を起動する小さなプログラム) とカーネルが起動前に署名されていることを確認するため、改ざんされたものがブート時に読み込まれることはない。日常的な使用には必要ないが、[Fortnite](23-gaming.md#fortnite) のようないくつかのゲームには必要だ。

これはほとんどの Intel および AMD PC で機能し、TPM 2.0、ARM SMMU、署名された ARM64 カーネル (`linux-omarchy-efi-signed`、対応する Snapdragon ノートパソコンなど) を備えた UEFI ARM64 マシンでも機能する。Mac、Raspberry Pi、Steam Deck、TPM 2.0 や UEFI Secure Boot キー管理のない ARM マシンでは利用できない。

セットアップする最も簡単な方法は、Omarchy メニュー (`Super + Space`) の _Setup > Security > Secure Boot_ で、セットアップを案内し、再起動ごとに再び開く。そのメニュー項目がない場合は、このインストールでは Secure Boot は利用できない。以下のステップは同じことを手作業で行うものだ。MSI ボードでは、[Secure Boot を有効にする](#turn-on-secure-boot) のステップ4にあるファームウェアプリセットも確認すること。

いくつかのステップは UEFI 設定、かつて BIOS と呼ばれたファームウェアセットアップ画面で行われる。`systemctl reboot --firmware-setup` を実行すると、直接そこへ再起動する。

### 始める前に

諦めるものを把握すること:

- Secure Boot が有効な間はハイバネーションが機能しない。
- 一部の古いスナップショットは復元できない。

次に、次の各項目を確認すること:

- **BitLocker 付きの Windows があるか?** UEFI 設定で何か変更する前に、[BitLocker を一時停止](#windows-and-bitlocker)すること。
- **最新の状態か?** `omarchy update` を実行し、求められれば再起動する。
- **TPM 2.0 と IOMMU が有効か?** UEFI 設定で、コンピュータのセキュリティチップである **TPM 2.0** (Intel PTT または AMD fTPM と呼ばれることが多い) と、デバイスがメモリ内で到達できる範囲を制限する **IOMMU** (Intel VT-d または AMD-Vi) を有効にする。
- **Secure Boot キーをクリアできるか?** UEFI 設定でできなければならない。一部のノートパソコン、例えば多くの Razer Blades はできず、まだ Secure Boot を使えない。
- **MBR ディスクでまだ Limine を使っているか?** Omarchy が Secure Boot のために systemd-boot に切り替える前に、EFI システムパーティションを持つディスクは GPT を使わなければならない。切り替えは MBR (`dos`) を見つけた場合、変更を加える前に停止する。
- **どのブートローダーか?** `omarchy boot backend` を実行する。`limine` と表示されたら、以下のステップではなくメニューを使わなければならない。なぜなら、まずコンピュータを Secure Boot が必要とするブートローダーである systemd-boot に移行するからだ。これには2回の再起動が必要で、取り消せない。この移行により古いスナップショットが削除され、Windows がブートメニューから消える場合があるため、始める前にコンピュータ独自のブートメニューで Windows を起動できることを確認すること。

### Secure Boot を有効にする

1. コンピュータの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も表示されなければ、準備完了だ。問題が報告されたら、修正し ([トラブルシューティング](#troubleshooting) を参照)、チェックをもう一度実行する。

2. すでに Omarchy Secure Boot をセットアップしてそのキーを保持しているか、`sbctl` でキーを管理している場合は、ステップ3へ進む。他のカスタム Secure Boot キーに依存している場合は、ここで止まり、そのキーを管理する人に確認すること。それらを変更すると、別のオペレーティングシステムが起動しなくなる場合がある。そうでない場合は、`systemctl reboot --firmware-setup` で UEFI 設定へ再起動し、以下の自分のファームウェア向けのステップに従って Setup Mode に入る。最終的な変更を保存し、Omarchy を起動する。

3. Omarchy に戻ったら、Secure Boot キーを登録する:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で UEFI 設定へ直接再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定する。**Clear All Secure Boot Keys** の直後の初回ブートでは、HP ファームウェアが新しく登録されたキーを一度消去する場合がある (UEFI に直接入った場合でも)。UEFI にまだ **Platform Key: Not Enrolled** と表示されていたら、保存せずに終了し、もう一度登録し直し、その後 UEFI で **Secure Boot** を有効にする。他のモデルでは、通常通り再起動する。

4. ほとんどのコンピュータでは、この後に Secure Boot が自動で有効になる。そうならない場合は、UEFI 設定で有効にする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。

   MSI ボードでは、UEFI 設定に **Secure Boot Preset** オプションがある場合、Secure Boot が自動で有効になった場合でも、**Maximum Security** に設定されていることを確認する。一時停止していた場合は、BitLocker を再開する前にこれを行うこと。**Hardware/OS Compatibility** プリセットは、署名チェックに失敗するブートコンポーネントを許可する場合がある。

5. 機能しているか確認する。すべての行が `PASS` と表示されるはずだ:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止していた場合は、Windows を起動して[再び有効にする](#windows-and-bitlocker)。

### Secure Boot キーのクリア

自分のファームウェア向けのステップを使って Setup Mode に入る。他のブランドでは、**すべて** の Secure Boot キーをクリアするオプションを選ぶ。**Restore Factory Keys** は、それらのステップで求められる場合にのみ選ぶ。**Reset All Keys** と **Reset BIOS Defaults** は避けること。メニュー名はモデルによって異なるため、オプションが見つからない場合はコンピュータのマニュアルを確認すること。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** を有効にし、次に **Delete All Keys** を選ぶ。Custom Mode は有効のままにする。InsydeH2O の _Security_ メニューがあるモデル (XPS 13 DX13260 など) では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を有効にし、**Delete all Keys** を **YES** に設定する。再起動時に表示される確認コードがあれば受け入れる。[トラブルシューティング](#troubleshooting) を参照。その後デスクトップでグラフィックスカードがある状態で起動時に画面が黒いままになる場合は、モニターをマザーボードに接続する。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされない。 |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を選ぶ。 |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_ を選ぶ。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_ を選ぶ。**Reset without saving** を提案されたら、いいえと答える。 |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を選ぶ。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (OmniBook では _Boot Options_): **Clear All Secure Boot Keys** を選び、再起動時に確認する。 |
| **Framework** | _Security > Secure Boot > PK Options_: **Platform Key (PK)** のみを削除する。PK を削除する間、**Enforce Secure Boot** はそのままにする。**Erase all Secure Boot Settings** は避けること。影響を受けるファームウェアでは Secure Boot の状態が Linux から見えなくなる場合がある。すでにキーを消去してしまった場合は、**Enforce Secure Boot** をオフにし、**Restore Secure Boot to Factory Settings** を選び、保存して Omarchy を一度起動する。ファームウェアに戻って PK を削除し、Omarchy がキーを登録するまで **Enforce Secure Boot** はオフのままにする。登録と再起動の後、Secure Boot がオフのままなら、UEFI で **Enforce Secure Boot** を再びオンにする。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、ブートセットアップが変更されるとリカバリキーを要求する場合がある。そのため、Windows と BitLocker も使う場合は、Secure Boot をセットアップする間は一時停止すること。(ここでは一時停止で十分だ。Windows の横に Omarchy をインストールするのは別で、その場合は BitLocker を[完全にオフにする](04-dual-boot-install.md#bitlocker)必要がある。)

まず、48桁のリカバリキーをこのコンピュータ以外の場所に保存する。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、次を実行する:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再び有効にする準備ができたら、コンピュータ独自のブートメニューから Windows を起動し、管理者ターミナルで次を実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. Windows と BitLocker を使う場合は、まず[一時停止](#windows-and-bitlocker)する。
2. `systemctl reboot --firmware-setup` で UEFI 設定へ再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchy に戻ったら、次を実行する:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止していた場合は、Windows を起動して[再び有効にする](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックが DKMS モジュールに言及する | DKMS モジュールはコンピュータが自分でビルドしたドライバーで、Secure Boot はそれらを読み込めない。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` に残ったフォルダーを削除するか、Omarchy の署名済みバージョンに置き換える。例えば `nvidia-open-dkms` に対して `linux-omarchy-nvidia-open` だ。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行する。署名済みドライバーには `linux-omarchy` が唯一のカーネルで、アップデートから保留されていない必要がある。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0** (Intel PTT または AMD fTPM) を有効にする。PCR バンク設定がある場合は、**SHA-256** を選ぶ。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** を有効にする。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行し、再起動する。 |
| 登録中の `immutable` キーエラー | 既存のファームウェアキーが登録を妨げている場合がある。新しいキーでセットアップする場合は、[自分のファームウェア向けの手順](#clearing-secure-boot-keys) に従って Setup Mode に入る。 |
| セットアップがキーをクリアするよう繰り返し求めるか、UEFI が **Audit Mode** しか提供しない | 影響を受ける Dell ファームウェアでは、すべての Secure Boot キーをクリアし、UEFI で **Audit Mode** を選ぶ。XPS 13 DX13260 の InsydeH2O ファームウェア (_Security_ タブ) では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れる。ファームウェアが Audit Mode の間は Secure Boot の強制はオフのままになる。Omarchy を起動し、_Setup > Security > Secure Boot_ を開く。提案されたら **Re-enroll Secure Boot keys** を選び、次に **Enable Secure Boot now?** を確認し、ウィザードの再起動指示に従う。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** を有効にする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルに再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使う。エラーがカーネルを指す場合は、`sudo pacman -S linux-omarchy` で再インストールする。ローダーを指す場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行する。次に `sudo omarchy boot rebuild` を実行する。Omarchy のファイルには `sbctl sign` を使わないこと。 |
| ファクトリーリセットやスナップショット復元が実行を拒否する | まず [Secure Boot をオフにする](#turn-off-secure-boot)こと。 |
