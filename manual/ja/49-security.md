# セキュリティ

Omarchy はセキュリティを極めて真剣に考えている。これは _Real Work_ を _Real World_ で行うために使えるオペレーティングシステムであるべきで、ノートパソコンを失うことがセキュリティ上の緊急事態につながってはならない。初期状態で、あなたが何もセットアップしなくても、こうなっている:

- **現在の Omarchy ISO はシステムとファイルを暗号化する。** 標準的な Linux ディスク暗号化である LUKS を使う。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを保護する。古いインストールは暗号化なしでセットアップされた可能性がある。
- **ファイアウォールはオンになっている。** 家庭内ネットワークが必要とするわずかなものを除き、着信トラフィックはすべてブロックされる。[ファイアウォール](#the-firewall)を参照すること。
- **セキュリティ修正は迅速に届く。** Omarchy の基盤であるディストリビューション Arch はローリングディストリビューションなので、脆弱性への修正はパッケージ化され次第利用できる。`omarchy update` を実行すれば手に入る。
- **ソフトウェアは短いリストの入手元からのみ来る。** [ソフトウェアの入手元](#where-your-software-comes-from)を参照すること。

この章の残りは、あなたが変更できるものについてだ: パスワード、マシンがいつそれらを求めるか、マシンをどう譲渡するか、そして Secure Boot だ。指紋と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md)を参照すること。

## パスワードの変更

暗号化されたインストールにはパスワードが2つある: 1つは起動時にドライブのロックを解除し、もう1つはログインと `sudo` 用だ。セットアップでは両者は同じになり、Omarchy メニュー (`Super + Space`) の _Update > Password_ で両方を同時に変更するので、同じままに保たれる。現在のドライブパスワード、次に新しいパスワードを求め、ドライブのものを変更し、次にログインパスワードをそれに合わせる。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更する。
- 変更が中断されたら、_Update > Password_ をもう一度実行する。今ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行する。

## パスワードレス sudo

時には `sudo` に尋ねるのをやめさせたい場合がある。最も多いのは、AI エージェントがあなたのために長時間のシステム作業をしているときだ。_Setup > Security > Passwordless Sudo_ は、どのくらいの期間アクセスを許可するか尋ねる: **15分**、**1時間**、**1日**、または **永続的**だ。アクセスが有効な間、トップバーの他のインジケーターの横に赤い警告アイコンが表示される。それをクリックするか、コマンドをもう一度実行するとアクセスがオフになる。`omarchy security passwordless sudo 30` で自分の分数 (1から1440まで) を渡すことも、`omarchy security passwordless sudo permanent` を使うこともできる。

時間制限付きアクセスは自動的に期限切れになる。期限を越えたサスペンドからの復帰直後も含む。コンピューターを再起動すると早期に終了する。永続的アクセスは再起動後も存続し、無効にするまで有効なままだ。

Omarchy のアップデートで時間制限付きアクセスが早期に終了することがある。そしてコマンドが承認エラーやクリーンアップエラーを報告したら、もう一度試す前にそれを解決すること: エラーはパスワードレスアクセスがオフであることを意味しない。

これについては冷静に見ておくこと: オンになっている間、あなたのユーザーとして実行されているものはすべて、尋ねられることなく root として何でもできる。それがまさに目的であり、まさにリスクでもある。

## パスワードレス ログイン

一部のマシンは、ディスクパスワードを入力する人が誰もいない状態で起動しなければならない: リモートマシン、ホームサーバー、あるいはエージェントに渡したものだ。_Setup > Security > Passwordless Login_ はディスクのロックを解除するキーをブートイメージに入れるので、マシンは **次回の起動**、**次回3回の起動**、または **常時** に対してデスクトップまでまっすぐ起動する。スリープからの復帰でもパスワードを求めなくなる。もう一度実行するとオフになり、キーがディスクから削除される。

オンになっている間、暗号化はもはやマシンを持ち去る者からマシンを保護しない: キーはマシンと一緒に移動する。必要な期間だけオンにすること。(そうしたマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md)を参照すること。)

