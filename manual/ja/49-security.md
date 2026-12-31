# セキュリティ

Omarchyはセキュリティを極めて真剣に考えている。これは_現実の世界_で_本当の仕事_をするために使えるオペレーティングシステムを目指したものであり、ノートパソコンを紛失してもセキュリティ上の緊急事態にはならないようにしている。箱から出してそのままで、あなたが設定するものは何もなく：

- **現在のOmarchy ISOは、あなたのシステムとファイルを暗号化する。** Linuxの標準的なディスク暗号化であるLUKSを使う。コンピューターを紛失したり盗まれたりしても、ディスクパスワードがあなたのファイルを保護する。古いインストールでは、暗号化なしでセットアップされている場合がある。
- **ファイアウォールはオンになっている。** 家庭内ネットワークに必要なわずかなものを除き、受信トラフィックはすべてブロックされる。[ファイアウォール](#the-firewall)を参照。
- **セキュリティ修正は素早く届く。** Omarchyの基盤であるディストリビューションArchはローリングディストリビューションなので、脆弱性に対する修正はパッケージ化され次第利用できる。`omarchy update` を実行すれば入手できる。
- **あなたのソフトウェアは、限られた少数の提供元からのみ入手される。** [ソフトウェアの入手元](#where-your-software-comes-from)を参照。

この章の残りは、変更できるものについてだ：パスワード、パスワードをいつ求めるか、マシンをどう譲渡するか、そしてSecure Bootだ。指紋とFIDO2によるログインについては、[ハードウェア認証](38-hardware-authentication.md)を参照。

## パスワードの変更

暗号化されたインストールには2つのパスワードがある：1つは起動時にドライブのロックを解除するもの、もう1つはログインと `sudo` 用だ。セットアップでは両者を同じにし、Omarchyメニュー（`Super + Space`）の _Update > Password_ は両方を一緒に変更するので、同じままに保たれる。現在のドライブパスワード、次に新しいパスワードを求め、ドライブのパスワードを変更し、次にログインパスワードをそれに合わせて設定する。

- ドライブ暗号化のないマシンでは、ログインパスワードだけを変更する。
- 変更が中断されたら、_Update > Password_ をもう一度実行する。現在ドライブのロックを解除するパスワードを求め、変更を完了し、ログインパスワードをそれに設定する。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行する。

## コンピューターの共有

_Setup > Users > Add_ で、他の人にあなたのコンピューターのアカウントを与えられる。全員が自分のパスワードを選ぶ。そのパスワードだけで、あなたが誰かを証明できる：コンピューターの起動時に自分のものを入力すれば自分のデスクトップが開き、相手のものを入力すれば相手のデスクトップが開く。ログイン画面も同じように動作する。

人を切り替えるには、画面をロックして相手にパスワードを入力させる。あなたのデスクトップは相手のデスクトップの背後で開いたままになり、相手のをロックして自分のパスワードを入力すれば、離れたときの状態のまま戻ってくる。トップバーの右端にある人アイコンは、誰がサインインしているかと、全員のファイルがどれだけ容量を使っているかを表示する；そこで誰かを選ぶと、画面がロックされる。シャットダウンや再起動のとき、他の誰かがまだサインインしていると警告される。

- **Administrators** はシステムを変更し、人を追加または削除できる。**Standard** ユーザーはできない。
- パスワードはそれぞれ、全員のものと異なっていなければならない。管理者は _Setup > Users_ で誰の新しいパスワードでも設定できる。Standardユーザーは _Update > Password_ で自分のものを変更するが、コンピューターが暗号化されている場合は管理者が行う。
- 暗号化されたコンピューターでは、全員のパスワードがディスクを開くので、ディスクの安全性は、その中で最も弱いパスワードと同じレベルでしかない。アカウントは日常的な使用では互いのファイルに入れないようにするが、ディスクを開けてやり方を知っている人は、その上のすべてを読むことができる。だから、コンピューターを共有するのは信頼できる人だけにすること。
- Disk Lock（下記）は1人用に動作する。2人目を追加すると、それはオフになり、その回復キーも一緒にオフになる。
- 誰かを削除すると、その人のパスワードではディスクを開けなくなる。その人のファイルを保持することもでき、その場合はあなたのものになる。

## パスワード不要の sudo

`sudo` に尋ねるのをやめさせたいときがある。最も多いのは、AIエージェントがあなたのために長時間のシステム作業をしているときだ。_Setup > Security > Passwordless Sudo_ でそれをオンにすると、オフにするまで、再起動後も含めてオンのままになる。警告アイコンが、ほとんどのテーマでは赤く、トップバーの他のインジケーターの隣にずっと表示される。それをクリックするか、コマンドをもう一度実行すると、パスワードなしのsudoがオフになる。ターミナルからは、`omarchy security passwordless sudo` だ。

コマンドが認可エラーまたはクリーンアップエラーを報告したら、再試行する前にそれを解決すること：エラーが出たからといって、パスワードなしのsudoがオフになったわけではない。

この点は冷静に見ておくこと：オンの間は、あなたのユーザーとして実行されているものは何でも、尋ねられることなくrootとして何でもできる。それがまさに目的であり、同時にまさにリスクでもある。

## ディスクロック

TPM 2.0セキュリティチップを搭載したコンピューターでは、_Setup > Security > Disk Lock_ が暗号化ディスクをこのコンピューターに結びつける。起動時に同じディスクパスワードを入力するのは変わらないが、それはチップと一緒でなければ機能しないので、ディスクを取り出したりコピーしたりした人がパスワードだけで開くことはできない。新規インストールでは通常、コンピューターが対応していれば自動的にオンになるが、自分で用意した暗号化ディスクではオフのままになる。

オンにすると、ディスクにすでに回復キーがない限り、回復キーが渡される。パスワードマネージャーに保存すること：チップがリセットされたり交換されたりした場合に、ディスクを開ける。Disk Lockをもう一度選ぶとオフになる。ディスクを別のコンピューターに移したり、マザーボードを交換したりする前には、オフにすべきだ。ターミナルでは、`omarchy security tpm` が同じことをする。

## パスワード不要のログイン

一部のマシンは、ディスクパスワードを入力する人がいない状態で起動しなければならない：リモートマシン、自宅サーバー、またはエージェントに任せたマシンだ。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れるので、マシンはあなたのデスクトップまでまっすぐ起動する。スリープから復帰するときや、アイドル画面から戻るときもパスワードを求められなくなるので、求められるのは自分で画面をロックしたときだけだ。トップバーに警告アイコンが表示されたままオンが続き、そのアイコンをクリックするか、もう一度実行してオフにすると、ディスクからキーが削除される。

オンにしている間、暗号化はマシンを持ち去った人からそのマシンをもう保護しない：キーはマシンと一緒に移動する。必要な期間だけオンにすること。（そうしたマシンの手をかけないインストールについては、[無人インストール](06-unattended-installs.md)を参照。）

## SSHキー

TPM（2016年以降のほとんどのノートパソコンに組み込まれているセキュリティチップ）を搭載したすべてのコンピューターは、そのチップに結びつけられた独自のSSHキーを持つことができる。秘密のものがあなたのコンピューター間でコピーされることは決してなく、ノートパソコンを紛失したらキーを1つ削除すればよい。このコンピューターの公開鍵を見るには、`omarchy security ssh key` を実行する。初めてのときは、キーが作成される。

このキーはパスフレーズもプロンプトもなしで動作し、そのファイルは他のどのマシンでも役に立たないので、コピーして他で使うことはできない。このコンピューターであなたとして実行されているプログラムは、実行中にそれを使用することはできる。TPMキーはEd25519ではなくECDSAであり、GitHubとOpenSSHの両方が受け入れる。

Apple Silicon Macなど、TPMのないコンピューターはOmarchyからキーを受け取らない。パスフレーズ付きで、自分のものを持ち込むこと。

あなたのコンピューター間でキーを使うには、`gh auth login` でサインインして、SSHメニューにPublishとRevokeを表示させる。

1. 各コンピューターで _Setup > Security > SSH > Publish Key to GitHub_ を選ぶか、`omarchy security ssh publish` を実行する。まだキーがなければ作成し、コピーし、GitHubの追加ページを開く。コンピューターの名前でタイトルを付けると、区別できる。それにより、SSH経由で `git push` もできるようになる。
2. ログインしたいコンピューターで、_Setup > Security > SSH > Allow Logins_ を選び、GitHubからキーを取得することを選択する。
3. コンピューターを追加または引退させるときは、ログインする側のコンピューターで _Setup > Security > SSH > Sync Keys from GitHub_ を選ぶ（または `omarchy security ssh sync` を実行する）。その後公開されたキーを追加し、GitHubから削除したキーを削除する。手動で追加したキーはそのまま残される。各アカウントはそのGitHubアカウントIDに固定されているので、他の誰かがあなたのユーザー名を乗っ取っても、同期はその人のキーを通すのではなく拒否する。自分のアカウント名を変更した後は、新しい名前で同期すること。

コンピューターを引退させる、または紛失したものを遮断するには、_Setup > Security > SSH > Revoke Key on GitHub_ を選ぶ（または `omarchy security ssh revoke` を実行する）。GitHubのあなたのキーのページを開き、このコンピューターのフィンガープリントを表示するので、正しいものを削除でき、次に手順3のように同期する。GitHubアカウントの最後のキーを削除した場合、同期はあなたを締め出すのではなく拒否するので、`~/.ssh/authorized_keys` からその `github:` 行を手動で削除すること。

同期されたアカウントのすべてのキーにすでにローカルのSSH制限がある場合、同期はそのGitHubアカウントIDを `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに記録する。制限付きキーを保持したまま同期を停止するには、そのコメントを削除すること。

GitHubは、1年間GitHubで使われていないキーを削除する。他のコンピューターにログインするためだけに使われるコンピューターはそのようにして外れ、次の同期でそのアクセスが削除される。

## SSHエージェント

TPMを搭載したコンピューターでは、Omarchyは箱から出してすぐ使えるSSHエージェントを実行する：このコンピューターのキーを保持するTPMエージェントだ。`ssh-add` で追加した他のキーは、その背後にあるOpenSSH独自のエージェントに渡されるので、1つのエージェントが両方を処理し、キーのパスフレーズはログインごとに1回入力するだけだ。

以前に古いgcrエージェントを設定していた場合、Omarchyはそれをそのままにしている。移行するには _Setup > Security > SSH > Switch to TPM_ を選び、ログアウトして再度ログインする。このコンピューターのキーが作成され、`~/.ssh/config` がsshをgcrに送っている場合、その行をTPMエージェントに向けるようにし、古いファイルを `~/.ssh/config.bak` として保持する。gcrがキーリングからロック解除していたキーを解除するには、ログインごとに `ssh-add path/to/private-key` を実行すること。

SSHに1Passwordを使う場合、`~/.ssh/config` の `IdentityAgent` 行はsshをこのコンピューターのキーを素通りさせるため、`omarchy security ssh key` がそのことを伝える。TPMキーを使うにはその行を削除するか、両方を保持すること：`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` に、TPMエージェントが1Passwordのキーにも到達できるようにする方法が書かれている。

## ファイアウォール

ファイアウォールはデフォルトでオンになっており、少数の例外を除き、受信トラフィックをすべてブロックする：

| 許可される受信 | 理由 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS (port 5353) | ネットワーク上のプリンターや他のデバイスが互いを見つけられるようにする。あなたのコンピューター名もそこで通知する。 |
| Ping, DHCP, and UPnP discovery | ルーターからアドレスを取得することを含む、UFWの標準的な許可 |
| DockerコンテナからのDNSクエリ | Dockerがコンテナに与えるプライベートアドレス範囲から、コンピューター自身のリゾルバーであるDockerブリッジアドレス（172.17.0.1）でのみ受け入れられる |

開いていると思いがちだが、ロックダウンされているものがさらに2つある：

- **SSHはオフ** であり、_Setup > Security > SSH > Allow Logins_ でオンにするまでオフのままだ。それによりSSHキーが認可され、パスワードログインがオフになり、その後でのみport 22が開かれる（ブルートフォースに対してレート制限付き）。同じメニューの _Stop Logins_ で再びオフになる。
- **Dockerが誤って世界にポートを開くことはできない。** Omarchyは [ufw-docker](https://github.com/chaifeng/ufw-docker) のセットアップを使い、コンテナが公開されないようにしている。

## ソフトウェアの入手元

デフォルトでは、OmarchyはArch独自のcore/extra/multilibリポジトリ（ARMマシンではArch Linux ARMのもの）と、独自のOmarchy Package Repositoryからのパッケージだけに依存する。組み込みのブラウザーとエディターのインストーラーもこれらのリポジトリを使う。_Install > AUR_ を使ってAURからソフトウェアをインストールすることもできる。

Omarchyの配布インフラストラクチャ（ISO、Omarchyパッケージ、Archミラー）はCloudflareのCDNでホストされ、そのDDoS保護の背後にあるため、利用可能性が保たれる。すべてに署名されており、[署名キー](#signing-keys)を参照。

## 使用済みのマシンを譲渡する

マシンを他の人に譲る場合、再インストールする必要はない。Omarchyメニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力し、再起動する。

それにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティがクリアされる：ネットワーク接続、ホストキー、その他すべてだ。再び起動するのは初回起動時のセットアップウィザードであり、新しい所有者が自分の名前とパスワードを入力できる状態になっている。そのパスワードは、ドライブが暗号化されていればそのロックも解除する。

先に知っておくべきことが3つある：

- インストーラーが取得するベースラインの[スナップショット](48-system-snapshots.md)を復元することで動作するので、Omarchy ISOからインストールされたマシンでのみ利用できる。
- ファクトリーリセットはセキュア消去ではない。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは、そこにあったものを再暗号化することなくパスワードを変更する。データが機密性の高いものだった場合は、再インストールしてマシンを譲る前に、ドライブメーカーのセキュア消去手順を使うこと。
- Secure Bootをオンにしていた場合は、リセット前に[オフに](#turn-off-secure-boot)すること。Secure Bootのためにsystemd-bootに移行したマシンは元のブートローダーに戻るので、次の所有者はSecure Bootを最初からセットアップする。

## 署名キー

すべてのOmarchy ISOとパッケージは署名されているので、ダウンロードしたものがOmarchyが公開したものだと確認できる。すべてのISO署名とOmarchyリポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ（[openpgp.orgで検証](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来の鍵変更があなたのマシンに届く方法でもある。

どのISOリリースの署名も、そのURLに `.sig` を追加することで見つけられる。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` だ。中国版のISOは代わりに `omarchy-cn` で始まり、例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` のようになる。

## Secure Boot

Secure Bootにより、コンピューターはブートローダー（Omarchyを起動する小さなプログラム）とカーネルを起動する前に、それらが署名されているかをチェックするので、改ざんされたものが起動時に読み込まれることはない。日常的な使用には必要ないが、[Fortnite](23-gaming.md#fortnite)のような一部のゲームには必要だ。

ほとんどのIntelおよびAMD PCで動作し、TPM 2.0、ARM SMMU、および署名済みARM64カーネル（`linux-omarchy-efi-signed`、対応するSnapdragonノートパソコンなど）を備えたUEFI ARM64マシンでも動作する。Mac、Raspberry Pi、Steam Deck、またはTPM 2.0やUEFI Secure Bootキー管理のないARMマシンでは利用できない。

最も簡単なセットアップ方法は、Omarchyメニュー（`Super + Space`）の _Setup > Security > Secure Boot_ であり、セットアップを案内し、再起動のたびに再び開く。そのメニュー項目がない場合、このインストールではSecure Bootは利用できない。以下の手順は、同じことを手動で行うものだ。MSIボードでは、[Secure Bootをオンにする](#turn-on-secure-boot)の手順4のファームウェアプリセットも確認すること。

いくつかの手順はUEFI設定、以前はBIOSと呼ばれていたファームウェア設定画面で行う。`systemctl reboot --firmware-setup` で直接そこへ再起動する。

### 始める前に

失うものを知っておくこと：

- Secure Bootがオンの間は、ハイバネーションは動作しない。
- 一部の古いスナップショットは復元できない。

次に、これらをそれぞれ確認すること：

- **BitLocker付きのWindows？** UEFI設定で何かを変更する前に、[BitLockerを一時停止](#windows-and-bitlocker)すること。
- **最新の状態か？** `omarchy update` を実行し、求められたら再起動すること。
- **TPM 2.0とIOMMUはオンか？** UEFI設定で、**TPM 2.0**（あなたのコンピューターのセキュリティチップで、Intel PTTやAMD fTPMと呼ばれることが多い）と、**IOMMU**（デバイスがメモリ内で到達できる範囲を制限するもので、Intel VT-dやAMD-Vi）をオンにすること。
- **Secure Bootキーをクリアできるか？** UEFI設定でそれが可能でなければならない。一部のノートパソコン、多くのRazer Bladeなどはできず、まだSecure Bootを使えない。
- **MBRディスクでまだLimineを使っているか？** OmarchyがSecure Bootのためにsystemd-bootに切り替える前に、EFIシステムパーティションを保持するディスクはGPTを使わなければならない。切り替えは、MBR（`dos`）が見つかれば変更を行う前に停止する。
- **どのブートローダーか？** `omarchy boot backend` を実行する。`limine` と表示されたら、以下の手順ではなくメニューを使わなければならない。なぜなら、まずコンピューターをSecure Bootに必要なブートローダーであるsystemd-bootに移行するからだ。それには2回の再起動が必要で、元に戻せない。この移行により古いスナップショットが削除され、Windowsがブートメニューから消える場合があるので、始める前にコンピューター自身のブートメニューでWindowsを起動できることを確認すること。

### Secure Bootをオンにする

1. コンピューターの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備はできている。問題が報告されたら、それを修正し（[トラブルシューティング](#troubleshooting)を参照）、チェックをもう一度実行する。

2. すでにOmarchy Secure Bootをセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、手順3に進む。他のカスタムSecure Bootキーに依存している場合は、ここで停止し、それらのキーを管理している人に確認すること。それらを変更すると、別のオペレーティングシステムが起動しなくなる場合がある。そうでなければ、`systemctl reboot --firmware-setup` でUEFI設定に再起動し、以下のあなたのファームウェア向け手順に従ってSetup Modeに入る。最終的な変更を保存し、Omarchyを起動する。

3. Omarchyに戻り、Secure Bootキーを登録する：

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14では、`systemctl reboot --firmware-setup` でUEFI設定に直接再起動し、Omarchyを起動する前に **Secure Boot** を **Enabled** に設定する。**Clear All Secure Boot Keys** の直後の初回起動では、HPファームウェアが新しく登録されたキーを1回消去する場合がある（UEFIに直接入った場合でも）；UEFIにまだ **Platform Key: Not Enrolled** と表示されたら、保存せずに終了し、もう一度登録し直し、次にUEFIで **Secure Boot** を有効にする。他のモデルでは、通常どおり再起動する。

4. ほとんどのコンピューターはこの後、自動的にSecure Bootをオンにする。オンにならない場合は、UEFI設定でオンにする。ASUSボードでは、**OS Type** も **Windows UEFI Mode** に設定する。

   MSIボードでは、UEFI設定に **Secure Boot Preset** オプションがある場合、Secure Bootが自動的にオンになった場合でも、**Maximum Security** に設定されていることを確認する。BitLockerを一時停止した場合は、再開する前にこれを行うこと。**Hardware/OS Compatibility** プリセットは、署名チェックに失敗するブートコンポーネントを許可する場合がある。

5. 動作しているか確認する。すべての行に `PASS` と表示されるはずだ：

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLockerを一時停止した場合は、Windowsを起動し、[再びオンにする](#windows-and-bitlocker)。

### Secure Bootキーのクリア

あなたのファームウェア向け手順を使ってSetup Modeに入る。他のブランドでは、**すべて** のSecure Bootキーをクリアするオプションを選択する。**Restore Factory Keys** は、それらの手順で求められたときだけ選択する。**Reset All Keys** と **Reset BIOS Defaults** は避けること。メニュー名はモデルによって異なるので、オプションが見つからなければコンピューターのマニュアルを確認すること。

| ブランド | どこで見つけるか |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にし、次に **Delete All Keys** を実行する。Custom Modeはオンのままにする。InsydeH2Oの _Security_ メニューがあるモデル（XPS 13 DX13260など）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を有効にし、**Delete all Keys** を **YES** に設定する；再起動時に表示される確認コードを受け入れる。[トラブルシューティング](#troubleshooting)を参照。その後、グラフィックスカードを搭載したデスクトップで画面が起動時に黒いままになる場合は、モニターを代わりにマザーボードに接続すること。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされない。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を実行する。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_ を実行する。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_ を実行する。**Reset without saving** を提案されたら、いいえと答える。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を実行する。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBookでは _Boot Options_）：**Clear All Secure Boot Keys** を実行し、再起動時に確認する。 |
| **Framework** | _Security > Secure Boot > PK Options_：**Platform Key (PK)** だけを削除する。PKを削除する間は、**Enforce Secure Boot** をそのままにする。**Erase all Secure Boot Settings** は避けること。影響を受けるファームウェアでは、LinuxからSecure Bootの状態が見えなくなる場合がある。すでにキーを消去した場合は、**Enforce Secure Boot** をオフにし、**Restore Secure Boot to Factory Settings** を選択し、保存してOmarchyを1回起動する。ファームウェアに戻ってPKを削除し、Omarchyがキーを登録するまで **Enforce Secure Boot** をオフのままにする。登録して再起動した後、Secure Bootがオフのままなら、UEFIで **Enforce Secure Boot** を再びオンにする。 |

### WindowsとBitLocker

BitLockerはWindowsのディスク暗号化であり、ブートセットアップが変更されると回復キーを要求する場合がある。だから、BitLocker付きのWindowsも使う場合は、Secure Bootをセットアップする間、それを一時停止すること。（ここでは一時停止で十分だ。Windowsの隣にOmarchyをインストールするのは別であり、その場合はBitLockerを[完全にオフにする](04-dual-boot-install.md#bitlocker)必要がある。）

まず、48桁の回復キーをこのコンピューター以外の場所に保存する。次に、UEFI設定を変更する前に、Windowsで管理者としてターミナルを開き、以下を実行する：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerを再びオンにする準備ができたら、コンピューター自身のブートメニューからWindowsを起動し、管理者ターミナルで以下を実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootをオフにする

1. BitLocker付きのWindowsを使う場合は、まず[それを一時停止](#windows-and-bitlocker)する。
2. `systemctl reboot --firmware-setup` でUEFI設定に再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchyに戻り、以下を実行する：

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLockerを一時停止した場合は、Windowsを起動し、[再びオンにする](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 修正 |
|---|---|
| チェックでDKMSモジュールが言及される | DKMSモジュールはあなたのコンピューターが自分でビルドしたドライバーであり、Secure Bootはそれらを読み込めない。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` に残ったフォルダーを削除するか、Omarchyの署名済みバージョンに置き換える。例えば `nvidia-open-dkms` に対しては `linux-omarchy-nvidia-open` だ。Xboxコントローラーについては、`omarchy install gaming xbox-controllers` を実行する。署名済みドライバーには、`linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要だ。 |
| TPM 2.0がない | UEFI設定で **TPM 2.0**（Intel PTTまたはAMD fTPM）をオンにする。PCRバンク設定がある場合は、**SHA-256** を選択する。 |
| IOMMUが利用できない | UEFI設定で **Intel VT-d** または **AMD-Vi** をオンにする。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行し、再起動する。 |
| 登録中に `immutable` キーエラーが出る | 既存のファームウェアキーが登録をブロックしている場合がある。新しいキーでセットアップする場合は、[あなたのファームウェア向け手順](#clearing-secure-boot-keys)に従ってSetup Modeに入る。 |
| セットアップが繰り返しキーのクリアを求める、またはUEFIが **Audit Mode** しか提供しない | 影響を受けるDellファームウェアでは、すべてのSecure Bootキーをクリアし、UEFIで **Audit Mode** を選択する。XPS 13 DX13260のInsydeH2Oファームウェア（_Security_ タブ）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定し、次に _Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れる。ファームウェアがAudit Modeの間は、Secure Bootの強制はオフのままになる。Omarchyを起動し、_Setup > Security > Secure Boot_ を開く。提案されたら **Re-enroll Secure Boot keys** を選択し、次に **Enable Secure Boot now?** を確認し、ウィザードの再起動指示に従う。 |
| 再起動後に `SecureBoot=0` になる | UEFI設定で **Secure Boot** をオンにする。ASUSボードでは、**OS Type** も **Windows UEFI Mode** に設定する。 |
| `extra signature` エラーが出る | `sbctl sign` のような別のツールが、Omarchyのブートファイルを再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使う。エラーがカーネルを名指ししている場合は、`sudo pacman -S linux-omarchy` で再インストールする。ローダーを名指ししている場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行する。次に `sudo omarchy boot rebuild` を実行する。Omarchyのファイルに `sbctl sign` を使わないこと。 |
| ファクトリーリセットまたはスナップショット復元が実行を拒否する | まず[Secure Bootをオフにする](#turn-off-secure-boot)。 |
