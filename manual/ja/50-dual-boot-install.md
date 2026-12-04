# デュアルブートインストール

Windows や他のインストールと並べて、単一のパーティションに Omarchy をインストールできます。

このインストール方法でも、デフォルトでパーティションに LUKS 暗号化が適用されるため、実質的にドライブ全体へのインストールと変わりません。必要なのは、ディスクに空き領域があることだけです。

## Windows で空き領域を作る

Windows と並べてインストールするには、スタートメニューで `disk management` と入力し、**Create and format hard disk partitions** のオプションを選択します。

 ![dual-boot-1](images/dual-boot-1.webp)

Windows で BitLocker を使用している場合は、先に[オフにしてください](#bitlocker)。次にパーティションを右クリックし、**Shrink Volume** を選択します。

![dual-boot-2](images/dual-boot-2.webp)

 ボリュームを縮小する容量を入力します。これは、ブートパーティションを含めた、今後の Omarchy インストールのサイズになることに注意してください。

 ![dual-boot-3](images/dual-boot-3.webp)

完了すると、このような表示になるはずです。この例では、50GB のセクションが Omarchy のインストール先になります。

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy のインストール

Omarchy のインストール手順は、実質的に通常と同じです。ディスクを選択した後、**Free space install** のオプションが表示されます。ディスク全体を消去しないように、そのオプションを選択してください。

 ![dual-boot-5](images/dual-boot-5.webp)

すべて問題ないことを確認し、通常どおりインストールが完了するまで待ちます。
 ![dual-boot-6](images/dual-boot-6.webp)

## 起動時に OS を選択する

`omarchy-boot-backend` を実行して、どのブートメニューを使用しているか確認します。

- **`systemd-boot`:** Windows は自動的にメニューに表示されます。メニューが表示されない場合は、コンピュータの起動中に `Space` を長押ししてください。Windows が一覧にない場合は、代わりにコンピュータ自体のブートメニューから Windows Boot Manager を選択してください。
- **`limine`:** `limine-scan` を実行して Windows をメニューに追加します。Limine が起動したらすぐに任意のキーを押してメニューを開きます。

## BitLocker

ディスクでまだ BitLocker が使用されている場合、インストーラーは停止します。Windows で、そのディスク上のすべてのドライブについて、**Control Panel > BitLocker Drive Encryption** で BitLocker をオフにするか、**Settings > Privacy & security > Device encryption** をオフにしてください。ボリュームを縮小する前に、復号が完了するまで待ってください。BitLocker を一時停止するだけでは不十分です。

 ![dual-boot-7](images/dual-boot-7.webp)

後で BitLocker を再びオンにする場合は、Secure Boot を設定する前に[一時停止してください](48-security.md#windows-and-bitlocker)。

## Windows の再インストール

このコンピュータに Windows がプリインストールされていた場合、そのプロダクトキーはファームウェアに保存されています。`omarchy windows key` を実行して表示しておけば、このマシンに Windows を再インストールする際に再びアクティベーションできます。
