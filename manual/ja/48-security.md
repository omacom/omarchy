# セキュリティ

Omarchy はセキュリティを極めて真剣に考えています。これは、_現実の世界_で_本物の仕事_をするために使えるオペレーティングシステムを目指したものです。ノートパソコンを紛失しても、セキュリティ上の緊急事態にはならないように。そこで、私たちは次のことをしています。

1. *フルディスク暗号化は常時有効*: これは、データの物理的な保護を確保するうえで最も重要なステップです。コンピューターを紛失したり盗まれたりしても、データは標準の LUKS（Linux Unified Key Setup）を使って完全に暗号化されています。
2. *ファイアウォールはデフォルトで有効*: すべての着信トラフィックはデフォルトでブロックされ、例外はごくわずかです。[LocalSend](https://localsend.org/) 用のポート 53317、Docker ブリッジアドレス（172.17.0.1）にあるコンピューター自身のリゾルバへの DNS クエリ（Docker がコンテナに割り当てるプライベートアドレス範囲から受け付けます）、そしてマルチキャスト DNS（ポート 5353）です。マルチキャスト DNS により、ネットワーク上のプリンターやその他のデバイスが互いを見つけられるようになり、あなたのコンピューターの名前もそこで通知されます。これらに加えて、ファイアウォールは ping、ルーターからアドレスを取得すること（DHCP）、UPnP 検出に対する UFW の標準的な許可も維持します。ssh さえ、_Setup > Security > SSHD_ から有効にするまではオフのままです。これにより SSH キーが承認され、パスワードログインがオフになり、その後に初めてポート 22 が開かれます（ブルートフォース対策としてレート制限付き）。さらに [ufw-docker](https://github.com/chaifeng/ufw-docker) のセットアップを使って Docker へのアクセスも制限し、コンテナがうっかり世界に公開されてしまうことを防ぎます。
3. *Arch は常に最新のアップデートを提供*: Omarchy の基盤となるディストリビューションである Arch は、ローリングリリースのディストリビューションです。つまり、どのパッケージでセキュリティ脆弱性が発見され修正されても、`omarchy-update` を使ってすぐにインストールできます。そうすることで、常にすべてが最新で最も安全なバージョンで動作します。
4. *Omarchy は独自のパッケージとミラーを維持*: Omarchy は、デフォルトでは Arch 自身の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、独自の Omarchy Package Repository のパッケージのみに依存します。AUR から直接ソフトウェアをインストールすることもできますが、ベースインストールではそうしません。サードパーティのブラウザーのような、一部のオプションインストールだけが AUR から取得します。
5. *Cloudflare が DDoS から私たちを守る*: Omarchy の配布インフラストラクチャ（ISO、Omarchy パッケージ、Arch ミラー）は、Cloudflare の強力な DDoS シールドの背後で保護され、その CDN 上でホストされています。これにより、優れた可用性が得られます。

## パスワードの変更

暗号化されたインストールでは、2つのパスワードがあります。起動時にドライブのロックを解除するものと、ログインや `sudo` に使うものです。セットアップでは、これらが同じになるようにします。Omarchy メニューの _Update > Password_ は両方を一度に変更するので、同じままに保たれます。現在のドライブパスワードを尋ね、次に新しいものを尋ね、ドライブのものを変更してから、ログインパスワードをそれに合わせて設定します。ドライブ暗号化がない場合は、ログインパスワードだけを変更します。変更が中断された場合は、_Update > Password_ をもう一度実行してください。現在ドライブのロックを解除するパスワードを尋ね、変更を完了し、ログインパスワードをそれに設定します。別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy-drive-password` を実行します。

## 使用済みのマシンを譲渡する

マシンを他の人に譲る場合、再インストールする必要はありません。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められたらドライブ暗号化パスワードを入力して、再起動します。これにより、すべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に加えたすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティ（ネットワーク接続、ホストキー、そのすべて）が消去されます。次に起動するのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができています。そのパスワードで、ドライブが暗号化されている場合はそのロックも解除されます。

これは、インストーラーが取得するベースラインスナップショットを復元することで動作するため、Omarchy ISO からインストールされたマシンでのみ利用できます。また、古いインストーラーが許可していたように暗号化なしでインストールされたドライブでは、リセットはセキュアな消去ではなく削除になるため、データが機密性の高いものだった場合は、代わりに新規インストールを行ってください。

## パスワードなしの sudo

`sudo` に尋ねられるのをやめさせたい場合があります。最も多いのは、AI エージェントがあなたのために長時間のシステム作業を行っているときです。_Setup > Security > Passwordless Sudo_ は、アクセスを許可する期間を尋ねます。**15分**、**1時間**、**1日**、または**永続的**です。アクセスが有効な間、他のメニューバーインジケーターの横に赤い警告アイコンが表示されます。それをクリックするか、コマンドをもう一度実行すると、アクセスをオフにできます。`omarchy-sudo-passwordless 30` のように独自の分数（1から1440まで）を渡すこともできますし、`omarchy-sudo-passwordless permanent` を使うこともできます。

時間制限付きアクセスは自動的に期限切れになります。期限を過ぎたサスペンドから復帰した直後も含まれます。コンピューターを再起動すると、早めに終了します。永続的なアクセスは再起動後も存続し、無効にするまで有効なままです。

Omarchy の settings パッケージを更新または削除すると、その有効期限サポートが変わる前に、一時的な許可はすべて終了します。コマンドが承認またはクリーンアップのエラーを報告した場合は、別の許可を有効にしようとする前にそれを解決してください。エラーが出たからといって、パスワードなしのアクセスが無効であるとは限りません。

この点は冷静に見てください。有効な間は、あなたのユーザーとして実行されているものはすべて、尋ねられることなく root として何でもできます。それがまさに目的であり、同時にまさにリスクでもあります。

## パスワードなしのログイン

一部のマシンは、ディスクパスワードを入力する人が誰もいない状態で起動しなければなりません。リモートマシン、ホームサーバー、エージェントに渡したマシンなどです。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れるため、マシンは**次回の起動のみ**、**次の3回の起動**、または**常に**、デスクトップまでまっすぐ起動します。スリープからの復帰時にもパスワードを尋ねられなくなります。もう一度実行するとオフになり、キーがディスクから削除されます。

有効な間は、暗号化はマシンを奪った人からそのマシンをもう守りません。キーが一緒に移動するからです。必要な期間だけオンにしてください。

## Secure Boot

Omarchy は、x86_64 上で Omarchy が署名したブートローダーとカーネルによる、オプトインの UEFI Secure Boot を提供します。マシン上でカーネル署名キーを生成、保存、ローテーションする必要はありません。Omarchy がブートローダーとカーネルを一元的に署名し、`omarchy-boot-secure` が Microsoft のキーと並んで Omarchy の公開 Root CA を登録します。

Secure Boot を有効にする前に、マシンが次の要件を満たしていることを確認してください。

- **x86_64 UEFI ファームウェア**で、UEFI 設定で **TPM 2.0** と**ハードウェア IOMMU**（Intel VT-d または AMD-Vi）が有効になっていること。BIOS/レガシーブート、Intel および T2 Mac、Steam Deck、HP ZBook Ultra G3a 16、および ARM（`aarch64`）は、現時点ではサポートされていません。
- **`systemd-boot` が有効:** `omarchy-boot-backend` で確認します。マシンが Limine を使っている場合は、まず _Update > Secure Bootloader_（`omarchy-update-secure-bootloader`）で切り替えます。これを完了するには2回の正常な起動が必要で、`omarchy-boot-switch status` で `Switch: active` であることを確認します。切り替えると Limine のスナップショットが削除され、他の OS エントリがブートメニューから削除される場合があります。
- **アクティブな DKMS モジュールがないこと:** カーネルロックダウンの下では、ローカルでビルドされた未署名の DKMS モジュールはロードできません。`*-dkms` パッケージと `/var/lib/dkms` 配下に残ったツリーをすべて削除するか、ビルド済みの Omarchy ドライバーパッケージ（`linux-omarchy-nvidia-open`、`linux-omarchy-nvidia-580xx`、`linux-omarchy-ipu7`、`linux-omarchy-v4l2loopback`、`linux-omarchy-openrazer`）に切り替えてください。
- **UEFI Setup Mode（または既存の `sbctl` キー）:** `omarchy-boot-secure` が Omarchy の Root CA を登録できるように、ファームウェアで Secure Boot キーをクリアして Setup Mode にできる必要があります。ファームウェアが Secure Boot のキー管理を隠しているノートパソコン（多くの Razer Blade モデルなど）は、Omarchy が Microsoft 署名済み shim を提供するまでカスタム CA を登録できません。
- **休止状態のトレードオフ:** カーネルロックダウンは、検証されていない休止状態イメージからの復帰をブロックするため、Secure Boot が有効な間は休止状態を利用できません。

### Secure Boot の有効化

1. `omarchy update` を実行し、新しいカーネルがインストールされた場合は再起動します。

2. セットアップツールをインストールし、UEFI 設定に触れる前にマシンを確認します。

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. **BitLocker** を使って Windows とデュアルブートしている場合は、Secure Boot キーや設定を変更する（User Mode キーの更新を含む）**前に**、管理者権限の Windows PowerShell で BitLocker を一時停止し、48桁の BitLocker 回復キーを手元に用意してください。

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **UEFI Setup Mode に入ります（1回限りの BIOS ステップ）。** すでに User Mode で `sbctl` を使ってキーを管理している場合、または Omarchy の Root CA がすでに登録されている場合は、このステップをスキップします。保持したいカスタムキーをバックアップし、`systemctl reboot --firmware-setup` で UEFI 設定に再起動して、**すべて**の Secure Boot キーをクリアします（_Restore Factory Keys_、Dell の _Reset All Keys_、または _Reset BIOS Defaults_ は選択しないでください）。

   | ファームウェア / ベンダー | Setup Mode に入る場所 |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_（_Enforce Secure Boot_ は有効なままにします）。 |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_。_Custom Mode_ は有効なままにし、_Reset All Keys_ は避けます。ディスクリート GPU を搭載した Dell XPS デスクトップ（XPS 8950/8960 など）では、キーを削除した後に POST が空白になる場合は、モニターを統合ディスプレイ出力に切り替えます。 |
   | **ThinkPad / Lenovo** | _Security > Secure Boot_ 配下にあるモデル固有のオプションを使って、**すべて**の Secure Boot キーをクリアします。`PK` だけをクリアすると、`KEK` と `db` が変更不可のまま残る場合があります。 |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ または _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_（または _Delete all Secure Boot variables_）。 |

5. Omarchy に戻って起動し、Secure Boot を有効にします。

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. 再起動します。多くのボードは登録後に Secure Boot を自動的にオンにします。オフのままになっている場合は、UEFI 設定を開いて **Secure Boot** を **Enabled** に設定します。Omarchy に戻って起動した後、14項目すべてのチェックが合格することを確認します。

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Windows とデュアルブートしている場合は、ファームウェアのブートメニューから Windows を起動し、正常に起動することを確認します。ステップ 3 で BitLocker を一時停止していた場合は、管理者権限の PowerShell で `Confirm-SecureBootUEFI` が `True` を返すことを確認し、BitLocker を再開して、更新された Secure Boot データベースに対して再シールされるようにします。

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Omarchy のカーネルや `systemd-boot` に対して `sbctl sign` を決して実行しないでください。どちらも Omarchy によって署名済みの状態で届きますし、`omarchy-boot-secure` はローカルで再署名されたコピーを拒否します。

### Secure Boot の無効化

1. Windows と BitLocker でデュアルブートしている場合は、UEFI Secure Boot 設定を変更したり工場出荷時のキーを復元したりする前に、BitLocker を一時停止します（`Suspend-BitLocker -MountPoint C: -RebootCount 0`）。
2. UEFI ファームウェア設定に再起動し、**Secure Boot** を **Disabled** に設定します。
3. Omarchy に戻って起動し、次を実行します。

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` は、ファームウェアがまだ Secure Boot が有効であると報告している間は拒否します。そのため、うっかりマシンを起動不能な状態にしてしまうことはありません。無効にした後は、必要に応じて BIOS で工場出荷時のキーを復元し、Windows を起動して BitLocker を再開できます。

### トラブルシューティング

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** リストされた `*-dkms` パッケージと `/var/lib/dkms` 配下に残ったディレクトリを削除するか、`linux-omarchy-nvidia-open` や `linux-omarchy-nvidia-580xx` のようなビルド済みの署名済みパッケージに切り替えてから、`sudo omarchy-boot-secure --check` を再実行します。
- **`File is immutable: .../KEK-...` または `db-...`:** `PK` だけがクリアされています。**すべて**の Secure Boot キーをクリアするファームウェアオプションを使い、再起動して、`sudo omarchy-boot-secure enable` を再試行します。
- **`Stored kernel image has an extra signature` または `Signed systemd-boot loader has an extra signature`:** `sudo sbctl remove-file <path>` で報告されたパスの追跡を解除し、`linux-omarchy` または `systemd-boot-omarchy-signed` を再インストールし、`sudo omarchy-boot-rebuild` を実行して、再試行します。
- **工場出荷時リセットまたは古いスナップショットの復元中に `Omarchy Secure Boot is enabled`:** ファームウェアで Secure Boot をオフにし、まず `sudo omarchy-boot-secure disable` を実行します。

## 署名キー

すべての ISO 署名と Omarchy リポジトリパッケージ用の公開キーは `40DFB630FF42BCFFB047046CF0134EE680CAC571` です（[openpgp.org で確認](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにもこれが含まれており、将来のアップデートがあればシームレスに展開するために使われます。

どの ISO リリースの署名も、その URL に `.sig` を追加することで見つけられます。たとえば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` や `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` です。
