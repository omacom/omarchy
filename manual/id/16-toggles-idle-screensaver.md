# Toggle, Idle & Screensaver

Banyak hal yang Anda ubah sehari-hari sebenarnya bukan sebuah pengaturan. Itu adalah mode yang Anda aktifkan selama satu jam lalu matikan lagi: lampu malam saat Anda bekerja lembur, jangan ganggu saat Anda presentasi, tetap terjaga saat Anda menonton sesuatu. Omarchy menyebutnya toggle, dan semuanya bekerja dengan cara yang sama: sebuah hotkey, sebuah entri menu, dan sebuah perintah, semuanya menyentuh sakelar yang sama.

Bab ini juga membahas apa yang terjadi saat Anda menjauh: screensaver, kunci idle, dan layar kunci.

### Menu toggle

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara langsung, atau Anda bisa menuju ke sana dari menu Omarchy (`Super + Space`). Sakelar untuk tampilan desktop berada di sebelahnya, di bawah _Appearance_.

Dari terminal, sakelar yang sama adalah `omarchy toggle <thing>`. Jalankan `omarchy toggle` sendiri untuk melihat seluruh grupnya.

| Toggle | Hotkey | Perintah |
| ------ | ------ | ------- |
| Lampu malam | — | `omarchy toggle nightlight` |
| Senyapkan notifikasi | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Tetap terjaga (tanpa kunci idle) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Penangkapan crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Sinkronisasi tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar atas | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop layar penuh (tanpa bar, tanpa celah) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, blur, dan bayangan | — | `omarchy toggle animations` |
| Touchpad | tombol `Touchpad Toggle` | `omarchy device touchpad` |
| Layar sentuh | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| GPU hybrid | — | `omarchy device gpu hybrid` |

Sakelar touchpad, layar sentuh, dan GPU hybrid berada di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) alih-alih di bawah Toggle, karena sakelar tersebut hanya muncul saat Anda benar-benar memiliki perangkat keras itu. Touchpad atau layar sentuh yang Anda matikan akan tetap mati setelah restart.

_Appearance_ menampung bar atas (di bawah _Menu Bar_) dan animasi, ditambah beberapa hal yang bukan perintah `omarchy toggle` tetapi berperilaku sama: persentase baterai di bar atas, tata letak workspace default, dan di bawah _Windows_, celah jendela (`Super + Shift + Backspace`) dan aspek persegi 1-jendela (`Super + Ctrl + Backspace`).

Saat desktop tidak memiliki GPU untuk menggambar dan harus menggambar dengan CPU sebagai gantinya, seperti pada Mac yang GPU-nya belum didukung, di sebagian besar VM, atau saat driver grafis gagal dimuat, Omarchy mematikan animasi, blur, dan bayangan untuk sesi itu dan memberi tahu Anda sekali dengan sebuah notifikasi. _Appearance > Animations On_ mengembalikannya, dan Omarchy mengingatnya juga untuk sesi-sesi berikutnya.

Untuk memeriksa sebuah toggle dari skrip, gunakan `omarchy toggle enabled`, yang menjawab dengan kode keluarnya:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Sebagian besar toggle adalah file penanda di bawah `~/.local/state/omarchy/toggles/`. Penanda-penanda itu dinamai berdasarkan keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi keberadaannya berarti fitur tersebut dinonaktifkan.

### Indikator di bar atas

