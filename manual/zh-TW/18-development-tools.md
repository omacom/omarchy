# 開發工具

## 其他編輯器

Omarchy 在新安裝中以 Plain 作為預設編輯器，並預裝了 [Neovim](https://neovim.io/)，但如果你想要更主流、更熟悉一點的選擇，可以開啟 Omarchy Menu（`Super + Space`），查看 _Install > Editor_ 下的選項。那裡列出了 VSCode、Cursor、Zed、Sublime Text、Helix、Vim 和 Emacs。如果你找不到想要的編輯器，可以查看 _Install > Package_，看看它是否在 Arch 套件中（如果沒有，再試試 _Install > AUR_ 來查看 AUR）。

原始的 `vi` 編輯器也開箱即用。執行 `vi filename` 即可在終端機中編輯檔案。

`VSCode`、`Cursor`、`VSCodium` 和 `Helix` 提供主題配對功能。

你可以在 `Setup > Defaults > Editor` 下設定全系統的預設編輯器。

## 環境

Omarchy 支援透過 Omarchy Menu（`Super + Space`）的 _Install > Development_ 區段來設定一大堆開發環境。當然少不了 _Ruby on Rails_，還有 JavaScript 的三大主要執行環境（Node.js、Bun、Deno），以及 Laravel 和 Symfony 等熱門 PHP 框架。噢，還有 Go、Rust、Python、Java、Elixir（搭配 Phoenix）、.NET、OCaml、Zig、Clojure 和 Scala。選擇真的非常豐富！

這些環境大多由 [Mise](https://mise.jdx.dev/) 管理。這個工具讓你能在同一台機器上安裝並執行程式語言的多個版本。它就像 Ruby 的 rbenv 或 rvm，或 Python 的 virtualenv，但適用於許多不同的環境。

例如要安裝 Ruby，你可以執行 `mise use -g ruby`，這會同時安裝 Ruby 並將其設為全域預設版本。或者，如果你的專案有 .ruby-version 檔案，你只需在該專案的根目錄執行 `mise i` 即可。

## 預裝的 CLI 工具

`uv`、Node.js 和 `playwright-cli`（供代理使用已安裝的 Chrome 來操控瀏覽器）以套件形式預先安裝，`omarchy update` 會讓它們與系統的其餘部分保持在最新狀態。[Hunk](https://github.com/modem-dev/hunk) 以及 GitHub、Basecamp、Cloudflare 和 HEY 的 CLI 只需要在 _Install > CLI_ 下點選即可取得，而[程式編寫代理](17-ai.md)則在 _Install > AI > CLI_ 下。

mise 只管理你從 _Install > Development_ 設定的執行環境；Omarchy 本身不會透過它安裝任何東西。執行 `omarchy update` 即可將它們與 Omarchy 的其餘部分一併更新；`mup` 別名則僅更新由 mise 管理的工具。若要將其他工具加入你自己的設定，請使用 `mise use -g <tool>`。

## Docker

[Docker](https://www.docker.com/) 幾乎不需要介紹。它能讓你執行隔離的容器，而 Omarchy 會安裝讓它順暢運作所需的一切，包括 Docker 本身和 [Docker Compose](https://docs.docker.com/compose/)。

依預設，你的使用者*不在* `docker` 群組中。該群組實際上等同於免密碼的 root — 其中任何東西都可以執行 `docker run -v /:/host` 並接管整台機器 — 因此，否則一個以你的身分執行的惡意指令碼或相依套件，只需一個指令就能取得 root 權限。所以在命令列上，你需要以 `sudo` 執行 Docker（`sudo docker ps`、`sudo docker compose up`），而與 daemon 通訊的圖形工具 — Windows VM — 則會在需要時要求授權。如果你想要回無群組設定的便利性，並且了解其中的取捨，可以從 **Setup > Security > Sudoless Docker** 啟用它（或執行 `omarchy-setup-security-sudoless-docker`），它會在顯示警告後將你加入 `docker` 群組；屆時，一般的 `docker` 和 `d` 別名就又可以不加 `sudo` 使用了。

你可以使用 Omarchy 選單中的 _Install > Development > Docker DB_，在 Docker 中設定本機開發常用的資料庫。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) 就是 `gh`，用於從終端機處理儲存庫、議題和拉取請求。當你在 _Setup > Git_ 中選擇登入 GitHub 時，它會安裝 GitHub CLI：它會開啟 GitHub 的新 token 頁面，並已填入你的電腦名稱和正確的 scopes，因此你只需產生 token 並貼回即可。或者從 _Install > CLI > GitHub_ 單獨安裝它。接著 `gh repo clone org/repo` 就能複製一個儲存庫；執行 `gh --help` 來探索它的指令。

[Lazygit](https://github.com/jesseduffield/lazygit) 已預先安裝，用於處理 Git 本身。
