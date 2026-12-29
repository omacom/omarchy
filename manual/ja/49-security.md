# セキュリティ

Omarchy はセキュリティを極めて真剣に考えている。これは _Real Work_ を _Real World_ で行うために使えるオペレーティングシステムを目指したもので、ノートパソコンを失ってもセキュリティ上の緊急事態にはならない。箱から出してそのまま、何も設定しなくても、こうなっている:

- **現在の Omarchy ISO はシステムとファイルを暗号化する。** 標準的な Linux ディスク暗号化である LUKS を使う。コンピュータを紛失したり盗まれたりしても、ディスクのパスワードがファイルを守る。古いインストールでは暗号化なしでセットアップされている場合がある。
- **ファイアウォールが有効になっている。** 家庭内ネットワークに必要なわずかなものを除き、インバウンドトラフィックはすべてブロックされる。[ファイアウォール](#the-firewall) を参照すること。
- **セキュリティ修正が素早く届く。** Omarchy のベースである Arch はローリングリリースのディストリビューションなので、脆弱性に対する修正はパッケージ化され次第利用できる。`omarchy update` を実行すれば手に入る。
- **ソフトウェアは短いリストの入手元から来る。** [ソフトウェアの入手元](#where-your-software-comes-from) を参照すること。

この章の残りは、変更できることについてだ: パスワード、マシンがパスワードを求めるタイミング、マシンの譲り方、そして Secure Boot だ。指紋認証と FIDO2 ログインについては [ハードウェア認証](38-hardware-authentication.md) を参照すること。

## パスワードの変更

暗号化されたインストールにはパスワードが 2 つある: 1 つは起動時にドライブのロックを解除するもの、もう 1 つはログインと `sudo` 用だ。セットアップでは両方を同じにし、Omarchy メニュー (`Super + Space`) の _Update > Password_ は両方を一緒に変更するので、同じままになる。現在のドライブのパスワードを求められ、次に新しいパスワードを求められ、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定する。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更する。
- 変更が中断された場合は、_Update > Password_ をもう一度実行すること。現在ドライブのロックを解除するパスワードを求められ、変更を完了し、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行すること。

## パスワードなしの sudo

`sudo` に尋ねられるのをやめさせたい場合がある。最も多いのは、AI エージェントが長時間のシステム作業をあなたのために行っているときだ。_Setup > Security > Passwordless Sudo_ でそれを有効にでき、再起動後も含め、無効にするまで有効なままになる。警告アイコンは、ほとんどのテーマでは赤く、ずっとトップバーの他のインジケーターの横に表示される。それをクリックするか、コマンドをもう一度実行すると、パスワードなしの sudo が無効になる。ターミナルからは `omarchy security passwordless sudo` だ。

コマンドが認可エラーやクリーンアップエラーを報告した場合は、再試行する前に解決すること: エラーが出ても、パスワードなしの sudo が無効になったとは限らない。

この点ははっきり理解しておくこと: 有効な間は、あなたのユーザーとして実行されているものは何でも、尋ねられることなく root として何でもできる。それがまさに目的であり、まさにリスクでもある。

## ディスクロック

TPM 2.0 セキュリティチップを搭載したコンピュータでは、_Setup > Security > Disk Lock_ が暗号化ディスクをこのコンピュータに結びつける。起動時には同じディスクパスワードを入力するが、それはチップと組み合わせてのみ機能するので、誰かがディスクを取り出したりコピーしたりしても、パスワードだけでは開けない。新しいインストールでは通常、コンピュータが対応していれば自動で有効になるが、自分で用意した暗号化ディスクでは無効のままになる。

有効にすると、ディスクにまだない場合はリカバリキーが提供される。パスワードマネージャーに保存すること: チップがリセットされたり交換されたりした場合にディスクを開ける。有効にするにはもう一度 Disk Lock を選択し、ディスクを別のコンピュータに移す前やマザーボードを交換する前にはそうすべきだ。ターミナルでは `omarchy security tpm` が同じことをする。

## パスワードなしのログイン

ディスクのパスワードを入力する人が誰もいない状態で起動しなければならないマシンもある: リモートマシン、ホームサーバー、エージェントに任せたマシンだ。_Setup > Security > Passwordless Login_ はディスクのロックを解除するキーをブートイメージに入れるので、マシンはデスクトップまでまっすぐ起動する。スリープからの復帰でもパスワードを求められなくなる。トップバーの警告アイコンとともに有効なままになり、そのアイコンをクリックするか、もう一度実行して無効にすると、キーがディスクから削除される。

有効な間は、暗号化はそのマシンを手にする人からマシンを守らなくなる: キーが一緒に移動するからだ。必要な期間だけ有効にすること。(そうしたマシンのハンズオフインストールについては [unattended installs](06-unattended-installs.md) を参照すること。)

## SSH キー

TPM (2016 年以降のほとんどのノートパソコンに組み込まれているセキュリティチップ) を搭載したすべてのコンピュータは、そのチップに結びつけられた独自の SSH キーを持つことができる。秘密のものがコンピュータ間でコピーされることは決してなく、ノートパソコンを失ってもキーを 1 つ削除するだけだ。`omarchy security ssh key` を実行するとこのコンピュータの公開鍵が表示される。初回は作成される。

キーはパスフレーズやプロンプトなしで機能し、そのファイルは他のどのマシンでも役に立たないので、コピーして他で使うことはできない。このコンピュータ上であなたとして実行されているプログラムは、実行中にそれを使うことはできる。TPM キーは Ed25519 ではなく ECDSA で、GitHub と OpenSSH の両方が受け入れる。

Apple Silicon Mac のような TPM のないコンピュータは Omarchy からキーを得られない。パスフレーズ付きで自分で用意すること。

コンピュータ間でキーを使うには、`gh auth login` でサインインして SSH メニューに Publish と Revoke を表示させる。

1. 各コンピュータで _Setup > Security > SSH > Publish Key to GitHub_ を選択するか、`omarchy security ssh publish` を実行する。キーがまだなければ作成し、コピーして、GitHub のキー追加ページを開く。コンピュータの名前でタイトルを付けると、区別できる。それにより SSH 経由で `git push` もできるようになる。
2. ログインしたいコンピュータで、_Setup > Security > SSH > Allow Logins_ を選択し、GitHub からキーを取得することを選ぶ。
3. コンピュータを追加または引退させる場合は、ログインするコンピュータで _Setup > Security > SSH > Sync Keys from GitHub_ を選択する (または `omarchy security ssh sync` を実行する)。それ以降に公開されたキーを追加し、GitHub から削除したキーを削除する。手動で追加したキーはそのまま残される。各アカウントは GitHub アカウント ID に固定されているので、誰かがあなたのユーザー名を乗っ取っても、sync はそのキーを入れるのではなく拒否する。自分のアカウント名を変更した後は、新しい名前で sync すること。

コンピュータを引退させる場合や、紛失したコンピュータを遮断する場合は、_Setup > Security > SSH > Revoke Key on GitHub_ を選択する (または `omarchy security ssh revoke` を実行する)。GitHub のキー一覧ページを開き、このコンピュータのフィンガープリントを表示するので、正しいものを削除でき、次に手順 3 のように sync する。GitHub アカウントの最後のキーを削除すると、sync はあなたを締め出さないよう拒否するので、`~/.ssh/authorized_keys` からその `github:` 行を手動で削除すること。

sync されたアカウントのすべてのキーがすでにローカルで SSH 制限を持っている場合、sync はその GitHub アカウント ID を `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録する。そのコメントを削除すると、制限されたキーを保持したまま sync を停止できる。

GitHub は 1 年間使われていないキーを削除する。あなたの他のコンピュータへのログインしかしないコンピュータはそうして外れ、次の sync でそのアクセスが削除される。

## SSH エージェント

TPM を搭載したコンピュータでは、Omarchy は最初から SSH エージェントを実行する: このコンピュータのキーを保持する TPM エージェントだ。`ssh-add` で追加した他のキーは、その後ろにある OpenSSH 自身のエージェントに渡るので、1 つのエージェントが両方を扱い、キーのパスフレーズはログインごとに 1 回入力する。

以前に古い gcr エージェントをセットアップしていた場合、Omarchy はそれをそのままにした。_Setup > Security > SSH > Switch to TPM_ を選択して移行し、ログアウトして再びログインすること。このコンピュータのキーを作成し、`~/.ssh/config` が ssh を gcr に送っている場合は、その行を TPM エージェントに向け、古いファイルを `~/.ssh/config.bak` として保持する。gcr がキーリングからロックを解除していたキーを解放するには、ログインごとに `ssh-add path/to/private-key` を実行すること。

1Password を SSH に使う場合、`~/.ssh/config` の `IdentityAgent` 行が ssh をこのコンピュータのキーを迂回させ、`omarchy security ssh key` がそれを知らせる。その行を削除すれば TPM キーを使えるし、両方を保持することもできる: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` は TPM エージェントが 1Password のキーにも到達できるようにする方法を示している。

## ファイアウォール

ファイアウォールはデフォルトで有効で、わずかな例外を除き、すべてのインバウンドトラフィックをブロックする:

| 許可されるインバウンド | 理由 |
| --- | --- |
| ポート 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (ポート 5353) | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにする。そこにあなたのコンピュータ名もアナウンスされる。 |
| Ping、DHCP、UPnP discovery | ルーターからアドレスを取得することを含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス (172.17.0.1)、コンピュータ自身のリゾルバーでのみ受け入れられ、Docker がコンテナに与えるプライベートアドレス範囲からのみ |

開いていると思いがちなものがさらに 2 つロックダウンされている:

- **SSH は無効** で、_Setup > Security > SSH > Allow Logins_ 経由で有効にするまでそうだ。これにより SSH キーが認可され、パスワードログインが無効になり、その後でのみポート 22 が開かれる (ブルートフォースに対してレート制限付き)。同じメニューの _Stop Logins_ で再び無効になる。
- **Docker がうっかりポートを世界に開くことはできない。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) のセットアップを使い、コンテナが公開されないようにしている。

## ソフトウェアの入手元

デフォルトで、Omarchy は Arch 自身の core/extra/multilib リポジトリ (ARM マシンでは Arch Linux ARM の) と独自の Omarchy Package Repository のパッケージのみに依存する。AUR からソフトウェアをインストールすることはできるが、ベースインストールはそうしない。サードパーティ製ブラウザのような、わずかなオプションのインストールだけが AUR から取得する。

Omarchy の配布インフラ (ISO、Omarchy パッケージ、Arch ミラー) は Cloudflare の CDN 上にホストされ、その DDoS 対策の後ろにあるので、利用可能であり続ける。すべて署名されており、[署名キー](#signing-keys) を参照すること。

## すでに使ったマシンを譲る

マシンを他の誰かに譲る場合、再インストールする必要はない。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められればドライブ暗号化パスワードを入力して、再起動すること。

それにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティも消去される: ネットワーク接続、ホストキーなどすべてだ。起動してくるのは最初の起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、暗号化されていればドライブのロックも解除される。

まず知っておくべきことが 3 つある:

- インストーラーが取得するベースライン [snapshot](48-system-snapshots.md) を復元することで機能するので、Omarchy ISO からインストールされたマシンでのみ利用できる。
- ファクトリーリセットはセキュアイレースではない。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは再暗号化せずにパスワードを変更する。データが機密であった場合は、再インストールしてマシンを譲る前にドライブメーカーのセキュアイレース手順を使うこと。
- Secure Boot を有効にしていた場合は、リセット前に [無効にすること](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るので、次の所有者は Secure Boot を最初からセットアップする。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものか確認できる。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ ([openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更があなたのマシンに届く方法でもある。

任意の ISO リリースの署名は、その URL に `.sig` を追加することで見つけられる。例: `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。China エディションの ISO は代わりに `omarchy-cn` で始まる。例: `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Boot は、コンピュータがブートローダー (Omarchy を起動する小さなプログラム) とカーネルが署名されていることを起動前に確認するので、改ざんされたものは起動時に読み込めない。日常的な使用には必要ないが、[Fortnite](23-gaming.md#fortnite) のような一部のゲームには必要だ。

ほとんどの Intel および AMD PC、そして TPM 2.0、ARM SMMU、署名された ARM64 カーネル (`linux-omarchy-efi-signed`、対応する Snapdragon ノートパソコンなど) を備えた UEFI ARM64 マシンで機能する。Mac、Raspberry Pi、Steam Deck、そして TPM 2.0 または UEFI Secure Boot キー管理のない ARM マシンでは利用できない。

セットアップする最も簡単な方法は、Omarchy メニュー (`Super + Space`) の _Setup > Security > Secure Boot_ で、セットアップを案内し、再起動のたびに再び開く。そのメニュー項目がない場合、Secure Boot はこのインストールでは利用できない。以下の手順は、同じことを手動で行うものだ。MSI ボードでは、[Secure Boot を有効にする](#turn-on-secure-boot) の手順 4 のファームウェアプリセットも確認すること。

いくつかの手順は UEFI 設定、以前は BIOS と呼ばれたファームウェアセットアップ画面で行われる。`systemctl reboot --firmware-setup` は直接そこに再起動する。

### 始める前に

諦めるものを理解しておくこと:

- Secure Boot が有効な間はハイバネーションは機能しない。
- 一部の古いスナップショットは復元できない。

次に、以下をそれぞれ確認すること:

- **BitLocker 付きの Windows?** UEFI 設定で何かを変更する前に [BitLocker を一時停止すること](#windows-and-bitlocker)。
- **最新状態か?** `omarchy update` を実行し、求められれば再起動すること。
- **TPM 2.0 と IOMMU が有効か?** UEFI 設定で、コンピュータのセキュリティチップである **TPM 2.0** (Intel PTT または AMD fTPM と呼ばれることが多い) と、デバイスがメモリ内で到達できる範囲を隔てる **IOMMU** (Intel VT-d または AMD-Vi) を有効にすること。
- **Secure Boot キーを消去できるか?** UEFI 設定が許可しなければならない。一部のノートパソコン (多くの Razer Blade など) ではできず、まだ Secure Boot を使えない。
- **MBR ディスクでまだ Limine を使っているか?** Omarchy が Secure Boot のために systemd-boot に切り替える前に、EFI システムパーティションを保持するディスクは GPT を使わなければならない。MBR (`dos`) が見つかると、切り替えは変更を行う前に停止する。
- **どのブートローダーか?** `omarchy boot backend` を実行すること。`limine` と表示される場合は、以下の手順ではなくメニューを使わなければならない。まずコンピュータを Secure Boot が必要とするブートローダーである systemd-boot に移行するからだ。それには 2 回の再起動が必要で、元に戻せない。移行により古いスナップショットが削除され、Windows がブートメニューから消える場合があるので、開始前にコンピュータ自身のブートメニューで Windows を起動できることを確認すること。

### Secure Boot を有効にする

1. コンピュータの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も表示されなければ準備ができている。問題が報告された場合は、それを修正し ([トラブルシューティング](#troubleshooting) を参照) 再びチェックを実行すること。

2. Omarchy Secure Boot をすでにセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、手順 3 に進むこと。他のカスタム Secure Boot キーに依存している場合は、ここで停止し、それらのキーを管理している人に確認すること。それらを消去すると別のオペレーティングシステムが起動できなくなる場合がある。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下の表に示すようにすべての Secure Boot キーを消去して、保存して終了すること。

3. Omarchy に戻り、Secure Boot キーを登録する:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で直接 UEFI 設定に再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定すること。**Clear All Secure Boot Keys** の直後の最初の起動では、HP のファームウェアが新しく登録されたキーを一度消去する場合がある (直接 UEFI に入った場合でも); UEFI にまだ **Platform Key: Not Enrolled** と表示される場合は、保存せずに終了し、もう一度登録してから UEFI で **Secure Boot** を有効にすること。他のモデルでは通常通り再起動すること。

4. ほとんどのコンピュータはこの後、自動で Secure Boot を有効にする。あなたのコンピュータがそうしない場合は、UEFI 設定で有効にすること。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定すること。

   MSI ボードでは、UEFI 設定に **Secure Boot Preset** オプションがある場合、Secure Boot が自動で有効になった場合でも、それが **Maximum Security** に設定されていることを確認すること。BitLocker を一時停止していた場合は、再開する前にこれを行うこと。**Hardware/OS Compatibility** プリセットは、署名チェックに失敗するブートコンポーネントを許可する場合がある。

5. 機能しているか確認する。すべての行で `PASS` と表示されるはずだ:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止していた場合は、Windows を起動し、[再び有効にすること](#windows-and-bitlocker)。

### Secure Boot キーの消去

**すべての** キーを消去するオプションを選ぶこと。**Restore Factory Keys**、**Reset All Keys**、**Reset BIOS Defaults** は選ばないこと。メニュー名はモデルによって異なるので、見つからない場合はコンピュータのマニュアルを確認すること。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** を有効にし、次に **Delete All Keys**。Custom Mode はオンのままにすること。InsydeH2O の _Security_ メニューがあるモデル (XPS 13 DX13260 など) では、**Secure Boot** を **Enabled** に設定し、**Select Secure Mode** を **Audit Mode** に設定し、_Expert Key Management_ で **Custom Mode** を有効にして **Delete all Keys** を **YES** に設定すること; 再起動時に表示される確認コードがあれば受け入れること。[トラブルシューティング](#troubleshooting) を参照すること。グラフィックスカードを搭載したデスクトップでその後起動時に画面が真っ黒なままになる場合は、モニターをマザーボードに接続すること。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**。一部のモデルでは **Reset to Setup Mode** はすべてを消去しない。 |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_。**Reset without saving** を提案された場合は「いいえ」と答えること。 |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (OmniBook では _Boot Options_): **Clear All Secure Boot Keys** し、再起動時に確認すること。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにすること。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、ブートセットアップが変更されるとリカバリキーを要求する場合がある。だから、BitLocker 付きの Windows も使う場合は、Secure Boot をセットアップする間、それを一時停止すること。(ここでは一時停止で十分だ。Windows の隣に Omarchy をインストールするのは違う: その場合は BitLocker を [完全にオフにしなければならない](04-dual-boot-install.md#bitlocker)。)

まず、48 桁のリカバリキーをこのコンピュータ以外の場所に保存すること。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、次を実行する:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再び有効にする準備ができたら、コンピュータ自身のブートメニューから Windows を起動し、管理者ターミナルで次を実行すること。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot を無効にする

1. BitLocker 付きの Windows を使う場合は、まず [一時停止すること](#windows-and-bitlocker)。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchy に戻り、次を実行する:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止していた場合は、Windows を起動し、[再び有効にすること](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 修正 |
|---|---|
| チェックで DKMS モジュールに言及される | DKMS モジュールはコンピュータ自身がビルドしたドライバーで、Secure Boot はそれらを読み込めない。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` 内の残りのフォルダーを削除するか、`nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` のように Omarchy の署名付きバージョンに置き替えること。Xbox コントローラーについては `omarchy install gaming xbox-controllers` を実行すること。署名付きドライバーには `linux-omarchy` が唯一のカーネルで、アップデートから保留されていないことが必要だ。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0** (Intel PTT または AMD fTPM) を有効にすること。PCR バンク設定がある場合は **SHA-256** を選ぶこと。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** を有効にすること。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行し、再起動すること。 |
| 登録中の `immutable` キーエラー | ファームウェアが 1 つのキーしか消去していない場合がある。新しいキーでセットアップしている場合は、**すべての** Secure Boot キーを消去するオプションを使うこと。 |
| セットアップがキー消去を求め続けたり、UEFI が **Audit Mode** しか提供しなかったりする | 影響を受ける Dell ファームウェアでは、すべての Secure Boot キーを消去し、UEFI で **Audit Mode** を選択すること。XPS 13 DX13260 の InsydeH2O ファームウェア (_Security_ タブ) では、**Secure Boot** を **Enabled** に設定し、**Select Secure Mode** を **Audit Mode** に設定し、_Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れること。ファームウェアが Audit Mode の間、Secure Boot の強制はオフのままになる。Omarchy を起動し、_Setup > Security > Secure Boot_ を開くこと。提示された場合は **Re-enroll Secure Boot keys** を選択し、**Enable Secure Boot now?** を確認して、ウィザードの再起動指示に従うこと。 |
| 再起動後の `SecureBoot=0` | UEFI 設定で **Secure Boot** を有効にすること。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定すること。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルに再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使うこと。エラーがカーネルを名指ししている場合は、`sudo pacman -S linux-omarchy` で再インストールすること。ローダーを名指ししている場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行すること。次に `sudo omarchy boot rebuild` を実行すること。Omarchy のファイルには `sbctl sign` を使わないこと。 |
| ファクトリーリセットやスナップショット復元が実行を拒否する | まず [Secure Boot を無効にすること](#turn-off-secure-boot)。 |
