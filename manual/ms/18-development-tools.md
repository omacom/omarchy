# Alat Pembangunan

## Penyunting Alternatif

Omarchy didatangkan dengan Plain sebagai penyunting lalai pada pemasangan baharu dan [Neovim](https://neovim.io/) telah diprapasang, tetapi jika anda mahukan sesuatu yang lebih arus perdana dan biasa digunakan, anda boleh menjalankan Omarchy Menu (`Super + Space`) dan lihat pilihan di bawah _Install > Editor_. Kami mempunyai VSCode, Cursor, Zed, Sublime Text, Helix, Vim, dan Emacs disenaraikan di sana. Jika anda tidak menemui apa yang anda cari, lihat _Install > Package_, dan lihat sama ada ia ada dalam pakej Arch (dan jika tidak, cuba _Install > AUR_ untuk menyemak AUR).

Penyunting `vi` asal juga tersedia sejak awal. Jalankan `vi filename` untuk menyunting fail dalam terminal.

Pemadanan tema ditawarkan untuk `VSCode`, `Cursor`, `VSCodium`, dan `Helix`.

Anda boleh menetapkan penyunting lalai seluruh sistem di bawah `Setup > Defaults > Editor`.

## Persekitaran

Omarchy menyokong penyediaan pelbagai persekitaran pembangunan melalui bahagian _Install > Development_ dalam Omarchy Menu (`Super + Space`). Sudah tentu anda akan menemui _Ruby on Rails_, tetapi juga ketiga-tiga runtime utama untuk JavaScript (Node.js, Bun, Deno), serta framework PHP popular seperti Laravel dan Symfony. Oh, dan terdapat juga Go, Rust, Python, Java, Elixir (dengan Phoenix), .NET, OCaml, Zig, Clojure, dan Scala. Pemilihannya sangat luas!

Majoriti persekitaran ini diuruskan oleh [Mise](https://mise.jdx.dev/). Ia adalah alat yang membolehkan anda memasang dan menjalankan berbilang versi bahasa pengaturcaraan pada mesin yang sama. Ia seperti rbenv atau rvm untuk Ruby atau virtualenv untuk Python, tetapi ia berfungsi untuk pelbagai persekitaran yang berbeza.

Untuk memasang, katakan, Ruby, anda akan menjalankan `mise use -g ruby`, yang akan memasang Ruby dan menetapkannya sebagai lalai global. Atau, jika projek anda mempunyai fail .ruby-version, anda hanya boleh menjalankan `mise i` di root projek tersebut.

## Alat CLI Prapasang

`uv`, Node.js, dan `playwright-cli` (untuk ejen memacu pelayar, menggunakan Chrome yang dipasang) didatangkan terpasang sebagai pakej, dan `omarchy update` memastikannya sentiasa terkini bersama-sama dengan sistem yang lain. [Hunk](https://github.com/modem-dev/hunk) dan CLI GitHub, Basecamp, Cloudflare dan HEY hanya sejauh satu pilihan di bawah _Install > CLI_, dan [ejen pengekodan](17-ai.md) di bawah _Install > AI > CLI_.

mise hanya menguruskan runtime yang anda sediakan daripada _Install > Development_; Omarchy tidak memasang apa-apa melaluinya dengan sendirinya. Jalankan `omarchy update` untuk mengemas kininya bersama-sama dengan Omarchy yang lain; alias `mup` mengemas kini alat yang diuruskan oleh mise sahaja. Untuk menambah alat lain pada konfigurasi anda sendiri, gunakan `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) hampir tidak memerlukan sebarang pengenalan. Ia membolehkan anda menjalankan container terasing, dan Omarchy memasang semua yang diperlukan untuk menjalankannya dengan baik, termasuk Docker itu sendiri dan [Docker Compose](https://docs.docker.com/compose/).

Secara lalai pengguna anda *tidak* berada dalam kumpulan `docker`. Kumpulan itu sebenarnya adalah root tanpa kata laluan — apa-apa sahaja di dalamnya boleh menjalankan `docker run -v /:/host` dan mengambil alih mesin — jadi satu skrip atau dependency jahat yang berjalan sebagai anda sebaliknya hanya satu arahan sahaja lagi untuk menjadi root. Jadi pada baris arahan anda menjalankan Docker dengan `sudo` (`sudo docker ps`, `sudo docker compose up`), dan alat grafik yang berkomunikasi dengan daemon — VM Windows — meminta kebenaran apabila mereka memerlukannya. Jika anda mahukan kemudahan persediaan tanpa kumpulan itu kembali dan memahami pertukarannya, dayakannya daripada **Setup > Security > Sudoless Docker** (atau jalankan `omarchy-setup-security-sudoless-docker`), yang menambahkan anda ke dalam kumpulan `docker` selepas amaran; kemudian `docker` biasa dan alias `d` berfungsi tanpa `sudo` semula.

Anda boleh menyediakan pangkalan data biasa untuk pembangunan setempat dalam Docker menggunakan _Install > Development > Docker DB_ dalam menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ialah `gh`, untuk mengendalikan repositori, isu, dan pull request dari terminal. _Setup > Git_ memasangnya apabila anda memilih untuk log masuk ke GitHub di sana: ia membuka halaman token baharu GitHub dengan nama komputer anda dan skop yang betul diisi, jadi anda hanya perlu menjana token dan menampalnya kembali. Atau pasangnya sendiri daripada _Install > CLI > GitHub_. Kemudian `gh repo clone org/repo` mengklon repositori; jalankan `gh --help` untuk meneroka arahannya.

[Lazygit](https://github.com/jesseduffield/lazygit) telah diprapasang untuk mengendalikan Git itu sendiri.
