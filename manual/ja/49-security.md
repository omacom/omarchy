# セキュリティ

Omarchyはセキュリティを極めて真剣に考えている。これは、_現実の世界_で_実際の仕事_をするために使えるOSとして作られており、ラップトップを失うことがセキュリティ上の緊急事態につながってはならない。箱から出してすぐに、あなたが何も設定しなくても:

- **現在のOmarchy ISOは、あなたのシステムとファイルを暗号化する。** 標準的なLinuxディスク暗号化であるLUKSを使う。コンピュータを紛失したり盗まれたりしても、ディスクパスワードがあなたのファイルを守る。古いインストールでは、暗号化なしでセットアップされている場合がある。
- **ファイアウォールは有効になっている。** 家庭内ネットワークに必要なわずかなものを除き、すべての受信トラフィックをブロックする。[ファイアウォール](#the-firewall)を参照すること。
- **セキュリティ修正は迅速に届く。** OmarchyのベースであるArchはローリングリリースのディストリビューションなので、脆弱性への修正はパッケージ化され次第利用できる。`omarchy update`を実行すれば手に入る。
- **あなたのソフトウェアは、短いリストの提供元からのみ取得される。** [ソフトウェアの提供元](#where-your-software-comes-from)を参照すること。

この章の残りは、あなたが変更できるものについてだ: パスワード、マシンがいつパスワードを尋ねるか、マシンをどのように譲り渡すか、そしてSecure Bootだ。指紋認証とFIDO2ログインについては、[ハードウェア認証](38-hardware-authentication.md)を参照すること。

## パスワードの変更

暗号化されたインストールには2つのパスワードがある: 1つは起動時にドライブのロックを解除し、もう1つはログインと`sudo`用だ。セットアップでは両者を同じにし、Omarchyメニュー(`Super + Space`)の_Update > Password_で両方を一緒に変更するので、同じ状態が保たれる。現在のドライブパスワード、次に新しいパスワードを尋ね、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定する。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更する。
- 変更が中断された場合は、_Update > Password_をもう一度実行する。現在ドライブのロックを解除するパスワードを尋ね、変更を完了し、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで`omarchy drive password`を実行する。

## パスワードなしのsudo

`sudo`に尋ねられるのをやめさせたい場合がある。AIエージェントに長時間のシステム作業を任せているときが最も多い。_Setup > Security > Passwordless Sudo_は、アクセスを許可する期間を尋ねる: **15分**、**1時間**、**1日**、または**永続的**だ。アクセスが有効な間、トップバーの他のインジケーターの横に赤い警告アイコンが表示される。それをクリックするか、コマンドをもう一度実行するとアクセスをオフにできる。`omarchy sudo passwordless 30`で独自の分数(1から1440まで)を渡すことも、`omarchy sudo passwordless permanent`を使うこともできる。

時間制限付きアクセスは自動的に期限切れになる。期限を跨いだサスペンドからの復帰直後も含む。コンピュータを再起動すると早期に終了する。永続的アクセスは再起動後も存続し、無効にするまで有効なままになる。

Omarchyのアップデートで時間制限付きアクセスが早期に終了する場合がある。また、コマンドが認可またはクリーンアップのエラーを報告した場合は、再試行する前に解決すること: エラーはパスワードなしアクセスがオフになったことを意味しない。

この点ははっきり理解しておくこと: 有効な間、あなたのユーザーとして実行されているものは何でも、尋ねられることなくrootとして何でもできる。それがまさに目的であり、まさにリスクでもある。

## パスワードなしのログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもある: リモートマシン、ホームサーバー、エージェントに任せたマシンなどだ。_Setup > Security > Passwordless Login_はディスクのロックを解除するキーをブートイメージに入れるので、マシンは**次回の起動**、**次の3回の起動**、または**常時**、デスクトップまでまっすぐ起動する。スリープからの復帰でもパスワードを尋ねられなくなる。もう一度実行するとオフになり、キーがディスクから削除される。

有効な間、暗号化はマシンを奪った相手からマシンを守らなくなる: キーが一緒に付いてくるからだ。必要な期間だけ有効にすること。(そのようなマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md)を参照すること。)

## SSHエージェント

SSHキーにパスフレーズがある場合、`ssh`や`git push`のたびに尋ねられる。SSHエージェントはロック解除されたキーをあなたのために保持するので、パスフレーズを一度入力すればよい。Omarchyは標準では1つも実行しないが、有効化は1ステップだ:

1. Omarchyメニューで_Setup > Security > SSH Agent_を選ぶ。
2. ログアウトして再度ログインし、すべてのアプリがそれを認識できるようにする。

パスフレーズ付きのキーを初めて使うとき、ダイアログがパスフレーズを尋ね、二度と尋ねられないようにキーリングに記憶するオプションがある。

オフにするには、_Remove > Services > SSH Agent_を選び、ログアウトして再度ログインする。

SSHキーに1Passwordを使っている場合は、これは不要だ。1Passwordには独自のエージェントがある。

## ファイアウォール

ファイアウォールはデフォルトで有効で、いくつかの例外を除きすべての受信トラフィックをブロックする:

| 受信を許可 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/)ファイル共有 |
| Multicast DNS (port 5353) | プリンターやネットワーク上の他のデバイスが互いを見つけられるようにする。あなたのコンピュータの名前もそこで通知する。 |
| Ping、DHCP、UPnP discovery | ルーターからアドレスを取得することを含む、UFWの標準的な許可 |
| DockerコンテナーからのDNSクエリ | Dockerがコンテナーに与えるプライベートアドレス範囲から、コンピュータ自身のリゾルバーであるDockerブリッジアドレス(172.17.0.1)でのみ受け付ける |

