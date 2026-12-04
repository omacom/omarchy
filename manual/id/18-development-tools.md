# Alat Pengembangan

## Editor Alternatif

Omarchy dibekali Plain sebagai editor default pada instalasi baru dan [Neovim](https://neovim.io/) yang sudah terinstal, tetapi jika Anda ingin sesuatu yang sedikit lebih umum dan familier, Anda dapat menjalankan Omarchy Menu (`Super + Space`) dan melihat opsi-opsi di bawah _Install > Editor_. Kami menyediakan VSCode, Grok Build (sebelumnya Cursor), Zed, Sublime Text, Helix, Vim, dan Emacs di sana. Jika Anda tidak menemukan yang Anda cari, lihat _Install > Package_, dan lihat apakah itu ada dalam paket Arch (dan jika tidak, coba _Install > AUR_ untuk memeriksa AUR).

Editor `vi` asli juga tersedia langsung. Jalankan `vi filename` untuk mengedit file di terminal.

Pencocokan tema ditawarkan untuk `VSCode`, `Grok Build`, `VSCodium`, dan `Helix`.

Anda dapat mengatur editor default di seluruh sistem di bawah `Setup > Defaults > Editor`.

## Lingkungan

Omarchy mendukung penyiapan berbagai macam lingkungan pengembangan melalui bagian _Install > Development_ dari Omarchy Menu (`Super + Space`). Anda tentu saja akan menemukan _Ruby on Rails_, tetapi juga ketiga runtime utama untuk JavaScript (Node.js, Bun, Deno), serta framework PHP populer seperti Laravel dan Symfony. Oh, dan ada juga Go, Rust, Python, Java, Elixir (dengan Phoenix), .NET, OCaml, Zig, Clojure, dan Scala. Ini adalah pilihan yang sangat luas!

Mayoritas lingkungan ini dikelola oleh [Mise](https://mise.jdx.dev/). Ini adalah alat yang memungkinkan Anda menginstal dan menjalankan beberapa versi bahasa pemrograman di mesin yang sama. Ini seperti rbenv atau rvm untuk Ruby atau virtualenv untuk Python, tetapi ini bekerja untuk banyak lingkungan yang berbeda.

Untuk menginstal, misalnya, Ruby, Anda akan menjalankan `mise use -g ruby`, yang akan menginstal Ruby dan mengaturnya sebagai default global. Atau, jika proyek Anda memiliki file .ruby-version, Anda cukup menjalankan `mise i` di root proyek tersebut.

## Alat CLI yang Sudah Terinstal

`uv`, Node.js, dan `playwright-cli` (agar agent dapat mengendalikan browser, menggunakan Chrome yang terinstal) terinstal sebagai paket, dan `omarchy update` menjaganya tetap mutakhir bersama sistem lainnya. [Hunk](https://github.com/modem-dev/hunk) dan CLI GitHub, Basecamp, Cloudflare dan HEY hanya tinggal pilih di bawah _Install > CLI_, dan [agen pemrograman](17-ai.md) di bawah _Install > AI > CLI_.

mise hanya mengelola runtime yang Anda siapkan dari _Install > Development_; Omarchy tidak menginstal apa pun melaluinya sendiri. Jalankan `omarchy update` untuk memperbaruinya bersama Omarchy lainnya; alias `mup` hanya memperbarui alat yang dikelola mise. Untuk menambahkan alat lain ke konfigurasi Anda sendiri, gunakan `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) hampir tidak memerlukan perkenalan. Ini memungkinkan Anda menjalankan kontainer terisolasi, dan Omarchy menginstal semua yang diperlukan untuk menjalankannya dengan baik, termasuk Docker itu sendiri dan [Docker Compose](https://docs.docker.com/compose/).

Secara default pengguna Anda *tidak* berada dalam grup `docker`. Grup itu secara efektif adalah root tanpa kata sandi — apa pun di dalamnya dapat menjalankan `docker run -v /:/host` dan mengambil alih mesin — jadi satu skrip atau dependensi nakal yang berjalan sebagai Anda akan hanya berjarak satu perintah dari root. Jadi di baris perintah Anda menjalankan Docker dengan `sudo` (`sudo docker ps`, `sudo docker compose up`), dan alat grafis yang berkomunikasi dengan daemon — Windows VM — meminta otorisasi saat membutuhkannya. Jika Anda ingin kenyamanan pengaturan tanpa grup kembali dan memahami konsekuensinya, aktifkan dari **Setup > Security > Sudoless Docker** (atau jalankan `omarchy-setup-security-sudoless-docker`), yang menambahkan Anda ke grup `docker` setelah peringatan; kemudian `docker` biasa dan alias `d` bekerja tanpa `sudo` lagi.

Anda dapat menyiapkan database umum untuk pengembangan lokal di Docker menggunakan _Install > Development > Docker DB_ di menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) adalah `gh`, untuk bekerja dengan repositori, issue, dan pull request dari terminal. _Setup > Git_ menginstalnya ketika Anda memilih untuk masuk ke GitHub di sana: ini membuka halaman token baru GitHub dengan nama komputer Anda dan cakupan yang tepat sudah terisi, jadi Anda hanya perlu membuat token dan menempelkannya kembali. Atau instal secara terpisah dari _Install > CLI > GitHub_. Kemudian `gh repo clone org/repo` mengkloning repositori; jalankan `gh --help` untuk menjelajahi perintah-perintahnya.

[Lazygit](https://github.com/jesseduffield/lazygit) sudah terinstal untuk bekerja dengan Git itu sendiri.