## SSH キー

TPM、2016年以降のほとんどのノートパソコンに組み込まれているセキュリティチップを搭載したすべてのコンピューターは、そのチップに紐付けられた自身の SSH キーを持つことができる。秘密情報があなたのコンピューター間でコピーされることは決してなく、ノートパソコンを失うことは1つのキーを削除することを意味する。`omarchy security ssh key` を実行すると、このコンピューターの公開鍵が表示される。初回は1つ作成される。

キーはパスフレーズもプロンプトもなしで動作し、そのファイルは他のどのマシンでも役に立たないので、コピーして他で使うことはできない。このコンピューター上であなたとして実行されているプログラムは、実行中にそれを使うことはできる。TPM キーは Ed25519 ではなく ECDSA で、GitHub と OpenSSH の両方がそれを受け入れる。

Apple Silicon Mac のような TPM のないコンピューターは、Omarchy からキーを取得しない。パスフレーズ付きで自分で用意すること。

コンピューター間でキーを使うには、`gh auth login` でサインインして SSH メニューに Publish と Revoke を表示させる。

1. 各コンピューターで _Setup > Security > SSH > Publish SSH Key to GitHub_ を選択するか、`omarchy security ssh publish` を実行する。キーがまだなければ作成し、コピーし、それを追加するための GitHub のページを開く。コンピューターの名前でタイトルを付け、区別できるようにする。それにより SSH 経由で `git push` もできるようになる。
2. ログインしたいコンピューターで、_Setup > Security > SSH > Allow SSH Logins_ を選択し、GitHub からキーを取得することを選ぶ。
3. コンピューターを追加または引退させるとき、ログイン先のコンピューターで _Setup > Security > SSH > Sync SSH Keys from GitHub_ を選択する (または `omarchy security ssh sync` を実行する)。以降に公開されたキーを追加し、GitHub から削除したキーを削除する。手動で追加したキーはそのままにされる。各アカウントはその GitHub アカウント ID に固定されるので、誰かがあなたのユーザー名を乗っ取っても、同期はその相手のキーを入れるのではなく拒否する。自分のアカウント名を変更した後は、新しい名前で同期する。

コンピューターを引退させる、あるいは失ったものを遮断するには、_Setup > Security > SSH > Revoke SSH Key on GitHub_ を選択する (または `omarchy security ssh revoke` を実行する)。GitHub のあなたのキーのページを開き、このコンピューターのフィンガープリントを表示するので、正しいものを削除でき、その後ステップ3のように同期する。GitHub アカウントの最後のキーを削除すると、同期はあなたが締め出されるのを防ぐために拒否するので、`~/.ssh/authorized_keys` からその `github:` 行を手動で削除する。

同期されたアカウントのすべてのキーがすでにローカル SSH 制限を持っている場合、同期はその GitHub アカウント ID を `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録する。そのコメントを削除すると、制限されたキーを保持したまま同期を停止できる。

GitHub は1年間それとの間で使われていないキーを削除する。他のコンピューターへのログインにしか使われないコンピューターはそのように脱落し、次の同期でそのアクセスが削除される。

## SSH エージェント

TPM を搭載したコンピューターでは、Omarchy は SSH エージェントを初期状態で実行する: このコンピューターのキーを保持する TPM エージェントだ。`ssh-add` で追加する他のキーは、その背後にある OpenSSH 自身のエージェントに送られるので、1つのエージェントが両方を提供し、キーのパスフレーズはログインごとに1回入力する。

以前に古い gcr エージェントをセットアップしていた場合、Omarchy はそれをそのままにしている。移行するには _Setup > Security > SSH > Switch SSH to TPM_ を選択し、ログアウトして再ログインする。このコンピューターのキーを作成し、`~/.ssh/config` が ssh を gcr に送っている場合は、その行を TPM エージェントに向け、古いファイルを `~/.ssh/config.bak` として保持する。gcr がキーリングからロック解除していたキーをロック解除するには、各ログイン後に `ssh-add path/to/private-key` を実行する。

1Password を SSH に使う場合、`~/.ssh/config` の `IdentityAgent` 行が ssh をこのコンピューターのキーを素通りさせるため、`omarchy security ssh key` がそう伝える。その行を削除して TPM キーを使うか、両方を保持する: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` に、TPM エージェントが 1Password のキーにも到達できるようにする方法が示されている。

