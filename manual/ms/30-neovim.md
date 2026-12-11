# Neovim

[Neovim](https://neovim.io/) ialah penyunting teks berpandukan papan kekunci yang berjalan dalam terminal. Ia bukan penyunting lalai pada pemasangan baharu (itu ialah [Plain](20-guis.md#plain)), tetapi ia dipasang dengan persediaan yang lengkap, pakej `omarchy-nvim`, yang telah ditala dengan penuh teliti untuk mempamerkan yang terbaik daripada apa yang mungkin terus dari kotak. Tanpa anda perlu menulis sebaris pun konfigurasi! Ia dibina berasaskan [LazyVim](https://www.lazyvim.org/), sebuah edaran pemalam dan konfigurasi Neovim. Ia memang hebat.

Neovim ialah pelaksanaan moden bagi [penyunting vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) yang dicipta oleh Bill Joy sejak tahun 1976 lagi. Ia ialah penyunting modal di mana mod sisip dan mod arahan diasingkan, dan ia sedikit sebanyak satu kuasa besar sebaik sahaja anda mempelajari walaupun hanya sebahagian daripada set arahan kekunci yang teramat mendalam. Tetapi keluk pembelajarannya juga agak curam!

## Memulakan Neovim

Biasanya paling mudah untuk memacu Neovim dari terminal dengan bergerak ke direktori yang anda ingin kerjakan dan menaip `n`. `n` ialah alias untuk `nvim`, yang akan membuka direktori semasa secara lalai. Anda boleh membuka satu fail dengan `n myfile.txt`.

`Super + Shift + N` melancarkan penyunting lalai anda, iaitu Plain pada pemasangan baharu. Pilih Neovim di bawah _Setup > Defaults > Editor_ supaya ia melancarkan Neovim sebaliknya.

## Mempelajari vim

Jika anda benar-benar baharu kepada penyuntingan gaya vim, saya cadangkan anda lihat [siri Vim As Your Editor oleh ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) di YouTube. Itu akan mengajar anda asasnya. Cuma ketahuilah bahawa tidak seperti penyunting arus perdana yang lebih biasa, anda akan mengambil masa yang lebih lama untuk mencapai kemahiran asas dengan vim. Tetapi sebaik sahaja anda mencapainya, ganjarannya juga lebih besar.

Jika anda mahu mempelajari bahasa vim asas, saya telah menulis tentang [sintaks tiga bahagian](https://world.hey.com/dhh/wonderful-vi-a1d034d3) dan cara untuk melakukan gerakan kombo yang hebat itu!

Neovim pada asasnya boleh dikonfigurasikan tanpa had. Jika anda benar-benar mahu pergi lebih jauh, anda boleh mencipta konfigurasi Neovim anda sendiri dari awal. Terdapat kursus yang hebat daripada [Typecraft tentang menyediakan Neovim dari awal](https://www.youtube.com/watch?v=zHTeCSVAFNY). Dan [ThePrimeagen juga ada satu](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Asas LazyVim

Saya tidak akan mengajar anda vim dalam pengenalan ringkas ini, tetapi saya boleh menunjukkan beberapa asas LazyVim, dan cara untuk bergerak di dalamnya.

Pertama, Neovim mempunyai konsep kekunci leader. Itu pada asasnya pintu masuk kepada semua arahan. LazyVim telah menetapkannya kepada `Space`. Jadi tekan sahaja kekunci itu, tunggu sebentar, dan anda akan melihat pelbagai pilihan diterangkan sebaris.

Berikut ialah beberapa arahan asas yang saya gunakan sepanjang masa:

- `Space Space` - Cari secara kabur mana-mana fail dalam direktori semasa.
- `Space S G` - Cari semua fail menggunakan grep dengan pratonton.
- `Space E` - Togol pokok fail hidup/mati.
- `Ctrl + W W` - Lompat dari pokok fail ke penyunting dan kembali.
- `Shift + H` - Bergerak ke kiri antara tab yang terbuka (vim memanggilnya buffers).
- `Shift + L` - Bergerak ke kanan antara tab yang terbuka.
- `Space B D` - Tutup satu tab.
- `Space B O` - Tutup semua tab lain kecuali yang semasa.
- `Space G G` - Lancarkan LazyGit dalam anak tetingkap terapung dari direktori semasa.
- `Space U W` - Togol balutan lembut.

Semasa anda berada dalam pokok fail (`Space E` untuk mendedahkannya, `Ctrl + W W` untuk melompat ke sana), anda boleh menambah fail baharu dengan `a` atau direktori baharu dengan `A`. Tekan `?` semasa berada dalam pokok itu untuk melihat semua arahan.

Anda boleh melihat semua arahan yang mungkin di [halaman LazyVim Keymaps](https://www.lazyvim.org/keymaps), dan yang di atas juga ada dalam rujukan [kekunci pintas](10-hotkeys.md#neovim-w-lazyvim).

## Menggunakan Neovim untuk suntingan sudo

Jika anda perlu menyunting fail yang hanya boleh anda ubah sebagai pentadbir (root), jalankan `sudoedit /etc/sudoers.d/00-sudo-only-file`. Ia membuka penyunting lalai anda, jadi tetapkan Neovim di bawah _Setup > Defaults > Editor_ jika anda mahukannya di sana dengan semua pemalam anda.
