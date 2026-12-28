# Toggle, Idle & Screensaver

Banyak hal yang Anda ubah sehari-hari sebenarnya bukan pengaturan. Itu adalah mode yang Anda nyalakan selama satu jam lalu matikan lagi: cahaya malam saat Anda bekerja hingga larut, jangan ganggu saat Anda presentasi, tetap terjaga saat Anda menonton sesuatu. Omarchy menyebutnya toggle, dan semuanya bekerja dengan cara yang sama: sebuah hotkey, entri menu, dan perintah, semuanya mengenai sakelar yang sama.

Bab ini juga membahas apa yang terjadi saat Anda menjauh: screensaver, kunci idle, dan layar kunci.

### Menu toggle

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara langsung, atau Anda bisa mencapainya dari menu Omarchy (`Super + Space`). Sakelar untuk tampilan desktop berada di sebelahnya, di bawah _Appearance_.

Dari terminal, sakelar yang sama adalah `omarchy toggle <thing>`. Jalankan `omarchy toggle` saja untuk melihat seluruh grupnya.

| Toggle | Hotkey | Perintah |
| ------ | ------ | ------- |
| Cahaya malam | — | `omarchy toggle nightlight` |
| Senyapkan notifikasi | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Tetap terjaga (tanpa kunci idle) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Penangkapan crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Sinkronisasi tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar atas | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop layar penuh (tanpa bar, tanpa celah) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, blur, dan bayangan | — | `omarchy toggle animations` |
| Touchpad | Tombol `Touchpad Toggle` | `omarchy device touchpad` |
| Layar sentuh | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| GPU hibrida | — | `omarchy device gpu hybrid` |

Sakelar touchpad, layar sentuh, dan GPU hibrida berada di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) bukan di bawah Toggle, karena sakelar tersebut hanya muncul saat Anda benar-benar memiliki perangkat keras tersebut. Touchpad atau layar sentuh yang Anda matikan akan tetap mati setelah restart.

_Appearance_ menampung bar atas (di bawah _Menu Bar_) dan animasi, plus beberapa hal yang bukan perintah `omarchy toggle` tetapi berperilaku sama: persentase baterai di bar atas, tata letak workspace default, dan di bawah _Windows_, celah jendela (`Super + Shift + Backspace`) dan aspek persegi 1 jendela (`Super + Ctrl + Backspace`).

Saat desktop tidak memiliki GPU untuk menggambar dan harus menggambar menggunakan CPU sebagai gantinya, seperti pada Mac yang GPU-nya belum didukung, di sebagian besar virtual machine, atau saat driver grafis gagal dimuat, Omarchy mematikan animasi, blur, dan bayangan untuk sesi tersebut dan memberi tahu Anda sekali melalui notifikasi. _Appearance > Animations On_ mengembalikannya, dan Omarchy mengingatnya untuk sesi berikutnya juga.

Untuk memeriksa toggle dari skrip, gunakan `omarchy toggle enabled`, yang menjawab dengan kode keluarnya:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Sebagian besar toggle adalah file flag di bawah `~/.local/state/omarchy/toggles/`. Flag tersebut dinamai berdasarkan keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi keberadaannya berarti fitur tersebut dinonaktifkan.

### Indikator di bar atas