## ファイアウォール

ファイアウォールはデフォルトでオンになっており、着信トラフィックをすべてブロックするが、少数の例外がある:

| 受信を許可 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (port 5353) | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにする。そこではあなたのコンピューター名もアナウンスされる |
| Ping、DHCP、UPnP discovery | ルーターからアドレスを取得することを含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス (172.17.0.1)、コンピューター自身のリゾルバーでのみ、Docker がコンテナに与えるプライベートアドレス範囲から受け入れる |

開いていると期待するかもしれないがロックダウンされているものがあと2つある:

- **SSH はオフだ**、_Setup > Security > SSH > Allow SSH Logins_ 経由でオンにするまで。これはあなたの SSH キーを承認し、パスワードログインをオフにし、そうして初めて port 22 を開く (ブルートフォースに対してレート制限される)。同じメニューの _Stop SSH Logins_ で再びオフになる。
- **Docker は誤って世界にポートを開けない。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使って、コンテナが公開されないようにする。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 自身の core/extra/multilib リポジトリ (ARM マシンでは Arch Linux ARM のもの) と自身の Omarchy Package Repository からのパッケージのみに依存する。AUR からソフトウェアをインストールできるが、ベースインストールはそうしない。サードパーティブラウザのような、少数のオプションインストールのみが AUR から取得する。

