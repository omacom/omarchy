# セキュリティ

Omarchy はセキュリティを極めて真剣に考えています。これは _Real Work_ を _Real World_ で行うために使えるオペレーティングシステムを目指したものであり、ノートパソコンを失うことがセキュリティ上の緊急事態につながってはなりません。箱から出してそのまま、何も設定しなくても、以下の状態になっています。

- **現在の Omarchy ISO はシステムとファイルを暗号化します。** 標準的な Linux ディスク暗号化である LUKS を使います。ディスクパスワードが、コンピュータを紛失したり盗まれたりした場合にファイルを守ります。古いインストールでは、暗号化なしでセットアップされている場合があります。
- **ファイアウォールはオンです。** 家庭内ネットワークに必要なわずかなものを除き、着信トラフィックはすべてブロックされます。[ファイアウォール](#the-firewall)を参照してください。
- **セキュリティ修正は迅速に届きます。** Omarchy の基盤である Arch はローリングリリースのディストリビューションなので、脆弱性に対する修正はパッケージ化され次第利用できます。`omarchy update` を実行すれば手に入ります。
- **ソフトウェアは短いリストの入手元からのみ取得します。** [ソフトウェアの入手元](#where-your-software-comes-from)を参照してください。

この章の残りは、変更できる事柄についてです。パスワード、パスワードが求められるタイミング、マシンの譲渡方法、そして Secure Boot です。指紋認証と FIDO2 ログインについては、[ハードウェア認証](38-hardware-authentication.md)を参照してください。

## パスワードの変更

暗号化されたインストールには 2 つのパスワードがあります。1 つは起動時にドライブのロックを解除するもので、もう 1 つはログインと `sudo` 用です。セットアップでは両方が同じに設定され、Omarchy メニュー（`Super + Space`）の _Update > Password_ で両方を一緒に変更できるので、同じ状態が保たれます。現在のドライブパスワードを聞かれた後、新しいパスワードを聞かれ、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定します。

- ドライブ暗号化のないマシンでは、ログインパスワードだけが変更されます。
- 変更が中断された場合は、_Update > Password_ をもう一度実行してください。現在ドライブのロックを解除できるパスワードを聞かれ、変更を完了して、ログインパスワードをそれに設定します。
- 別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy drive password` を実行してください。

## パスワードなしの sudo

`sudo` にいちいち聞かれるのをやめさせたい場合があります。最も多いのは、AI エージェントに長時間のシステム作業を任せているときです。_Setup > Security > Passwordless Sudo_ でこれをオンにすると、再起動をまたいでも、自分でオフにするまでオンのままになります。警告アイコンが表示され、ほとんどのテーマでは赤色で、トップバーの他のインジケーターの横にずっと表示されます。それをクリックするか、コマンドをもう一度実行すると、パスワードなしの sudo がオフになります。ターミナルからは `omarchy security passwordless sudo` です。

コマンドが認証エラーやクリーンアップエラーを報告した場合は、もう一度試す前に解決してください。エラーが出たからといって、パスワードなしの sudo がオフになっているとは限りません。

ここは冷静に考えてください。オンになっている間、あなたのユーザーとして実行されるものはすべて、確認なしに root として何でもできます。それがこの機能の目的そのものであり、同時にリスクそのものでもあります。

## ディスクロック

TPM 2.0 セキュリティチップを搭載したコンピュータでは、_Setup > Security > Disk Lock_ によって暗号化ディスクがこのコンピュータに結び付けられます。起動時には同じディスクパスワードを入力しますが、それはチップと組み合わせた場合にのみ機能します。そのため、誰かがディスクを取り出したりコピーしたりしても、パスワードだけでは開けません。新規インストールでは通常、コンピュータが対応していれば自動的にオンになりますが、自分で用意した暗号化ディスクではオフのままになります。

オンにすると、ディスクにすでに回復キーがない限り、回復キーが発行されます。パスワードマネージャーに保存してください。チップがリセットされたり交換されたりした場合に、そのキーでディスクを開けます。もう一度 Disk Lock を選択するとオフになります。ディスクを別のコンピュータに移す前や、マザーボードを交換する前には、オフにしておくべきです。ターミナルでは `omarchy security tpm` が同じことを行います。

## パスワードなしのログイン

誰もディスクパスワードを入力する人がいない状態で起動しなければならないマシンもあります。リモートマシン、ホームサーバー、あるいはエージェントに任せたマシンです。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れるため、マシンはデスクトップまでまっすぐ起動します。スリープから復帰したときもパスワードを聞かれなくなります。アイコンをクリックするか、もう一度実行してオフにするまでオンのままで、トップバーに警告アイコンが表示されます。オフにすると、そのキーはディスクから削除されます。

オンになっている間、暗号化はそのマシンを持ち去る誰かからマシンを守らなくなります。キーがマシンと一緒に移動するからです。必要な期間だけオンにしてください。（そのようなマシンのハンズオフインストールについては、[無人インストール](06-unattended-installs.md)を参照してください。）

## SSH キー

TPM を搭載したすべてのコンピュータは、2016 年以降のほとんどのノートパソコンに内蔵されているセキュリティチップに、そのチップに結び付けられた独自の SSH キーを持つことができます。秘密の情報がコンピュータ間でコピーされることは決してなく、ノートパソコンを失ってもキーを 1 つ削除するだけです。`omarchy security ssh key` を実行すると、このコンピュータの公開鍵が表示されます。初めて実行するときに作成されます。

このキーはパスフレーズもプロンプトもなしで機能し、そのファイルは他のどのマシンでも役に立たないため、コピーして持ち出して他の場所で使うことはできません。ただし、このコンピュータ上であなたとして実行されているプログラムは、実行中にそのキーを使うことができます。TPM キーは Ed25519 ではなく ECDSA であり、GitHub と OpenSSH の両方が受け入れます。

Apple Silicon Mac のように TPM のないコンピュータは、Omarchy からキーを取得できません。自分のキーを持ち込み、パスフレーズを設定してください。

コンピュータ間でキーを使うには、`gh auth login` でサインインして、SSH メニューに Publish と Revoke を表示させてください。

1. 各コンピュータで _Setup > Security > SSH > Publish Key to GitHub_ を選択するか、`omarchy security ssh publish` を実行してください。キーがまだなければ作成し、コピーして、GitHub のキー追加ページを開きます。コンピュータの名前をタイトルにして、区別できるようにしてください。これにより、SSH 経由で `git push` することもできるようになります。
2. ログインしたいコンピュータで、_Setup > Security > SSH > Allow Logins_ を選択し、GitHub からキーを取得することを選んでください。
3. コンピュータを追加したり引退させたりするときは、ログインするコンピュータで _Setup > Security > SSH > Sync Keys from GitHub_ を選択するか、`omarchy security ssh sync` を実行してください。それ以降に公開されたキーが追加され、GitHub から削除したキーが削除されます。手動で追加したキーはそのまま残ります。各アカウントは GitHub アカウント ID に固定されているため、誰かがあなたのユーザー名を乗っ取っても、同期は彼らのキーを入れるのではなく拒否します。自分のアカウント名を変更した後は、新しい名前で同期してください。

コンピュータを引退させる場合、あるいは失ったコンピュータを締め出す場合は、_Setup > Security > SSH > Revoke Key on GitHub_ を選択するか、`omarchy security ssh revoke` を実行してください。GitHub のあなたのキーのページが開き、このコンピュータのフィンガープリントが表示されるので、正しいものを削除できます。その後、手順 3 のように同期してください。GitHub アカウントの最後のキーを削除すると、同期はあなたを締め出すのではなく拒否します。そのため、`~/.ssh/authorized_keys` からその `github:` 行を手動で削除してください。

同期されたアカウントのすべてのキーにすでにローカル SSH 制限がある場合、同期は `~/.ssh/authorized_keys` の `# omarchy-ssh-sync` コメントに GitHub アカウント ID を記録します。そのコメントを削除すると、制限されたキーを保持したまま同期を停止できます。

GitHub は、1 年間 GitHub で使われていないキーを削除します。他のコンピュータへのログインにしか使われないコンピュータは、そのようにして脱落し、次の同期でそのアクセスが削除されます。

## SSH エージェント

TPM を搭載したコンピュータでは、Omarchy は箱から出してそのまま SSH エージェントを実行します。TPM エージェントであり、このコンピュータのキーを保持します。`ssh-add` で追加した他のキーは、その背後にある OpenSSH 独自のエージェントに送られるため、1 つのエージェントで両方に対応し、キーのパスフレーズはログインごとに 1 回入力するだけです。

以前に古い gcr エージェントをセットアップしていた場合、Omarchy はそのままにしています。移行するには _Setup > Security > SSH > Switch to TPM_ を選択し、ログアウトしてから再度ログインしてください。このコンピュータのキーが作成され、`~/.ssh/config` が ssh を gcr に送信している場合は、その行が TPM エージェントを指すように変更され、古いファイルは `~/.ssh/config.bak` として保持されます。gcr がキーリングからロックを解除していたキーを解除するには、ログインのたびに `ssh-add path/to/private-key` を実行してください。

SSH に 1Password を使用している場合、`~/.ssh/config` の `IdentityAgent` 行が、このコンピュータのキーをバイパスして ssh を送信します。`omarchy security ssh key` がその旨を表示します。その行を削除すると TPM キーが使えます。あるいは両方を保持することもできます。`~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` には、TPM エージェントが 1Password のキーにも到達できるようにする方法が示されています。

## ファイアウォール

ファイアウォールはデフォルトでオンになっており、すべての着信トラフィックをブロックしますが、いくつか例外があります。

| 許可されるもの | 理由 |
| --- | --- |
| ポート 53317 | [LocalSend](https://localsend.org/) ファイル共有 |
| Multicast DNS（ポート 5353） | ネットワーク上のプリンターやその他のデバイスが互いを見つけられるようにします。また、あなたのコンピュータ名もそこで通知されます。 |
| Ping、DHCP、UPnP 検出 | ルーターからアドレスを取得することなどを含む、UFW の標準的な許可 |
| Docker コンテナからの DNS クエリ | Docker ブリッジアドレス（172.17.0.1）、つまりコンピュータ自身のリゾルバーでのみ受け付けられ、Docker がコンテナに割り当てるプライベートアドレス範囲からのものに限ります |

開いていると思われるかもしれない、さらに 2 つがロックダウンされています。

- **SSH はオフです。** _Setup > Security > SSH > Allow Logins_ でオンにするまではオフのままです。これにより SSH キーが承認され、パスワードログインがオフになり、その後に初めてポート 22 が開かれます（ブルートフォースに対してレート制限付き）。同じメニューの _Stop Logins_ で再びオフになります。
- **Docker は偶然に世界へポートを開くことができません。** Omarchy は [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使用して、コンテナが公開されないようにします。

## ソフトウェアの入手元

デフォルトでは、Omarchy は Arch 自身の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、独自の Omarchy Package Repository からのパッケージにのみ依存します。内蔵のブラウザーとエディターのインストーラーもこれらのリポジトリを使用します。_Install > AUR_ を使用すれば、AUR からソフトウェアをインストールすることもできます。

Omarchy の配布インフラストラクチャ（ISO、Omarchy パッケージ、Arch ミラー）は Cloudflare の CDN 上でホストされ、その DDoS 防御の背後にあるため、可用性が保たれます。すべて署名されています。[署名キー](#signing-keys)を参照してください。

## 使用済みのマシンを譲渡する

マシンを他の人に譲渡する場合、再インストールする必要はありません。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められればドライブ暗号化パスワードを入力して、再起動してください。

これにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンの識別情報がクリアされます。ネットワーク接続、ホストキーなどすべてです。再び起動するのは最初の起動時のセットアップウィザードであり、新しい所有者が自分の名前とパスワードを入力する準備ができています。そのパスワードで、暗号化されている場合はドライブのロックも解除されます。

まず知っておくべきことが 3 つあります。

- これは、インストーラーが取得したベースラインの[スナップショット](48-system-snapshots.md)を復元することで機能するため、Omarchy ISO からインストールしたマシンでのみ利用できます。
- 工場出荷時リセットは安全な消去ではありません。暗号化されていないドライブではファイルを削除し、暗号化されたドライブでは再暗号化せずにパスワードを変更します。データが機微なものであった場合は、再インストールしてマシンを譲渡する前に、ドライブメーカーの安全な消去手順を使用してください。
- Secure Boot をオンにしていた場合は、リセット前に[オフにしてください](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るため、次の所有者は Secure Boot を最初からセットアップします。

## 署名キー

すべての Omarchy ISO とパッケージは署名されているため、ダウンロードしたものが Omarchy が公開したものであることを確認できます。すべての ISO 署名と Omarchy リポジトリパッケージ用の公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` です（[openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにも含まれており、将来のキー変更があなたのマシンに届く仕組みでもあります。

どの ISO リリースの署名も、URL に `.sig` を追加することで見つけることができます。たとえば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` です。中国版の ISO は代わりに `omarchy-cn` で始まります。たとえば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` です。

## Secure Boot

Secure Boot は、コンピュータがブートローダー（Omarchy を起動する小さなプログラム）とカーネルが署名されていることを確認してから起動するようにするものです。そのため、改ざんされたものが起動時に読み込まれることはありません。日常的な使用には必要ありませんが、[Fortnite](23-gaming.md#fortnite)のような一部のゲームには必要です。

ほとんどの Intel および AMD PC で動作し、TPM 2.0、ARM SMMU、署名付き ARM64 カーネル（`linux-omarchy-efi-signed`、対応する Snapdragon ノートパソコンなど）を備えた UEFI ARM64 マシンでも動作します。Mac、Raspberry Pi、Steam Deck、あるいは TPM 2.0 や UEFI Secure Boot キー管理のない ARM マシンでは利用できません。

最も簡単なセットアップ方法は、Omarchy メニュー（`Super + Space`）の _Setup > Security > Secure Boot_ です。セットアップを案内し、再起動のたびに再び開きます。そのメニュー項目がない場合、このインストールでは Secure Boot は利用できません。以下の手順は、同じことを手動で行うものです。MSI ボードでは、[Secure Boot を有効にする](#turn-on-secure-boot)の手順 4 のファームウェアプリセットも確認してください。

いくつかの手順は UEFI 設定、つまり以前 BIOS と呼ばれていたファームウェアセットアップ画面で行われます。`systemctl reboot --firmware-setup` で直接そこへ再起動できます。

### 始める前に

諦めることになるものを知っておいてください。

- Secure Boot がオンの間は、ハイバネーションは機能しません。
- 一部の古いスナップショットは復元できません。

次に、以下のそれぞれを確認してください。

- **BitLocker を使った Windows ですか？** UEFI 設定で何か変更する前に、[BitLocker を一時停止](#windows-and-bitlocker)してください。
- **最新ですか？** `omarchy update` を実行し、求められれば再起動してください。
- **TPM 2.0 と IOMMU はオンですか？** UEFI 設定で、コンピュータ内のセキュリティチップである **TPM 2.0**（Intel PTT または AMD fTPM と呼ばれることが多い）と、デバイスがメモリ内で到達できる範囲を制限する **IOMMU**（Intel VT-d または AMD-Vi）をオンにしてください。
- **Secure Boot キーをクリアできますか？** UEFI 設定でそれが可能でなければなりません。多くの Razer Blade のような一部のノートパソコンではできず、まだ Secure Boot を使用できません。
- **MBR ディスクでまだ Limine を使っていますか？** Omarchy が Secure Boot 用に systemd-boot に切り替える前に、EFI システムパーティションのあるディスクは GPT を使用しなければなりません。切り替えは、MBR（`dos`）を見つけると、変更を行う前に停止します。
- **どのブートローダーですか？** `omarchy boot backend` を実行してください。`limine` と表示された場合は、以下の手順ではなくメニューを使用しなければなりません。まずコンピュータを、Secure Boot に必要なブートローダーである systemd-boot に移行するためです。これには 2 回の再起動が必要で、元に戻すことはできません。この移行により古いスナップショットが削除され、Windows がブートメニューから脱落する可能性があるため、始める前にコンピュータ自身のブートメニューで Windows を起動できることを確認してください。

### Secure Boot を有効にする

1. コンピュータの準備ができているか確認します。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備完了です。問題が報告された場合は、修正して（[トラブルシューティング](#troubleshooting)を参照）、チェックをもう一度実行してください。

2. すでに Omarchy Secure Boot をセットアップしてそのキーを保持している場合、あるいは `sbctl` でキーを管理している場合は、手順 3 に進んでください。他のカスタム Secure Boot キーに依存している場合は、ここで停止し、それらのキーを管理する担当者に確認してください。変更すると、他のオペレーティングシステムが起動できなくなる可能性があります。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下のファームウェア向けの手順に従って Setup Mode に入ってください。最後の変更を保存し、Omarchy を起動してください。

3. Omarchy に戻ったら、Secure Boot キーを登録します。

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 では、`systemctl reboot --firmware-setup` で直接 UEFI 設定に再起動し、Omarchy を起動する前に **Secure Boot** を **Enabled** に設定してください。**Clear All Secure Boot Keys** の直後の最初の起動では、HP ファームウェアは新しく登録したキーを一度消去することがあります（UEFI に直接入った場合でも）。UEFI にまだ **Platform Key: Not Enrolled** と表示される場合は、保存せずに終了し、もう一度登録し直してから、UEFI で **Secure Boot** を有効にしてください。他のモデルでは、通常どおり再起動してください。

4. ほとんどのコンピュータはこの後に Secure Boot が自動的にオンになります。そうでない場合は、UEFI 設定でオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

   MSI ボードでは、UEFI 設定に **Secure Boot Preset** オプションがある場合、Secure Boot が自動的にオンになっても、それが **Maximum Security** に設定されていることを確認してください。BitLocker を一時停止した場合は、再開する前にこれを行ってください。**Hardware/OS Compatibility** プリセットは、署名チェックに失敗するブートコンポーネントを許可することがあります。

5. 機能しているか確認します。すべての行で `PASS` と表示されるはずです。

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止した場合は、Windows を起動して[再びオンにしてください](#windows-and-bitlocker)。

### Secure Boot キーのクリア

ファームウェア向けの手順を使用して Setup Mode に入ってください。他のブランドでは、**すべて**の Secure Boot キーをクリアするオプションを選択してください。**Restore Factory Keys** は、手順で求められている場合にのみ選択してください。**Reset All Keys** と **Reset BIOS Defaults** は避けてください。メニュー名はモデルによって異なるため、オプションが見つからない場合はコンピュータのマニュアルを確認してください。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にしてから、**Delete All Keys** を実行します。Custom Mode はオンのままにしてください。InsydeH2O の _Security_ メニューがあるモデル（XPS 13 DX13260 など）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定してから、_Expert Key Management_ で **Custom Mode** を有効にし、**Delete all Keys** を **YES** に設定します。再起動時に表示される確認コードがあれば受け入れてください。[トラブルシューティング](#troubleshooting)を参照してください。その後、グラフィックカードを搭載したデスクトップで起動時に画面が真っ黒のままになる場合は、モニターをマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされません。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定してから、_Key Management > Clear Secure Boot Keys_ を実行します。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにしてから、_Key Management > Delete All Secure Boot Variables_ を実行します。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定してから、_Key Management > Reset to Setup Mode_ を実行します。**Reset without saving** を提案された場合は、no と答えてください。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定してから、_Key Management > Clear Secure Boot Keys_ を実行します。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_（OmniBook では _Boot Options_）：**Clear All Secure Boot Keys** を実行し、再起動時に確認します。 |
| **Framework** | _Security > Secure Boot > PK Options_：**Platform Key (PK)** のみを削除します。PK を削除する間は、**Enforce Secure Boot** はそのままにしてください。**Erase all Secure Boot Settings** は避けてください。影響を受けるファームウェアでは、Linux から Secure Boot の状態が見えなくなることがあります。すでにキーを消去してしまった場合は、**Enforce Secure Boot** をオフにし、**Restore Secure Boot to Factory Settings** を選択してから、保存して Omarchy を一度起動してください。ファームウェアに戻って PK を削除し、Omarchy がキーを登録するまでは **Enforce Secure Boot** をオフのままにしてください。登録して再起動した後、Secure Boot がオフのままなら、UEFI で **Enforce Secure Boot** を再びオンにしてください。 |

### Windows と BitLocker

BitLocker は Windows のディスク暗号化であり、ブート構成が変わると回復キーを要求することがあります。そのため、Windows と BitLocker も使用している場合は、Secure Boot をセットアップする間は一時停止してください。（ここでは一時停止で十分です。Windows の隣に Omarchy をインストールするのは話が別であり、その場合は BitLocker を[完全にオフにする](04-dual-boot-install.md#bitlocker)必要があります。）

まず、48 桁の回復キーをこのコンピュータ以外の場所に保存してください。次に、UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、以下を実行してください。

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピュータ自身のブートメニューから Windows を起動し、管理者ターミナルで以下を実行してください。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot を無効にする

1. Windows と BitLocker を使用している場合は、まず[一時停止](#windows-and-bitlocker)してください。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定します。
3. Omarchy に戻ったら、以下を実行します。

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止した場合は、Windows を起動して[再びオンにしてください](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックで DKMS モジュールが言及される | DKMS モジュールは、あなたのコンピュータが自分でビルドしたドライバーであり、Secure Boot はそれらを読み込むことができません。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` に残ったフォルダーを削除するか、Omarchy の署名付きバージョンに置き換えてください。たとえば `nvidia-open-dkms` に対しては `linux-omarchy-nvidia-open` です。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行してください。署名付きドライバーには、`linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要です。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）をオンにしてください。PCR バンクの設定がある場合は、**SHA-256** を選択してください。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` を実行して再起動してください。 |
| 登録中の `immutable` キーエラー | 既存のファームウェアキーが登録をブロックしている可能性があります。新しいキーでセットアップする場合は、[ファームウェア向けの手順](#clearing-secure-boot-keys)に従って Setup Mode に入ってください。 |
| セットアップでキーをクリアするよう求め続けられる、あるいは UEFI で **Audit Mode** しか提供されない | 影響を受ける Dell ファームウェアでは、すべての Secure Boot キーをクリアし、UEFI で **Audit Mode** を選択してください。XPS 13 DX13260 の InsydeH2O ファームウェア（_Security_ タブ）では、**Secure Boot** を **Enabled** に、**Select Secure Mode** を **Audit Mode** に設定してから、_Expert Key Management_ で **Custom Mode** を **Enabled** に、**Delete all Keys** を **YES** に設定し、再起動時に表示される確認コードを受け入れてください。ファームウェアが Audit Mode の間は、Secure Boot の強制はオフのままです。Omarchy を起動し、_Setup > Security > Secure Boot_ を開いてください。提示された場合は **Re-enroll Secure Boot keys** を選択し、次に **Enable Secure Boot now?** を確認し、ウィザードの再起動指示に従ってください。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが、Omarchy のブートファイルを再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に記載された各パスに対して `sudo sbctl remove-file <path>` を使用してください。エラーでカーネルが名前として挙げられている場合は、`sudo pacman -S linux-omarchy` で再インストールしてください。ローダーが名指しされている場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行してください。次に `sudo omarchy boot rebuild` を実行してください。Omarchy のファイルには `sbctl sign` を使わないでください。 |
| 工場出荷時リセットやスナップショットの復元が実行を拒否する | まず[Secure Boot をオフにしてください](#turn-off-secure-boot)。 |
