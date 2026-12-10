# Alat Pembangunan

Omarchy dibuat untuk pengaturcaraan. Bab ini merangkumi editor, persekitaran bahasa, Docker, dan alat Git yang sama ada sudah dipasang atau hanya satu pilihan sahaja dalam menu Omarchy.

## Editor Alternatif

Omarchy disertakan dengan [Plain](20-guis.md#plain) sebagai editor lalai pada pemasangan baharu dan [Neovim](30-neovim.md) yang telah diprapasang, tetapi jika anda mahukan sesuatu yang lebih arus perdana dan biasa digunakan, buka menu Omarchy (`Super + Space`) dan lihat pilihan di bawah _Install > Editor_: VSCode, Grok Build (dahulunya Cursor), Zed, Sublime Text, Helix, Vim, dan Emacs.

Jika anda tidak menemui apa yang anda cari, semak _Install > Package_ untuk melihat sama ada terdapat pakej Arch untuknya, dan jika tiada, cuba _Install > AUR_ untuk menyemak AUR, Arch User Repository bagi pakej buatan komuniti. Lihat [pakej lain](17-other-packages.md).

Editor `vi` asal juga tersedia terus dari permulaan. Jalankan `vi filename` untuk mengedit fail dalam terminal.

Pemadanan tema ditawarkan untuk `VSCode`, `Grok Build`, `VSCodium`, dan `Helix`.

Anda boleh menetapkan editor lalai seluruh sistem di bawah _Setup > Defaults > Editor_.

## Persekitaran

Omarchy menyokong penyediaan pelbagai persekitaran pembangunan melalui bahagian _Install > Development_ dalam menu Omarchy (`Super + Space`). Sudah tentu anda akan menemui _Ruby on Rails_, tetapi juga ketiga-tiga runtime utama untuk JavaScript (Node.js, Bun, Deno), serta framework PHP yang popular seperti Laravel dan Symfony. Oh, dan terdapat juga Go, Rust, Python, Java, Elixir (dengan Phoenix), .NET, OCaml, Zig, Clojure, dan Scala. Pilihannya sangat luas!

Kebanyakan persekitaran ini diuruskan oleh [Mise](https://mise.jdx.dev/). Ia merupakan alat yang membolehkan anda memasang dan menjalankan berbilang versi bahasa pengaturcaraan pada mesin yang sama. Ia seperti rbenv atau rvm untuk Ruby atau virtualenv untuk Python, tetapi ia berfungsi untuk pelbagai persekitaran yang berbeza.

Untuk memasang, katakan, Ruby sendiri, anda akan menjalankan `mise use -g ruby`, yang akan memasang Ruby dan menetapkannya sebagai lalai global. Atau, jika projek anda mempunyai fail `.ruby-version`, anda hanya perlu menjalankan `mise i` di akar projek tersebut.

Mise hanya menguruskan runtime yang anda sediakan dari _Install > Development_ atau dengan `mise use` sendiri; Omarchy tidak memasang apa-apa melaluinya dengan sendirinya. `omarchy update` mengemas kininya bersama-sama seluruh Omarchy, dan alias `mup` mengemas kini alat yang diuruskan oleh Mise sahaja.

## Alat CLI yang telah diprapasang

`uv`, Node.js, dan `playwright-cli` (untuk agen mengendalikan pelayar, menggunakan Chrome yang dipasang) disertakan sebagai pakej, dan `omarchy update` memastikan ia sentiasa terkini bersama-sama seluruh sistem. [Hunk](https://github.com/modem-dev/hunk) dan CLI GitHub, Basecamp, Cloudflare serta HEY hanya satu pilihan sahaja di bawah _Install > CLI_, dan [agen pengekodan](32-ai.md) di bawah _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) hampir tidak memerlukan sebarang pengenalan. Ia membolehkan anda menjalankan kontena terpencil, dan Omarchy memasang semua yang diperlukan untuk menjalankannya dengan baik, termasuk Docker itu sendiri dan [Docker Compose](https://docs.docker.com/compose/).

Pada baris perintah anda menjalankan Docker dengan `sudo`: `sudo docker ps`, `sudo docker compose up`. Alat grafik yang berkomunikasi dengan Docker, seperti [Windows VM](24-windows-vm.md), akan meminta kebenaran apabila memerlukannya.

Itu kerana secara lalai pengguna anda *bukan* dalam kumpulan `docker`. Kumpulan itu secara berkesan adalah root tanpa kata laluan: apa-apa sahaja di dalamnya boleh menjalankan `docker run -v /:/host` dan mengambil alih mesin, jadi satu skrip atau kebergantungan jahat yang berjalan sebagai anda sebaliknya hanya satu perintah sahaja lagi daripada root.

Jika anda mahukan kemudahan menjalankan Docker tanpa `sudo` dan memahami pertukarannya, dayakannya dari _Setup > Security > Sudoless Docker_ (atau jalankan `omarchy security sudoless docker`), yang akan menambah anda ke dalam kumpulan `docker` selepas satu amaran. Kemudian `docker` biasa dan alias `d` berfungsi tanpa `sudo`.

Anda boleh menyediakan pangkalan data biasa untuk pembangunan setempat dalam Docker menggunakan _Install > Development > Docker DB_ dalam menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ialah `gh`, untuk bekerja dengan repositori, isu, dan pull request dari terminal. _Setup > Git_ memasangnya apabila anda memilih untuk log masuk ke GitHub di sana: ia membuka halaman token baharu GitHub dengan nama komputer anda dan skop yang betul telah diisi, jadi anda hanya perlu menjana token dan menampalnya semula. Atau pasangnya sendiri dari _Install > CLI > GitHub_. Kemudian `gh repo clone org/repo` mengklon sebuah repositori; jalankan `gh --help` untuk meneroka perintahnya.

[Lazygit](29-tuis.md#lazygit) telah diprapasang untuk bekerja dengan Git itu sendiri.
