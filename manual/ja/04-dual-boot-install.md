# Windows とのデュアルブート

同じドライブに Windows（または別の OS）と並べて Omarchy をインストールし、コンピューターの起動時にどちらか選べます。Omarchy に必要なのは未割り当て領域だけです。Windows を縮小して作ります。Omarchy 側は、ドライブ全体へのインストールとまったく同じように、標準的な Linux ディスク暗号化である LUKS で暗号化されます。

全体の手順は 4 ステップです:

1. Windows で [BitLocker](#bitlocker) がオンになっている場合はオフにする。
2. Windows パーティションを縮小して[空き容量を作る](#making-space-on-windows)。
3. 空き容量に [Omarchy をインストールする](#installing-omarchy)。
4. 起動時に [OS を選ぶ](#choosing-your-os-at-boot)。

始める前に、失いたくないものはすべてバックアップしてください。パーティションのサイズ変更は日常的な作業ですが、それでもドライブに対する手術です。

## BitLocker

BitLocker は Windows のディスク暗号化で、ディスクがまだそれを使っていると Omarchy インストーラーは停止します。だから、まずオフにしてください:

1. Windows で、そのディスク上のすべてのドライブについて **Control Panel > BitLocker Drive Encryption** で BitLocker をオフにするか、**Settings > Privacy & security > Device encryption** をオフにします。
2. 暗号化の解除が終わるまで待ってから、ボリュームを縮小してください。

ここでは BitLocker を一時停止するだけでは不十分です。（一時停止は、[Secure Boot をセットアップする](49-security.md#windows-and-bitlocker) 前に行うもので、別の作業です。）

![デバイスの暗号化がオフになっている Windows の設定](images/dual-boot-7.webp)

## Windows で空き容量を作る

1. スタートメニューで `disk management` と入力し、**Create and format hard disk partitions** のオプションを選択します。

![Windows のスタートメニューで "disk management" を検索している様子](images/dual-boot-1.webp)

2. Windows パーティションを右クリックし、**Shrink Volume** を選択します。

![ディスクの管理で C: パーティションを右クリックして Shrink Volume を選択している様子](images/dual-boot-2.webp)

3. 縮小したい量を入力します。これが、ブートパーティションも含めた、将来の Omarchy インストールのサイズになります。

![縮小量として 51200 MB が入力された Shrink ダイアログ](images/dual-boot-3.webp)

終わると、こんなふうに見えるはずです。この例では 50GB のセクションが Omarchy のインストール先になります。

![C: パーティションの後ろに 50 GB の未割り当て領域が表示されたディスクの管理](images/dual-boot-4.webp)

## Omarchy のインストール

Omarchy の USB スティックから起動し、[Omarchy のインストール](02-getting-started.md) のとおりインストーラーを進めます。唯一違うのは、ディスクを選択したあとです。**Free space install** というオプションが表示されます。インストーラーがドライブ全体を消去しないように、これを選択してください。

!["Free space install (alongside existing data)" が選択されたインストーラー](images/dual-boot-5.webp)

問題がないことを確認し、あとは通常どおりインストールが終わるまで待ちます。

![50 GB の空き容量に Omarchy をインストールするか確認するインストーラー](images/dual-boot-6.webp)

## 起動時に OS を選ぶ

Omarchy と Windows のどちらを選ぶかは、オペレーティングシステムを起動する小さなプログラムであるブートローダーによって変わります。`omarchy boot backend` を実行すると、自分がどれを使っているか分かります:

| 表示されるもの | Windows を起動する方法 |
| --- | --- |
| `systemd-boot` | Windows は自動的にブートメニューに表示されます。メニューが表示されない場合は、コンピューターの起動中に `Space` を押し続けてください。Windows が一覧にない場合は、代わりにコンピューター自体のブートメニューから Windows Boot Manager を選んでください。 |
| `limine` | `limine-scan` を実行して Windows をメニューに追加します。Limine が始まったらすぐに任意のキーを押してメニューを開きます。 |

## BitLocker を再びオンにする

あとで BitLocker を再びオンにした場合は、Omarchy のメニューからではなく、コンピューター自体のブートメニューから Windows を起動してください。Omarchy のメニューから起動すると、Windows は BitLocker 回復キーを求めてきます。

そして、そのあと Secure Boot をセットアップする場合は、その前に[BitLocker を一時停止して](49-security.md#windows-and-bitlocker)ください。

## Windows の再インストール

このコンピューターに Windows がプリインストールされていた場合、そのプロダクトキーはファームウェアに保存されています。`omarchy windows key` を実行して表示しておけば、このマシンに Windows を再インストールしたときに再びライセンス認証できます。
