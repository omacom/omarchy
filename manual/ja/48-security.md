# セキュリティ

Omarchy はセキュリティを極めて真剣に考えている。これは、_現実の世界_で_本物の仕事_をするために使えるオペレーティングシステムを目指しているからだ。ノートパソコンを紛失しても、セキュリティ上の緊急事態にはならないようにする。そこで私たちは次を行っている:

1. *フルディスク暗号化は常時有効*: これはデータの物理的な保護を確保するうえで最も重要なステップだ。コンピューターを紛失したり盗まれたりしても、データは標準の LUKS（Linux Unified Key Setup）を使って完全に暗号化されている。
2. *ファイアウォールはデフォルトで有効*: すべての着信トラフィックはデフォルトでブロックされ、例外は少数だけだ: [LocalSend](https://localsend.org/) 用のポート 53317; Docker ブリッジアドレス（172.17.0.1）にあるコンピューター自身のリゾルバへの DNS クエリで、Docker がコンテナに割り当てるプライベートアドレス範囲から受け付けるもの; そしてマルチキャスト DNS（ポート 5353）で、これによりネットワーク上のプリンターやその他のデバイスが互いを見つけられるようになり、そこにあなたのコンピューターの名前も通知される。これらに加えて、ファイアウォールは ping、ルーターからアドレスを取得すること（DHCP）、UPnP 検出に対する UFW の標準的な許可も維持する。ssh でさえ、_Setup > Security > SSHD_ からオンにするまではオフのままだ。これによりあなたの SSH キーが承認され、パスワードログインがオフになり、その場合にのみポート 22 が開く（ブルートフォースに対してレート制限付き）。さらに [ufw-docker](https://github.com/chaifeng/ufw-docker) セットアップを使って Docker アクセスをロックダウンし、コンテナが誤って世界に公開されるのを防ぐ。
3. *Arch は常に最新のアップデートを提供*: Omarchy の基盤となるディストロである Arch は、ローリングディストリビューションだ。つまり、どのパッケージでもセキュリティ脆弱性が発見され修正されれば、`omarchy-update` を使ってすぐにインストールできるようになる。そのようにして、常にすべての最新かつ最も安全なバージョンを実行できる。
4. *Omarchy は独自のパッケージとミラーを維持*: Omarchy はデフォルトで、Arch 独自の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、独自の Omarchy Package Repository からのパッケージのみに依存する。AUR から直接ソフトウェアをインストールすることもできるが、ベースインストールではそうしない — サードパーティ製ブラウザのような、少数のオプションインストールだけが AUR から取得する。
5. *Cloudflare が DDoS から私たちを保護*: Omarchy の配布インフラ — ISO、Omarchy パッケージ、Arch ミラー — は Cloudflare の強固な DDoS シールドの背後で保護され、その CDN 上でホストされている。これにより優れた可用性が得られる。

## パスワードの変更

暗号化されたインストールには 2 つのパスワードがある: 起動時にドライブのロックを解除するものと、ログインおよび `sudo` に使うものだ。Setup ではそれらを同じものにする。Omarchy メニューの _Update > Password_ は両方を一度に変更するので、それらは同じままになる: 現在のドライブパスワードを尋ね、次に新しいものを尋ね、ドライブのものを変更してから、ログインパスワードをそれに合わせて設定する。ドライブ暗号化がない場合は、ログインパスワードだけを変更する。変更が中断された場合は、_Update > Password_ を再び実行する: 現在ドライブのロックを解除するパスワードを尋ね、変更を完了し、ログインパスワードをそれに設定する。別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy-drive-password` を実行する。

## すでに使ったマシンを譲渡する

マシンを他の誰かに渡す場合、再インストールする必要はない。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力し、再起動する。これによりすべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以来行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティ — ネットワーク接続、ホストキー、そのすべて — がクリアされる。起動してくるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができており、それにより暗号化されている場合はドライブのロックも解除される。

これはインストーラーが取得するベースラインスナップショットを復元することで機能するので、Omarchy ISO からインストールされたマシンでのみ利用できる。また、旧インストーラーで許可されていたように暗号化なしでインストールされたドライブでは、リセットは安全な消去ではなく削除になるので、データが機密性の高いものだった場合は、代わりに新規インストールを行う。

## パスワードなしの sudo

`sudo` に尋ねるのをやめさせたい場合がある。最も多いのは、AI エージェントがあなたのために長時間のシステム作業を行っている場合だ。_Setup > Security > Passwordless Sudo_ は、アクセスを許可する期間を尋ねる: **15分**、**1時間**、**1日**、または**永続的**。アクセスが有効な間、他のメニューバーインジケーターの横に赤い警告アイコンが表示される。それをクリックするか、コマンドを再び実行するとアクセスがオフになる。`omarchy-sudo-passwordless 30` で独自の分数（1 から 1440 まで）を渡すことも、`omarchy-sudo-passwordless permanent` を使うこともできる。

時間制限付きアクセスは自動的に期限切れになる。期限を跨いだサスペンドからの復帰直後も含む。コンピューターを再起動すると早期に終了する。永続的なアクセスは再起動後も存続し、無効にするまで有効なままになる。

Omarchy の設定パッケージを更新または削除すると、その有効期限サポートが変更される前に、一時的な許可はすべて終了する。コマンドが承認またはクリーンアップのエラーを報告した場合は、別の許可を有効にしようとする前にそれを解決する; エラーはパスワードなしアクセスが無効であることを意味するわけではない。

この点については冷静に理解しておく: オンになっている間、あなたのユーザーで実行されているものはすべて、尋ねられることなく root として何でもできる。それがまさに目的であり、まさにリスクでもある。

## パスワードなしのログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもある: リモートマシン、ホームサーバー、またはエージェントに渡したものだ。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れるので、マシンはデスクトップまでまっすぐ起動する。期間は **次回の起動**、**次の3回の起動**、または**常時**だ。スリープから復帰したときもパスワードを尋ねなくなる。再び実行するとオフになり、ディスクからキーが削除される。

オンになっている間、暗号化はマシンを奪った誰かからはもうマシンを保護しない: キーがマシンと一緒に運ばれる。必要な期間だけオンにする。

## Secure Boot

Secure Boot により、コンピューターはブートローダーとカーネルを起動する前に、それらが署名されていることを確認する。一部のゲームではこれが必要だ。例えば [Fortnite](26-gaming.md#fortnite) だ。ほとんどの Intel および AMD PC で機能する。Mac、Steam Deck、HP ZBook Ultra G3a 16 は除外される。ZBook には Secure Boot と競合するスリープ回避策が必要だ。

### 開始する前に

- Windows と BitLocker も併用する場合は、UEFI 設定で何かを変更する前に [BitLocker を一時停止](#windows-and-bitlocker) する。
- `omarchy update` を実行し、求められたら再起動する。
- UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM と呼ばれることが多い）と **IOMMU**（Intel VT-d または AMD-Vi）をオンにする。
- UEFI 設定で Secure Boot キーをクリアできなければならない。一部のノートパソコン、例えば多くの Razer Blade はそれができず、まだ Secure Boot を使えない。
- `omarchy-boot-backend` を実行する。`limine` と表示されたら、以下の手順の代わりに Omarchy メニュー（`Super + Space`）の _Setup > Security > Secure Boot_ を使う。それはまずコンピューターを、Secure Boot に必要なブートローダーである systemd-boot に移行させ（2 回の再起動が必要で、元に戻せない）、次に Secure Boot をオンにする手順を案内する。この移行により古いスナップショットが削除され、Windows がブートメニューから消える場合があるので、開始する前にコンピューター自身のブートメニューで Windows を起動できることを確認する。そのメニュー項目がない場合、このインストールでは Secure Boot は利用できない。
- Secure Boot がオンの間はハイバネーションは機能せず、一部の古いスナップショットは復元できない。

### Secure Boot をオンにする

1. コンピューターの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備完了だ。問題が報告されたら、それを修正し（[トラブルシューティング](#troubleshooting) を参照）、チェックを再び実行する。

2. すでに Omarchy Secure Boot をセットアップし、そのキーを保持している場合、または `sbctl` でキーを管理している場合は、手順 3 にスキップする。他のカスタム Secure Boot キーに依存している場合は、ここで停止し、それらのキーを管理している人に確認する。それらをクリアすると、別のオペレーティングシステムが起動できなくなる場合がある。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、以下の表に示すようにすべての Secure Boot キーをクリアしてから、保存して終了する。

3. Omarchy に戻り、Secure Boot をオンにして再起動する:

   ```bash
   sudo omarchy boot secure enable
   ```

4. ほとんどのコンピューターはこれで自動的に Secure Boot がオンになる。そうならない場合は、UEFI 設定でオンにする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。

5. 機能していることを確認する。すべての行に `PASS` と表示されるはずだ:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止した場合は、Windows で起動し、[再びオンにする](#windows-and-bitlocker)。

### Secure Boot キーの消去

**すべて**のキーをクリアするオプションを選択する。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** は選択しない。メニュー名はモデルによって異なるので、見つからない場合はコンピューターのマニュアルを確認する。

| ブランド | 場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** を有効化し、次に **Delete All Keys**。Custom Mode はオンのままにする。その後、グラフィックスカードを搭載したデスクトップで起動時に画面が真っ黒のままになる場合は、モニターを代わりにマザーボードに接続する。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされない。 |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_。**Reset without saving** を提案されたら「いいえ」と答える。 |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**、次に再起動時に確認する。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにする。 |

### Windows と BitLocker

Windows と BitLocker も併用する場合は、48 桁のリカバリーキーをこのコンピューター以外の場所に保存する。UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、次を実行する:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピューター自身のブートメニューから Windows を起動し、管理者ターミナルで次を実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. Windows と BitLocker を使う場合は、まず [それを一時停止](#windows-and-bitlocker) する。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchy に戻り、次を実行する:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止した場合は、Windows で起動し、[再びオンにする](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックで DKMS モジュールに言及される | Secure Boot は、コンピューターが自らビルドしたドライバーを読み込めない。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` に残ったそのフォルダーを削除するか、Omarchy の署名済みバージョンに置き換える。例えば `nvidia-open-dkms` に対して `linux-omarchy-nvidia-open` だ。Xbox コントローラーの場合は、`omarchy install gaming xbox-controllers` を実行する。署名済みドライバーには、`linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要だ。 |
| TPM 2.0 が見つからない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）をオンにする。PCR バンク設定がある場合は、**SHA-256** を選択する。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにする。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` を実行し、再起動する。 |
| 登録中の `immutable` キーエラー | ファームウェアが 1 つのキーだけをクリアした可能性がある。新しいキーでセットアップする場合は、**すべて**の Secure Boot キーをクリアするオプションを使う。 |
| 再起動後に `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにする。ASUS ボードでは、**OS Type** も **Windows UEFI Mode** に設定する。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが、Omarchy のブートファイルに再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` 行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使う。エラーがカーネルを名指しする場合は、`sudo pacman -S linux-omarchy` で再インストールする。ローダーを名指しする場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行する。次に `sudo omarchy-boot-rebuild` を実行する。Omarchy のファイルに対して `sbctl sign` を使わない。 |
| ファクトリーリセットまたはスナップショット復元が実行を拒否する | まず [Secure Boot をオフにする](#turn-off-secure-boot)。 |

## 署名キー

すべての ISO 署名と Omarchy リポジトリパッケージの公開鍵は `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ（[openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにもこれが含まれており、将来の潜在的なアップデートをシームレスに展開するために使われる。

任意の ISO リリースの署名は、その URL に `.sig` を追加することで見つけられる。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` や `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` だ。
