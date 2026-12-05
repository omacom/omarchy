# Alat Pembangunan

## Editor Alternatif

Omarchy disertakan dengan Plain sebagai editor lalai pada pemasangan baharu dan [Neovim](https://neovim.io/) yang telah diprapasang, tetapi jika anda mahukan sesuatu yang lebih arus perdana dan biasa digunakan, anda boleh jalankan Menu Omarchy (`Super + Space`) dan lihat pilihan di bawah _Pasang > Editor_. Kami menyenaraikan VSCode, Grok Build (dahulunya Cursor), Zed, Sublime Text, Helix, Vim, dan Emacs di sana. Jika anda tidak menemui apa yang anda cari, lihat _Pasang > Package_, dan semak sama ada ia ada dalam pakej Arch (dan jika tiada, cuba _Pasang > AUR_ untuk menyemak AUR).

Editor `vi` asal juga tersedia terus dari permulaan. Jalankan `vi filename` untuk menyunting fail dalam terminal.

Padanan tema ditawarkan untuk `VSCode`, `Grok Build`, `VSCodium`, dan `Helix`.

Anda boleh menetapkan editor lalai seluruh sistem di bawah `Setup > Defaults > Editor`.

## Persekitaran

Omarchy menyokong penyediaan pelbagai persekitaran pembangunan melalui bahagian _Pasang > Development_ dalam Menu Omarchy (`Super + Space`). Sudah tentu anda akan menemui _Ruby on Rails_, tetapi juga ketiga-tiga runtime utama untuk JavaScript (Node.js, Bun, Deno), serta framework PHP popular seperti Laravel dan Symfony. Oh, dan ada juga Go, Rust, Python, Java, Elixir (dengan Phoenix), .NET, OCaml, Zig, Clojure, dan Scala. Pilihannya memang sangat luas!

Kebanyakan persekitaran ini diuruskan oleh [Mise](https://mise.jdx.dev/). Ia alat yang membolehkan anda memasang dan menjalankan berbilang versi bahasa pengaturcaraan pada mesin yang sama. Ia seperti rbenv atau rvm untuk Ruby atau virtualenv untuk Python, tetapi ia berfungsi untuk pelbagai persekitaran yang berbeza.

Untuk memasang, katakan, Ruby, anda perlu jalankan `mise use -g ruby`, yang akan memasang Ruby dan menetapkannya sebagai lalai global. Atau, jika projek anda mempunyai fail .ruby-version, anda boleh jalankan sahaja `mise i` di root projek tersebut.

## Alat CLI prapasang

`uv`, Node.js, dan `playwright-cli` (untuk ejen memacu pelayar, menggunakan Chrome yang dipasang) dipasang sebagai pakej, dan `omarchy update` memastikan ia sentiasa terkini bersama-sama sistem yang lain. [Hunk](https://github.com/modem-dev/hunk) dan CLI GitHub, Basecamp, Cloudflare dan HEY hanya perlu dipilih di bawah _Pasang > CLI_, dan [ejen pengekodan](17-ai.md) di bawah _Pasang > AI > CLI_.

mise hanya menguruskan runtime yang anda sediakan daripada _Pasang > Development_; Omarchy tidak memasang apa-apa melaluinya dengan sendirinya. Jalankan `omarchy update` untuk mengemas kininya bersama-sama Omarchy yang lain; alias `mup` mengemas kini alat yang diuruskan oleh mise sahaja. Untuk menambah alat lain pada konfigurasi anda sendiri, gunakan `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) hampir tidak perlu diperkenalkan lagi. Ia membolehkan anda menjalankan kontena terpencil, dan Omarchy memasang semua yang diperlukan untuk menjalankannya dengan baik, termasuk Docker itu sendiri dan [Docker Compose](https://docs.docker.com/compose/).

Secara lalai pengguna anda *tidak* berada dalam kumpulan `docker`. Kumpulan itu pada hakikatnya ialah root tanpa kata laluan — apa-apa sahaja di dalamnya boleh menjalankan `docker run -v /:/host` dan menguasai mesin — jadi satu skrip atau kebergantungan jahat yang berjalan sebagai anda sebaliknya hanya satu arahan sahaja lagi daripada root. Jadi pada baris arahan anda menjalankan Docker dengan `sudo` (`sudo docker ps`, `sudo docker compose up`), dan alat grafik yang berkomunikasi dengan daemon — Windows VM — akan meminta kebenaran apabila memerlukannya. Jika anda mahukan kembali kemudahan persediaan tanpa kumpulan dan memahami komprominya, aktifkannya daripada **Persediaan > Keselamatan > Sudoless Docker** (atau jalankan `omarchy-setup-security-sudoless-docker`), yang menambahkan anda ke dalam kumpulan `docker` selepas amaran; kemudian `docker` biasa dan alias `d` berfungsi tanpa `sudo` semula.

Anda boleh menyediakan pangkalan data biasa untuk pembangunan setempat dalam Docker menggunakan _Pasang > Development > Docker DB_ dalam menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ialah `gh`, untuk bekerja dengan repositori, isu, dan pull request daripada terminal. _Persediaan > Git_ memasangnya apabila anda memilih untuk log masuk ke GitHub di sana: ia membuka halaman token baharu GitHub dengan nama komputer anda dan skop yang betul telah diisi, jadi anda hanya perlu menjana token dan menampalnya kembali. Atau pasangnya secara berasingan daripada _Pasang > CLI > GitHub_. Kemudian `gh repo clone org/repo` mengklon repositori; jalankan `gh --help` untuk meneroka arahannya.

[Lazygit](https://github.com/jesseduffield/lazygit) telah diprapasang untuk bekerja dengan Git itu sendiri.
