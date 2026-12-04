# デュアルブートインストール

Windows や他のインストールと並べて、Omarchy を単一のパーティションにインストールできます。

このインストール方法でもパーティションは LUKS で暗号化されるため、実質的にはドライブ全体へのインストールと何ら変わりはなく、ディスクに空き領域があればよいだけです。

## Windows で空き領域を作る

Windows と並べてインストールするには、スタートメニューで `disk management` と入力し、**Create and format hard disk partitions** のオプションを選択します。

 ![dual-boot-1](images/dual-boot-1.webp)

Windows が BitLocker を使用している場合は、まず[それをオフに](#bitlocker)してください。次にパーティションを右クリックし、**Shrink Volume** を選択します。

![dual-boot-2](images/dual-boot-2.webp)

 縮小する量を入力します。これが、ブートパーティションを含めた将来の Omarchy インストールのサイズになることに注意してください。

 ![dual-boot-3](images/dual-boot-3.webp)

完了すると、この例で Omarchy をインストールする 50GB のセクションがこのように表示されるはずです。

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy のインストール

Omarchy のインストールプロセスは、実質的には通常と同じです。ディスクを選択した後、**Free space install** のオプションが表示されます。ドライブ全体が消去されるのを防ぐため、そのオプションを選択してください。

 ![dual-boot-5](images/dual-boot-5.webp)

すべて問題ないことを確認し、通常どおりインストールが完了するまで待ちます。
 ![dual-boot-6](images/dual-boot-6.webp)

## 起動時に OS を選択する

`omarchy-boot-backend` を実行して、使用しているブートメニューを確認してください。

- **`systemd-boot`:** Windows は自動的にメニューに表示されます。メニューが表示されない場合は、コンピューターの起動中に `Space` を長押ししてください。Windows が一覧にない場合は、代わりにコンピューター自体のブートメニューから Windows Boot Manager を選択してください。
- **`limine`:** `limine-scan` を実行して Windows をメニューに追加してください。Limine が起動したらすぐに任意のキーを押してメニューを開いてください。

## BitLocker

インストーラーは、ディスクがまだ BitLocker を使用していると停止します。Windows で、そのディスク上のすべてのドライブについて **Control Panel > BitLocker Drive Encryption** で BitLocker をオフにするか、**Settings > Privacy & security > Device encryption** をオフにしてください。復号化が完了するまで待ってからボリュームを縮小してください。BitLocker を一時停止するだけでは不十分です。

 ![dual-boot-7](images/dual-boot-7.webp)

後で BitLocker を再びオンにする場合は、Omarchy のメニューではなく、コンピューター自体のブートメニューから Windows を起動してください。Omarchy のメニューから起動すると、Windows は BitLocker 回復キーを求めます。また、Secure Boot をセットアップする前に[BitLocker を一時停止](48-security.md#windows-and-bitlocker)してください。

## Windows の再インストール

このコンピューターに Windows がプリインストールされていた場合、そのプロダクトキーはファームウェアに保存されています。`omarchy windows key` を実行するとそれが表示されるので、このマシンに Windows を再インストールすることがあっても、再びアクティベーションできます。
