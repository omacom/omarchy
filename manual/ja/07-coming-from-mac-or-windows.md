# MacやWindowsから来た人へ

macOSやWindowsを何年も使ってきたなら、あなたの指は、頭が覚えたことすら忘れている百ものことを知っている。この章はその翻訳レイヤーだ。Omarchyではその直感がどこへ行くのか。機能そのものは他の章で詳しく扱う。これはただの地図だ。

### Superがすべての中心

CmdやWindowsキーをめぐって培った筋肉の記憶はすべて、1つのキーに移る。Superだ。それはPCキーボードのWindowsキーであり、Omarchyのほぼすべてのホットキーの要だ。

SpotlightやRaycastやスタートメニューに手が伸びる反射は、`Super + Space`になる。それでOmarchyメニューが開き、アプリを起動し、設定を変え、ソフトウェアをインストールし、画面をキャプチャし、ほぼ何でもできる。入力し始めれば絞り込める。`Super + Alt + Space`はすべてのアプリを1つのグリッドに表示する。Launchpadのやり方だ。[ウィンドウとワークスペース](08-navigation.md)を見よ。

### デスクトップアイコンはなく、ドックは邪魔にならない

デスクトップに並べるアイコンはない。ドックはあるが、ワークスペースにウィンドウがあると隠れ、ポインターを画面の端（動かさなければ下端）に押し当てるまで出てこない。[ドック](08-navigation.md#the-dock)を見よ。

アプリはホットキーかメニューから起動する。ターミナルは`Super + Return`、ブラウザは`Super + Shift + Return`、マッピングされたすべてのものの一覧は`Super + K`だ。

常駐する唯一のUIは[トップバー](09-the-top-bar.md)で、以前のメニューバー、システムトレイ、Notification Centerの役割を担う。その上のほぼすべてのウィジェットは、左クリック、右クリック、中クリックで何かをする。

### ウィンドウは自分で配置される

最大の考え方の転換はこれだ。ウィンドウをドラッグして回ったり、画面の半分にスナップしたりしない。ウィンドウを開くと画面全体を占める。2つ目を開くと画面を分割する。ウィンドウが重ならないので、別のウィンドウの下からウィンドウを釣り上げることは決してない。

本当にフローティングウィンドウが必要なときは、`Super + T`でアクティブなウィンドウをタイリングから外す（そして戻す）。だがまずタイリングに本気で機会を与えてほしい。それが全体の心臓だ。[ウィンドウとワークスペース](08-navigation.md)が順に案内する。

ワークスペースは馴染み深く感じるはずだ。macOSのSpacesやWindowsの仮想デスクトップと同じだが、こちらは実際に使うことになる。なぜなら`Super + 1/2/3/4`でそのまま1つへジャンプし、`Super + Shift + 1/2/3/4`でアクティブなウィンドウをそこへ送るからだ。アニメーションの遅延はなく、即座にジャンプするだけだ。以前マルチモニターに慣れていたとしても、それすら要らなくなるかもしれない。

### コピーとペーストはそのまま動く

MacではどこでもCmd + Cだった。WindowsではどこでもCtrl + Cだったが、ターミナルだけは例外で、プログラムを終了させてしまう。Omarchyでは`Super + C`、`Super + X`、`Super + V`があり、ターミナルを含めどこでも動く。シェル用に別の反射を覚える必要はない。

Windows出身者へ。Win + Vのクリップボード履歴は`Super + Ctrl + V`にあり、テキストだけでなく画像も保持する。[クリップボード](11-unified-clipboard-history.md)を見よ。

### 翻訳表

| 手が伸びるもの | Omarchyでは |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`、Omarchyメニュー |
| AirDrop | LocalSend、`Super + Ctrl + S`経由。[デスクトップアプリ](20-guis.md#localsend)を見よ |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C`または`Print Screen`。[スクリーンショットと録画](14-screenshots-recording.md)を見よ |
| 通話で画面を共有する | 通話から開始し、画面、ウィンドウ、または領域を選ぶ。[画面共有](14-screenshots-recording.md#sharing-your-screen-in-a-call)を見よ |
| Printers & Scanners | アプリグリッド（`Super + Alt + Space`）の_Print Settings_。[プリンターを追加するには？](51-faq.md#how-do-i-add-a-printer)を見よ |
| Notification Center | `Super + Shift + Alt + ,`の通知履歴 |
| Time Machine（システム用） | 更新ごとの自動[システムスナップショット](48-system-snapshots.md) |
| App Store / インストーラーのダウンロード | メニューの_Install_、または`omarchy pkg add`。[その他のパッケージ](17-other-packages.md)を見よ |
| System Settings / Control Panel | メニューの_Setup_、プレーンな設定ファイルを編集する。[dotfiles](44-dotfiles.md)を見よ |
| Finder / File Explorer | Files、`Super + Shift + F`。[デスクトップアプリ](20-guis.md#files)を見よ |
| Safari / Edge | `Super + Shift + Return`のGoogle Chrome。_Setup > Defaults > Browser_で別のものを選ぶ。[ブラウザ](18-browsers.md)を見よ |
| Preview / Photos | 写真、ビデオ、音楽にはOmaview、PDFにはDocument Viewer。[デスクトップアプリ](20-guis.md#omaview)を見よ |
| TextEdit / Notepad | Plain、`Super + Shift + N`。_Setup > Defaults > Editor_で別のものを選ぶ |

### 本当に違うものもある

多くの設定は、クリックして回るパネルではなく、編集するテキストファイルの中にある。原始的に聞こえるが、すべての調整が見え、次のマシンにコピーでき、バージョン管理に入れられると気づくまでは、だ。_Setup_メニューは正しいファイルに真っ直ぐ放り込み、終わったら再起動が必要なものを再起動する。

アップデートは1つのコマンド、_Update > Omarchy_、で来る。Omarchy自体とシステム上のすべてのパッケージを更新し、まずスナップショットを取る。アプリごとにランダムにうるさく言うアップデーターはない。[アップデート](47-updates.md)を見よ。

ソフトウェアはダウンロードしたインストーラーではなく、パッケージマネージャーから来る。[その他のパッケージ](17-other-packages.md)を見よ。

そしてウィンドウを閉じると、アプリは実際に終了する。ウィンドウがないのにプログラムが動き続けるmacOSの宙ぶらりん状態はない。`Super + W`（あるいは、持ってきた指の記憶がそれなら`Super + Q`）は消えたという意味だ。

### Macハードウェアでは

OmarchyはIntel Macで快適に動き、M1、M2、M3 MacではOmarchy for Apple Siliconで動く。[Macサポート](05-mac-support.md)を見よ。そしてキーボードは優しい。Omarchyは何もリマップせず、LinuxはCommandキーをSuperとして扱うので、SuperはCmdが常にあった場所にそのままある。親指は移行に気づかないだろう。

### 2週間やってみよ

直感の移行は思ったより速い。[ホットキー](10-hotkeys.md)の章を一度ざっと読み、バインディングが頭から飛んだらいつでも`Super + K`を押せ。すべてを表示してくれる。それが実際に覚えなければならない唯一のホットキーだ。