Saat sebuah mode menyala, Anda akan melihat glif kecil di tengah bar atas di sebelah jam. Klik glif tersebut untuk mematikan mode itu kembali. Lihat [indikator](09-the-top-bar.md#indicators) untuk mengetahui arti masing-masing indikator dan cara membuatnya selalu terlihat.

### Cahaya malam

Cahaya malam menghangatkan layar ke 4000K, dan mengaktifkannya lagi mengembalikannya ke 6500K. Aktifkan dari menu toggle (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Fitur ini digerakkan oleh program bernama hyprsunset, yang akan dijalankan oleh toggle untuk Anda jika belum berjalan.

Secara default, layar tetap tidak berubah sampai Anda meminta kehangatan. Jika Anda lebih suka layar berubah berdasarkan jam, buka _Setup > Config > Hyprsunset_ dan ganti profilnya dengan profil waktu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian jalankan hyprsunset saat login dengan menambahkan `o.launch_on_start("hyprsunset")` ke `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan oleh toggle bersifat tetap, jadi _Setup > Config > Hyprsunset_ juga merupakan tempat yang Anda tuju jika Anda menginginkan suhu yang berbeda.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan notifikasi, dan indikator lonceng yang dicoret berada di bar atas selama mode ini aktif. Tidak ada yang hilang: notifikasi yang disenyapkan akan ditahan, dan `Super + Shift + Alt + ,` menampilkan beberapa notifikasi terakhir kembali di layar. Lihat [menyenapkan notifikasi](12-notices.md#silencing-notifications) untuk mengetahui apa saja yang masih bisa lolos.

### Idle

Saat Anda berhenti menggunakan mesin, screensaver dimulai setelah dua setengah menit dan layar terkunci setelah lima menit. Waktunya adalah blok `idle` tingkat atas di `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua angka tersebut adalah detik yang dihitung dari saat Anda mulai idle, bukan dari satu sama lain. Jadi dengan pengaturan default, layar kunci akan mengambil alih pada menit kelima, baik screensaver berjalan maupun tidak. Simpan file tersebut dan shell akan langsung menggunakan waktu baru tersebut.

Jika Anda menutup screensaver sebelum batas waktu penguncian, itu dihitung sebagai aktivitas dan penguncian yang tertunda akan dibatalkan. Anda tidak akan terkunci hanya karena melirik mesin Anda.

Untuk menghentikan penguncian saat idle sepenuhnya, `Super + Ctrl + I` (atau `omarchy toggle idle`) mengaktifkan tetap terjaga, dan indikator cangkir kopi muncul di bar atas. Itulah yang perlu ditekan sebelum presentasi panjang atau build yang ingin Anda tonton. Tekan lagi untuk kembali normal. `omarchy toggle idle status` mencetak keadaan saat ini sebagai JSON jika Anda membutuhkannya dari skrip.

Ini tentang penguncian dan screensaver, bukan daya. Suspend dan hibernasi memiliki pengaturannya sendiri di [tidur sistem](37-system-sleep.md).

### Screensaver

Screensaver Omarchy adalah seni ASCII yang berjalan melalui efek teks acak, satu instance per monitor. Tombol apa pun, klik, scroll, atau gerakan mouse akan menutupnya.

Anda dapat memulainya kapan saja dari _System > Screensaver_ (`Super + Esc` membuka menu System), yang memaksanya muncul bahkan jika Anda telah mematikan screensaver idle. Secara default, screensaver ini tidak memiliki hotkey sendiri.

`omarchy toggle screensaver` adalah yang mematikan screensaver idle, jika Anda lebih suka langsung beralih dari bekerja ke terkunci.

Logo yang digambarnya dapat Anda ubah, di bawah _Appearance > Branding > Screensaver_. Unggah png atau svg dan Omarchy akan mengonversinya menjadi ASCII. Lihat [branding](42-branding.md).

Yang satu itu disebut Terminal Effects, dan itu adalah default-nya, tetapi bukan satu-satunya. Pilih _Medusa_ di bawah _Appearance > Screensaver_ untuk ubur-ubur tembus pandang yang berenang menuju cahaya, dalam warna tema Anda. Memilih salah satu akan langsung menampilkannya.

_Install_ di bawah daftar menambahkan satu dari repositori git (`omarchy screensaver install <url>`), dan _Update_ serta _Remove_ muncul setelah Anda memiliki beberapa screensaver sendiri. Atau suruh agen Anda membuat satu dari awal: minta flying toasters, starfield, atau apa pun yang Anda ingat dengan hangat, dan skill omarchy-make-screensaver akan mengerjakannya dari sana. Screensaver buatan orang lain adalah kode yang berjalan di mesin Anda, seperti sebuah [plugin](46-shell-plugins.md), jadi instal hanya dari orang yang Anda percayai. Pada mesin yang tidak memiliki GPU untuk menggambar, seperti sebagian besar virtual machine, Omarchy menampilkan Terminal Effects apa pun yang Anda pilih.

### Layar kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan layar kunci dari shell Omarchy, mengosongkan tampilan, mengatur ulang tata letak keyboard Anda ke yang pertama agar Anda tidak mengetik kata sandi dalam alfabet yang salah, dan, jika Anda menjalankannya, mengunci 1Password saat keluar.

Layar kunci menerima kata sandi, dan juga akan menerima sidik jari setelah Anda mengaturnya. Hal itu, beserta cara autentikasi lainnya, dibahas di [autentikasi perangkat keras](38-hardware-authentication.md).
