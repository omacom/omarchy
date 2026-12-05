# セキュリティ

Omarchy はセキュリティを極めて真剣に考えている。これは _本物の仕事_ を _現実の世界_ で行うために使えるオペレーティングシステムであるべきだ。ノートパソコンを失くしたことが、セキュリティ上の緊急事態につながってはならない。だから私たちはこうしている：

1. *フルディスク暗号化は常時オン*：これは、あなたのデータの物理的な保護を確保するうえで最も重要なステップだ。コンピューターを紛失したり盗まれたりしても、データは標準的な LUKS（Linux Unified Key Setup）を使って完全に暗号化されている。
2. *ファイアウォールはデフォルトで有効*：すべての受信トラフィックはデフォルトでブロックされ、例外はごくわずかだ。 [LocalSend](https://localsend.org/) 用のポート 53317、Docker ブリッジアドレス（172.17.0.1）にあるコンピューター自身のリゾルバへの DNS クエリ（Docker がコンテナに与えるプライベートアドレス範囲から受け付ける）、そしてマルチキャスト DNS（ポート 5353）だ。マルチキャスト DNS により、ネットワーク上のプリンターやその他のデバイスが互いを見つけられるようになり、あなたのコンピューターの名前もそこで通知される。これらに加えて、ファイアウォールは ping、ルーターからアドレスを取得すること（DHCP）、UPnP 検出に対する UFW の標準的な許可を維持している。SSH さえも、_Setup > Security > SSHD_ でオンにするまではオフのままだ。これによりあなたの SSH キーが認可され、パスワードログインがオフになり、その後でのみポート 22 が開かれる（ブルートフォースに対してレート制限付き）。さらに、[ufw-docker](https://github.com/chaifeng/ufw-docker) のセットアップを使って Docker へのアクセスを厳しく制限し、コンテナがうっかり世界に公開されるのを防いでいる。
3. *Arch は常に最新のアップデートを提供*：Omarchy の基盤となるディストリビューションである Arch は、ローリングディストリビューションだ。つまり、どのパッケージでもセキュリティ脆弱性が発見され修正されれば、`omarchy-update` を使ってすぐにインストールできる。その方法で、常にすべてについて最新で最も安全なバージョンを実行していることになる。
4. *Omarchy は独自のパッケージとミラーを維持*：Omarchy はデフォルトで、Arch 自身の core/extra/multilib リポジトリ（ARM マシンでは Arch Linux ARM のもの）と、独自の Omarchy Package Repository のパッケージだけに依存している。AUR から直接ソフトウェアをインストールすることもできるが、ベースインストールはそうしない。サードパーティのブラウザのような、ごく一部のオプションインストールだけが AUR から取得する。
5. *Cloudflare が私たちを DDoS から保護*：ISO、Omarchy パッケージ、Arch ミラーといった Omarchy の配布インフラは、Cloudflare の強固な DDoS シールドの背後で保護され、その CDN 上でホストされている。これにより優れた可用性が提供される。

## パスワードの変更

暗号化されたインストールには 2 つのパスワードがある。起動時にドライブのロックを解除するものと、ログインと `sudo` に使うものだ。セットアップでは両方を同じにする。Omarchy メニューの _Update > Password_ は両方を一度に変更するので、同じ状態が保たれる。現在のドライブパスワード、次に新しいパスワードを尋ね、ドライブのものを変更し、次にあなたのログインパスワードをそれに合わせて設定する。ドライブ暗号化がない場合は、ログインパスワードだけを変更する。変更が中断された場合は、もう一度 _Update > Password_ を実行すること。今ドライブのロックを解除するパスワードを尋ね、変更を完了し、あなたのログインパスワードをそれに設定する。別の暗号化ドライブのパスワードを変更するには、ターミナルで `omarchy-drive-password` を実行する。

## 使用済みのマシンを他人に渡す

マシンを誰か他の人に譲る場合、再インストールする必要はない。Omarchy メニューで _Remove > Factory Reset_ を実行し、確認のために `reset` と入力し、求められればドライブ暗号化パスワードを入力して、再起動する。これによりすべてのユーザーアカウントと `/home` 内のすべてが消去され、インストール以降に行ったすべてのパッケージとシステム変更が破棄され、マシンのアイデンティティ（ネットワーク接続、ホストキー、そのすべて）がクリアされる。起動してくるのは初回起動時のセットアップウィザードで、新しい所有者が自分の名前とパスワードを入力する準備ができている。そのパスワードで、ドライブが暗号化されていればそのロックも解除される。

これはインストーラーが取得するベースラインスナップショットを復元することで動作するので、Omarchy ISO からインストールされたマシンでのみ利用できる。また、古いインストーラーが許可していたように暗号化なしでインストールされたドライブでは、リセットはセキュアな消去ではなく削除になる。したがってデータが機密性の高いものだった場合は、代わりに新規インストールを行うこと。Secure Boot をオンにしていた場合は、リセットの前に[オフにすること](#turn-off-secure-boot)。Secure Boot のために systemd-boot に移行したマシンは元のブートローダーに戻るので、次の所有者は最初から Secure Boot をセットアップする。

## パスワード不要の sudo

`sudo` に尋ねるのをやめさせたい場合がある。最も多いのは、AI エージェントがあなたのために長時間のシステム作業を行っているときだ。_Setup > Security > Passwordless Sudo_ は、どれくらいの期間アクセスを許可するか尋ねる：**15 minutes**、**1 Hour**、**1 Day**、または **Permanently** だ。アクセスが有効な間、他のメニューバーインジケーターの横に赤い警告アイコンが表示される。それをクリックするか、コマンドをもう一度実行するとアクセスをオフにできる。`omarchy-sudo-passwordless 30` で独自の分数（1 から 1440 まで）を渡すことも、`omarchy-sudo-passwordless permanent` を使うこともできる。

期限付きアクセスは自動的に期限切れになる。期限を過ぎたサスペンドから復帰した直後も含む。コンピューターを再起動すると早期に終了する。永続的なアクセスは再起動後も存続し、無効にするまで有効なままになる。

Omarchy の設定パッケージをアップデートまたは削除すると、その有効期限サポートが変わる前に、すべての一時的な許可が終了する。コマンドが認可またはクリーンアップエラーを報告した場合は、別の許可を有効にしようとする前にそれを解決すること。エラーが出たからといって、パスワード不要のアクセスが無効であるとは限らない。

これについては冷静に理解しておくこと：オンになっている間、あなたのユーザーとして実行されるものはすべて、尋ねられることなく root として何でもできる。それがまさに目的であり、同時にまさにリスクでもある。

## パスワード不要のログイン

ディスクパスワードを入力する人が誰もいない状態で起動しなければならないマシンもある。リモートマシン、ホームサーバー、またはエージェントに渡したマシンだ。_Setup > Security > Passwordless Login_ は、ディスクのロックを解除するキーをブートイメージに入れる。これによりマシンは、**Next boot**、**Next 3 boots**、または **Always** の間、デスクトップまでまっすぐ起動する。スリープから目覚めたときもパスワードを尋ねなくなる。もう一度実行するとオフになり、キーがディスクから削除される。

オンになっている間、暗号化はもはや、持ち去った誰かに対してマシンを保護しない。キーが一緒に移動するからだ。必要な期間だけオンにすること。

## Secure Boot

Secure Boot により、コンピューターはブートローダーとカーネルを起動する前に、それらが署名されていることを確認する。[Fortnite](26-gaming.md#fortnite) のように、これを必要とするゲームもある。ほとんどの Intel および AMD PC で動作する。ARM マシン（RTX Spark ノートパソコン、DGX Spark、Snapdragon ノートパソコン、Raspberry Pi）、Mac、Steam Deck、HP ZBook Ultra G3a 16 では利用できない。ZBook には Secure Boot と競合するスリープの回避策が必要だ。

### 始める前に

- Windows を BitLocker と併用している場合は、UEFI 設定で何かを変更する前に [BitLocker を一時停止](#windows-and-bitlocker) すること。
- `omarchy update` を実行し、求められたら再起動すること。
- UEFI 設定で、**TPM 2.0**（Intel PTT または AMD fTPM と呼ばれることが多い）と **IOMMU**（Intel VT-d または AMD-Vi）をオンにすること。
- UEFI 設定で Secure Boot キーをクリアできなければならない。多くの Razer Blade のような一部のノートパソコンではそれができず、まだ Secure Boot を使用できない。
- 最も簡単な方法は、Omarchy メニュー（`Super + Space`）の _Setup > Security > Secure Boot_ だ。これにより以下のすべてを順に案内され、再起動のたびに再び開く。そのメニュー項目がない場合、このインストールでは Secure Boot は利用できない。
- まず `omarchy-boot-backend` を実行すること。`limine` と表示された場合はメニューを使わなければならない。最初にコンピューターを、Secure Boot が必要とするブートローダーである systemd-boot に移行するからだ。これには 2 回の再起動が必要で、元に戻すことはできない。この移行により古いスナップショットが削除され、Windows がブートメニューから消える可能性があるため、始める前にコンピューター自身のブートメニューで Windows を起動できることを確認すること。
- Secure Boot がオンの間はハイバネーションは動作せず、一部の古いスナップショットは復元できない。

### Secure Boot をオンにする

1. コンピューターの準備ができているか確認する。

   ```bash
   sudo omarchy boot secure --check
   ```

   何も出力されなければ、準備はできている。問題が報告された場合は、それを修正し（[トラブルシューティング](#troubleshooting) を参照）、チェックをもう一度実行すること。

2. すでに Omarchy Secure Boot をセットアップし、そのキーを保持している場合、または `sbctl` でキーを管理している場合は、ステップ 3 に進む。他のカスタム Secure Boot キーに依存している場合は、ここで止めて、そのキーを管理している人に確認すること。それらをクリアすると、別のオペレーティングシステムが起動できなくなる可能性がある。それ以外の場合は、`systemctl reboot --firmware-setup` で UEFI 設定に再起動し、下の表に示すようにすべての Secure Boot キーをクリアし、保存して終了すること。

3. Omarchy に戻り、Secure Boot をオンにして再起動する：

   ```bash
   sudo omarchy boot secure enable
   ```

4. ほとんどのコンピューターはこの後、自分で Secure Boot をオンにする。そうならない場合は、UEFI 設定でオンにすること。ASUS ボードでは、**OS Type** を **Windows UEFI Mode** にも設定すること。

5. 動作していることを確認する。すべての行に `PASS` と表示されるはずだ：

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker を一時停止していた場合は、Windows で起動し、[再びオンにすること](#windows-and-bitlocker)。

### Secure Boot キーのクリア

**すべて**のキーをクリアするオプションを選ぶこと。**Restore Factory Keys**、**Reset All Keys**、または **Reset BIOS Defaults** を選んではならない。メニュー名はモデルによって異なるため、見つからない場合はコンピューターのマニュアルを確認すること。

| ブランド | 見つかる場所 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_：**Custom Mode** を有効にし、次に **Delete All Keys** を選ぶ。Custom Mode はオンのままにすること。その後、グラフィックスカードを搭載したデスクトップで起動時に画面が真っ黒なままになる場合は、モニターをマザーボードに接続すること。 |
| **Lenovo / ThinkPad** | _Security > Secure Boot_：**Clear All Secure Boot Keys**。一部のモデルでは、**Reset to Setup Mode** ではすべてクリアされない。 |
| **ASUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を選ぶ。 |
| **MSI** | _Settings > Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、**Provision Factory Default Keys** をオフにし、次に _Key Management > Delete All Secure Boot Variables_ を選ぶ。 |
| **Gigabyte / AORUS** | _Boot > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Reset to Setup Mode_ を選ぶ。**Reset without saving** を提案された場合は、いいえと答えること。 |
| **ASRock** | _Security > Secure Boot_：**Secure Boot Mode** を **Custom** に設定し、次に _Key Management > Clear Secure Boot Keys_ を選ぶ。 |
| **HP / OMEN** | _Security > Secure Boot Configuration_：**Clear All Secure Boot Keys** を選び、再起動時に確認すること。 |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_。**Enforce Secure Boot** はオンのままにすること。 |

### Windows と BitLocker

Windows を BitLocker と併用している場合は、48 桁のリカバリーキーをこのコンピューター以外の場所に保存すること。UEFI 設定を変更する前に、Windows で管理者としてターミナルを開き、以下を実行する：

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker を再びオンにする準備ができたら、コンピューター自身のブートメニューから Windows を起動し、管理者ターミナルでこれを実行する。

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot をオフにする

1. Windows を BitLocker と併用している場合は、まず[一時停止](#windows-and-bitlocker)すること。
2. `systemctl reboot --firmware-setup` で UEFI 設定に再起動し、**Secure Boot** を **Disabled** に設定する。
3. Omarchy に戻り、以下を実行する：

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker を一時停止していた場合は、Windows で起動し、[再びオンにすること](#windows-and-bitlocker)。

### トラブルシューティング

| 問題 | 対処法 |
|---|---|
| チェックで DKMS モジュールに言及される | Secure Boot は、コンピューターが自分でビルドしたドライバーを読み込めない。名前が挙げられた `-dkms` パッケージと `/var/lib/dkms` 内の残りのフォルダーを削除するか、`nvidia-open-dkms` に対する `linux-omarchy-nvidia-open` のような、Omarchy の署名済みバージョンに置き換えること。Xbox コントローラーについては、`omarchy install gaming xbox-controllers` を実行すること。署名済みドライバーには、`linux-omarchy` が唯一のカーネルであり、アップデートから保留されていないことが必要だ。 |
| TPM 2.0 がない | UEFI 設定で **TPM 2.0**（Intel PTT または AMD fTPM）をオンにすること。PCR バンク設定がある場合は、**SHA-256** を選ぶこと。 |
| IOMMU が利用できない | UEFI 設定で **Intel VT-d** または **AMD-Vi** をオンにすること。 |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` を実行し、再起動すること。 |
| 登録中の `immutable` キーエラー | ファームウェアが 1 つのキーしかクリアしていない可能性がある。新しいキーでセットアップしている場合は、**すべて**の Secure Boot キーをクリアするオプションを使うこと。 |
| 再起動後の `SecureBoot=0` | UEFI 設定で **Secure Boot** をオンにすること。ASUS ボードでは、**OS Type** を **Windows UEFI Mode** にも設定すること。 |
| `extra signature` エラー | `sbctl sign` のような別のツールが、Omarchy のブートファイルを再署名した。`sudo omarchy boot secure status` を実行し、`sbctl tracking` の行に列挙された各パスに対して `sudo sbctl remove-file <path>` を使うこと。エラーがカーネルを名指ししている場合は、`sudo pacman -S linux-omarchy` で再インストールすること。ローダーを名指ししている場合は、`sudo pacman -S systemd-boot-omarchy-signed` を実行すること。次に `sudo omarchy-boot-rebuild` を実行すること。Omarchy のファイルに `sbctl sign` を使ってはならない。 |
| ファクトリーリセットまたはスナップショットの復元が実行を拒否する | まず [Secure Boot をオフにすること](#turn-off-secure-boot)。 |

## 署名キー

すべての ISO 署名と Omarchy リポジトリパッケージの公開キーは `40DFB630FF42BCFFB047046CF0134EE680CAC571` だ（[openpgp.org で確認する](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)）。`omarchy/omarchy-keyring` パッケージにもこれが含まれており、潜在的なアップデートをシームレスに展開するために使われる。

どの ISO リリースの署名も、その URL に `.sig` を追加することで見つけることができる。例えば `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`、`https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`、または `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig` だ。中国版の ISO は代わりに `omarchy-cn` で始まる。例えば `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig` だ。
