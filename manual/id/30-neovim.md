# Neovim

[Neovim](https://neovim.io/) adalah editor teks yang digerakkan dengan keyboard dan berjalan di terminal. Ini bukan editor default pada instalasi baru (itu [Plain](20-guis.md#plain)), tetapi sudah terpasang dengan penyiapan lengkap, paket `omarchy-nvim`, yang telah disetel dengan penuh cinta untuk memamerkan yang terbaik dari apa yang bisa didapatkan langsung sejak awal. Tanpa kamu harus menulis satu baris konfigurasi pun! Ini dibangun di atas [LazyVim](https://www.lazyvim.org/), sebuah distribusi plugin dan konfigurasi Neovim. Keren banget.

Neovim adalah implementasi modern dari [editor vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) yang dibuat oleh Bill Joy jauh-jauh pada tahun 1976. Ini adalah editor modal di mana mode insert dan mode command dipisahkan, dan ini semacam kekuatan super begitu kamu mempelajari bahkan hanya sebagian kecil dari kumpulan perintah tombol yang luar biasa dalam. Tetapi kurva pembelajarannya juga lumayan!

## Memulai Neovim

Biasanya paling mudah menjalankan Neovim dari terminal dengan menavigasi ke direktori tempat kamu ingin bekerja dan mengetik `n`. `n` adalah alias untuk `nvim`, yang secara default akan membuka direktori saat ini. Kamu bisa membuka satu file dengan `n myfile.txt`.

`Super + Shift + N` meluncurkan editor default kamu, yaitu Plain pada instalasi baru. Pilih Neovim di _Setup > Defaults > Editor_ agar itu menjalankan Neovim sebagai gantinya.

## Mempelajari vim

Jika kamu benar-benar baru dalam penyuntingan bergaya vim, saya sarankan kamu melihat [seri Vim As Your Editor dari ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) di YouTube. Itu akan mengajarkanmu dasar-dasarnya. Perlu diketahui bahwa tidak seperti editor mainstream yang lebih familier, kamu akan membutuhkan waktu lebih lama untuk mencapai kemahiran dasar dengan vim. Tetapi begitu kamu mencapainya, hasilnya juga lebih besar.

Jika kamu ingin mempelajari bahasa vim dasar, saya telah menulis tentang [sintaks tiga bagian](https://world.hey.com/dhh/wonderful-vi-a1d034d3) dan cara melakukan gerakan kombo keren itu!

Neovim pada dasarnya dapat dikonfigurasi tanpa batas. Jika kamu benar-benar ingin gila-gilaan, kamu bisa membuat konfigurasi Neovim kamu sendiri dari nol. Ada kursus hebat dari [Typecraft tentang menyiapkan Neovim dari nol](https://www.youtube.com/watch?v=zHTeCSVAFNY). Dan [ThePrimeagen juga punya satu](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Dasar-dasar LazyVim

Saya tidak akan mengajarkan vim kepadamu dalam pengantar singkat ini, tetapi saya bisa menunjukkan beberapa dasar LazyVim, dan cara berpindah-pindah.

Pertama, Neovim memiliki konsep tombol leader. Itu pada dasarnya adalah gerbang menuju semua perintah. LazyVim telah menetapkannya ke `Space`. Jadi cukup tekan itu, tunggu sebentar, dan kamu akan melihat banyak opsi yang dijelaskan secara inline.

Berikut adalah beberapa perintah dasar yang saya gunakan setiap saat:

- `Space Space` - Temukan file apa pun di direktori saat ini dengan fuzzy-find.
- `Space S G` - Cari semua file menggunakan grep dengan pratinjau.
- `Space E` - Aktifkan/nonaktifkan pohon file.
- `Ctrl + W W` - Lompat dari pohon file ke editor dan kembali.
- `Shift + H` - Pindah ke kiri di antara tab yang terbuka (vim menyebutnya buffer).
- `Shift + L` - Pindah ke kanan di antara tab yang terbuka.
- `Space B D` - Tutup sebuah tab.
- `Space B O` - Tutup semua tab lain kecuali yang saat ini.
- `Space G G` - Luncurkan LazyGit di panel melayang dari direktori saat ini.
- `Space U W` - Aktifkan/nonaktifkan soft wrap.

Saat kamu berada di pohon file (`Space E` untuk menampilkan, `Ctrl + W W` untuk melompat ke sana), kamu bisa menambahkan file baru dengan `a` atau direktori baru dengan `A`. Tekan `?` saat berada di pohon untuk melihat semua perintah.

Kamu bisa melihat semua perintah yang mungkin di [halaman Keymaps LazyVim](https://www.lazyvim.org/keymaps), dan perintah-perintah di atas juga ada di referensi [hotkeys](10-hotkeys.md#neovim-w-lazyvim).

## Menggunakan Neovim untuk pengeditan sudo

Jika kamu perlu mengedit file yang hanya bisa kamu ubah sebagai administrator (root), jalankan `sudoedit /etc/sudoers.d/00-sudo-only-file`. Itu membuka editor default kamu, jadi atur Neovim di _Setup > Defaults > Editor_ jika kamu menginginkannya di sana dengan semua plugin kamu.