Saat sebuah mode aktif, Anda mendapatkan glif kecil di tengah bar atas di sebelah jam. Klik glif itu untuk mematikan mode tersebut kembali. Lihat [indikator](09-the-top-bar.md#indicators) untuk mengetahui arti masing-masing indikator dan cara membuatnya selalu terlihat.

### Lampu malam

Lampu malam menghangatkan layar ke 4000K, dan mengaktifkannya lagi mengembalikannya ke 6500K. Aktifkan dari menu toggle (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Ini digerakkan oleh program bernama hyprsunset, yang akan dijalankan oleh toggle untuk Anda jika program itu belum berjalan.

Secara default, layar tetap tidak tersentuh sampai Anda meminta kehangatan. Jika Anda lebih suka layar beralih berdasarkan jam, buka _Setup > Config > Hyprsunset_ dan ganti profilnya dengan profil waktu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian jalankan hyprsunset saat login dengan menambahkan `o.launch_on_start("hyprsunset")` ke `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan oleh toggle bersifat tetap, jadi _Setup > Config > Hyprsunset_ juga merupakan tempat yang Anda tuju jika Anda menginginkan suhu yang berbeda.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan notifikasi, dan indikator lonceng yang dicoret berada di bar atas selama mode itu aktif. Tidak ada yang hilang: notifikasi yang disenyapkan ditahan, dan `Super + Shift + Alt + ,` menampilkan beberapa notifikasi terakhir kembali ke layar. Lihat [menyenyapkan notifikasi](12-notices.md#silencing-notifications) untuk mengetahui apa saja yang masih bisa lolos.

### Idle

Saat Anda berhenti menggunakan mesin, screensaver mulai setelah dua setengah menit dan layar terkunci setelah lima menit. Waktunya adalah blok `idle` tingkat atas di `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua angka itu adalah detik yang dihitung dari saat Anda mulai idle, bukan dari satu sama lain. Jadi dengan default, layar kunci mengambil alih pada lima menit, apakah screensaver berjalan atau tidak. Simpan file tersebut dan shell akan langsung mengambil waktu yang baru.

Jika Anda menutup screensaver sebelum batas waktu kunci, itu dihitung sebagai aktivitas dan kunci yang tertunda dibatalkan. Anda tidak akan terkunci hanya karena melirik mesin Anda.

Untuk menghentikan penguncian saat idle sepenuhnya, `Super + Ctrl + I` (atau `omarchy toggle idle`) mengaktifkan tetap terjaga, dan indikator cangkir kopi muncul di bar atas. Itulah yang harus ditekan sebelum presentasi panjang atau build yang ingin Anda tonton. Tekan lagi untuk kembali ke normal. `omarchy toggle idle status` mencetak keadaan saat ini sebagai JSON jika Anda membutuhkannya dari skrip.

Ini tentang penguncian dan screensaver, bukan daya. Suspend dan hibernasi memiliki pengaturannya sendiri di [tidur sistem](37-system-sleep.md).

### Screensaver

Screensaver Omarchy adalah seni ASCII yang berjalan melalui efek teks acak, satu instance per monitor. Tombol apa pun, klik, scroll, atau gerakan mouse akan menutupnya.

Anda bisa memulainya sesuai permintaan dari _System > Screensaver_ (`Super + Esc` membuka menu System), yang memaksanya muncul bahkan jika Anda telah mematikan screensaver idle. Secara default, screensaver ini tidak memiliki hotkey sendiri.

`omarchy toggle screensaver` adalah yang mematikan screensaver idle, jika Anda lebih suka langsung beralih dari bekerja ke terkunci.

Logo yang digambarnya bisa Anda ubah, di bawah _Appearance > Branding > Screensaver_. Unggah sebuah png atau svg dan Omarchy akan mengubahnya menjadi ASCII. Lihat [branding](42-branding.md).

### Layar kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan layar kunci dari shell Omarchy, mengosongkan tampilan, mengatur ulang tata letak keyboard Anda ke yang pertama agar Anda tidak mengetik kata sandi dalam alfabet yang salah, dan, jika Anda menjalankannya, mengunci 1Password saat keluar.

Layar kunci menerima kata sandi, dan juga akan menerima sidik jari setelah Anda mengaturnya. Hal itu, dan cara-cara lain untuk melakukan autentikasi, dibahas di [autentikasi perangkat keras](38-hardware-authentication.md).
