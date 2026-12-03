# ゲーミング

Omarchyは_pRoDUcTiVItY_のためだけにあるんじゃない。楽しむためのものでもある。そしてゲームほど楽しいものがあるだろうか？ Omarchyにはゲーム向けのオプション一式が入っている — ネイティブとレトロプレイ向けのSteamとRetroArch、Steam以外のストア向けのEpic Games Launcher、Battle.net、Lutris、Heroic、PCストリーミング向けのMoonlight、クラウド向けのXbox Cloud Gaming + NVIDIA GeForce NOW、そして定番のMinecraftだ。

Valveが[Proton互換レイヤー](https://en.wikipedia.org/wiki/Proton_(software))で果たした素晴らしい仕事のおかげで、今やLinuxで遊べる現代のゲームは数万本にもなる。ああ、それと、[Steam Deck](https://store.steampowered.com/steamdeck/)は実はArchで動いているって知ってた？

ゲーム用インストーラーはすべてOmarchyメニュー（`Super + Space`）の_Install > Gaming_にある。元に戻したくなったら_Remove > Gaming_を使おう。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris、Heroicはx86マシンでのみ提供される。

## Steam

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Steam_を選んで[Steam](https://store.steampowered.com/)をインストールしよう。

インストール後は、`Super + Space`でSteamを起動できる。

Steamは起動に10〜20秒かかることがあり、読み込み中であることを示す視覚的なフィードバックは何も出ない点に注意しよう。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Epic Games_を選んで[Epic Games Launcher](https://launcher.epicgames.com/)をインストールしよう。これはEpic自身によるネイティブなLinux向けランチャーで、まだプレビュー段階だが、Windowsゲームが必要とする際に初めてProtonを自動でセットアップする。Fortniteのようなアンチチートに依存するゲームは、まだLinuxでは動作しない。

## RetroArch

Omarchyメニュー（`Super + Space`）から_Install > Gaming > RetroArch_を選んで[RetroArch](https://www.retroarch.com/)をインストールしよう。libretroコア一式が付属しているので、往年のシステムはすべてカバーされる。

RetroArchは美しいCRT Royaleシェーダーで完全に事前設定されており、完璧なレトロな見た目が得られる。

始めるには：

1. BIOSファイルを`~/Games/bios`に、ROMを`~/Games/roms`に入れる。
2. `Super + Space`でRetroArchを起動し、`retro`と入力する。
3. `~/Games/roms`ディレクトリをスキャンすれば、もう遊べる。

_Install > Gaming > RetroArch Game Launcher_で、お気に入りのゲームにアプリランチャー専用の項目を与えることもできる。コアとROMを選んで、`Super + Space`から直接ゲームに飛び込める。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Xbox Cloud Gaming_を選んでXbox Cloud GamingのWebアプリをインストールしよう。これはそのサービス向けの「ただの」Webアプリだが、起動が速く、1080pで快適に動作する。

すでにXbox Game Passを持っているなら、これはFortniteなど、Linuxでネイティブに動かせないタイトルを遊ぶ堅実な方法だ。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchyメニュー（`Super + Space`）から_Install > Gaming > NVIDIA GeForce NOW_を選んでクラウドゲーミングサービスの[NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)をインストールしよう。Linuxでネイティブに利用できないタイトルを遊ぶもう一つの優れた方法だ。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Minecraft_を選んでMinecraftをインストールしよう。

Steamと同様、ログイン後や起動後に次の画面が表示されるまで時間がかかることがあり、待っている間は何のフィードバックも得られない点に注意しよう。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Xbox Controllers_を選んでBluetooth Xboxコントローラーへのサポートをインストールしよう。Bluetooth（`Super + Ctrl + B`）でコントローラーをペアリングすれば、すべてのゲームで使えるようになる。USB-Cケーブルでコントローラーを有線接続するだけなら、これは必要ない。

## Moonlight（PCからのゲームストリーミング）

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Moonlight_を選んで[Moonlightクライアント](https://github.com/moonlight-stream/moonlight-qt)をインストールすれば、[Sunshine](https://app.lizardbyte.dev/Sunshine/)を実行しているWindows PCからゲームをストリーミングできる。

OmarchyマシンとリモートのゲーミングPCの両方が有線接続されていれば、その体験はローカルで遊ぶのと見分けがつかない。解像度をネイティブまで上げ、リフレッシュレートを120Hzに設定し、ビットレートを最大にしよう — これがLinuxでFortniteのような競技向けシューターを遊ぶ最良の方法だ。

`omarchy install service sunshine`を実行してOmarchyマシンをホストにすることもできる。これによりSunshineがインストールされ、LANとTailscale向けにMoonlightのストリーミングポートが開かれる。

## Battle.net

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Battle.net_を選んで[Battle.net](https://eu.shop.battle.net/en-us)をインストールしよう。これでDiablo、Starcraft、World of Warcraftといったタイトルを、GE-Proton上で動作する単体インストールとして利用できる — Steam、Lutris、Heroicは必要ない。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris（Windowsゲーム）

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Lutris_を選んで[Lutris](https://lutris.net/)をインストールしよう。Lutrisは、上に専用インストーラーがないEAやUbisoft ConnectのようなストアのWindowsゲームを遊ぶための手段だ。

インストールは少し不安定で、時々何も起きていないように見える — ただ辛抱しよう。バックグラウンドで動作している。

## Heroic Launcher

Omarchyメニュー（`Super + Space`）から_Install > Gaming > Heroic Launcher_を選んで[Heroic Launcher](https://heroicgameslauncher.com/)をインストールしよう。HeroicはGOGとAmazon Prime Gamingのゲーム向けのオープンソースなランチャーで、Epic Gamesライブラリも実行できる。

Lutrisと同様、ゲームのインストール中は動作が遅く不安定に感じることがある。時間をかけよう。
