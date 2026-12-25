# セキュリティ

Omarchyはセキュリティを極めて真剣に考えています。これは、ノートパソコンを紛失してもセキュリティ上の緊急事態にならない、_Real World_ で _Real Work_ を行うために使えるオペレーティングシステムを目指したものです。初期状態で、あなたが何も設定しなくても、次のようになっています。

- **現在のOmarchy ISOは、システムとファイルを暗号化します。** 標準的なLinuxディスク暗号化であるLUKSを使用します。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがファイルを守ります。古いインストールでは、暗号化なしでセットアップされている場合があります。
- **ファイアウォールは有効です。** 家庭内ネットワークに必要なわずかなものを除き、すべての受信トラフィックをブロックします。[ファイアウォール](#the-firewall)を参照してください。
- **セキュリティ修正は迅速に届きます。** Omarchyの基盤であるディストリビューションArchはローリングディストリビューションなので、あらゆる脆弱性への修正は、パッケージ化され次第利用できます。`omarchy update` を実行すれば入手できます。
- **ソフトウェアは、短いリストの入手元からのみ取得します。** [ソフトウェアの入手元](#where-your-software-comes-from)を参照してください。

この章の残りは、あなたが変更できること、つまりパスワード、いつマシンがパスワードを求めるか、マシンを譲渡する方法、そしてSecure Bootについてです。指紋認証とFIDO2ログインについては、[ハードウェア認証](38-hardware-authentication.md)を参照してください。

## パスワードの変更

暗号化されたインストールには2つのパスワードがあります。1つは起動時にドライブのロックを解除し、もう1つはログインと `sudo` 用です。セットアップでは両方が同じになり、Omarchyメニュー（`Super + Space`）の _Update > Password_ で両方を一緒に変更するので、同じままに保たれます。現在のドライブパスワード、次に新しいパスワードを求め、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定します。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更します。
- 変更が中断された場合は、もう一度 _Update > Password_ を実行してください。現在ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行してください。

## パスワードなしの sudo

`sudo` に問い合わせをやめてほしい場合があります。最も多いのは、AIエージェントがあなたのために長時間のシステム作業を行っているときです。_Setup > Security > Passwordless Sudo_ でこれを有効にでき、再起動後も含め、無効にするまで有効なままになります。ずっとトップバーの他のインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行すると、パスワードなしの sudo が無効になります。ターミナルからは `omarchy security passwordless sudo` です。

コマンドが認可エラーまたはクリーンアップエラーを報告した場合は、再試行する前に解決してください。エラーは、パスワードなしの sudo が無効になったことを意味しません。

これについてははっきり理解してください。有効な間は、あなたのユーザーとして実行されているものはすべて、問い合わせなしにrootとして何でもできます。それがまさに目的であり、同時にまさにリスクでもあります。

## ディスクロック

TPM 2.0セキュリティチップを搭載したコンピューターでは、_Setup > Security > Disk Lock_ により、暗号化されたディスクをこのコンピューターに結び付けます。起動時に同じディスクパスワードを入力しますが、それはチップと組み合わせた場合にのみ機能するので、ディスクを取り出したりコピーしたりした人は、パスワードだけでは開けません。新規インストールでは通常、コンピューターが対応していれば自動的にこれが有効になりますが、自分で準備した暗号化ディスクでは無効のままになります。

これを有効にすると、ディスクにまだリカバリーキーがない場合、リカバリーキーが提供されます。パスワードマネージャーに保存してください。チップがリセットされたり交換されたりした場合に、ディスクを開けます。もう一度Disk Lockを選ぶと無効になります。ディスクを別のコンピューターに移したり、マザーボードを交換したりする前にそうしてください。ターミナルでは、`omarchy security tpm` が同じことを行います。

## パスワードなしのログイン

ディスクパスワードを入力する人がいない状態で起動しなければならないマシンもあります。リモートマシン、家庭用サーバー、またはエージェントに任せたマシンです。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れるので、マシンはデスクトップまでまっすぐ起動します。スリープから復帰したときもパスワードを求めなくなります。トップバーの赤い警告アイコンとともに有効なままとなり、そのアイコンをクリックするか、もう一度実行して無効にすると、ディスクからキーが削除されます。

有効な間は、暗号化はそのマシンを手に入れた人からマシンを守らなくなります。キーがマシンと一緒に移動するからです。必要な期間だけ有効にしてください。（そのようなマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md)を参照してください。）

## SSHキー

2016年以降のほとんどのノートパソコンに組み込まれているセキュリティチップTPMを搭載したすべてのコンピューターは、そのチップに結び付けられた独自のSSHキーを持つことができます。秘密のものがあなたのコンピューター間でコピーされることは決してなく、ノートパソコンを紛失しても、キーを1つ削除するだけです。`omarchy security ssh key` を実行すると、このコンピューターの公開鍵を表示します。初回は作成します。

キーはパスフレーズやプロンプトなしで機能し、そのファイルは他のどのマシンでも役に立たないので、コピーして持ち出して他の場所で使うことはできません。このコンピューター上であなたとして実行されているプログラムは、実行中に引き続きそれを使用できます。TPMキーはEd25519ではなくECDSAで、GitHubとOpenSSHの両方が受け入れます。

Apple Silicon MacのようなTPMのないコンピューターでは、Omarchyからキーは得られません。パスフレーズ付きで、自分のものを持ち込んでください。

あなたのコンピューター間でキーを使用するには、`gh auth login` でサインインして、SSHメニューにPublishとRevokeを表示させます。

1. 各コンピューターで _Setup > Security > SSH > Publish Key to GitHub_ を選ぶか、`omarchy security ssh publish` を実行します。まだキーがなければ作成し、コピーして、それを追加するためのGitHubのページを開きます。区別できるように、コンピューターの名前をタイトルにしてください。それによりSSH経由で `git push` もできるようになります。
2. ログインしたいコンピューターで、_Setup > Security > SSH > Allow Logins_ を選び、GitHubからキーを取得することを選択します。
3. コンピューターを追加または引退させる場合は、ログインするコンピューターで _Setup > Security > SSH > Sync Keys from GitHub_ を選ぶ（または `omarchy security ssh sync` を実行する）ようにします。それ以降に公開されたキーを追加し、GitHubから削除したキーを削除します。手動で追加したキーはそのまま残ります。各アカウントはそのGitHubアカウントIDに固定されるので、他の誰かがあなたのユーザー名を乗っ取っても、同期はその人のキーを入れるのではなく拒否します。自分のアカウント名を変更した後は、新しい名前を同期してください。

コンピューターを引退させたり、紛失したものを遮断したりするには、_Setup > Security > SSH > Revoke Key on GitHub_ を選ぶ（または `omarchy security ssh revoke` を実行する）ようにします。あなたのキーのGitHubページを開き、このコンピューターのフィンガープリントを表示するので、正しいものを削除でき、次に手順3のように同期します。GitHubアカウントの最後のキーを削除すると、同期はあなたを締め出さないように拒否するので、`~/.ssh/authorized_keys` からその `github:` 行を手動で削除してください。

同期されたアカウントのすべてのキーがすでにローカルのSSH制限を持っている場合、同期はそのGitHubアカウントIDを `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録します。制限されたキーを保持したまま同期を停止するには、そのコメントを削除してください。

GitHubは、1年間GitHubで使用されていないキーを削除します。他のコンピューターにログインするためだけに使われるコンピューターは、そのようにして脱落し、次の同期でそのアクセスが削除されます。

## SSHエージェント

TPMを搭載したコンピューターでは、Omarchyは初期状態でSSHエージェント、つまりこのコンピューターのキーを保持するTPMエージェントを実行します。`ssh-add` で追加する他のキーは、その背後にあるOpenSSH独自のエージェントに渡るので、1つのエージェントが両方を提供し、ログインごとに1回キーのパスフレーズを入力します。

以前に古いgcrエージェントをセットアップしていた場合、Omarchyはそれをそのままにしました。_Setup > Security > SSH > Switch to TPM_ を選んで移行し、ログアウトして再度ログインしてください。このコンピューターのキーを作成し、`~/.ssh/config` がsshをgcrに送る場合は、その行をTPMエージェントに向け、古いファイルを `~/.ssh/config.bak` として保持します。gcrがキーリングからロックを解除していたキーのロックを解除するには、ログインごとに `ssh-add path/to/private-key` を実行してください。

SSHに1Passwordを使用する場合、`~/.ssh/config` の `IdentityAgent` 行はsshをこのコンピューターのキーを迂回させます。`omarchy security ssh key` がそのように伝えます。その行を削除してTPMキーを使うか、両方を保持してください。`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` には、TPMエージェントが1Passwordのキーにも到達できるようにする方法が示されています。

## ファイアウォール

ファイアウォールはデフォルトで有効で、いくつかの例外を除き、すべての受信トラフィックをブロックします。

| 許可される受信 | 理由 |
| --- | --- |
| ポート53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| マルチキャストDNS（ポート5353） | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにします。そこではあなたのコンピューターの名前も通知します。 |
| Ping、DHCP、およびUPnP探索 | ルーターからアドレスを取得することを含む、UFWの標準的な許可 |
| DockerコンテナからのDNSクエリ | Dockerがコンテナに与えるプライベートアドレス範囲から、コンピューター自身のリゾルバーであるDockerブリッジアドレス（172.17.0.1）でのみ受け入れられます |

開いていると期待するかもしれない、さらに2つのものがロックダウンされています。

- **SSHは無効です。** _Setup > Security > SSH > Allow Logins_ から有効にするまでそうであり、それによりSSHキーが認可され、パスワードログインが無効になり、その後にのみポート22を開きます（ブルートフォースに対してレート制限付き）。同じメニューの _Stop Logins_ で再び無効になります。
- **Dockerは誤って世界にポートを開けません。** Omarchyは [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使用して、コンテナが公開されないようにします。

## ソフトウェアの入手元

デフォルトでは、OmarchyはArch自身のcore/extra/multilibリポジトリ（ARMマシンではArch Linux ARMのもの）と、自身のOmarchy Package Repositoryのパッケージのみに依存します。AURからソフトウェアをインストールできますが、ベースインストールではそうしません。サードパーティのブラウザのような、わずかな任意のインストールだけがAURから取得します。

Omarchyの配布インフラストラクチャ（ISO、Omarchyパッケージ、Archミラー）は、DDoS保護の背後にあるCloudflareのCDNでホストされており、利用可能に保たれます。すべてが署名されています。[署名鍵](#signing-keys)を参照してください。

## 使用済みのマシンを譲渡する

マシンを他の誰かに譲る場合、再インストールする必要はありません。Omarchyメニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力して、再起動してください。

それにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティ、つまりネットワーク接続、ホストキー、そのすべてがクリアされます。再起動後は初回起動時のセットアップウィザードが戻り、新しい所有者が自分の名前とパスワードを入力する準備ができ、それにより暗号化されていればドライブのロックも解除されます。

まず知っておくべき3つのことです。

- これは、インストーラーが取得したベースラインの[スナップショット](48-system-snapshots.md)を復元することで機能するので、Omarchy ISOからインストールしたマシンでのみ利用できます。
- 工場出荷時リセットは安全な消去ではありません。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは、そこにあったものを再暗号化せずにパスワードを変更します。データが機密性の高いものだった場合は、再インストールしてマシンを譲渡する前に、ドライブメーカーの安全な消去手順を使用してください。
- Secure Bootを有効にした場合は、リセット前に[無効にしてください](#turn-off-secure-boot)。Secure Bootのためにsystemd-bootに移されたマシンは元のブートローダーに戻るので、次の所有者はSecure Bootを最初からセットアップします。

## 署名鍵

すべてのOmarchy ISOとパッケージが署名されているので、ダウンロードしたものがOmarchyが公開したものだと確認できます。すべてのISO署名とOmarchyリポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` です（[openpgp.orgで確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにもそれが含まれており、将来の鍵変更があなたのマシンに届く仕組みです。

任意のISOリリースの署名は、そのURLに `.sig` を追加することで見つけられます。たとえば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` です。中国版のISOは代わりに `omarchy-cn` で始まります。たとえば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` です。

## Secure Boot

Secure Bootにより、コンピューターはブートローダー（Omarchyを起動する小さなプログラム）とカーネルを起動する前に、それらが署名されていることを確認するので、改ざんされたものが起動時に読み込まれることはありません。日常的な使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite)のようないくつかのゲームには必要です。

ほとんどのIntelおよびAMD PCで機能し、TPM 2.0、ARM SMMU、および署名されたARM64カーネル（`linux-omarchy-efi-signed`、対応するSnapdragonノートパソコンなど）を備えたUEFI ARM64マシンでも機能します。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、またはTPM 2.0やUEFI Secure Bootキー管理のないARMマシンでは利用できません。ZBookにはSecure Bootと競合するスリープ回避策が必要です。

最も簡単なセットアップ方法は、Omarchyメニュー（`Super + Space`）の _Setup > Security > Secure Boot_ で、セットアップを案内し、再起動のたびに再び開きます。そのメニュー項目がない場合、このインストールではSecure Bootを利用できません。以下の手順は、同じことを手動で行うものです。MSIボードでは、[Secure Bootを有効にする](#turn-on-secure-boot)の手順4にあるファームウェアプリセットも確認してください。

いくつかの手順は、BIOSと呼ばれていたファームウェアセットアップ画面であるUEFI設定で行われます。`systemctl reboot --firmware-setup` を実行すると、まっすぐ再起動してそこに入ります。

### 始める前に

諦めることになるものを知っておいてください。

- Secure Bootが有効な間は、休止状態は機能しません。
- 一部の古いスナップショットは復元できません。

次に、これらをそれぞれ確認してください。

- **BitLocker付きのWindowsですか？** UEFI設定で何かを変更する前に、[BitLockerを一時停止してください](#windows-and-bitlocker)。
- **最新の状態ですか？** `omarchy update` を実行し、求められたら再起動してください。
- **TPM 2.0とIOMMUは有効ですか？** UEFI設定で、コンピューター内のセキュリティチップである **TPM 2.0**（Intel PTTまたはAMD fTPMと呼ばれることが多い）と、デバイスがメモリ内で到達できるものを制限する **IOMMU**（Intel VT-dまたはAMD-Vi）を有効にしてください。
- **Secure Bootキーを消去できますか？** UEFI設定でできなければなりません。多くのRazer Bladeのような一部のノートパソコンではできず、まだSecure Bootを使用できません。
- **まだMBRディスクでLimineを使用していますか？** OmarchyがSecure Bootのためにsystemd-bootに切り替える前に、EFIシステムパーティションを保持するディスクはGPTを使用しなければなりません。切り替えは、MBR（`dos`）を見つけると変更を行う前に停止します。
- **どのブートローダーですか？** `omarchy boot backend` を実行してください。`limine` と表示される場合は、以下の手順ではなくメニューを使用しなければなりません。まずコンピューターを、Secure Bootに必要なブートローダーであるsystemd-bootに移動するからです。それには2回の再起動が必要で、元に戻せません。この移動により古いスナップショットが削除され、Windowsがブートメニューから脱落する可能性があるので、開始前にコンピューター自身のブートメニューでWindowsを起動できることを確認してください。

### Secure Bootを有効にする

1. コンピューターが準備できているか確認します。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備ができています。問題が報告された場合は、修正し（[トラブルシューティング](#troubleshooting)を参照）、もう一度チェックを実行してください。

2. すでにOmarchy Secure Bootをセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、手順3に進んでください。他のカスタムSecure Bootキーに依存している場合は、ここで停止し、それらのキーを管理している人に確認してください。それらを消去すると、別のオペレーティングシステムが起動できなくなることがあります。そうでない場合は、`systemctl reboot --firmware-setup` でUEFI設定に再起動し、以下の表に示すようにすべてのSecure Bootキーを消去してから、保存して終了してください。

3. Omarchyに戻り、Secure Bootキーを登録します。

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14では、`systemctl reboot --firmware-setup` でまっすぐUEFI設定に再起動し、Omarchyを起動する前に **Secure Boot** を **Enabled** に設定してください。**Clear All Secure Boot Keys** の直後の初回起動時には、HPファームウェアは新たに登録したキーを一度消去することがあります（UEFIに直接入った場合でも）。UEFIにまだ **Platform Key: Not Enrolled** と表示される場合は、保存せずに終了し、もう一度登録してから、UEFIで **Secure Boot** を有効にしてください。他のモデルでは、通常どおり再起動してください。

4. ほとんどのコンピューターでは、この後にSecure Bootが自動的に有効になります。そうならない場合は、UEFI設定で有効にしてください。ASUSボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

   MSIボードでは、UEFI設定に **Secure Boot Preset** オプションがある場合、Secure Bootが自動的に有効になった場合でも、**Maximum Security** に設定されていることを確認してください。一時停止したBitLockerを再開する前にこれを行ってください。**Hardware/OS Compatibility** プリセットは、署名チェックに失敗するブートコンポーネントを許可することがあります。

5. 機能しているか確認します。すべての行に `PASS` と表示されるはずです。

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLockerを一時停止した場合は、Windowsで起動し、[再び有効にしてください](#windows-and-bitlocker)。

### Secure Bootキーの消去

**すべて**のキーを消去するオプションを選択してください。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選択しないでください。メニュー名はモデルによって異なるので、見つからない場合はコンピューターのマニュアルを確認してください。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にし、次に **Delete All Keys** を実行します。Custom Modeは有効のままにしてください。InsydeH2Oの _Security_ メニューがあるモデル（XPS 13 DX13260など）では、**Secure Boot** を **Enabled** に設定し、**Select Secure Mode** を **Audit Mode** に設定してから、_Expert Key Management_ で **Custom Mode** を有効にし、**Delete all Keys** を **YES** に設定します。再起動時に表示される確認コードを受け入れてください。[トラブルシューティング](#troubleshooting)を参照してください。その後、グラフィックカードを搭載したデスクトップで起動時に画面が真っ黒なままになる場合は、モニターを代わりにマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてが消去されません。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を実行します。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** を無効にしてから、_Key Management > Delete All Secure Boot Variables_ を実行します。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_ を実行します。**Reset without saving** を提案された場合は、いいえと答えてください。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を実行します。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBookでは _Boot Options_）：**Clear All Secure Boot Keys** を実行し、再起動時に確認します。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** は有効のままにしてください。 |

### WindowsとBitLocker

BitLockerはWindowsのディスク暗号化で、起動セットアップが変わるとリカバリーキーを要求することがあります。そのため、BitLocker付きのWindowsも使用する場合は、Secure Bootをセットアップする間は一時停止してください。（ここでは一時停止で十分です。OmarchyをWindowsの隣にインストールする場合は異なります。その場合は、BitLockerを[完全に無効にしなければなりません](04-dual-boot-install.md#bitlocker)。）

まず、48桁のリカバリーキーをこのコンピューター以外の場所に保存してください。次に、UEFI設定を変更する前に、Windowsで管理者としてターミナルを開き、次を実行してください。

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerを再び有効にする準備ができたら、コンピューター自身のブートメニューからWindowsを起動し、管理者ターミナルで次を実行してください。

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootを無効にする

1. BitLocker付きのWindowsを使用する場合は、まず[一時停止してください](#windows-and-bitlocker)。
2. `systemctl reboot --firmware-setup` でUEFI設定に再起動し、**Secure Boot** を **Disabled** に設定してください。
3. Omarchyに戻り、次を実行してください。

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLockerを一時停止した場合は、Windowsで起動し、[再び有効にしてください](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処 |
|---|---|
| チェックでDKMSモジュールについて言及される | DKMSモジュールは、あなたのコンピューターが自身でビルドしたドライバーで、Secure Bootでは読み込めません。指定された `-dkms` パッケージと `/var/lib/dkms` にあるその残りのフォルダーを削除するか、`nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` のような、Omarchyの署名版に置き換えてください。Xboxコントローラーの場合は、`omarchy install gaming xbox-controllers` を実行してください。署名されたドライバーには、`linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要です。 |
| TPM 2.0が見つからない | UEFI設定で **TPM 2.0**（Intel PTTまたはAMD fTPM）を有効にしてください。PCRバンク設定がある場合は、**SHA-256** を選択してください。 |
| IOMMUが利用できない | UEFI設定で **Intel VT-d** または **AMD-Vi** を有効にしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行して再起動してください。 |
| 登録中に `immutable` キーエラーが発生する | ファームウェアが1つのキーだけを消去した可能性があります。新しいキーでセットアップする場合は、**すべて**のSecure Bootキーを消去するオプションを使用してください。 |
| セットアップが繰り返しキーの消去を求める、またはUEFIが **Audit Mode** しか提供しない | 影響を受けるDellファームウェアでは、すべてのSecure Bootキーを消去し、UEFIで **Audit Mode** を選択してください。XPS 13 DX13260のInsydeH2Oファームウェア（_Security_ タブ）では、**Secure Boot** を **Enabled** に設定し、**Select Secure Mode** を **Audit Mode** に設定してから、_Expert Key Management_ で **Custom Mode** を **Enabled** にし、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れてください。ファームウェアがAudit Modeの間は、Secure Bootの強制は無効のままです。Omarchyを起動し、_Setup > Security > Secure Boot_ を開いてください。提案された場合は **Re-enroll Secure Boot keys** を選択し、次に **Enable Secure Boot now?** を確認して、ウィザードの再起動の指示に従ってください。 |
| 再起動後に `SecureBoot=0` になる | UEFI設定で **Secure Boot** を有効にしてください。ASUSボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが、Omarchyのブートファイルに再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使用してください。エラーがカーネルを指定する場合は、`sudo pacman -S linux-omarchy` で再インストールしてください。ローダーを指定する場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行してください。次に `sudo omarchy boot rebuild` を実行してください。Omarchyのファイルには `sbctl sign` を使用しないでください。 |
| 工場出荷時リセットやスナップショットの復元が実行を拒否する | まず[Secure Bootを無効にしてください](#turn-off-secure-boot)。 |
