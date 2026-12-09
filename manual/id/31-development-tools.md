# Alat Pengembangan

Omarchy dibuat untuk pemrograman. Bab ini mencakup editor, lingkungan bahasa, Docker, dan alat Git yang sudah terinstal atau tinggal satu pilihan lagi di menu Omarchy.

## Editor Alternatif

Omarchy dilengkapi dengan [Plain](20-guis.md#plain) sebagai editor default pada instalasi baru dan [Neovim](30-neovim.md) yang sudah terinstal, tetapi jika Anda ingin sesuatu yang sedikit lebih mainstream dan familiar, buka menu Omarchy (`Super + Space`) dan lihat opsi di bawah _Install > Editor_: VSCode, Grok Build (sebelumnya Cursor), Zed, Sublime Text, Helix, Vim, dan Emacs.

Jika Anda tidak menemukan yang Anda cari, periksa _Install > Package_ untuk melihat apakah ada paket Arch untuknya, dan jika tidak, coba _Install > AUR_ untuk memeriksa AUR, Arch User Repository berisi paket-paket buatan komunitas. Lihat [paket lain](17-other-packages.md).

Editor `vi` asli juga tersedia langsung. Jalankan `vi filename` untuk mengedit file di terminal.

Pencocokan tema ditawarkan untuk `VSCode`, `Grok Build`, `VSCodium`, dan `Helix`.

Anda dapat mengatur editor default di seluruh sistem di bawah _Setup > Defaults > Editor_.

## Lingkungan

Omarchy mendukung penyiapan berbagai macam lingkungan pengembangan melalui bagian _Install > Development_ di menu Omarchy (`Super + Space`). Tentu saja Anda akan menemukan _Ruby on Rails_, tetapi juga ketiga runtime utama untuk JavaScript (Node.js, Bun, Deno), serta framework PHP populer seperti Laravel dan Symfony. Oh, dan ada juga Go, Rust, Python, Java, Elixir (dengan Phoenix), .NET, OCaml, Zig, Clojure, dan Scala. Pilihannya sangat luas!

Sebagian besar lingkungan ini dikelola oleh [Mise](https://mise.jdx.dev/). Ini adalah alat yang memungkinkan Anda menginstal dan menjalankan beberapa versi bahasa pemrograman di mesin yang sama. Ini seperti rbenv atau rvm untuk Ruby atau virtualenv untuk Python, tetapi ini bekerja untuk banyak lingkungan yang berbeda.

Untuk menginstal, misalnya, Ruby sendiri, Anda akan menjalankan `mise use -g ruby`, yang akan menginstal Ruby sekaligus mengaturnya sebagai default global. Atau, jika proyek Anda memiliki file `.ruby-version`, Anda cukup menjalankan `mise i` di root proyek tersebut.

Mise hanya mengelola runtime yang Anda siapkan dari _Install > Development_ atau dengan `mise use` sendiri; Omarchy tidak menginstal apa pun melaluinya dengan sendirinya. `omarchy update` memperbaruinya bersama dengan bagian lain dari Omarchy, dan alias `mup` hanya memperbarui alat yang dikelola Mise.

## Alat CLI yang Sudah Terinstal

`uv`, Node.js, dan `playwright-cli` (agar agent dapat mengendalikan browser, menggunakan Chrome yang terinstal) sudah terinstal sebagai paket, dan `omarchy update` menjaganya tetap mutakhir bersama dengan bagian lain dari sistem. [Hunk](https://github.com/modem-dev/hunk) dan CLI GitHub, Basecamp, Cloudflare dan HEY tinggal satu pilihan lagi di bawah _Install > CLI_, dan [agent pemrograman](32-ai.md) di bawah _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) hampir tidak perlu diperkenalkan lagi. Docker memungkinkan Anda menjalankan container yang terisolasi, dan Omarchy menginstal semua yang diperlukan untuk menjalankannya dengan baik, termasuk Docker itu sendiri dan [Docker Compose](https://docs.docker.com/compose/).

Di baris perintah Anda menjalankan Docker dengan `sudo`: `sudo docker ps`, `sudo docker compose up`. Alat grafis yang berkomunikasi dengan Docker, seperti [Windows VM](24-windows-vm.md), akan meminta otorisasi saat membutuhkannya.

Itu karena secara default pengguna Anda *tidak* berada di grup `docker`. Grup tersebut secara efektif adalah root tanpa kata sandi: apa pun di dalamnya dapat menjalankan `docker run -v /:/host` dan mengambil alih mesin, jadi satu skrip atau dependensi nakal yang berjalan sebagai Anda sebaliknya hanya berjarak satu perintah dari root.

Jika Anda menginginkan kemudahan menjalankan Docker tanpa `sudo` dan memahami pertukarannya, aktifkan dari _Setup > Security > Sudoless Docker_ (atau jalankan `omarchy security sudoless docker`), yang menambahkan Anda ke grup `docker` setelah sebuah peringatan. Kemudian `docker` biasa dan alias `d` bekerja tanpa `sudo`.

Anda dapat menyiapkan database umum untuk pengembangan lokal di Docker menggunakan _Install > Development > Docker DB_ di menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) adalah `gh`, untuk bekerja dengan repositori, issue, dan pull request dari terminal. _Setup > Git_ menginstalnya ketika Anda memilih untuk masuk ke GitHub di sana: itu membuka halaman token baru GitHub dengan nama komputer Anda dan scope yang tepat sudah terisi, jadi Anda hanya perlu membuat token dan menempelkannya kembali. Atau instal secara terpisah dari _Install > CLI > GitHub_. Kemudian `gh repo clone org/repo` mengkloning sebuah repositori; jalankan `gh --help` untuk menjelajahi perintah-perintahnya.

[Lazygit](29-tuis.md#lazygit) sudah terinstal untuk bekerja dengan Git itu sendiri.
