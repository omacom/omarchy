# 無人インストール

Omarchy の ISO は、キーボードの前に誰もいなくても自分でインストールできます。インストーラーが `cidata` というラベルが付いた2台目のドライブにその設定ファイルが入っているのを見つけると、それらをコピーし、セットアップウィザードを完全にスキップして、完成したシステムへ自動的に再起動します。特別な ISO ビルドも、追加のブートメニュー項目も不要です。そのようなドライブが接続されていなければ、何も変わらず、通常のウィザードが表示されます。

これにより、Omarchy は使い捨ての開発環境のベースイメージとして最適になります。Proxmox や Packer で VM を作成し、起動して、再起動したらディスクのパスワードを一度入力し、SSH で接続するだけです。`cidata` は cloud-init の `NoCloud` ラベルなので、一般的な仮想化ツールはすべて、そのようなドライブの接続方法をすでに知っています。

## 設定ファイル

これらのファイルは、インストーラー自身のウィザードが書き込むものとまったく同じです。そのため、初期セットを入手する最も簡単な方法は、対話型インストールを一度（たとえば VM で）実行し、`/root` に書き込まれたものをコピーすることです。

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | はい | ディスク、ホスト名、タイムゾーン、キーボード |
| `user_credentials.json` | はい | ユーザー名とパスワードハッシュ、および LUKS パスフレーズ |
| `authorized_keys` | いいえ | SSH 公開鍵、1行に1つ |
| `tailscale_authkey` | いいえ | 初回起動時に tailnet に参加するための Tailscale 認証鍵 |

`user_credentials.json` 用のパスワードハッシュは `openssl passwd -6 "yourpassword"` で生成します。

git コミット用の名前とメールアドレスは、インストールには含まれません。マシンが起動したら、たとえば SSH 経由で `omarchy setup git --name "Jane Doe" --email jane@example.com` を使って設定します。

`user_credentials.json` の代わりに、`defer-provisioning` という名前の空のファイルを置くこともできます。これにより、対話的に実行できるのと同じ[別の所有者のために準備するインストール](02-getting-started.md)が実行されます。マシンは個人情報を一切含まずにインストールされ、最初に起動した人がキーボードを選び、自分のユーザーを作成します。これはイメージング用リグ向けのモードで、ドライブに誰の認証情報も一切載せるべきではない場合に使います。

## SSH アクセス

`authorized_keys` が存在する場合、インストール時にその鍵がユーザーの `~/.ssh/authorized_keys` として設定され、`sshd` が有効化され、そのためのファイアウォールが開かれます。（標準の Omarchy インストールでは openssh が同梱されますが、サービスは無効でポートは閉じられているため、そうしなければ無人マシンには到達できません。）インストールでは鍵を追加するだけで、SSH デーモンのその他の認証設定を緩めることはありません。

`tailscale_authkey` が存在する場合は、代わりにマシンが初回起動時に tailnet に参加します。Tailscale は ISO に同梱されたパッケージからインストールされ、ファイアウォールで tailnet インターフェースが許可され、マシンが実際にネットワークに接続するとすぐに参加を実行し、成功するまで再試行するバックグラウンドジョブが実行されます。再利用可能で事前に承認された鍵を使えば、1つのドライブイメージで多くのマシンに対応できます。

## cidata ドライブの作成

正しいラベルが付いていれば、どのファイルシステムでも動作します。小さな ISO が簡単な方法です。

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

次に、それを Omarchy ISO と一緒に VM に接続します。以下は Proxmox の完全な例です。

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

ブート順序でディスクを意図的に最初に指定しています。空のディスクは初回起動時に ISO にフォールスルーし、インストールされたシステムはそれ以降ずっとディスクから起動します。

## 2つの注意点

すべてのインストールは暗号化されるため、無人インストールは完全には無人ではありません。起動のたびに、誰かが LUKS パスフレーズを入力する必要があります。誰もいない状態で起動しなければならないマシンは、初回起動後に[パスワードなしログイン](48-security.md#passwordless-login)を有効にできます。`defer-provisioning` の場合、初回起動時はセットアップのために自動的にロック解除され、そこで選んだパスワードでそれ以降ドライブのロックを解除します。

パスフレーズは `user_credentials.json` の最上位レベルに `encryption_password` として配置します。archinstall はそこから読み取ります。`user_configuration.json` の `disk_encryption` ブロックからではありません。そのため、cidata ドライブはそれ自体が秘密であるものとして扱ってください。パスフレーズがなければ、プロビジョニングを延期する場合を除き、インストールはディスクに触れる前に停止します。
