# Alat Pengembangan

Omarchy dibuat untuk pemrograman. Bab ini mencakup editor, lingkungan bahasa, Docker, dan alat Git yang sudah terpasang atau tinggal satu pilihan lagi di menu Omarchy.

## Editor Alternatif

Omarchy hadir dengan [Plain](20-guis.md#plain) sebagai editor default pada instalasi baru dan [Neovim](30-neovim.md) yang sudah terpasang, tetapi jika Anda ingin sesuatu yang sedikit lebih umum dan familier, buka menu Omarchy (`Super + Space`) dan lihat opsi di bawah _Instal > Editor_: VSCode, Grok Build (sebelumnya Cursor), Zed, Sublime Text, Helix, Vim, dan Emacs.

Jika Anda tidak menemukan yang Anda cari, periksa _Instal > Paket_ untuk melihat apakah ada paket Arch untuknya, dan jika tidak, coba _Instal > AUR_ untuk memeriksa AUR, Arch User Repository berisi paket-paket buatan komunitas. Lihat [paket lain](17-other-packages.md).

Editor `vi` orisinal juga tersedia langsung. Jalankan `vi filename` untuk mengedit file di terminal.

Pencocokan tema ditawarkan untuk `VSCode`, `Grok Build`, `VSCodium`, dan `Helix`.

Anda dapat mengatur editor default di seluruh sistem melalui _Pengaturan > Default > Editor_.

## Lingkungan

Omarchy mendukung penyiapan berbagai macam lingkungan pengembangan melalui bagian _Instal > Pengembangan_ di menu Omarchy (`Super + Space`). Tentu saja Anda akan menemukan _Ruby on Rails_, tetapi juga ketiga runtime utama untuk JavaScript (Node.js, Bun, Deno), serta framework PHP populer seperti Laravel dan Symfony. Oh, dan ada juga Go, Rust, Python, Java, Elixir (dengan Phoenix), .NET, OCaml, Zig, Clojure, dan Scala. Pilihannya sangat luas!

Sebagian besar lingkungan ini dikelola oleh [Mise](https://mise.jdx.dev/). Ini adalah alat yang memungkinkan Anda memasang dan menjalankan beberapa versi bahasa pemrograman di mesin yang sama. Ini seperti rbenv atau rvm untuk Ruby atau virtualenv untuk Python, tetapi ini bekerja untuk berbagai lingkungan yang berbeda.

Untuk memasang, misalnya, Ruby sendiri, Anda akan menjalankan `mise use -g ruby`, yang akan memasang Ruby sekaligus mengaturnya sebagai default global. Atau, jika proyek Anda memiliki file `.ruby-version`, Anda cukup menjalankan `mise i` di root proyek tersebut.

Mise hanya mengelola runtime yang Anda siapkan dari _Instal > Pengembangan_ atau dengan `mise use` sendiri; Omarchy tidak memasang apa pun melaluinya atas inisiatif sendiri. `omarchy update` memperbaruinya bersama seluruh Omarchy, dan alias `mup` hanya memperbarui alat yang dikelola Mise.

## Alat CLI yang Sudah Terpasang

`uv`, Node.js, dan `playwright-cli` (agar agen dapat mengendalikan browser, menggunakan Chrome yang terpasang) hadir terpasang sebagai paket, dan `omarchy update` menjaganya tetap mutakhir bersama seluruh sistem. [Hunk](https://github.com/modem-dev/hunk) dan CLI GitHub, Basecamp, Cloudflare, dan HEY tinggal satu pilihan lagi di bawah _Instal > CLI_, dan [agen coding](32-ai.md) di bawah _Instal > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) hampir tidak perlu diperkenalkan lagi. Docker memungkinkan Anda menjalankan container yang terisolasi, dan Omarchy memasang semua yang diperlukan untuk menjalankannya dengan baik, termasuk Docker itu sendiri dan [Docker Compose](https://docs.docker.com/compose/).

Di baris perintah Anda menjalankan Docker dengan `sudo`: `sudo docker ps`, `sudo docker compose up`. Alat grafis yang berkomunikasi dengan Docker, seperti [Windows VM](24-windows-vm.md), meminta otorisasi saat membutuhkannya.

Itu karena secara default pengguna Anda *tidak* berada di grup `docker`. Grup itu pada dasarnya adalah root tanpa kata sandi: apa pun di dalamnya dapat menjalankan `docker run -v /:/host` dan mengambil alih mesin, jadi satu skrip atau dependensi nakal yang berjalan sebagai Anda akan hanya berjarak satu perintah dari root.

Jika Anda menginginkan kemudahan menjalankan Docker tanpa `sudo` dan memahami pertimbangannya, aktifkan dari _Pengaturan > Keamanan > Docker Tanpa Sudo_ (atau jalankan `omarchy setup security sudoless docker`), yang menambahkan Anda ke grup `docker` setelah peringatan. Kemudian `docker` biasa dan alias `d` bekerja tanpa `sudo`.

Anda dapat menyiapkan database umum untuk pengembangan lokal di Docker menggunakan _Instal > Pengembangan > Docker DB_ di menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) adalah `gh`, untuk bekerja dengan repositori, issue, dan pull request dari terminal. _Pengaturan > Git_ memasangnya saat Anda memilih untuk masuk ke GitHub di sana: itu membuka halaman token baru GitHub dengan nama komputer Anda dan scope yang tepat sudah terisi, jadi Anda hanya perlu membuat token dan menempelkannya kembali. Atau pasang secara terpisah dari _Instal > CLI > GitHub_. Kemudian `gh repo clone org/repo` mengkloning sebuah repositori; jalankan `gh --help` untuk menjelajahi perintah-perintahnya.

[Lazygit](29-tuis.md#lazygit) sudah terpasang untuk bekerja dengan Git itu sendiri.
