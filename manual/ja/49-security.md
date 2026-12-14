# セキュリティ

Omarchyはセキュリティを極めて真剣に考えています。これは、_本当の仕事_を_現実の世界_で行うために使えるオペレーティングシステムを目指したものであり、そこではノートパソコンを紛失したことがセキュリティ上の緊急事態につながってはなりません。箱から出してすぐに、あなたが何も設定しなくても：

- **現在のOmarchy ISOはあなたのシステムとファイルを暗号化します。** 標準的なLinuxディスク暗号化であるLUKSを使用しています。ディスクパスワードにより、コンピュータを紛失したり盗まれたりしてもファイルが保護されます。古いインストールでは、暗号化なしでセットアップされている場合があります。
- **ファイアウォールはオンになっています。** 家庭内ネットワークに必要なわずかなものを除き、すべての受信トラフィックがブロックされます。[ファイアウォール](#the-firewall)を参照してください。
- **セキュリティ修正は迅速に届きます。** Omarchyの基盤であるディストリビューションArchはローリングディストリビューションなので、あらゆる脆弱性に対する修正は、パッケージ化され次第利用できるようになります。`omarchy update`を実行すれば入手できます。
- **あなたのソフトウェアは短いリストの提供元からのみ入手します。** [ソフトウェアの入手元](#where-your-software-comes-from)を参照してください。

この章の残りは、あなたが変更できる事項についてです：あなたのパスワード、パスワードをいつ求めるか、マシンをどのように譲渡するか、そしてSecure Bootです。指紋認証とFIDO2ログインについては、[ハードウェア認証](38-hardware-authentication.md)を参照してください。

## パスワードの変更

暗号化されたインストールには2つのパスワードがあります：1つは起動時にドライブのロックを解除するもので、もう1つはログインと`sudo`用です。セットアップでは両方が同じに設定され、Omarchyメニュー（`Super + Space`）の_アップデート > パスワード_で両方を一緒に変更できるので、同じ状態が保たれます。現在のドライブパスワード、次に新しいパスワードを尋ねられ、ドライブのパスワードを変更し、次にログインパスワードをそれに合わせて設定します。

- ドライブ暗号化のないマシンでは、ログインパスワードだけが変更されます。
- 変更が中断された場合は、もう一度_アップデート > パスワード_を実行してください。現在ドライブのロックを解除するパスワードを尋ねられ、変更を完了し、ログインパスワードをそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで`omarchy drive password`を実行してください。

## パスワードなしsudo

`sudo`に尋ねられるのをやめさせたい場合があります。AIエージェントに長時間のシステム作業を任せているときが最も多いでしょう。_設定 > セキュリティ > パスワードなしsudo_では、アクセスを許可する期間を尋ねられます：**15分**、**1時間**、**1日**、または**永続的**です。アクセスが有効な間、トップバーの他のインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行するとアクセスがオフになります。`omarchy security passwordless sudo 30`で分単位の数（1から1440まで）を独自に渡すことも、`omarchy security passwordless sudo permanent`を使うこともできます。

時間制限付きアクセスは自動的に期限切れになり、期限をまたいだサスペンドからの復帰直後も同様です。コンピュータを再起動すると早期に終了します。永続的アクセスは再起動しても存続し、無効にするまで有効なままです。

Omarchyアップデートによって時間制限付きアクセスが早期に終了する場合があります。また、コマンドが承認エラーまたはクリーンアップエラーを報告した場合は、再試行する前にそれを解決してください：エラーが出たからといって、パスワードなしアクセスがオフになったわけではありません。

この点ははっきりと理解してください：オンになっている間、あなたのユーザーとして実行されているものはすべて、尋ねられることなくrootとして何でもできます。それがまさに目的であり、同時にまさにリスクでもあります。

## パスワードなしログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもあります：リモートマシン、家庭用サーバー、またはエージェントに任せたマシンです。_設定 > セキュリティ > パスワードなしログイン_は、ディスクのロックを解除するキーをブートイメージに配置するため、マシンはデスクトップまでまっすぐ起動します。対象は**次回の起動**、**次の3回の起動**、または**常時**です。スリープからの復帰でもパスワードは尋ねられなくなります。もう一度実行するとオフになり、ディスクからキーが削除されます。

オンになっている間、暗号化はそのマシンを手にする者からマシンをもう保護しません：キーはマシンと一緒に移動します。必要な期間だけオンにしてください。（そのようなマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md)を参照してください。）

## SSHキー

2016年以降のほとんどのノートパソコンに組み込まれているセキュリティチップであるTPMを搭載したすべてのコンピュータは、そのチップに紐付けられた独自のSSHキーを持つことができます。秘密のものがあなたのコンピュータ間でコピーされることは決してなく、ノートパソコンを紛失した場合は1つのキーを削除するだけです。このコンピュータの公開鍵を表示するには`omarchy security ssh key`を実行してください。初回はキーが作成されます。

このキーはパスフレーズやプロンプトなしで機能し、そのファイルは他のどのマシンでも役に立たないので、コピーして持ち出して他の場所で使うことはできません。このコンピュータ上であなたとして実行されているプログラムは、実行中に引き続きそれを使用できます。TPMキーはEd25519ではなくECDSAであり、GitHubとOpenSSHの両方が受け付けます。

Apple Silicon MacのようなTPMのないコンピュータには、Omarchyからのキーは提供されません。パスフレーズ付きで、自分のものを持ち込んでください。

あなたのコンピュータ間でキーを使うには、`gh auth login`でサインインしてSSHメニューにPublishとRevokeを表示します。

1. 各コンピュータで_設定 > セキュリティ > SSH > SSHキーをGitHubに公開_を選択するか、`omarchy security ssh publish`を実行してください。キーがまだなければ作成し、それをコピーして、GitHubの追加用ページを開きます。区別できるよう、コンピュータの名前でタイトルを付けてください。それによってSSH経由で`git push`もできるようになります。
2. ログインしたいコンピュータで、_設定 > セキュリティ > SSH > SSHログインを許可_を選択し、GitHubからキーを取得することを選んでください。
3. コンピュータを追加したり引退させたりするときは、ログインするコンピュータで_設定 > セキュリティ > SSH > GitHubからSSHキーを同期_を選択する（または`omarchy security ssh sync`を実行する）してください。それ以降に公開されたキーを追加し、GitHubから削除したキーを除去します。手作業で追加したキーはそのまま残ります。各アカウントはそのGitHubアカウントIDに固定されているため、他の誰かがあなたのユーザー名を乗っ取った場合でも、同期はその人物のキーを受け入れるのではなく拒否します。自分のアカウント名を変更した後は、新しい名前で同期してください。

コンピュータを引退させるため、または紛失したコンピュータを遮断するために、_設定 > セキュリティ > SSH > GitHubでSSHキーを取り消す_を選択する（または`omarchy security ssh revoke`を実行する）してください。あなたのキーのGitHubページを開き、このコンピュータのフィンガープリントを表示するので、正しいものを削除でき、次に手順3のように同期してください。GitHubアカウントの最後のキーを削除した場合、同期はあなたを締め出すのではなく拒否するので、`~/.ssh/authorized_keys`からその`github:`行を手作業で削除してください。

同期されたアカウントのすべてのキーがすでにローカルSSH制限を受けている場合、同期はそのGitHubアカウントIDを`~/.ssh/authorized_keys`の`# omarchy-ssh-sync`コメントに記録します。制限付きキーを保持したまま同期を停止するには、そのコメントを削除してください。

GitHubは、1年間GitHubで使われていないキーを削除します。他のコンピュータにしかログインしないコンピュータはそのように脱落し、次の同期でそのアクセスが削除されます。

## SSHエージェント

TPMを搭載したコンピュータでは、Omarchyは箱から出してすぐにSSHエージェントを実行します：このコンピュータのキーを保持するTPMエージェントです。`ssh-add`で追加する他のキーは、その背後のOpenSSH自身のエージェントに移るため、1つのエージェントで両方を処理でき、ログインごとに1回キーのパスフレーズを入力します。

以前に古いgcrエージェントをセットアップしていた場合、Omarchyはそれをそのままにしていました。移行するには_設定 > セキュリティ > SSH > SSHをTPMに切り替える_を選択し、次にログアウトして再度ログインしてください。このコンピュータのキーが作成され、`~/.ssh/config`がsshをgcrに送信する場合は、その行をTPMエージェントに向けるよう変更し、古いファイルを`~/.ssh/config.bak`として保持します。gcrがキーリングからロックを解除していたキーを解除するには、ログインごとに`ssh-add path/to/private-key`を実行してください。

SSHに1Passwordを使用する場合、`~/.ssh/config`のその`IdentityAgent`行によってsshはこのコンピュータのキーを迂回し、`omarchy security ssh key`はそのことを知らせます。TPMキーを使うにはその行を削除するか、両方を保持してください：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`は、TPMエージェントが1Passwordのキーにもアクセスできるようにする方法を示しています。

## ファイアウォール

ファイアウォールはデフォルトでオンになっており、すべての受信トラフィックをブロックしますが、いくつかの例外があります：

| 許可される受信 | 理由 |
| --- | --- |
| ポート53317 | [LocalSend](https://localsend.org/)ファイル共有 |
| マルチキャストDNS（ポート5353） | ネットワーク上のプリンターやその他のデバイスが互いを見つけられるようにします。また、そこにあなたのコンピュータ名を通知します。 |
| Ping、DHCP、UPnP検出 | ルーターからアドレスを取得することを含む、UFWの標準的な許可 |
| DockerコンテナからのDNSクエリ | Dockerブリッジアドレス（172.17.0.1）、コンピュータ自身のリゾルバでのみ、Dockerがコンテナに与えるプライベートアドレス範囲から受け付けます |

開いていると予想されるかもしれないものが、さらに2つロックダウンされています：

- **SSHはオフです**。_設定 > セキュリティ > SSH > SSHログインを許可_でオンにするまでです。これによりあなたのSSHキーが承認され、パスワードログインがオフになり、その後にのみポート22が開かれます（ブルートフォースに対してレート制限付き）。同じメニューの_SSHログインを停止_で再びオフになります。
- **Dockerが誤ってポートを世界に開くことはありません。** Omarchyは[ufw-docker](https://github.com/chaifeng/ufw-docker)セットアップを使用して、あなたのコンテナが公開されないようにします。

## ソフトウェアの入手元

デフォルトでは、OmarchyはArch自身のcore/extra/multilibリポジトリ（ARMマシンではArch Linux ARMのもの）と、独自のOmarchy Package Repositoryからのパッケージのみに依存します。AURからソフトウェアをインストールすることもできますが、ベースインストールではそうしません。サードパーティブラウザのような、少数の任意のインストールのみがAURから取得します。

Omarchyの配信インフラ（ISO、Omarchyパッケージ、Archミラー）は、DDoS保護の背後にあるCloudflareのCDNでホストされており、可用性が保たれています。すべて署名されており、[署名キー](#signing-keys)を参照してください。

## 使用済みマシンを譲渡する

マシンを他の誰かに譲る場合、再インストールする必要はありません。Omarchyメニューで_削除 > 工場出荷時リセット_を実行し、確認のために`reset`と入力し、求められたらドライブ暗号化パスワードを入力して、再起動してください。

それにより、すべてのユーザーアカウントと`/home`内のすべてが消去され、インストール以降に加えたすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティも消去されます：ネットワーク接続、ホストキー、その他すべてです。再び起動するのは最初の起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、それによって暗号化されている場合はドライブのロックも解除されます。

先に知っておくべきことが3つあります：

- インストーラが取得するベースライン[スナップショット](48-system-snapshots.md)を復元することで機能するため、Omarchy ISOからインストールされたマシンでのみ利用できます。
- 工場出荷時リセットは安全な消去ではありません。暗号化されていないドライブではファイルを削除し、暗号化されたドライブではそこにあったものを再暗号化することなくパスワードを変更します。データが機密性の高いものだった場合は、再インストールしてマシンを譲渡する前に、ドライブメーカーの安全な消去手順を使用してください。
- Secure Bootをオンにしていた場合は、リセットの前に[オフに](#turn-off-secure-boot)してください。Secure Bootのためにsystemd-bootに移行したマシンは元のブートローダーに戻るため、次の所有者は最初からSecure Bootをセットアップします。

## 署名キー

すべてのOmarchy ISOとパッケージは署名されているため、ダウンロードしたものがOmarchyが公開したものであることを確認できます。すべてのISO署名とOmarchyリポジトリパッケージの公開鍵は`40DFB630FF42BCFFB047046CF0134EE680CAC571`です（[openpgp.orgで確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring`パッケージにも含まれており、将来のキー変更があなたのマシンに届く手段でもあります。

任意のISOリリースの署名は、そのURLに`.sig`を追加することで見つけることができます。例：`https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または`https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`。中国版のISOは代わりに`omarchy-cn`で始まります。例：`https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`。

## Secure Boot

Secure Bootは、コンピュータがブートローダー（Omarchyを起動する小さなプログラム）とカーネルを起動する前に、それらが署名されていることを確認するため、改ざんされたものは起動時に読み込まれることがありません。日常的な使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite)のような一部のゲームには必要です。

ほとんどのIntelおよびAMD PCで機能し、TPM 2.0、ARM SMMU、署名済みARM64カーネル（`linux-omarchy-efi-signed`、対応するSnapdragonノートパソコンなど）を搭載したUEFI ARM64マシンでも機能します。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、またはTPM 2.0やUEFI Secure Bootキー管理のないARMマシンでは利用できません。ZBookにはSecure Bootと競合するスリープ回避策が必要です。

最も簡単なセットアップ方法は、Omarchyメニュー（`Super + Space`）の_設定 > セキュリティ > Secure Boot_であり、以下のすべてを案内し、各再起動後に再び開きます。そのメニュー項目がない場合は、このインストールではSecure Bootを利用できません。以下の手順は、同じことを手作業で行うものです。

いくつかの手順は、かつてBIOSと呼ばれていたファームウェア設定画面である、あなたのUEFI設定で行われます。`systemctl reboot --firmware-setup`で直接再起動して入ることができます。

### 始める前に

諦めることになるものを知ってください：

- Secure Bootがオンの間、ハイバネーションは機能しません。
- 一部の古いスナップショットは復元できません。

次に、以下のそれぞれを確認してください：

- **BitLockerを使用したWindowsがありますか？** UEFI設定で何かを変更する前に、[BitLockerを一時停止](#windows-and-bitlocker)してください。
- **最新ですか？** `omarchy update`を実行し、求められたら再起動してください。
- **TPM 2.0とIOMMUはオンですか？** UEFI設定で、あなたのコンピュータのセキュリティチップである**TPM 2.0**（Intel PTTまたはAMD fTPMとよく呼ばれます）と、デバイスがメモリ内で到達できるものを制限する**IOMMU**（Intel VT-dまたはAMD-Vi）をオンにしてください。
- **Secure Bootキーをクリアできますか？** あなたのUEFI設定でそれが可能でなければなりません。多くのRazer Bladeのような一部のノートパソコンではできず、まだSecure Bootを使用できません。
- **MBRディスクでまだLimineを使用していますか？** OmarchyがSecure Bootのためにsystemd-bootに切り替える前に、EFIシステムパーティションを保持するディスクはGPTを使用しなければなりません。MBR（`dos`）が見つかった場合、切り替えは変更を加える前に停止します。
- **どのブートローダーですか？** `omarchy boot backend`を実行してください。`limine`と表示された場合は、以下の手順ではなくメニューを使用しなければなりません。これは、コンピュータをSecure Bootに必要なブートローダーであるsystemd-bootに先に移行するためです。これには2回の再起動が必要で、元に戻すことはできません。この移行により古いスナップショットが削除され、Windowsがブートメニューから脱落する場合があるため、開始する前にコンピュータ自身のブートメニューでWindowsを起動できることを確認してください。

### Secure Bootをオンにする

1. あなたのコンピュータに準備ができているか確認してください。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備完了です。問題が報告された場合は、それを修正し（[トラブルシューティング](#troubleshooting)を参照）、チェックをもう一度実行してください。

2. すでにOmarchy Secure Bootをセットアップしてそのキーを保持している場合、または`sbctl`でキーを管理している場合は、手順3に進んでください。他のカスタムSecure Bootキーに依存している場合は、ここで停止し、それらのキーを管理している人に確認してください。それらをクリアすると、別のオペレーティングシステムが起動できなくなる場合があります。それ以外の場合は、`systemctl reboot --firmware-setup`でUEFI設定に再起動し、以下の表に示すようにすべてのSecure Bootキーをクリアし、次に保存して終了してください。

3. Omarchyに戻り、Secure Bootキーを登録してください：

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14では、`systemctl reboot --firmware-setup`でUEFI設定に直接再起動し、Omarchyを起動する前に**Secure Boot**を**Enabled**に設定してください。**Clear All Secure Boot Keys**の直後の最初の起動では、HPファームウェアが新しく登録されたキーを1回消去する場合があります（UEFIに直接入った場合でも）。UEFIに**Platform Key: Not Enrolled**とまだ表示されている場合は、保存せずに終了し、もう一度再登録してから、UEFIで**Secure Boot**を有効にしてください。他のモデルでは、通常通り再起動してください。

4. ほとんどのコンピュータは、この後に自分自身でSecure Bootをオンに切り替えます。切り替わらない場合は、UEFI設定でオンにしてください。ASUSボードでは、**OS Type**も**Windows UEFI Mode**に設定してください。

5. 機能していることを確認してください。すべての行に`PASS`と表示されるはずです：

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLockerを一時停止していた場合は、Windowsで起動し、[再びオンに](#windows-and-bitlocker)してください。

### Secure Bootキーをクリアする

**すべて**のキーをクリアするオプションを選択してください。**Restore Factory Keys**、**Reset All Keys**、または**Reset BIOS Defaults**を選択しないでください。メニュー名はモデルによって異なるため、見つからない場合はコンピュータのマニュアルを確認してください。

| ブランド | 見つけられる場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode**を有効にし、次に**Delete All Keys**。Custom Modeはオンのままにしてください。その後、グラフィックスカードを搭載したデスクトップで起動時に画面が黒いままになる場合は、モニターをマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode**ではすべてクリアされません。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、**Provision Factory Default Keys**をオフにして、次に_Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Reset to Setup Mode_。**Reset without saving**を提案された場合は、いいえと答えてください。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBookでは_Boot Options_）：**Clear All Secure Boot Keys**、次に再起動時に確認してください。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot**はオンのままにしてください。 |

### WindowsとBitLocker

BitLockerはWindowsのディスク暗号化であり、ブート設定が変更されると回復キーを要求する場合があります。そのため、WindowsをBitLockerと一緒に使用している場合は、Secure Bootをセットアップしている間、それを一時停止してください。（ここでは一時停止で十分です。OmarchyをWindowsの横にインストールするのは別です：その場合は、BitLockerを[完全にオフに](04-dual-boot-install.md#bitlocker)しなければなりません。）

まず、48桁の回復キーをこのコンピュータ以外の場所に保存してください。次に、UEFI設定を変更する前に、Windowsで管理者としてターミナルを開き、次を実行してください：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerを再びオンにする準備ができたら、コンピュータ自身のブートメニューからWindowsを起動し、管理者ターミナルで次を実行してください。

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootをオフにする

1. WindowsをBitLockerと一緒に使用している場合は、先に[一時停止](#windows-and-bitlocker)してください。
2. `systemctl reboot --firmware-setup`でUEFI設定に再起動し、**Secure Boot**を**Disabled**に設定してください。
3. Omarchyに戻り、次を実行してください：

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLockerを一時停止していた場合は、Windowsで起動し、[再びオンに](#windows-and-bitlocker)してください。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックでDKMSモジュールが言及される | DKMSモジュールはあなたのコンピュータが自らビルドしたドライバーであり、Secure Bootはそれらを読み込むことができません。名前が挙げられた`-dkms`パッケージと`/var/lib/dkms`内のその残りのフォルダーを削除するか、Omarchyの署名付きバージョンに置き換えてください。たとえば`nvidia-open-dkms`に対しては`linux-omarchy-nvidia-open`です。Xboxコントローラーについては、`omarchy install gaming xbox-controllers`を実行してください。署名付きドライバーには、`linux-omarchy`が唯一のカーネルであり、アップデートから保留されていないことが必要です。 |
| TPM 2.0がありません | UEFI設定で**TPM 2.0**（Intel PTTまたはAMD fTPM）をオンにしてください。PCRバンク設定がある場合は、**SHA-256**を選択してください。 |
| IOMMUを利用できません | UEFI設定で**Intel VT-d**または**AMD-Vi**をオンにしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`を実行して再起動してください。 |
| 登録中に`immutable`キーエラーが発生する | あなたのファームウェアが1つのキーだけをクリアした可能性があります。新しいキーでセットアップしている場合は、**すべて**のSecure Bootキーをクリアするオプションを使用してください。 |
| 再起動後に`SecureBoot=0` | UEFI設定で**Secure Boot**をオンにしてください。ASUSボードでは、**OS Type**も**Windows UEFI Mode**に設定してください。 |
| `extra signature`エラー | `sbctl sign`のような別のツールが、Omarchyのブートファイルを再署名しました。`sudo omarchy boot secure status`を実行し、`sbctl tracking`行に記載された各パスに対して`sudo sbctl remove-file <path>`を使用してください。エラーでカーネルが名前として挙げられている場合は、`sudo pacman -S linux-omarchy`で再インストールしてください。ローダーが名として挙げられている場合は、`sudo pacman -S systemd-boot-omarchy-signed`を実行してください。次に`sudo omarchy boot rebuild`を実行してください。Omarchyのファイルに`sbctl sign`を使用しないでください。 |
| 工場出荷時リセットまたはスナップショットの復元が実行を拒否する | 先に[Secure Bootをオフに](#turn-off-secure-boot)してください。 |
