# 開發工具

Omarchy 是為程式開發而打造的。本章涵蓋已預先安裝或在 Omarchy 選單中一鍵即可取得的編輯器、語言環境、Docker 與 Git 工具。

## 替代編輯器

Omarchy 在新安裝時預設附帶 [Plain](20-guis.md#plain) 作為預設編輯器，並預先安裝 [Neovim](30-neovim.md)，但如果你想要更主流、更熟悉的選擇，請開啟 Omarchy 選單（`Super + Space`），查看 _Install > Editor_ 下的選項：VSCode、Grok Build（先前稱為 Cursor）、Zed、Sublime Text、Helix、Vim 與 Emacs。

如果找不到你想要的編輯器，請檢查 _Install > Package_，看看是否有對應的 Arch 套件；如果沒有，再試試 _Install > AUR_ 來查詢 AUR，也就是使用者自行製作套件的 Arch User Repository。請參閱[其他套件](17-other-packages.md)。

原始的 `vi` 編輯器也開箱即用。執行 `vi filename` 即可在終端機中編輯檔案。

`VSCode`、`Grok Build`、`VSCodium` 與 `Helix` 均提供主題配對功能。

你可以在 _Setup > Defaults > Editor_ 下設定全系統的預設編輯器。

## 環境

Omarchy 支援透過 Omarchy 選單（`Super + Space`）的 _Install > Development_ 區段設定一整套開發環境。當然少不了 _Ruby on Rails_，還有 JavaScript 的三大主要執行環境（Node.js、Bun、Deno），以及像 Laravel 和 Symfony 這類熱門 PHP 框架。噢，還有 Go、Rust、Python、Java、Elixir（附 Phoenix）、.NET、OCaml、Zig、Clojure 與 Scala。選擇真的非常豐富！

這些環境大多由 [Mise](https://mise.jdx.dev/) 管理。它是一款能讓你在同台機器上安裝並執行程式語言多個版本的工具。它的概念類似 Ruby 的 rbenv 或 rvm，或 Python 的 virtualenv，但它能用於各種不同的環境。

以自行安裝 Ruby 為例，你可以執行 `mise use -g ruby`，這會同時安裝 Ruby 並將它設為全域預設版本。或者，如果你的專案有 `.ruby-version` 檔案，你只需在該專案的根目錄執行 `mise i` 即可。

Mise 只管理你從 _Install > Development_ 或自行使用 `mise use` 設定起來的執行環境；Omarchy 本身不會透過它安裝任何東西。`omarchy update` 會連同 Omarchy 其他部分一併更新這些環境，而 `mup` 別名則只更新 Mise 管理的工具。

## 預先安裝的 CLI 工具

`uv`、Node.js 與 `playwright-cli`（供 agent 使用已安裝的 Chrome 來操控瀏覽器）皆以套件形式預先安裝，`omarchy update` 會讓它們與系統其他部分一起保持在最新狀態。[Hunk](https://github.com/modem-dev/hunk) 以及 GitHub、Basecamp、Cloudflare 與 HEY 的 CLI 都在 _Install > CLI_ 下一鍵即可取得，而[程式編寫 agent](32-ai.md)則位於 _Install > AI > CLI_ 下。

## Docker

[Docker](https://www.docker.com/) 幾乎不需要介紹。它能讓你執行隔離的容器，而 Omarchy 已安裝讓它完好運作所需的一切，包括 Docker 本身與 [Docker Compose](https://docs.docker.com/compose/)。

在命令列中，你需要使用 `sudo` 來執行 Docker：`sudo docker ps`、`sudo docker compose up`。與 Docker 溝通的圖形工具，例如 [Windows VM](24-windows-vm.md)，會在需要時要求授權。

這是因為你的使用者預設*不在* `docker` 群組中。該群組實際上等同於免密碼的 root：群組中的任何使用者都可以執行 `docker run -v /:/host` 並接管整台機器；如果沒有這層限制，任何以你身分執行的惡意指令碼或相依套件都只需一條指令就能取得 root 權限。

如果你想要不必使用 `sudo` 就能執行 Docker，而且你明白其中的取捨，你可以從 _Setup > Security > Sudoless Docker_ 啟用這項設定（或執行 `omarchy security sudoless docker`）；在顯示警告後，它會將你加入 `docker` 群組。之後，一般的 `docker` 與 `d` 別名就不需要 `sudo` 了。

你可以在 Omarchy 選單中使用 _Install > Development > Docker DB_，為本地開發在 Docker 中設定常用資料庫。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) 就是 `gh`，用來從終端機處理儲存庫、issue 與 pull request。當你在 _Setup > Git_ 中選擇登入 GitHub 時，系統會安裝它：它會開啟 GitHub 的新 token 頁面，並自動填入你的電腦名稱與正確的 scopes，因此你只需產生 token 並貼回來即可。或者從 _Install > CLI > GitHub_ 單獨安裝。之後執行 `gh repo clone org/repo` 就能複製一個儲存庫；執行 `gh --help` 即可探索它有哪些指令。

[Lazygit](29-tuis.md#lazygit) 已預先安裝，供你處理 Git 本身。
