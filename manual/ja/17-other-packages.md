# ソフトウェアのインストールと削除

Omarchy は Arch 上に構築されており、インストールできるようパッケージ化された、驚くほど豊富なソフトウェアがあります。ソースは 2 つあります。公式 Arch リポジトリと、コミュニティがその他のほぼすべてをパッケージ化している Arch User Repository (AUR) です。

すべて Omarchy メニュー (`Super + Space`) から行います。

| したいこと | Menu | Terminal |
| --- | --- | --- |
| 公式パッケージをインストールする | _Install > Package_ | `omarchy pkg add [package]` |
| AUR からインストールする | _Install > AUR_ | |
| パッケージを削除する | _Remove > Package_ | `omarchy pkg drop [package]` |

各メニュー項目を開くとパッケージの一覧が表示され、入力するにつれてあいまいフィルタリングが行われます。アプリグリッドに表示されているアプリを削除するには、もっと速い方法があります。[アプリのアンインストール](#uninstalling-an-app) を参照してください。パッケージを削除すると、そのパッケージがインストールしたシステム全体の設定ファイルと、他のどのパッケージにも必要とされていない、自動的にインストールされた依存関係も削除されます。ホームディレクトリにある、あなた自身のそのアプリ用の設定は残ります。

ただし、AUR は Arch チームによる審査を受けていないことを覚えておいてください。RubyGems や npm のようなものです。誰でもアップロードできます。

_Install_ メニューには、Omarchy に合うようセットアップされた、よくある選択肢向けのワンクリックインストーラーもあります。[ブラウザ](18-browsers.md)、[開発ツール](31-development-tools.md)、[AI](32-ai.md)、[商用アプリとサービス](22-commercial-apps-services.md)、[ウェブアプリ](19-web-apps.md)、[ゲーム](23-gaming.md) を参照してください。Omarchy に最初から入っているソフトウェアを取り除くには、[FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software) を参照してください。

## Flatpak

Omarchy は最初から Flatpak をセットアップしません。ほぼすべてがすでに Arch または AUR パッケージとして提供されており、それらはシステムの残りの部分と同じアップデートで最新に保たれるからです。しかし、一部のアプリは Flatpak としてしか提供されておらず、追加するにはコマンド 1 つで済みます。

```
omarchy install flatpak
```

その後は、`flatpak install` が他のどこでもと同じように動作し、アプリは Omarchy メニューとアプリグリッドに他のすべてと並んで表示されます。それらは Omarchy 自身のアップデートでは触れられないので、時々自分で `flatpak update` を実行してください。_Install > Gaming_ にある NVIDIA GeForce NOW は Flatpak として提供され、これをあなたのためにセットアップします。

## AppImages

AppImage は、アプリ全体が 1 つのファイルになったものです。インストールするものは何もありません。実行可能にして実行するだけです。

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

FUSE について文句を言われたら、`--appimage-extract-and-run` を追加して実行するか、足りない部品を `omarchy pkg add fuse2` でインストールしてください。

それは Omarchy メニューやアプリグリッドには表示されず、自分で自身をアップデートするか、まったくアップデートしません。同じアプリが AUR にあるなら、通常はそちらのほうがよい方法です。

## Uninstalling an app

アプリを削除する最も速い方法は、アプリグリッド (`Super + Alt + Space`) から行うことです。アプリを右クリックするか、アプリを選択して `Delete` を押します。これは、そのアプリがパッケージから来たものでも、Flatpak でも、あなたの [ウェブアプリ](19-web-apps.md) の 1 つでも動作します。

_Install_ メニューからインストールするもののほとんどには、_Remove_ の下に対応する項目があり、_Remove > Package_ がその他のすべてを処理します。アプリをアンインストールするとパスワードを求められ、削除が終わると知らせてくれます。
