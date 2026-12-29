# Toggle, Idle & Screensaver

Banyak hal yang kamu ubah sehari-hari sebenarnya bukan pengaturan. Itu mode yang kamu nyalakan selama satu jam lalu matikan lagi: cahaya malam saat kamu bekerja sampai larut, jangan ganggu saat kamu presentasi, tetap terjaga saat kamu menonton sesuatu. Omarchy menyebutnya toggle, dan semuanya bekerja dengan cara yang sama — hotkey, entri menu, dan perintah, semuanya mengarah ke saklar yang sama.

### Menu toggle

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara langsung, atau kamu bisa mencapainya dari menu Omarchy (`Super + Space`). Semua yang ada di daftar itu adalah saklar yang bisa kamu balik tanpa memikirkan di mana statusnya disimpan. Saklar untuk tampilan desktop berada di sebelahnya, di bawah _Appearance_.

Dari terminal, saklar yang sama adalah `omarchy toggle <thing>`. Jalankan `omarchy toggle` saja untuk melihat seluruh grupnya.

| Toggle | Hotkey | Perintah |
| ------ | ------ | ------- |
| Cahaya malam | — | `omarchy toggle nightlight` |
| Senyapkan notifikasi | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Tetap terjaga (tanpa kunci idle) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Penangkapan crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Sinkronisasi tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bilah menu | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop layar penuh (tanpa bilah, tanpa celah) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, blur, dan bayangan | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| GPU hybrid | — | `omarchy device gpu hybrid` |

Saklar touchpad, touchscreen, dan GPU hybrid berada di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) bukan di bawah Toggle, karena hanya muncul saat kamu memang memiliki perangkat keras tersebut. Saklar touchpad dan touchscreen tetap bertahan setelah Hyprland dimuat ulang — nama perangkat yang dinonaktifkan disimpan ke file status kecil yang dibaca Hyprland saat startup untuk menonaktifkannya lagi.

_Appearance_ menampung bilah menu dan animasi, plus beberapa hal yang bukan perintah `omarchy toggle` tetapi berperilaku sama: persentase baterai di bilah, layout workspace default, dan di bawah _Windows_, celah jendela (`Super + Shift + Backspace`) dan aspek persegi 1 jendela (`Super + Ctrl + Backspace`).

Saat Hyprland tidak memiliki GPU untuk menggambar dan sebagai gantinya merender di CPU (llvmpipe), seperti di Mac yang GPU-nya belum didukung, di sebagian besar virtual machines, atau saat driver grafis gagal dimuat, Omarchy mematikan animasi, blur, dan bayangan untuk sesi tersebut dan memberi tahumu sekali lewat notifikasi. _Appearance > Animations On_ mengembalikannya, dan Omarchy mengingatnya untuk sesi-sesi berikutnya juga.

Sebagian besar dari ini hanyalah file flag di bawah `~/.local/state/omarchy/toggles/`. Jika kamu ingin bercabang berdasarkan salah satunya di dalam skrip, `omarchy-toggle-enabled` memberimu exit code alih-alih membuatmu mencarinya sendiri:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Flag-flag tersebut dinamai berdasarkan status mati — `screensaver-off`, `suspend-off`, `bar-off` — jadi keberadaannya berarti fiturnya dinonaktifkan.

### Indikator di bilah

Saat sebuah mode aktif, kamu mendapatkan glif kecil di tengah bilah atas di sebelah jam. Itulah widget indikator, dan ia membawa perekaman layar, pengingat yang tertunda, cahaya malam, jangan ganggu, dan tetap terjaga, plus peringatan saat passwordless sudo atau passwordless login aktif, atau seseorang terhubung ke sesi remote.

Indikator yang tidak aktif disembunyikan. Arahkan kursor tepat di sebelah yang aktif, di tempat yang tidak aktif akan berada, dan mereka akan muncul redup, jadi kamu bisa mengklik salah satunya untuk menyalakannya tanpa mengetahui hotkey-nya. Mengklik yang aktif akan mematikannya kembali. Jika kamu lebih suka melihat semuanya setiap saat, atur `alwaysShow` ke `true` pada entri `omarchy.indicators` di `~/.config/omarchy/shell.json` — lihat [bilah atas](05-the-top-bar.md) untuk cara widget bilah dikonfigurasi.

### Cahaya malam

