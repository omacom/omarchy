# セキュリティ

Omarchy はセキュリティを極めて真剣に考えています。これは _Real Work_ を _Real World_ で行うために使えるオペレーティングシステムであるべきです。ノートパソコンを紛失してもセキュリティ上の緊急事態につながらないように。そこで私たちはこうしています:

1. *フルディスク暗号化は常時オン*: これはデータの物理的な保護を確保するうえで最も重要なステップです。コンピューターを紛失したり盗まれたりしても、データは標準の LUKS (Linux Unified Key Setup) を使って完全に暗号化されています。
2. *ファイアウォールはデフォルトで有効*: すべての受信トラフィックはデフォルトでブロックされます。例外はわずかで、[LocalSend](https://localsend.org/) 用のポート 53317、Docker ブリッジアドレス (172.17.0.1) にあるコンピューター自身のリゾルバーへの DNS クエリ (Docker がコンテナに割り当てるプライベートアドレス範囲から受け付けます)、そしてマルチキャスト DNS (ポート 5353) です。マルチキャスト DNS により、ネットワーク上のプリンターやその他のデバイス同士が互いを見つけられるようになり、あなたのコンピューター名もそこで通知されます。これらに加え、ファイアウォールは ping、ルーターからアドレスを取得すること (DHCP)、UPnP 検出に対する UFW の標準的な許可も維持します。ssh でさえ、_Setup > Security > SSHD_ からオンにするまでオフです。これによりあなたの SSH キーが承認され、パスワードログインがオフになり、そのときに初めてポート 22 が開きます (ブルートフォース対策のレート制限付き)。[ufw-docker](https://github.com/chaifeng/ufw-docker) のセットアップを使って Docker へのアクセスまでロックダウンし、コンテナがうっかり世界に公開されるのを防ぎます。
3. *Arch は常に最新のアップデートを提供*: Omarchy の基盤となるディストロである Arch はローリングディストリビューションです。つまり、どのパッケージでも脆弱性が発見され修正されれば、`omarchy-update` を使ってすぐにインストールできるようになります。そのため、常にすべて最新で最も安全なバージョンを実行できます。
4. *Omarchy は独自のパッケージとミラーを維持*: Omarchy はデフォルトで、Arch 自身の core/extra/multilib リポジトリ (ARM マシンでは Arch Linux ARM のもの) と、独自の Omarchy Package Repository のパッケージだけに依存します。AUR から直接ソフトウェアをインストールすることもできますが、ベースインストールではそうしません。サードパーティブラウザーのようないくつかのオプションインストールだけが AUR から取得します。
5. *Cloudflare が DDoS から私たちを守る*: Omarchy の配布インフラストラクチャ — ISO、Omarchy パッケージ、Arch ミラー — は Cloudflare の強固な DDoS シールドの背後で保護され、その CDN 上でホストされています。これにより優れた可用性が得られます。

## パスワードの変更

暗号化されたインストールではパスワードが 2 つあります。起動時にドライブのロックを解除するものと、ログインと `sudo` に使うものです。セットアップでは両者を同じにします。Omarchy メニューの _Update > Password_ は両方を一度に変更するので、同じままに保たれます。まず現在のドライブパスワード、次に新しいパスワードを聞き、ドライブのパスワードを変更してから、ログインパスワードをそれに合わせて設定します。ドライブ暗号化がない場合は、ログインパスワードだけを変更します。変更が中断された場合は、もう一度 _Update > Password_ を実行してください。現在ドライブのロックを解除するパスワードを聞き、変更を完了して、ログインパスワードをそれに設定します。別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy-drive-password` を実行してください。

## 使用済みのマシンを譲渡する

マシンを誰かに譲る場合、再インストールする必要はありません。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力して、再起動してください。これにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール後に行ったすべてのパッケージとシステムの変更が破棄され、マシンのアイデンティティ — ネットワーク接続、ホストキー、そのすべて — がクリアされます。再起動して表示されるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができています。そのパスワードで、暗号化されている場合はドライブのロックも解除されます。

これはインストーラーが取得するベースラインスナップショットを復元することで動作するため、Omarchy ISO からインストールされたマシンでのみ利用できます。また、古いインストーラーが許可していたように暗号化なしでインストールされたドライブでは、リセットは安全な消去ではなく削除になるため、データが機密情報だった場合は代わりに新規インストールを行ってください。

## パスワード不要の sudo

`sudo` にいちいち聞かれるのをやめさせたい場合があります。最も多いのは、AI エージェントがあなたのために長時間のシステム作業を行っているときです。_Setup > Security > Passwordless Sudo_ はアクセスを許可する期間を聞きます: **15 分**、**1 時間**、**1 日**、または **永続的に**。アクセスが有効な間、他のメニューバーインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行するとアクセスをオフにできます。`omarchy-sudo-passwordless 30` のように独自の分数 (1 から 1440 まで) を渡すことも、`omarchy-sudo-passwordless permanent` を使うこともできます。

期限付きアクセスは自動的に期限切れになります。有効期限を過ぎたサスペンドから復帰した直後も同様です。コンピューターを再起動すると早期に終了します。永続アクセスは再起動後も存続し、無効にするまで有効なままです。

Omarchy の設定パッケージを更新または削除すると、その有効期限サポートが変わる前に、あらゆる一時的な許可は終了します。コマンドが認証エラーまたはクリーンアップエラーを報告した場合は、別の許可を有効にしようとする前にそれを解決してください。エラーが出たからといって、パスワード不要のアクセスが無効だとは限りません。

これは冷静に見てください。有効な間、あなたのユーザーとして実行されているものはすべて、確認なしに root として何でもできます。それがこの機能の目的そのものであり、リスクそのものでもあります。

## パスワード不要のログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもあります。リモートマシン、ホームサーバー、エージェントに渡したマシンなどです。_Setup > Security > Passwordless Login_ はディスクのロックを解除するキーをブートイメージに入れるため、マシンはデスクトップまでまっすぐ起動します。期間は **次回起動のみ**、**次の 3 回の起動**、または **常に** です。スリープから復帰するときもパスワードを聞かなくなります。もう一度実行するとオフになり、ディスクからキーが削除されます。

有効な間、暗号化はそのマシンを手に入れた人からマシンを守らなくなります。キーがマシンと一緒に付いてくるからです。必要な期間だけオンにしてください。

## Secure Boot

Secure Boot により、コンピューターはブートローダーとカーネルを起動する前に、それらが署名されていることを確認します。[Fortnite](26-gaming.md#fortnite) のように、これを必要とするゲームもあります。ほとんどの Intel および AMD PC で動作します。Macs、Steam Deck、HP ZBook Ultra G3a 16 は除外されます。ZBook は Secure Boot と競合するスリープの回避策を必要とします。

### 始める前に

- Windows を BitLocker と併用している場合は、UEFI 設定を何か変更する前に [BitLocker を一時停止](#windows-and-bitlocker) してください。
- `omarchy update` を実行し、求められたら再起動してください。
- UEFI 設定で **TPM 2.0** (Intel PTT または AMD fTPM と呼ばれることが多い) と **IOMMU** (Intel VT-d または AMD-Vi) をオンにしてください。
- `omarchy-boot-backend` を実行してください。`limine` と表示されたら、まず Omarchy メニュー (`Super + Space`) の _Update > Secure Bootloader_ で systemd-boot に切り替え、求められたら 2 回再起動してください。切り替えると古いスナップショットが削除され、Windows がブートメニューから消えることがあります (コンピューター自身のブートメニューから起動することはできます)。そのメニュー項目がない場合、このインストールでは Secure Boot は利用できません。
- UEFI 設定で Secure Boot キーをクリアできなければなりません。多くの Razer Blades のような一部のノートパソコンではできず、まだ Secure Boot を使えません。
- Secure Boot がオンの間は休止状態は機能せず、一部の古いスナップショットは復元できません。

### Secure Boot をオンにする

1. コンピューターの準備ができているか確認してください。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備完了です。問題が報告されたら、それを修正し ([トラブルシューティング](#troubleshooting) を参照)、もう一度チェックを実行してください。

2. すでに Omarchy Secure Boot をセットアップしてそのキーを保持している場合、または `sbctl` でキーを管理している場合は、ステップ 3 に進んでください。他のカスタム Secure Boot キーに依存している場合は、ここで止めて、そのキーを管理している人に確認してください。それらをクリアすると、別のオペレーティングシステムが起動できなくなることがあります。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、下の表に示すようにすべての Secure Boot キーをクリアしてから、保存して終了してください。

3. Omarchy に戻り、Secure Boot をオンにして再起動してください:

   ```bash
   sudo omarchy boot secure enable
   ```

4. ほとんどのコンピューターはこの後、自動的に Secure Boot をオンにします。そうならない場合は、UEFI 設定でオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。

5. 動作しているか確認してください。すべての行で `PASS` と表示されるはずです:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止した場合は、Windows を起動して [再びオンに](#windows-and-bitlocker) してください。

### Secure Boot キーをクリアする

**すべて** のキーをクリアするオプションを選んでください。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選ばないでください。メニュー名はモデルによって異なるため、見つからない場合はコンピューターのマニュアルを確認してください。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** を有効にしてから、**Delete All Keys**。Custom Mode はオンのままにしてください。その後、グラフィックスカードを搭載したデスクトップで起動時に画面が真っ黒なままになる場合は、代わりにモニターをマザーボードに接続してください。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされません。 |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定してから、_Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにしてから、_Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定してから、_Key Management > Reset to Setup Mode_。**Reset without saving** を提案されても「いいえ」と答えてください。 |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定してから、_Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys** を選び、再起動時に確認してください。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにしてください。 |

### Windows と BitLocker

Windows を BitLocker と併用している場合は、48 桁の回復キーをこのコンピューター以外の場所に保存してください。UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、次を実行してください:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピューター自身のブートメニューから Windows を起動し、管理者ターミナルで次を実行してください。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. Windows を BitLocker と併用している場合は、まず [一時停止](#windows-and-bitlocker) してください。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定してください。
3. Omarchy に戻り、次を実行してください:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止した場合は、Windows を起動して [再びオンに](#windows-and-bitlocker) してください。

### トラブルシューティング

| 問題 | 対処方法 |
|---|---|
| チェックで DKMS モジュールに言及される | Secure Boot はコンピューター自身がビルドしたドライバーを読み込めません。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` 内の残りのフォルダーを削除するか、Omarchy の署名済みバージョンに置き換えてください。たとえば `nvidia-open-dkms` に対しては `linux-omarchy-nvidia-open` です。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行してください。署名済みドライバーには `linux-omarchy` が唯一のカーネルであることと、アップデートから除外されていないことが必要です。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0** (Intel PTT または AMD fTPM) をオンにしてください。PCR バンク設定がある場合は、**SHA-256** を選んでください。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにしてください。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` を実行して再起動してください。 |
| 登録中に `immutable` キーエラーが出る | ファームウェアが 1 つのキーしかクリアしていない可能性があります。新しいキーでセットアップする場合は、**すべて** の Secure Boot キーをクリアするオプションを使ってください。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにしてください。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定してください。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが Omarchy のブートファイルを再署名しました。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使ってください。エラーがカーネルを名指しする場合は、`sudo pacman -S linux-omarchy` で再インストールしてください。ローダーを名指しする場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行してください。次に `sudo omarchy-boot-rebuild` を実行してください。Omarchy のファイルに `sbctl sign` を使わないでください。 |
| Factory Reset またはスナップショットの復元が実行を拒否する | まず [Secure Boot をオフに](#turn-off-secure-boot) してください。 |

## 署名キー

すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` です ([openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))。`omarchy/omarchy-keyring` パッケージにもこれが含まれており、将来のあらゆる潜在的な更新をシームレスに展開するために使われます。

どの ISO リリースの署名も、その URL に `.sig` を追加することで見つけられます。たとえば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` や `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` です。