開いていると予想するかもしれないが、ロックダウンされているものがあと2つある:

- **SSHはオフ**で、_Setup > Security > SSHD_でオンにするまでそのままだ。これはあなたのSSHキーを認可し、パスワードログインをオフにし、その後でのみポート22を開く(ブルートフォースに対してレート制限付き)。
- **Dockerが誤ってポートを世界に開くことはできない。** Omarchyは[ufw-docker](https://github.com/chaifeng/ufw-docker)セットアップを使い、コンテナーが公開されないようにする。

## ソフトウェアの提供元

デフォルトでは、OmarchyはArch自身のcore/extra/multilibリポジトリ(ARMマシンではArch Linux ARMのもの)と独自のOmarchy Package Repositoryのパッケージだけに依存する。AURからソフトウェアをインストールできるが、ベースインストールではそうしない。サードパーティ製ブラウザーのように、わずかなオプションインストールだけがAURから取得する。

Omarchyの配布インフラ(ISO、Omarchyパッケージ、Archミラー)はCloudflareのCDN上にホストされ、そのDDoS保護の背後にあるため、利用可能性が保たれる。すべて署名されている。[署名キー](#signing-keys)を参照すること。

## すでに使ったマシンを譲り渡す

マシンを他の人に譲る場合、再インストールする必要はない。Omarchyメニューで_Remove > Factory Reset_を実行し、確認のために`reset`と入力し、求められたらドライブ暗号化パスワードを入力して、再起動する。

これによりすべてのユーザーアカウントと`/home`内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティもクリアされる: ネットワーク接続、ホストキー、その他すべてだ。再起動してくるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができている。そのパスワードで、暗号化されていればドライブのロックも解除される。

事前に知っておくべき3つのこと:

- インストーラーが取得するベースライン[スナップショット](48-system-snapshots.md)を復元することで動作するので、Omarchy ISOからインストールされたマシンでのみ利用できる。
- 工場出荷時リセットはセキュアイレースではない。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは再暗号化することなくパスワードを変更する。データが機密だった場合は、再インストールしてマシンを譲る前に、ドライブメーカーのセキュアイレース手順を使うこと。
- Secure Bootを有効にした場合は、リセット前に[オフにする](#turn-off-secure-boot)こと。Secure Bootのためにsystemd-bootに移行したマシンは元のブートローダーに戻るので、次の所有者はSecure Bootを最初からセットアップする。

## 署名キー

すべてのOmarchy ISOとパッケージは署名されているので、ダウンロードしたものがOmarchyが公開したものであることを確認できる。すべてのISO署名とOmarchyリポジトリパッケージの公開鍵は`40DFB630FF42BCFFB047046CF0134EE680CAC571`だ([openpgp.orgで確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring`パッケージにも含まれており、将来のキー変更があなたのマシンに届く方法でもある。

任意のISOリリースの署名は、そのURLに`.sig`を追加することで見つけられる。例えば`https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または`https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`だ。中国版のISOは代わりに`omarchy-cn`で始まる。例えば`https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`だ。

## Secure Boot

Secure Bootは、ブートローダー(Omarchyを起動する小さなプログラム)とカーネルが起動前に署名されていることをコンピュータに確認させ、改ざんされたものが起動時にロードされないようにする。日常使用には必要ないが、[Fortnite](23-gaming.md#fortnite)のように必要とするゲームもある。

ほとんどのIntelおよびAMD PCで動作し、TPM 2.0、ARM SMMU、署名済みARM64カーネル(`linux-omarchy-efi-signed`、対応するSnapdragonラップトップなど)を備えたUEFI ARM64マシンでも動作する。Mac、Raspberry Pi、Steam Deck、HP ZBook Ultra G3a 16、またはTPM 2.0やUEFI Secure Bootキー管理のないARMマシンでは利用できない。ZBookにはSecure Bootと競合するスリープ回避策が必要だ。

セットアップする最も簡単な方法は、Omarchyメニュー(`Super + Space`)の_Setup > Security > Secure Boot_で、以下のすべてを案内し、再起動のたびに再び開く。そのメニュー項目がない場合は、このインストールではSecure Bootを利用できない。以下の手順は、同じことを手作業で行うものだ。

いくつかの手順は、以前BIOSと呼ばれていたファームウェアセットアップ画面であるUEFI設定で行われる。`systemctl reboot --firmware-setup`で直接再起動して入ることができる。

### 開始する前に

諦めるものを理解すること:

- Secure Bootが有効な間、ハイバネーションは動作しない。
- 一部の古いスナップショットは復元できない。

次に、以下のそれぞれを確認すること:

- **WindowsとBitLocker?** UEFI設定で何かを変更する前に、[BitLockerを一時停止](#windows-and-bitlocker)する。
- **最新状態か?** `omarchy update`を実行し、求められたら再起動する。
- **TPM 2.0とIOMMUは有効か?** UEFI設定で、コンピュータ内のセキュリティチップである**TPM 2.0**(Intel PTTまたはAMD fTPMと呼ばれることが多い)と、デバイスがメモリ内で到達できる範囲を隔離する**IOMMU**(Intel VT-dまたはAMD-Vi)を有効にする。
- **Secure Bootキーをクリアできるか?** UEFI設定でできなければならない。多くのRazer Bladeのような一部のラップトップではできず、まだSecure Bootを使えない。
- **どのブートローダーか?** `omarchy boot backend`を実行する。`limine`と表示された場合は、以下の手順ではなくメニューを使わなければならない。まずコンピュータを、Secure Bootが必要とするブートローダーであるsystemd-bootに移行するからだ。これには2回の再起動が必要で、元に戻せない。この移行で古いスナップショットが削除され、Windowsがブートメニューから消える場合があるので、開始前にコンピュータ自身のブートメニューでWindowsを起動できることを確認すること。

### Secure Bootを有効にする

1. コンピュータの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備ができている。問題が報告された場合は、それを修正し([トラブルシューティング](#troubleshooting)を参照)、チェックを再実行する。

2. すでにOmarchy Secure Bootをセットアップしてそのキーを保持している場合、または`sbctl`でキーを管理している場合は、手順3に進む。他のカスタムSecure Bootキーに依存している場合は、ここで停止し、それらのキーを管理している人に確認すること。それらをクリアすると、別のオペレーティングシステムが起動できなくなる場合がある。それ以外の場合は、`systemctl reboot --firmware-setup`でUEFI設定に再起動し、以下の表に示すようにすべてのSecure Bootキーをクリアしてから、保存して終了する。

3. Omarchyに戻り、Secure Bootキーを登録する:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14では、`systemctl reboot --firmware-setup`でUEFI設定に直接再起動し、Omarchyを起動する前に**Secure Boot**を**Enabled**に設定する。**Clear All Secure Boot Keys**の直後の初回起動では、HPファームウェアが新しく登録されたキーを一度消去する場合がある(UEFIに直接入った場合でも)。UEFIにまだ**Platform Key: Not Enrolled**と表示されている場合は、保存せずに終了し、もう一度登録してから、UEFIで**Secure Boot**を有効にする。他のモデルでは、通常通り再起動する。

4. ほとんどのコンピュータでは、この後にSecure Bootが自動的に有効になる。そうならない場合は、UEFI設定で有効にする。ASUSボードでは、**OS Type**も**Windows UEFI Mode**に設定する。

5. 動作していることを確認する。すべての行が`PASS`と表示されるはずだ:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLockerを一時停止した場合は、Windowsを起動して[再度有効にする](#windows-and-bitlocker)。

### Secure Bootキーのクリア

**すべて**のキーをクリアするオプションを選ぶこと。**Restore Factory Keys**、**Reset All Keys**、または**Reset BIOS Defaults**を選んではいけない。メニュー名はモデルによって異なるので、見つからない場合はコンピュータのマニュアルを確認すること。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**を有効にし、次に**Delete All Keys**。Custom Modeはオンのままにする。グラフィックスカードを搭載したデスクトップで、その後起動時に画面が真っ黒なままになる場合は、モニターをマザーボードに接続する。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode**ですべてがクリアされない。 |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**を**Custom**に設定し、**Provision Factory Default Keys**をオフにし、次に_Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Reset to Setup Mode_。**Reset without saving**が提案された場合は、いいえと答える。 |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_(OmniBookでは_Boot Options_): **Clear All Secure Boot Keys**、次に再起動時に確認する。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot**はオンのままにする。 |

### WindowsとBitLocker

BitLockerはWindowsのディスク暗号化で、ブートセットアップが変更されると回復キーを要求する場合がある。そのため、WindowsとBitLockerも使っている場合は、Secure Bootをセットアップする間は一時停止すること。(ここでは一時停止で十分だ。OmarchyをWindowsの隣にインストールする場合は異なる: その場合は、BitLockerを[完全にオフにしなければならない](04-dual-boot-install.md#bitlocker)。)

まず、48桁の回復キーをこのコンピュータ以外の場所に保存する。次に、UEFI設定を変更する前に、Windowsで管理者としてターミナルを開き、以下を実行する:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerを再度有効にする準備ができたら、コンピュータ自身のブートメニューからWindowsを起動し、管理者ターミナルで以下を実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootをオフにする

1. WindowsとBitLockerを使っている場合は、まず[一時停止](#windows-and-bitlocker)する。
2. `systemctl reboot --firmware-setup`でUEFI設定に再起動し、**Secure Boot**を**Disabled**に設定する。
3. Omarchyに戻り、以下を実行する:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLockerを一時停止した場合は、Windowsを起動して[再度有効にする](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 修正 |
|---|---|
| チェックでDKMSモジュールが言及される | DKMSモジュールはコンピュータが自分でビルドしたドライバーで、Secure Bootはそれらをロードできない。名前が挙げられた`-dkms`パッケージと`/var/lib/dkms`内の残りのフォルダーを削除するか、`nvidia-open-dkms`に対する`linux-omarchy-nvidia-open`のように、Omarchyの署名済みバージョンに置き換える。Xboxコントローラーについては、`omarchy install gaming xbox-controllers`を実行する。署名済みドライバーには、`linux-omarchy`が唯一のカーネルであり、アップデートから保留されていないことが必要だ。 |
| TPM 2.0がない | UEFI設定で**TPM 2.0**(Intel PTTまたはAMD fTPM)を有効にする。PCRバンク設定がある場合は、**SHA-256**を選ぶ。 |
| IOMMUが利用できない | UEFI設定で**Intel VT-d**または**AMD-Vi**を有効にする。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`を実行し、再起動する。 |
| 登録中の`immutable`キーエラー | ファームウェアが1つのキーだけをクリアした可能性がある。新しいキーでセットアップする場合は、**すべて**のSecure Bootキーをクリアするオプションを使う。 |
| 再起動後の`SecureBoot=0` | UEFI設定で**Secure Boot**を有効にする。ASUSボードでは、**OS Type**も**Windows UEFI Mode**に設定する。 |
| `extra signature`エラー | `sbctl sign`などの別のツールがOmarchyのブートファイルを再署名した。`sudo omarchy boot secure status`を実行し、`sbctl tracking`行に列挙された各パスに対して`sudo sbctl remove-file <path>`を使う。エラーがカーネルを名指ししている場合は、`sudo pacman -S linux-omarchy`で再インストールする。ローダーを名指ししている場合は、`sudo pacman -S systemd-boot-omarchy-signed`を実行する。次に`sudo omarchy boot rebuild`を実行する。Omarchyのファイルに`sbctl sign`を使ってはいけない。 |
| 工場出荷時リセットまたはスナップショット復元が実行を拒否する | まず[Secure Bootをオフにする](#turn-off-secure-boot)。 |