Omarchy の配信インフラ (ISO、Omarchy パッケージ、Arch ミラー) は Cloudflare の CDN 上にホストされ、その DDoS 保護の背後にあるため、利用可能に保たれる。すべて署名されている。[署名キー](#signing-keys)を参照すること。

## 使用済みのマシンを譲渡する

マシンを他の誰かに渡す場合、再インストールする必要はない。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のため `reset` と入力し、求められればドライブ暗号化パスワードを入力し、再起動する。

それにより、すべてのユーザーアカウントと `/home` のすべてが消去され、インストール以来あなたが行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティがクリアされる: ネットワーク接続、ホストキー、その他すべてだ。戻ってくるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、ドライブが暗号化されている場合は、そのパスワードでドライブのロックも解除される。

先に知っておくべきことが3つある:

- インストーラーが取得するベースライン [スナップショット](48-system-snapshots.md) を復元することで機能するので、Omarchy ISO からインストールされたマシンでのみ利用できる。
- Factory reset はセキュア消去ではない。暗号化されていないドライブではファイルを削除し、暗号化されたドライブではそこにあったものを再暗号化せずにパスワードを変更する。データが機密だった場合は、再インストールしてマシンを渡す前に、ドライブメーカーのセキュア消去手順を使うこと。
- Secure Boot をオンにしていた場合は、リセット前に[それをオフにする](#turn-off-secure-boot)こと。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るので、次の所有者は最初から Secure Boot をセットアップする。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているので、ダウンロードしたものが Omarchy が公開したものか確認できる。すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ ([openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更があなたのマシンに届く方法でもある。

ISO リリースの署名は、その URL に `.sig` を追加することで見つけられる。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` だ。中国版の ISO は代わりに `omarchy-cn` で始まる。例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` だ。

## Secure Boot

Secure Boot は、コンピューターにブートローダー (Omarchy を起動する小さなプログラム) とカーネルが起動前に署名されていることを確認させるので、改ざんされたものは起動時に読み込めない。日常使用には必要ないが、[Fortnite](23-gaming.md#fortnite)のような一部のゲームには必要だ。

ほとんどの Intel および AMD PC で動作し、TPM 2.0、ARM SMMU、署名された ARM64 カーネル (`linux-omarchy-efi-signed`、サポートされた Snapdragon ノートパソコンなど) を備えた UEFI ARM64 マシンでも動作する。Macs、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、TPM 2.0 または UEFI Secure Boot キー管理のない ARM マシンでは利用できない。ZBook は Secure Boot と競合するスリープの回避策を必要とする。

セットアップする最も簡単な方法は、Omarchy メニュー (`Super + Space`) の _Setup > Security > Secure Boot_ で、セットアップを案内し、再起動のたびに再び開く。そのメニュー項目がなければ、このインストールでは Secure Boot は利用できない。以下の手順は、同じことを手動で行うものだ。MSI ボードでは、[Secure Boot を有効にする](#turn-on-secure-boot)のステップ4にある firmware preset も確認すること。

いくつかの手順は UEFI 設定、以前 BIOS と呼ばれていたファームウェアセットアップ画面で行われる。`systemctl reboot --firmware-setup` で直接そこへ再起動する。

### 始める前に

諦めるものを把握すること:

- Secure Boot がオンの間、Hibernation は動作しない。
- 一部の古いスナップショットは復元できない。

次に、これらをそれぞれ確認すること:

- **Windows と BitLocker がある場合** UEFI 設定で何かを変更する前に[BitLocker を一時停止](#windows-and-bitlocker)すること。
- **最新か？** `omarchy update` を実行し、求められれば再起動する。
- **TPM 2.0 と IOMMU はオンか？** UEFI 設定で、コンピューター内のセキュリティチップである **TPM 2.0** (しばしば Intel PTT または AMD fTPM と呼ばれる) と、デバイスがメモリ内で到達できるものを囲い込む **IOMMU** (Intel VT-d または AMD-Vi) をオンにする。
- **Secure Boot キーをクリアできるか？** UEFI 設定がそれを許可しなければならない。一部のノートパソコン、例えば多くの Razer Blades は許可せず、まだ Secure Boot を使えない。
- **MBR ディスクでまだ Limine を使っている場合** Omarchy が Secure Boot のために systemd-boot に切り替える前に、EFI system partition を保持するディスクは GPT を使わなければならない。切り替えは MBR (`dos`) を見つけると、変更を行う前に停止する。
- **どのブートローダーか？** `omarchy boot backend` を実行する。`limine` と表示されたら、以下の手順ではなくメニューを使わなければならない。なぜなら、まずコンピューターを Secure Boot が必要とするブートローダーである systemd-boot に移行するからだ。それには2回の再起動が必要で、元に戻せない。移行で古いスナップショットが削除され、Windows がブートメニューから脱落する可能性があるので、始める前にコンピューター自身のブートメニューで Windows を起動できることを確認する。

### Secure Boot を有効にする

1. コンピューターの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備ができている。問題が報告されたら、それを修正し ([トラブルシューティング](#troubleshooting)を参照)、チェックをもう一度実行する。

2. すでに Omarchy Secure Boot をセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、ステップ3へ進む。他のカスタム Secure Boot キーに依存している場合は、ここで止めて、それらのキーを管理している人に確認する。それらをクリアすると別のオペレーティングシステムが起動できなくなることがある。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定へ再起動し、以下の表に示すようにすべての Secure Boot キーをクリアし、保存して終了する。

3. Omarchy に戻り、Secure Boot キーを登録する:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で UEFI 設定へ直接再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定する。**Clear All Secure Boot Keys** の直後の初回起動では、HP firmware が新しく登録されたキーを一度消去することがある (UEFI に直接入った場合でも)。UEFI に今も **Platform Key: Not Enrolled** と表示されたら、保存せずに終了し、もう一度登録し、次に UEFI で **Secure Boot** を有効にする。他のモデルでは、通常どおり再起動する。

4. ほとんどのコンピューターはこの後、自分で Secure Boot をオンにする。あなたのものがそうしない場合は、UEFI 設定でオンにする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。

   MSI ボードでは、UEFI 設定に **Secure Boot Preset** オプションがある場合、Secure Boot が自動的にオンになった場合でも、それが **Maximum Security** に設定されていることを確認する。BitLocker を一時停止していた場合は、それを再開する前にこれを行う。**Hardware/OS Compatibility** preset は、署名チェックに失敗するブートコンポーネントを許可することがある。

5. 動作しているか確認する。すべての行が `PASS` と表示されるはずだ:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止していた場合は、Windows を起動し、[それを再びオンにする](#windows-and-bitlocker)。

### Secure Boot キーのクリア

**すべて**のキーをクリアするオプションを選ぶこと。**Restore Factory Keys**、**Reset All Keys**、**Reset BIOS Defaults** は選ばないこと。メニュー名はモデルによって異なるので、見つけられない場合はコンピューターのマニュアルを確認する。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** を有効にし、次に **Delete All Keys**。Custom Mode はオンのままにする。InsydeH2O _Security_ メニューを持つモデル (XPS 13 DX13260 など) では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を有効にし、**Delete all Keys** を **YES** に設定する。再起動時に表示される確認コードがあれば受け入れる。[トラブルシューティング](#troubleshooting)を参照すること。その後デスクトップにグラフィックスカードがある状態で起動時に画面が黒いままなら、モニターをマザーボードに接続する。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされない。 |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_。**Reset without saving** を提案されたら、いいえと答える。 |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (OmniBook では _Boot Options_): **Clear All Secure Boot Keys**、次に再起動時に確認する。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにする。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化で、ブートセットアップが変わると回復キーを要求することがある。だから Windows と BitLocker も使う場合は、Secure Boot をセットアップしている間、それを一時停止する。(ここでは一時停止で十分だ。Windows の隣に Omarchy をインストールするのは別で、その場合は BitLocker を[完全にオフにする](04-dual-boot-install.md#bitlocker)必要がある。)

まず、48桁の回復キーをこのコンピューター以外の場所に保存する。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、実行する:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピューター自身のブートメニューから Windows を起動し、管理者ターミナルでこれを実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot を無効にする

1. Windows と BitLocker を使う場合は、まず[それを一時停止](#windows-and-bitlocker)する。
2. `systemctl reboot --firmware-setup` で UEFI 設定へ再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchy に戻り、実行する:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止していた場合は、Windows を起動し、[それを再びオンにする](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処 |
|---|---|
| チェックで DKMS モジュールに言及される | DKMS モジュールはコンピューター自身がビルドしたドライバーで、Secure Boot はそれらを読み込めない。それが名指しする `-dkms` パッケージと `/var/lib/dkms` 内の残りのフォルダーを削除するか、Omarchy の署名されたバージョン、例えば `nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` で置き換える。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行する。署名されたドライバーには `linux-omarchy` が唯一のカーネルで、アップデートから保留されていないことが必要だ。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0** (Intel PTT または AMD fTPM) をオンにする。PCR bank 設定がある場合は、**SHA-256** を選ぶ。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにする。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行し、再起動する。 |
| 登録中の `immutable` キーエラー | firmware が1つのキーしかクリアしていない可能性がある。新しいキーでセットアップしている場合は、**すべて**の Secure Boot キーをクリアするオプションを使う。 |
| セットアップがキーをクリアするよう求め続ける、または UEFI が **Audit Mode** しか提供しない | 影響を受ける Dell firmware では、すべての Secure Boot キーをクリアし、UEFI で **Audit Mode** を選択する。XPS 13 DX13260 InsydeH2O firmware (_Security_ タブ) では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れる。firmware が Audit Mode の間、Secure Boot の強制はオフのままだ。Omarchy を起動し、_Setup > Security > Secure Boot_ を開く。提案されたら **Re-enroll Secure Boot keys** を選び、次に **Enable Secure Boot now?** を確認し、ウィザードの再起動指示に従う。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルを再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使う。エラーがカーネルを名指しする場合は、`sudo pacman -S linux-omarchy` で再インストールする。ローダーを名指しする場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行する。次に `sudo omarchy boot rebuild` を実行する。Omarchy のファイルに `sbctl sign` を使わないこと。 |
| Factory reset またはスナップショット復元が実行を拒否する | まず[Secure Boot をオフにする](#turn-off-secure-boot)こと。 |
