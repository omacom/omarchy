# セキュリティ

Omarchyはセキュリティを極めて真剣に考えている。これは、ノートパソコンを失うことがセキュリティ上の緊急事態につながってはならない、_現実の世界_で_本物の仕事_をするために使えるオペレーティングシステムを目指したものだ。初期状態で、あなたが何も設定しなくても、こうなっている。

- **現在のOmarchy ISOはシステムとファイルを暗号化する。** 標準的なLinuxディスク暗号化であるLUKSを使う。コンピューターを紛失したり盗まれたりしても、ディスクのパスワードがファイルを守る。古いインストールでは、暗号化なしでセットアップされている場合がある。
- **ファイアウォールは有効になっている。** 家庭内ネットワークに必要なわずかなものを除き、受信トラフィックはすべてブロックされる。[ファイアウォール](#the-firewall)を参照のこと。
- **セキュリティ修正は迅速に届く。** Omarchyの基盤であるArchはローリングリリースのディストリビューションなので、脆弱性への修正はパッケージ化され次第利用できる。`omarchy update`を実行すれば手に入る。
- **ソフトウェアは短いリストの提供元からのみ入手する。** [ソフトウェアの入手元](#where-your-software-comes-from)を参照のこと。

この章の残りは、あなたが変更できることについてだ。パスワード、コンピューターがパスワードを求めるタイミング、コンピューターを譲渡する方法、そしてSecure Bootだ。指紋認証とFIDO2ログインについては、[hardware authentication](38-hardware-authentication.md)を参照のこと。

## パスワードを変更する

暗号化されたインストールにはパスワードが2つある。1つは起動時にドライブのロックを解除し、もう1つはログインと`sudo`用だ。セットアップでは両方を同じにし、Omarchyメニュー（`Super + Space`）の_Update > Password_で両方を一緒に変更するので、同じ状態が保たれる。現在のドライブのパスワード、次に新しいパスワードを求め、ドライブのパスワードを変更してから、それに合わせてログインパスワードを設定する。

- ドライブ暗号化のないコンピューターでは、ログインパスワードだけが変更される。
- 変更が中断された場合は、_Update > Password_をもう一度実行すること。今ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで`omarchy drive password`を実行する。

## パスワードなしのsudo

`sudo`にパスワードを求めさせたくない場合がある。AIエージェントに長時間のシステム作業を任せているときが最も多い。_Setup > Security > Passwordless Sudo_でそれを有効にすると、オフにするまで、再起動後も有効なままになる。ほとんどのテーマでは赤い警告アイコンが、上部バーの他のインジケーターの横にずっと表示される。それをクリックするか、コマンドをもう一度実行すると、パスワードなしのsudoがオフになる。ターミナルからは`omarchy security passwordless sudo`だ。

このコマンドが認可エラーやクリーンアップエラーを報告した場合は、もう一度試す前に解決すること。エラーが出たからといって、パスワードなしのsudoがオフになったわけではない。

この機能については冷静に理解しておくこと。有効な間は、あなたのユーザーで実行されているものはすべて、求められることなくrootとして何でもできる。それがこの機能の目的そのものであり、同時にリスクそのものでもある。

## Disk lock

TPM 2.0セキュリティチップを搭載したコンピューターでは、_Setup > Security > Disk Lock_で暗号化ディスクをこのコンピューターに結び付けられる。起動時に同じディスクパスワードを入力する点は変わらないが、それはチップと組み合わさって初めて機能するので、誰かがディスクを取り出したりコピーしたりしても、パスワードだけでは開けない。新しいインストールでは通常、コンピューターが対応していれば自動的に有効になるが、自分で用意した暗号化ディスクではオフのままになる。

有効にすると、ディスクにまだリカバリキーがなければ、リカバリキーが渡される。パスワードマネージャーに保存すること。チップがリセットされたり交換されたりした場合に、それでディスクを開ける。オフにするにはDisk Lockをもう一度選ぶ。ディスクを別のコンピューターに移す前や、マザーボードを交換する前にオフにすべきだ。ターミナルでは`omarchy security tpm`が同じことをする。

## パスワードなしのログイン

ディスクのパスワードを入力する人がそばにいない状態で起動しなければならないコンピューターもある。リモートのコンピューター、家庭用サーバー、エージェントに任せたコンピューターだ。_Setup > Security > Passwordless Login_は、ディスクのロックを解除するキーをブートイメージに入れるので、コンピューターはそのままデスクトップまで起動する。スリープから復帰したときもパスワードを求めなくなる。そのアイコンをクリックするか、もう一度実行してオフにするまで有効なままで、上部バーに警告アイコンが表示される。オフにすると、キーはディスクから削除される。

有効な間は、暗号化はそのコンピューターを手に入れた人からコンピューターを守らなくなる。キーがコンピューターと一緒に移動するからだ。必要な間だけ有効にすること。（そうしたコンピューターの無人インストールについては、[unattended installs](06-unattended-installs.md)を参照のこと。）

## SSHキー

2016年以降のほとんどのノートパソコンに内蔵されているセキュリティチップであるTPMを搭載したすべてのコンピューターは、そのチップに結び付けられた独自のSSHキーを持てる。秘密のものがコンピューター間でコピーされることは決してなく、ノートパソコンを失ってもキーを1つ削除するだけで済む。`omarchy security ssh key`を実行すると、このコンピューターの公開キーが表示される。初回はキーが作成される。

このキーはパスフレーズもプロンプトもなしに機能し、そのファイルは他のどのコンピューターでも役に立たないので、コピーして持ち出して他で使うことはできない。このコンピューター上であなたとして実行されているプログラムは、実行中にそのキーを使える。TPMキーはEd25519ではなくECDSAで、GitHubとOpenSSHの両方が受け付ける。

Apple Silicon MacのようなTPMのないコンピューターには、Omarchyからのキーはない。パスフレーズ付きのものを自分で用意すること。

コンピューター間でこのキーを使うには、`gh auth login`でサインインし、SSHメニューにPublishとRevokeを表示させる。

1. 各コンピューターで_Setup > Security > SSH > Publish Key to GitHub_を選ぶか、`omarchy security ssh publish`を実行する。まだキーがなければ作成し、コピーして、GitHubのキー追加ページを開く。コンピューターの名前をタイトルにして、区別できるようにすること。それでSSH経由で`git push`もできるようになる。
2. ログインしたいコンピューターで、_Setup > Security > SSH > Allow Logins_を選んで、GitHubからキーを取得することを選択する。
3. コンピューターを追加したり退役させたりしたら、ログインするコンピューターで_Setup > Security > SSH > Sync Keys from GitHub_を選ぶ（または`omarchy security ssh sync`を実行する）。それ以降に公開されたキーを追加し、GitHubで削除したキーを削除する。手作業で追加したキーはそのまま残される。各アカウントはGitHubアカウントIDに固定されるので、誰かがあなたのユーザー名を引き継いでも、同期は彼らのキーを受け入れるのではなく拒否する。自分のアカウント名を変更した後は、新しい名前で同期すること。

コンピューターを退役させるか、失ったコンピューターを締め出すには、_Setup > Security > SSH > Revoke Key on GitHub_を選ぶ（または`omarchy security ssh revoke`を実行する）。GitHubのあなたのキーのページを開き、このコンピューターのフィンガープリントを表示するので、正しいものを削除でき、次に手順3のとおり同期する。GitHubアカウントの最後のキーを削除すると、同期はあなたを締め出すのではなく拒否するので、`~/.ssh/authorized_keys`からその`github:`行を手作業で削除すること。

同期されたアカウントのすべてのキーにすでにローカルSSH制限がある場合、同期はそのGitHubアカウントIDを`~/.ssh/authorized_keys`の`# omarchy-ssh-sync`コメントに記録する。制限付きキーを保持したまま同期を停止するには、そのコメントを削除すること。

GitHubは、GitHubで1年間使われていないキーを削除する。他のコンピューターへのログインにしか使われないコンピューターは、そのようにして外れ、次の同期でそのアクセスが削除される。

## SSHエージェント

TPMを搭載したコンピューターでは、Omarchyは最初からSSHエージェントを実行する。このコンピューターのキーを保持するTPMエージェントだ。`ssh-add`で追加した他のキーは、その背後にあるOpenSSH自体のエージェントに送られるので、1つのエージェントが両方に対応し、キーのパスフレーズはログインごとに1回入力するだけだ。

以前に古いgcrエージェントをセットアップしていた場合、Omarchyはそれをそのままにしている。_Setup > Security > SSH > Switch to TPM_を選んで移行し、ログアウトしてから再度ログインすること。このコンピューターのキーが作成され、`~/.ssh/config`がsshをgcrに送っている場合は、その行をTPMエージェントに向けるよう変更し、古いファイルを`~/.ssh/config.bak`として保持する。ログインのたびに`ssh-add path/to/private-key`を実行して、gcrがキーリングからロック解除していたキーのロックを解除すること。

SSHに1Passwordを使う場合、`~/.ssh/config`の`IdentityAgent`行によりsshはこのコンピューターのキーを迂回し、`omarchy security ssh key`もその旨を表示する。その行を削除してTPMキーを使うか、両方を保持すること。`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`には、TPMエージェントが1Passwordのキーにも到達できるようにする方法が示されている。

## ファイアウォール

ファイアウォールはデフォルトで有効で、受信トラフィックをすべてブロックするが、例外がいくつかある。

| 許可される受信 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/)ファイル共有 |
| Multicast DNS (port 5353) | プリンターやその他のデバイスがネットワーク上で互いを見つけられるようにする。そこにあなたのコンピューター名も通知される。 |
| Ping、DHCP、UPnP discovery | ルーターからアドレスを取得することを含む、UFWの標準的な許可 |
| DockerコンテナからのDNSクエリ | Dockerがコンテナに割り当てるプライベートアドレス範囲から、Dockerブリッジアドレス（172.17.0.1）にあるコンピューター自体のリゾルバでのみ受け付けられる |

開いていると思いがちなものが、さらに2つロックダウンされている。

- **SSHはオフになっている**。_Setup > Security > SSH > Allow Logins_でオンにするまでそうだ。これによりSSHキーが認可され、パスワードログインがオフになり、その後でのみポート22が開かれる（ブルートフォースに対してレート制限付き）。同じメニューの_Stop Logins_で再びオフになる。
- **Dockerはうっかりポートを世界に開けない。** Omarchyは[ufw-docker](https://github.com/chaifeng/ufw-docker)セットアップを使い、コンテナが公開されないようにする。

## ソフトウェアの入手元

デフォルトでは、OmarchyはArch自体のcore/extra/multilibリポジトリ（ARMコンピューターではArch Linux ARMのもの）と、独自のOmarchy Package Repositoryからのパッケージにのみ依存する。AURからソフトウェアをインストールできるが、基本インストールではそうしない。第3者ブラウザのような、少数のオプションインストールだけがAURから取得する。

Omarchyの配布インフラ（ISO、Omarchyパッケージ、Archミラー）はCloudflareのCDNでホストされ、そのDDoS保護の背後にあるので、利用可能性が保たれる。すべてに署名されている。詳細は[signing keys](#signing-keys)を参照のこと。

## すでに使ったコンピューターを譲渡する

コンピューターを他の人に譲る場合、再インストールする必要はない。Omarchyメニューで_Remove > Factory Reset_を実行し、確認として`reset`と入力し、求められたらドライブ暗号化パスワードを入力して、再起動すること。

これにより、すべてのユーザーアカウントと`/home`内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、コンピューターの識別情報（ネットワーク接続、ホストキーなどすべて）が消去される。再起動して戻ってくるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができている。そのパスワードで、ドライブが暗号化されていればドライブのロックも解除される。

先に知っておくべきことが3つある。

- これは、インストーラーが取得したベースライン[snapshot](48-system-snapshots.md)を復元することで機能するので、Omarchy ISOからインストールしたコンピューターでのみ利用できる。
- 工場出荷時リセットはセキュア消去ではない。暗号化されていないドライブではファイルが削除され、暗号化されたドライブでは再暗号化せずにパスワードが変更される。データが機密であった場合は、ドライブメーカーのセキュア消去手順を使ってから再インストールし、コンピューターを譲渡すること。
- Secure Bootを有効にした場合は、リセット前に[turn it off](#turn-off-secure-boot)すること。Secure Bootのためにsystemd-bootに移行したコンピューターは元のブートローダーに戻るので、次の所有者はSecure Bootを最初からセットアップする。

## Signing Keys

すべてのOmarchy ISOとパッケージには署名されているので、ダウンロードしたものがOmarchyが公開したものであることを確認できる。すべてのISO署名とOmarchyリポジトリパッケージ用の公開キーは`40DFB630FF42BCFFB047046CF0134EE680CAC571`だ（[verify at openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring`パッケージにも含まれており、将来のキー変更があなたのコンピューターに届く方法でもある。

任意のISOリリースの署名は、そのURLに`.sig`を追加することで見つけられる。例えば`https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`だ。中国版のISOは代わりに`omarchy-cn`で始まる。例えば`https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`だ。

## Secure Boot

Secure Bootにより、コンピューターはブートローダー（Omarchyを起動する小さなプログラム）とカーネルが署名されていることを起動前に確認するので、改ざんされたものは起動時に読み込めない。日常的な使用には必要ないが、[Fortnite](23-gaming.md#fortnite)のような一部のゲームには必要だ。

ほとんどのIntelおよびAMD PC、そしてTPM 2.0、ARM SMMU、署名付きARM64カーネル（`linux-omarchy-efi-signed`、対応Snapdragonノートパソコンなど）を備えたUEFI ARM64コンピューターで機能する。Mac、Raspberry Pi、Steam Deck、TPM 2.0やUEFI Secure Bootキー管理のないARMコンピューターでは利用できない。

最も簡単なセットアップ方法は、Omarchyメニュー（`Super + Space`）の_Setup > Security > Secure Boot_で、セットアップを案内し、再起動のたびに再び開く。そのメニュー項目がない場合、Secure Bootはこのインストールでは利用できない。以下の手順は、同じことを手作業で行うものだ。MSIボードでは、[Turn on Secure Boot](#turn-on-secure-boot)の手順4にあるファームウェアプリセットも確認すること。

いくつかの手順は、以前BIOSと呼ばれていたファームウェアセットアップ画面であるUEFI設定で行われる。`systemctl reboot --firmware-setup`で直接再起動して入れる。

### 始める前に

諦めることになるものを知っておくこと。

- Secure Bootが有効な間は、休止状態は機能しない。
- 一部の古いスナップショットは復元できない。

次に、以下のそれぞれを確認すること。

- **WindowsとBitLockerを使っているか？** UEFI設定で何かを変更する前に、[Suspend BitLocker](#windows-and-bitlocker)すること。
- **最新状態か？** `omarchy update`を実行し、求められたら再起動すること。
- **TPM 2.0とIOMMUは有効か？** UEFI設定で、コンピューターのセキュリティチップである**TPM 2.0**（Intel PTTまたはAMD fTPMと呼ばれることが多い）と、デバイスがメモリ内のどこにアクセスできるかを制限する**IOMMU**（Intel VT-dまたはAMD-Vi）を有効にすること。
- **Secure Bootキーを消去できるか？** UEFI設定でそれが可能でなければならない。多くのRazer Bladeのような一部のノートパソコンではできず、まだSecure Bootを使えない。
- **MBRディスクでまだLimineを使っているか？** OmarchyがSecure Boot用にsystemd-bootに切り替えられる前に、EFIシステムパーティションがあるディスクはGPTを使わなければならない。切り替えでは、MBR（`dos`）が見つかると変更を行う前に停止する。
- **どのブートローダーか？** `omarchy boot backend`を実行すること。`limine`と表示された場合は、以下の手順ではなくメニューを使わなければならない。まずコンピューターがSecure Bootに必要なsystemd-bootに移行されるからだ。これには2回の再起動が必要で、元に戻せない。移行により古いスナップショットは削除され、Windowsがブートメニューから消える場合があるので、始める前にコンピューター自体のブートメニューでWindowsを起動できることを確認すること。

### Turn on Secure Boot

1. コンピューターの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も表示されなければ、準備ができている。問題が報告された場合は修正し（[Troubleshooting](#troubleshooting)を参照）、チェックをもう一度実行すること。

2. Omarchy Secure Bootをすでにセットアップしてそのキーを保持している場合、または`sbctl`でキーを管理している場合は、手順3に進むこと。他のカスタムSecure Bootキーに依存している場合は、ここで停止し、それらのキーを管理している人に確認すること。それらを変更すると、他のオペレーティングシステムが起動しなくなる場合がある。それ以外の場合は、`systemctl reboot --firmware-setup`でUEFI設定に再起動し、以下のお使いのファームウェア向け手順に従ってSetup Modeに入ること。最後の変更を保存してOmarchyを起動する。

3. Omarchyに戻り、Secure Bootキーを登録する。

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14では、`systemctl reboot --firmware-setup`で直接UEFI設定に再起動し、Omarchyを起動する前に**Secure Boot**を**Enabled**に設定すること。**Clear All Secure Boot Keys**の直後の初回起動では、HPファームウェアが新しく登録されたキーを一度消去する場合がある（UEFIに直接入った場合でも）。UEFIに依然として**Platform Key: Not Enrolled**と表示される場合は、保存せずに終了し、もう一度登録してから、UEFIで**Secure Boot**を有効にすること。他のモデルでは、通常どおり再起動する。

4. ほとんどのコンピューターはこの後で自動的にSecure Bootを有効にする。そうならない場合は、UEFI設定で有効にすること。ASUSボードでは、**OS Type**も**Windows UEFI Mode**に設定すること。

   MSIボードでは、UEFI設定に**Secure Boot Preset**オプションがある場合、Secure Bootが自動的に有効になった場合でも、**Maximum Security**に設定されていることを確認すること。BitLockerを一時停止した場合は、それを再開する前にこれを行うこと。**Hardware/OS Compatibility**プリセットでは、署名チェックに失敗するブートコンポーネントが許可される場合がある。

5. 機能しているか確認する。すべての行で`PASS`と表示されるはずだ。

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLockerを一時停止した場合は、Windowsを起動して[turn it back on](#windows-and-bitlocker)すること。

### Clearing Secure Boot keys

お使いのファームウェア向け手順でSetup Modeに入ること。他のブランドでは、**すべて**のSecure Bootキーを消去するオプションを選択すること。**Restore Factory Keys**は、それらの手順で指定されている場合にのみ選択すること。**Reset All Keys**と**Reset BIOS Defaults**は避けること。メニュー名はモデルによって異なるので、オプションが見つからない場合はコンピューターのマニュアルを確認すること。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode**を有効にし、次に**Delete All Keys**。Custom Modeはオンのままにすること。InsydeH2O _Security_メニューがあるモデル（XPS 13 DX13260など）では、**Secure Boot**を**Enabled**に、**Select Secure Mode**を**Audit Mode**に設定し、次に_Expert Key Management_で**Custom Mode**を有効にし、**Delete all Keys**を**YES**に設定すること。再起動時に表示される確認コードを受け入れること。[Troubleshooting](#troubleshooting)を参照のこと。グラフィックスカードを搭載したデスクトップで、その後起動時に画面が黒いままになる場合は、モニターをマザーボードに接続すること。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode**ではすべて消去されない。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、**Provision Factory Default Keys**をオフにし、次に_Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Reset to Setup Mode_。**Reset without saving**が提示された場合は、いいえと答えること。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode**を**Custom**に設定し、次に_Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBookでは_Boot Options_）：**Clear All Secure Boot Keys**を実行し、再起動時に確認すること。 |
| **Framework** | _Security > Secure Boot > PK Options_：**Platform Key (PK)**のみを削除すること。PKを削除する間は、**Enforce Secure Boot**はそのままにすること。**Erase all Secure Boot Settings**は避けること。影響を受けるファームウェアでは、Secure Bootの状態がLinuxから見えなくなる場合がある。すでにキーを消去した場合は、**Enforce Secure Boot**をオフにし、**Restore Secure Boot to Factory Settings**を選択し、保存してOmarchyを一度起動すること。ファームウェアに戻ってPKを削除し、Omarchyがキーを登録するまで**Enforce Secure Boot**はオフのままにすること。登録して再起動した後もSecure Bootがオフのままの場合は、UEFIで**Enforce Secure Boot**を再びオンにすること。 |

### Windows and BitLocker

BitLockerはWindowsのディスク暗号化で、ブートセットアップが変更されるとリカバリキーを要求する場合がある。そのため、BitLocker付きのWindowsも使う場合は、Secure Bootをセットアップする間、それを一時停止すること。（ここでは一時停止で十分だ。OmarchyをWindowsの隣にインストールする場合は異なる。その場合はBitLockerを[完全にオフにする](04-dual-boot-install.md#bitlocker)必要がある。）

まず、48桁のリカバリキーをこのコンピューター以外の場所に保存すること。次に、UEFI設定を変更する前に、Windowsで管理者としてターミナルを開き、以下を実行すること。

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerを再び有効にする準備ができたら、コンピューター自体のブートメニューからWindowsを起動し、管理者ターミナルでこれを実行すること。

```powershell
manage-bde -protectors -enable C:
```

### Turn off Secure Boot

1. WindowsとBitLockerを使う場合は、まず[suspend it](#windows-and-bitlocker)こと。
2. `systemctl reboot --firmware-setup`でUEFI設定に再起動し、**Secure Boot**を**Disabled**に設定する。
3. Omarchyに戻り、以下を実行する。

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLockerを一時停止した場合は、Windowsを起動して[turn it back on](#windows-and-bitlocker)すること。

### Troubleshooting

| 問題 | 修正方法 |
|---|---|
| チェックでDKMSモジュールが言及される | DKMSモジュールは、あなたのコンピューターが自らビルドしたドライバーで、Secure Bootでは読み込めない。名前が挙げられた`-dkms`パッケージと、`/var/lib/dkms`内の残りのフォルダーを削除するか、Omarchyの署名付きバージョンに置き換えること。例えば`nvidia-open-dkms`に対しては`linux-omarchy-nvidia-open`だ。Xboxコントローラーについては、`omarchy install gaming xbox-controllers`を実行すること。署名付きドライバーには、`linux-omarchy`が唯一のカーネルで、アップデートが保留されていないことが必要だ。 |
| TPM 2.0がない | UEFI設定で**TPM 2.0**（Intel PTTまたはAMD fTPM）を有効にすること。PCRバンク設定がある場合は、**SHA-256**を選択すること。 |
| IOMMUが利用できない | UEFI設定で**Intel VT-d**または**AMD-Vi**を有効にすること。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`を実行して再起動すること。 |
| 登録中の`immutable`キーエラー | 既存のファームウェアキーが登録をブロックしている場合がある。新しいキーでセットアップする場合は、[お使いのファームウェア向け手順](#clearing-secure-boot-keys)に従ってSetup Modeに入ること。 |
| セットアップでキーの消去を繰り返し求められる、またはUEFIが**Audit Mode**しか提供しない | 影響を受けるDellファームウェアでは、すべてのSecure Bootキーを消去し、UEFIで**Audit Mode**を選択すること。XPS 13 DX13260 InsydeH2Oファームウェア（_Security_タブ）では、**Secure Boot**を**Enabled**に、**Select Secure Mode**を**Audit Mode**に設定し、次に_Expert Key Management_で**Custom Mode**を**Enabled**、**Delete all Keys**を**YES**に設定し、再起動時に表示される確認コードを受け入れること。ファームウェアがAudit Modeの間は、Secure Bootの強制はオフのままになる。Omarchyを起動し、_Setup > Security > Secure Boot_を開くこと。提示された場合は**Re-enroll Secure Boot keys**を選択し、次に**Enable Secure Boot now?**を確認し、ウィザードの再起動指示に従うこと。 |
| 再起動後に`SecureBoot=0` | UEFI設定で**Secure Boot**を有効にすること。ASUSボードでは、**OS Type**も**Windows UEFI Mode**に設定すること。 |
| `extra signature`エラー | `sbctl sign`のような他のツールがOmarchyのブートファイルに再署名した。`sudo omarchy boot secure status`を実行し、`sbctl tracking`行に列挙されている各パスに対して`sudo sbctl remove-file <path>`を使うこと。エラーでカーネルが名指しされている場合は、`sudo pacman -S linux-omarchy`で再インストールすること。ローダーが名指しされている場合は、`sudo pacman -S systemd-boot-omarchy-signed`を実行すること。次に`sudo omarchy boot rebuild`を実行すること。Omarchyのファイルに`sbctl sign`を使わないこと。 |
| 工場出荷時リセットやスナップショットの復元が実行を拒否する | まず[Turn off Secure Boot](#turn-off-secure-boot)すること。 |
