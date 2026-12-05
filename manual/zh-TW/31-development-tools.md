# 開發工具

Omarchy 就是為程式開發而打造的。本章涵蓋編輯器、語言環境、Docker 與 Git 工具；它們有些已經安裝完成，有些只需在 Omarchy 選單中選一下就能取得。

## 替代編輯器

Omarchy 新安裝時預設隨附 [Plain](20-guis.md#plain) 作為預設編輯器，並預先安裝 [Neovim](30-neovim.md)，但如果你想要更主流、更熟悉的選擇，打開 Omarchy 選單（`Super + Space`），看看 _Install > Editor_ 底下的選項：VSCode、Grok Build（先前稱為 Cursor）、Zed、Sublime Text、Helix、Vim 與 Emacs。

如果你找不到想要的，查看 _Install > Package_，看看是否有對應的 Arch 套件；如果沒有，試試 _Install > AUR_，查看 AUR，也就是由社群製作套件的 Arch User Repository。請參見[其他套件](17-other-packages.md)。

原始的 `vi` 編輯器也開箱即用。執行 `vi filename` 即可在終端機中編輯檔案。

`VSCode`、`Grok Build`、`VSCodium` 與 `Helix` 提供主題配對功能。

你可以在 _Setup > Defaults > Editor_ 底下設定全系統預設編輯器。

## 環境

Omarchy 支援透過 Omarchy 選單（`Super + Space`）中的 _Install > Development_ 區段，設定一大堆開發環境。你當然會找到 _Ruby on Rails_，也會有 JavaScript 的三大執行環境（Node.js、Bun、Deno)，以及 Laravel 和 Symfony 等熱門 PHP 框架。喔，還有 Go、Rust、Python、Java、Elixir（含 Phoenix）、.NET、OCaml、Zig、Clojure 與 Scala。選擇真的非常廣！

這些環境大多由 [Mise](https://mise.jdx.dev/) 管理。它是一套讓你在同一台機器上安裝並執行程式語言多個版本的工具。它就像 Ruby 的 rbenv 或 rvm，或 Python 的 virtualenv，但適用於一大堆不同環境。

舉例來說，要自行安裝 Ruby，你可以執行 `mise use -g ruby`，它會同時安裝 Ruby 並將其設為全域預設值。或者，如果你的專案有 `.ruby-version` 檔案，你只需在該專案的根目錄執行 `mise i` 即可。

Mise 只管理你從 _Install > Development_ 設定，或自己用 `mise use` 設定的執行環境；Omarchy 本身不會透過它安裝任何東西。`omarchy update` 會將它們與 Omarchy 其他部分一併更新，而 `mup` 別名則只更新由 Mise 管理的工具。

## 預先安裝的 CLI 工具

`uv`、Node.js 與 `playwright-cli`（供 agents 操作瀏覽器，使用已安裝的 Chrome）以套件形式隨附安裝，`omarchy update` 會讓它們與系統其他部分保持最新。[Hunk](https://github.com/modem-dev/hunk) 與 GitHub、Basecamp、Cloudflare 及 HEY 的 CLI 只需在 _Install > CLI_ 底下選一下即可取得，[程式編寫 agents](32-ai.md) 則在 _Install > AI > CLI_ 底下。

## Docker

[Docker](https://www.docker.com/) 幾乎不需要介紹。它讓你執行隔離的容器，而 Omarchy 會安裝讓它順暢運作所需的一切，包括 Docker 本身與 [Docker Compose](https://docs.docker.com/compose/)。

在命令列上，你要用 `sudo` 執行 Docker：`sudo docker ps`、`sudo docker compose up`。與 Docker 溝通的圖形工具，例如 [Windows VM](24-windows-vm.md)，在需要時會要求授權。

這是因為依預設，你的使用者*不*在 `docker` 群組中。那個群組實際上等同於免密碼的 root：其中任何東西都可以執行 `docker run -v /:/host` 並接管整台機器，所以若非如此，單一以你的身分執行的惡意指令碼或相依套件，就只差一條指令就能取得 root。

如果你想要不用 `sudo` 執行 Docker 的便利，也理解其中的取捨，可以從 _Setup > Security > Sudoless Docker_ 啟用它（或執行 `omarchy setup security sudoless docker`），它會在顯示警告後將你加入 `docker` 群組。之後，一般的 `docker` 與 `d` 別名就能在不使用 `sudo` 的情況下運作。

你可以使用 Omarchy 選單中的 _Install > Development > Docker DB_，在 Docker 中設定本機開發常用的資料庫。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) 就是 `gh`，用於從終端機處理儲存庫、issue 與 pull request。當你在 _Setup > Git_ 選擇在該處登入 GitHub 時，它會安裝 GitHub CLI：它會開啟 GitHub 的新增 token 頁面，並已填入你的電腦名稱與正確的權限範圍，所以你只需產生 token 並將其貼回即可。或者從 _Install > CLI > GitHub_ 單獨安裝它。接著 `gh repo clone org/repo` 就會複製一個儲存庫；執行 `gh --help` 即可探索它的指令。

[Lazygit](29-tuis.md#lazygit) 已預先安裝，用於處理 Git 本身。
