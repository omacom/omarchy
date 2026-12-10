# Aplikasi Terminal

Sebuah TUI (terminal user interface) adalah aplikasi layar penuh yang berjalan di dalam terminal dan dikendalikan dari keyboard. Omarchy mengandalkan aplikasi-aplikasi ini karena cepat, mengikuti tema Anda, dan bekerja dengan cara yang sama melalui SSH. Berikut adalah aplikasi-aplikasi yang sudah terpasang.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) adalah alternatif yang menyenangkan untuk sesuatu seperti aplikasi GitHub Desktop, dan aplikasi ini berjalan di dalam terminal.

Anda dapat menjalankannya secara langsung, dengan membuka direktori mana pun yang dikelola oleh Git dan menjalankan `lazygit`. Atau Anda dapat menjalankannya di dalam [Neovim](30-neovim.md) di mana aplikasi ini dapat dimulai dengan `Space G G`.

Anda berpindah antar panel yang berbeda menggunakan `Tab`. Di panel Files, Anda memilih file untuk staging menggunakan `Space`, dan kemudian Anda dapat membuat commit baru menggunakan `c`. Anda dapat melihat semua perintah yang tersedia menggunakan `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) adalah pengelola sumber daya yang indah yang menunjukkan penggunaan memori, CPU, disk, dan jaringan. Aplikasi ini juga mencantumkan semua proses aktif, dan memungkinkan Anda mengelolanya.

Omarchy menyebutnya Activity Monitor (Task Manager, jika Anda berasal dari Windows), dan Anda memulainya dari peluncur aplikasi atau dengan menekan `Super + Shift + T`. Aplikasi ini terbuka sebagai jendela mengambang, yang dapat Anda susun sebagai ubin dengan `Super + T`.

## Herdr

[Herdr](https://herdr.dev) adalah pengelola ruang kerja terminal yang dibuat untuk menjalankan [agen](32-ai.md) coding. Aplikasi ini memberi Anda ruang kerja, tab, dan panel, dan menjaga semuanya tetap berjalan dalam sesi persisten yang dapat Anda lepaskan dan kembali lagi nanti, mirip seperti [Tmux](25-terminal.md#tmux).

Anda memulainya (atau menyambung kembali ke sesi Anda yang sudah ada) dari peluncur aplikasi atau dengan `Super + Ctrl + Return`. Omarchy menyertakan konfigurasi Herdr yang mencerminkan konfigurasi Tmux-nya, jadi tombol prefix di sini juga adalah `Ctrl + Space`. Anda dapat menelusuri semua tombol pintas dengan `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) menunjukkan informasi sistem, seperti versi kernel, uptime, tema, CPU, memori, dan lainnya. Aplikasi ini adalah penerus dari alat neofetch yang populer.

Omarchy telah mengemas ini sebagai _Sistem > Tentang_ di menu Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) adalah pemutar musik terminal retro yang terinspirasi oleh Winamp 2.x, lengkap dengan stasiun radio bawaan untuk lo-fi beats. Luncurkan dengan `Super + Shift + Alt + M`, atau dari menu Omarchy di bawah _Aplikasi_. Tekan `?` untuk daftar lengkap tombolnya.

## Bagaimana dengan Wi-Fi dan Bluetooth?

Anda tidak akan menemukan TUI untuk Wi-Fi dan Bluetooth. Tugas-tugas tersebut merupakan bagian dari panel-panel di [bilah atas](09-the-top-bar.md#the-panels). Klik ikon Wi-Fi di bilah atas (atau tekan `Super + Ctrl + N`) untuk melihat jaringan dan terhubung, dan klik ikon Bluetooth (atau tekan `Super + Ctrl + B`) untuk memasangkan dan menghubungkan perangkat. Lihat [jaringan](36-networking.md) untuk selengkapnya.

## Menambahkan milik Anda sendiri

Program terminal apa pun bisa mendapatkan perlakuan aplikasi secara penuh. Buka _Instal > TUI_ di menu Omarchy (`Super + Space`), beri nama, perintah peluncuran, gaya jendela, dan ikon, dan program tersebut akan muncul di peluncur aplikasi seperti aplikasi lainnya. Anda dapat menghapusnya lagi di bawah _Hapus > TUI_.
