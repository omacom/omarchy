# Aplikasi Terminal

TUI (antara muka pengguna terminal) ialah aplikasi skrin penuh yang berjalan di dalam terminal dan dipacu dari papan kekunci. Omarchy sangat bergantung padanya kerana ia pantas, mengikut tema anda, dan berfungsi dengan cara yang sama melalui SSH. Ini ialah aplikasi yang disertakan terpasang.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) ialah alternatif yang menyeronokkan kepada sesuatu seperti aplikasi GitHub Desktop, dan ia berjalan di dalam terminal.

Anda boleh menjalankannya secara terus, dengan pergi ke mana-mana direktori yang diuruskan oleh Git dan menjalankan `lazygit`. Atau anda boleh menjalankannya di dalam [Neovim](30-neovim.md) di mana ia boleh dimulakan dengan `Space G G`.

Anda beralih antara anak tetingkap yang berbeza menggunakan `Tab`. Dalam anak tetingkap Files, anda memilih fail untuk staging menggunakan `Space`, dan kemudian anda boleh mencipta commit baharu menggunakan `c`. Anda boleh melihat semua perintah yang tersedia menggunakan `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) ialah pengurus sumber yang cantik yang menunjukkan penggunaan memori, CPU, cakera, dan rangkaian. Ia juga menyenaraikan semua proses aktif, dan membolehkan anda mengurusnya.

Omarchy memanggilnya Activity Monitor (Task Manager, jika anda datang dari Windows), dan anda memulakannya dari pelancar aplikasi atau dengan menekan `Super + Shift + T`. Ia dibuka sebagai tetingkap terapung, yang anda boleh jubinkan dengan `Super + T`.

## Herdr

[Herdr](https://herdr.dev) ialah pengurus ruang kerja terminal yang dibuat untuk menjalankan [ejen](32-ai.md) pengekodan. Ia memberi anda ruang kerja, tab, dan anak tetingkap, dan memastikan semuanya berjalan dalam sesi berterusan yang anda boleh tanggalkan dan kembali semula kemudian, sama seperti [Tmux](25-terminal.md#tmux).

Anda memulakannya (atau menyambung semula ke sesi sedia ada anda) dari pelancar aplikasi atau dengan `Super + Ctrl + Return`. Omarchy menyertakan konfigurasi Herdr yang mencerminkan konfigurasi Tmuxnya, jadi kekunci awalan ialah `Ctrl + Space` di sini juga. Anda boleh menyemak semua kekunci pintas dengan `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) menunjukkan maklumat sistem, seperti versi kernel, masa operasi, tema, CPU, memori, dan banyak lagi. Ia ialah pengganti kepada alat neofetch yang popular.

Omarchy telah membungkus ini sebagai _System > About_ dalam menu Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) ialah pemain muzik terminal retro yang diinspirasikan oleh Winamp 2.x, lengkap dengan stesen radio terbina dalam untuk rentak lo-fi. Lancarkannya dengan `Super + Shift + Alt + M`, atau dari menu Omarchy di bawah _Apps_. Tekan `?` untuk senarai penuh kekunci.

## Bagaimana pula dengan Wi-Fi dan Bluetooth?

Anda tidak akan menemui TUI untuk Wi-Fi dan Bluetooth. Tugas-tugas itu adalah untuk panel dalam [bar atas](09-the-top-bar.md#the-panels). Klik ikon Wi-Fi dalam bar atas (atau tekan `Super + Ctrl + N`) untuk melihat rangkaian dan menyambung, dan klik ikon Bluetooth (atau tekan `Super + Ctrl + B`) untuk memasangkan dan menyambungkan peranti. Lihat [rangkaian](36-networking.md) untuk maklumat lanjut.

## Menambah aplikasi anda sendiri

Mana-mana program terminal boleh mendapat layanan aplikasi penuh. Pergi ke _Install > TUI_ dalam menu Omarchy (`Super + Space`), berikan nama, perintah pelancaran, gaya tetingkap, dan ikon, dan ia akan muncul dalam pelancar aplikasi seperti aplikasi lain. Anda boleh mengalih keluarnya semula di bawah _Remove > TUI_.
