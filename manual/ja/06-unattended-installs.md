# 無人インストール

この章は、Omarchy を多数のマシンや仮想マシン（VM）にインストールしていて、毎回インストーラーの質問に答えたくない人のためのものです。自分のコンピューターにインストールするだけなら、飛ばして構いません。

Omarchy の ISO は、誰もキーボードの前にいなくても自分でインストールできます。小さな2台目のドライブに、いくつかのファイルとして答えを与えてやるだけです。`cidata` というラベルの付いた2台目のドライブにそれらのファイルが入っているのをインストーラーが見つけると、ファイルをコピーし、セットアップウィザードを完全にスキップして、完成したシステムへ自分で再起動します。特別な ISO ビルドも、追加のブートメニュー項目もありません。そのようなドライブが接続されていなければ、何も変わらず、通常のウィザードが表示されます。

これにより、Omarchy は使い捨ての開発環境のベースイメージとして優れたものになります。Proxmox か Packer で VM を作成し、起動し、再起動したらディスクパスワードを一度入力して、SSH で接続するだけです。`cidata` というラベルは Omarchy が発明したものではありません。クラウドマシンを設定する標準ツールである cloud-init が、その `NoCloud` ドライブに使うラベルであり、一般的な仮想化ツールはすべて、そのようなドライブの接続方法をすでに知っています。

## 設定ファイル

これらのファイルは、インストーラー自身のウィザードが書き出すものとまったく同じです。そのため、最初のセットを手に入れる最も簡単な方法は、（たとえば VM で）対話型インストールを一度実行し、`/root` に書き出されたものをコピーすることです。

| ファイル | 必須 | 用途 |
|------|----------|---------|
| `user_configuration.json` | はい | ディスク、ホスト名、タイムゾーン、キーボード |
| `user_credentials.json` | はい | ユーザー名とパスワードハッシュ、およびディスク暗号化パスワード |
| `authorized_keys` | いいえ | SSH 公開鍵、1行に1つ |
| `tailscale_authkey` | いいえ | 初回起動時に tailnet（あなたのプライベートな Tailscale ネットワーク）に参加するための Tailscale 認証キー |

記入にあたっての詳細をいくつか示します。

- `user_credentials.json` 用のパスワードハッシュは、`openssl passwd -6 "yourpassword"` で生成します。
- ディスク暗号化パスワードは、`user_credentials.json` のトップレベルに `encryption_password` として置きます。インストーラーが読み取るのはそこであり、`user_configuration.json` の `disk_encryption` ブロックではありません。これがないと、プロビジョニングが延期されていない限り、インストールはディスクに触れる前に停止します。
- git コミット用の名前とメールアドレスは、インストールには含まれません。マシンが起動してから、たとえば SSH 越しに `omarchy setup git --name "Jane Doe" --email jane@example.com` で設定します。

ディスクパスワードが含まれているので、cidata ドライブは秘密そのものとして扱ってください。

### まだ所有者がいない状態でインストールする

`user_credentials.json` の代わりに、`defer-provisioning` という名前の空ファイルを置くこともできます。これにより、対話的に実行できるのと同じ[別の所有者のために準備するインストール](02-getting-started.md)が実行されます。マシンは個人情報を一切持たずにインストールされ、最初に起動した人が自分のキーボードを選び、自分のユーザーを作成します。これは、ドライブに誰の認証情報も一切載せるべきではないイメージ作成リグ向けのモードです。

## SSH アクセス

`authorized_keys` が存在すると、インストールでは鍵がユーザーの `~/.ssh/authorized_keys` として設定され、`sshd`（SSH ログインを受け付けるサービス）が有効になり、そのためにファイアウォールが開かれます。通常の Omarchy インストールでは、そのサービスは無効でポートも閉じた状態で出荷されるため、無人マシンはそうしなければ到達できなくなります。インストールでは、あなたの鍵を追加するだけです。SSH デーモンのその他の認証設定を緩めることはありません。

`tailscale_authkey` が存在すると、代わりにマシンは初回起動時にあなたの tailnet に参加します。Tailscale は ISO に同梱されたパッケージからインストールされ、ファイアウォールは tailnet インターフェースを許可し、バックグラウンドジョブが、マシンが実際にネットワークにつながり次第参加処理を実行し、成功するまで再試行します。再利用可能で事前に承認されたキーを使えば、ひとつのドライブイメージで多数のマシンに対応できます。

## cidata ドライブの作成

正しいラベルが付いたファイルシステムなら何でも使えます。小さな ISO にするのが簡単な方法です。

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

そして、Omarchy の ISO と一緒に VM に接続します。Proxmox の完全な例を次に示します。

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

ブート順序でディスクを最初に挙げているのは意図的です。空のディスクでは初回起動時に ISO へフォールスルーし、それ以降はインストール済みシステムがディスクから起動します。

## 起動時のディスクパスワード

どのインストールも暗号化されるため、無人インストールは完全には無人ではありません。起動のたびに、誰かがディスクパスワードを入力しなければなりません。

- 誰もいない状態で起動しなければならないマシンは、初回起動後に[パスワードなしログイン](49-security.md#passwordless-login)を有効にできます。
- `defer-provisioning` では、初回起動時はセットアップのために自分でロックを解除し、そこで選んだパスワードでそれ以降ドライブのロックを解除します。
