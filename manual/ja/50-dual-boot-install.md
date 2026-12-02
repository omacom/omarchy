# デュアルブートインストール

Windows やその他のインストールと並べて、単一のパーティションに Omarchy をインストールできる。

このインストール方法でも、デフォルトでパーティションに LUKS 暗号化が適用されるため、実質的にドライブ全体へのインストールと変わらず、ディスクに空き領域があればいいだけだ。

## Windows で空き領域を作る

Windows と並べてインストールするには、スタートメニューで `disk management` と入力し、**Create and format hard disk partitions** のオプションを選択する。

 ![dual-boot-1](images/dual-boot-1.webp)

適切なパーティションを見つけ、右クリックして **Shrink Volume** を選択する。

![dual-boot-2](images/dual-boot-2.webp)

ボリュームを縮小する量を入力する。これは、ブートパーティションを含めた、今後の Omarchy インストールのサイズになるので注意すること。

 ![dual-boot-3](images/dual-boot-3.webp)

完了すると、このような表示になるはずだ。この例では、50GB の部分に Omarchy をインストールする。

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy のインストール

Omarchy のインストール手順は、実質的に通常と同じだ。ディスクを選択すると、**Free space install** のオプションが表示される。ドライブ全体を消去しないよう、そのオプションを選択すること。

 ![dual-boot-5](images/dual-boot-5.webp)

すべて問題ないことを確認し、通常どおりインストールが終わるのを待つ。
 ![dual-boot-6](images/dual-boot-6.webp)

## 他のインストールをブートローダーに追加する

Omarchy のインストールが終わると、Limine ブートローダーがデフォルトになっていることに気づくはずだ。これを使えば、Windows など他のインストール用のオプションも Limine に追加できる。

他のオペレーティングシステムを追加するには、`limine-scan` を実行し、画面の指示に従って、必要なエントリーを Limine の設定に追加する。ブートメニューはデフォルトで非表示になっており、1 秒後に Omarchy が起動する。Windows や他のエントリーを選ぶには、Limine が起動したらすぐに任意のキーを押す。メニューが表示されたら、矢印キーでエントリーを選択し、Enter を押す。キーを押す前に Omarchy が起動してしまったら、再起動してもう一度試すこと。

## Bitlocker

このインストール方法は Bitlocker と互換性がない点に注意すること。Bitlocker はパーティションだけでなく、ドライブ全体を暗号化するためだ。Bitlocker が有効になっているというエラーが表示されたら、Windows を起動し、**Settings -> Privacy & Security -> Device encryption** に移動して、Bitlocker をオフに切り替える。ドライブの暗号化解除にはしばらく時間がかかる場合がある。

 ![dual-boot-7](images/dual-boot-7.webp)

## Windows の再インストール

このコンピューターに Windows がプリインストールされていた場合、そのプロダクトキーはファームウェアに保存されている。`omarchy windows key` を実行すると表示できるので、このマシンに Windows を再インストールすることがあっても、再びライセンス認証できる。
