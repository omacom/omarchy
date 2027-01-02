# Windows とのデュアルブート

同じドライブに Windows（または別の OS）と並べて Omarchy をインストールし、コンピューターの起動時にどちらか選べます。Omarchy に必要なのは未割り当て領域だけで、これは Windows を縮小して作ります。Omarchy 側はフルディスクインストールとまったく同じように、Linux の標準的なディスク暗号化である LUKS で暗号化されます。

全体の手順は 4 ステップです:

1. オンになっている場合は、Windows で [BitLocker](#bitlocker) をオフにします。
2. Windows パーティションを縮小して[空き容量を作ります](#making-space-on-windows)。
3. 空き容量に [Omarchy をインストールします](#installing-omarchy)。
4. 起動時に [OS を選びます](#choosing-your-os-at-boot)。

始める前に、失うわけにはいかないものはすべてバックアップしてください。パーティションのサイズ変更は日常的な作業ですが、それでもドライブへの手術です。

## BitLocker

BitLocker は Windows のディスク暗号化で、ディスクがまだそれを使っていると Omarchy インストーラーは停止します。だからまずオフにしてください:

1. Windows で、そのディスク上のすべてのドライブについて **コントロール パネル > BitLocker ドライブ暗号化** で BitLocker をオフにするか、**設定 > プライバシーとセキュリティ > デバイスの暗号化** をオフにします。
2. 暗号化の解除が終わるまで待ってから、ボリュームを縮小してください。

ここでは BitLocker の一時停止では不十分です。（一時停止は [Secure Boot の設定](49-security.md#windows-and-bitlocker) の前に行うもので、それは別の作業です。）

![デバイスの暗号化がオフになった Windows の設定](images/dual-boot-7.webp)

## Windows で空き容量を作る

1. スタートメニューで `disk management` と入力し、**ハード ディスク パーティションの作成とフォーマット** のオプションを選びます。

   ![Windows のスタートメニューで "disk management" を検索する](images/dual-boot-1.webp)

2. Windows パーティションを右クリックし、**ボリュームの縮小** を選びます。

   ![ディスクの管理で C: パーティションを右クリックし、ボリュームの縮小を選ぶ](images/dual-boot-2.webp)

3. 縮小したい量を入力します。これが、ブートパーティションを含む将来の Omarchy インストールのサイズになります。

   ![縮小する量として 51200 MB が入力された縮小ダイアログ](images/dual-boot-3.webp)

終わると、この例では 50GB の部分が Omarchy のインストール先になる、次のような表示になるはずです。

![C: パーティションの後に 50 GB の未割り当て領域を表示するディスクの管理](images/dual-boot-4.webp)

## Omarchy のインストール

Omarchy の USB スティックで起動し、[Omarchy のインストール](02-getting-started.md) のとおりにインストーラーを進めます。唯一の違いはディスクを選んだ後に現れます。**Free space install** というオプションが表示されます。インストーラーがディスク全体を消去しないように、それを選んでください。

!["Free space install (alongside existing data)" が選ばれたインストーラー](images/dual-boot-5.webp)

すべて問題ないことを確認し、通常どおりインストールが終わるまで待ちます。

![50 GB の空き容量に Omarchy をインストールするか確認するインストーラー](images/dual-boot-6.webp)

## 起動時に OS を選ぶ

Omarchy と Windows のどちらを選ぶかは、オペレーティングシステムを起動する小さなプログラムであるブートローダーによって変わります。`omarchy boot backend` を実行すると、どれを使っているか分かります:

| 表示 | Windows への行き方 |
| --- | --- |
| `systemd-boot` | Windows はブートメニューに自然に表示されます。メニューが表示されない場合は、コンピューターの起動中に `Space` を押し続けてください。Windows が一覧にない場合は、代わりにコンピューター自体のブートメニューから Windows Boot Manager を選んでください。 |
| `limine` | `limine-scan` を実行して Windows をメニューに追加します。Limine が起動したらすぐにどれかキーを押してメニューを開きます。 |

## BitLocker を再びオンにする

後で BitLocker を再びオンにする場合は、Omarchy のメニューではなく、コンピューター自体のブートメニューから Windows を起動してください。Omarchy のメニューから起動すると、Windows は BitLocker 回復キーを求めます。

そして後で Secure Boot を設定する場合は、その前に [BitLocker を一時停止](49-security.md#windows-and-bitlocker) してください。

## Windows の再インストール

このコンピューターが Windows 付きで出荷された場合、そのプロダクトキーはファームウェアに保存されています。`omarchy windows key` を実行すれば表示できます。そうすれば、このマシンに Windows を再インストールしても再びアクティベーションできます。