Cahaya malam menghangatkan layar ke 4000K, dan men-toggle-nya lagi mengembalikannya ke 6500K. Balik dari menu toggle (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Ini digerakkan oleh hyprsunset, yang akan dijalankan oleh toggle untukmu jika belum berjalan.

Secara default hyprsunset tidak melakukan apa pun pada layarmu sama sekali. `~/.config/hypr/hyprsunset.conf` disertakan dengan profil identity tepat agar layar tetap tidak tersentuh sampai kamu meminta kehangatan. Jika kamu lebih suka ia beralih berdasarkan jam, ganti itu dengan profil waktu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian jalankan hyprsunset saat login dengan menambahkan `o.launch_on_start("hyprsunset")` ke `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan toggle bersifat tetap, jadi file konfigurasi adalah tempatmu pergi jika kamu ingin suhu yang berbeda.

### Jangan ganggu

`Super + Ctrl + Alt + ,` membungkam notifikasi. Tidak ada toast yang muncul saat aktif, dan indikator lonceng yang dicoret berada di bilah untuk mengingatkanmu mengapa desktop menjadi sunyi.

Tidak ada yang hilang, kok. Notifikasi yang dibungkam ditahan: tampilkan kembali beberapa yang terakhir di layar dengan `Super + Shift + Alt + ,`. Lihat [pemberitahuan](10-notices.md) untuk sisanya.

Tiga jenis pesan masih bisa lolos: toast konfirmasi Omarchy sendiri untuk sesuatu yang baru saja kamu lakukan ("Theme changed", "Screenshot saved"), peringatan kritis yang dikirim dari command line, dan kode verifikasi. Aplikasi chat yang menandai semuanya kritis untuk memaksakan diri di depanmu tidak memenuhi syarat.

### Idle

Shell Omarchy memiliki perilaku idle, dan waktunya adalah blok `idle` tingkat atas di `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua angka tersebut adalah detik yang dihitung dari saat kamu menjadi idle — bukan dari satu sama lain. Jadi dengan default, screensaver muncul setelah dua setengah menit dan layar kunci mengambil alih pada lima menit, terlepas dari apakah screensaver berjalan atau tidak. Simpan file dan shell akan mengambil waktu baru tersebut segera.

Jika kamu menutup screensaver sebelum batas waktu kunci, itu dihitung sebagai aktivitas dan kunci yang tertunda dibatalkan. Kamu tidak akan terkunci hanya karena melirik mesimu.

Untuk berhenti mengunci saat idle sepenuhnya, `Super + Ctrl + I` — atau `omarchy toggle idle` — membalik tetap terjaga menjadi aktif, dan indikator cangkir kopi muncul di bilah. Itulah yang harus ditekan sebelum presentasi panjang atau build yang ingin kamu tonton. Tekan lagi untuk kembali normal. `omarchy toggle idle status` mencetak status saat ini sebagai JSON jika kamu membutuhkannya dari skrip.

Ini tentang penguncian dan screensaver, bukan daya. Suspend dan hibernasi memiliki pengaturannya sendiri di [tidur sistem](36-system-sleep.md).

### Screensaver

Screensaver Omarchy adalah seni ASCII yang berjalan melalui efek teks acak, satu instance per monitor. Tombol apa pun atau gerakan mouse akan keluar darinya.

Kamu bisa menjalankannya sesuai permintaan dari _System > Screensaver_ (`Super + Esc`), yang memaksanya muncul bahkan jika kamu telah mematikan screensaver idle. Tidak ada hotkey yang terikat padanya secara default.

`omarchy toggle screensaver` adalah yang mematikan yang idle, jika kamu lebih suka langsung dari bekerja ke terkunci. Tombol apa pun, klik, scroll, atau gerakan mouse menutupnya.

Logo yang digambarnya bisa kamu ubah, di bawah _Appearance > Branding > Screensaver_. Unggah png atau svg dan Omarchy akan mengonversinya ke ASCII. Lihat [branding](41-branding.md).

### Layar kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan layar kunci dari shell Omarchy, menggelapkan tampilan, mereset layout keyboardmu ke yang pertama agar kamu tidak mengetik kata sandimu dalam alfabet yang salah, dan — jika kamu menjalankannya — mengunci 1Password dalam perjalanan keluar.

Layar kunci menerima kata sandi, dan ia juga akan menerima sidik jari setelah kamu mengaturnya. Itu, dan cara autentikasi lainnya, dibahas di [autentikasi perangkat keras](37-hardware-authentication.md).
