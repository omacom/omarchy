# 開發工具

## 其他編輯器

Omarchy 新安裝時以 Plain 作為預設編輯器，並預先安裝了 [Neovim](https://neovim.io/)，但如果你想要更主流、更熟悉一點的選擇，可以開啟 Omarchy Menu（`Super + Space`），查看 _Install > Editor_ 下的選項。那裡列有 VSCode、Grok Build（原名 Cursor）、Zed、Sublime Text、Helix、Vim 和 Emacs。如果你找不到想要的，看看 _Install > Package_，確認它是不是在某個 Arch 套件裡（如果不在，再試試 _Install > AUR_ 檢查 AUR）。

原始的 `vi` 編輯器也開箱即用。在終端機執行 `vi filename` 就能編輯檔案。

`VSCode`、`Grok Build`、`VSCodium` 和 `Helix` 有提供主題配對。

你可以在 `Setup > Defaults > Editor` 設定全系統的預設編輯器。

## 開發環境

Omarchy 支援透過 Omarchy Menu（`Super + Space`）的 _Install > Development_ 區段，設定一大堆開發環境。你當然會找到 _Ruby on Rails_，還有 JavaScript 的三大執行環境（Node.js、Bun、Deno），以及 Laravel 和 Symfony 等熱門 PHP 框架。喔，還有 Go、Rust、Python、Java、Elixir（附 Phoenix）、.NET、OCaml、Zig、Clojure 和 Scala。選擇真的非常豐富！

這些環境大多由 [Mise](https://mise.jdx.dev/) 管理。這是一款讓你在同一台機器上安裝並執行程式語言多個版本的工具。它就像 Ruby 的 rbenv 或 rvm、Python 的 virtualenv，但適用於一大堆不同的環境。

以安裝 Ruby 為例，你會執行 `mise use -g ruby`，這會同時安裝 Ruby 並將它設為全域預設版本。或者，如果你的專案有 .ruby-version 檔案，只要在該專案的根目錄執行 `mise i` 就行。

## 預先安裝的 CLI 工具

`uv`、Node.js 和 `playwright-cli`（供 agents 使用已安裝的 Chrome 來操控瀏覽器）都以套件形式預先安裝，`omarchy update` 會讓它們與系統其他部分一起保持在最新狀態。[Hunk](https://github.com/modem-dev/hunk) 以及 GitHub、Basecamp、Cloudflare 和 HEY 的 CLI，在 _Install > CLI_ 下點一下就能裝，[程式開發 agents](17-ai.md) 則在 _Install > AI > CLI_ 下。

mise 只管理你從 _Install > Development_ 設定的執行環境；Omarchy 本身不會透過它安裝任何東西。執行 `omarchy update` 就能將它們與 Omarchy 的其他部分一起更新；`mup` 別名則只更新由 mise 管理的工具。若要將其他工具加入你自己的設定，請使用 `mise use -g <tool>`。

## Docker

[Docker](https://www.docker.com/) 幾乎不需要介紹。它能讓你執行隔離的容器，而 Omarchy 已安裝讓它順暢運作所需的一切，包括 Docker 本身和 [Docker Compose](https://docs.docker.com/compose/)。

你的使用者預設*不在* `docker` 群組中。該群組實際上等同於免密碼的 root——群組中的任何東西都能執行 `docker run -v /:/host` 並接管整台機器——因此，一個以你的身分執行的惡意指令碼或相依套件，否則只要一道命令就能取得 root。所以在命令列上你要用 `sudo` 執行 Docker（`sudo docker ps`、`sudo docker compose up`），而與 daemon 通訊的圖形工具——Windows VM——在需要時會要求授權。如果你想恢復無群組設定的便利性，並且了解其中的取捨，請從 **Setup > Security > Sudoless Docker** 啟用它（或執行 `omarchy-setup-security-sudoless-docker`），它會在顯示警告後將你加入 `docker` 群組；之後一般的 `docker` 和 `d` 別名就能再次不需 `sudo` 使用。

你可以使用 Omarchy 選單中的 _Install > Development > Docker DB_，在 Docker 中設定本機開發常用的資料庫。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) 就是 `gh`，用來在終端機處理儲存庫、issues 和 pull requests。當你在 _Setup > Git_ 選擇登入 GitHub 時，它會安裝此工具：它會開啟 GitHub 的新 token 頁面，並預先填入你的電腦名稱和正確的 scopes，所以你只需要產生 token 並貼回即可。或者從 _Install > CLI > GitHub_ 單獨安裝它。接著 `gh repo clone org/repo` 就能複製一個儲存庫；執行 `gh --help` 探索它的命令。

[Lazygit](https://github.com/jesseduffield/lazygit) 已預先安裝，用來處理 Git 本身。
