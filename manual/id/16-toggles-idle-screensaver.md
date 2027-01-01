# Toggle, Idle & Screensaver

Banyak hal yang kamu ubah sehari-hari sebenarnya bukan pengaturan. Itu mode yang kamu nyalakan selama satu jam lalu kamu matikan lagi: cahaya malam saat kamu bekerja sampai larut, jangan ganggu saat kamu presentasi, tetap terjaga saat kamu menonton sesuatu. Omarchy menyebutnya toggle, dan semuanya bekerja dengan cara yang sama: tombol pintas, entri menu, dan perintah, semuanya menyentuh sakelar yang sama.

Bab ini juga membahas apa yang terjadi saat kamu menjauh: screensaver, kunci idle, dan layar kunci.

### Menu toggle

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara langsung, atau kamu bisa menuju ke sana dari menu Omarchy (`Super + Space`). Sakelar untuk tampilan desktop ada di sebelahnya, di bawah _Appearance_.

Dari terminal, sakelar yang sama adalah `omarchy toggle <thing>`. Jalankan `omarchy toggle` saja untuk melihat seluruh grupnya.

| Toggle | Hotkey | Command |
| ------ | ------ | ------- |
| Cahaya malam | — | `omarchy toggle nightlight` |
| Bisukan notifikasi | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Tetap terjaga (tanpa kunci idle) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Pengambilan crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Sinkronisasi tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bilah atas | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop layar penuh (tanpa bilah, tanpa celah) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, blur dan bayangan | — | `omarchy toggle animations` |
| Touchpad | Tombol `Touchpad Toggle` | `omarchy device touchpad` |
| Layar sentuh | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| GPU Hybrid | — | `omarchy device gpu hybrid` |

Sakelar touchpad, layar sentuh, dan GPU hybrid ada di bawah _Trigger > Hardware_ (`Super + Ctrl + H`), bukan di bawah Toggle, karena sakelar itu hanya muncul saat kamu memang punya perangkat kerasnya. Touchpad atau layar sentuh yang kamu matikan akan tetap mati setelah restart.

_Appearance_ berisi bilah atas (di bawah _Menu Bar_) dan animasi, plus beberapa hal yang bukan perintah `omarchy toggle` tapi berperilaku sama: persentase baterai di bilah atas, tata letak workspace default, dan di bawah _Windows_, celah jendela (`Super + Shift + Backspace`) dan aspek persegi 1 jendela (`Super + Ctrl + Backspace`).

Saat desktop tidak punya GPU untuk menggambar dan harus menggambar memakai CPU, seperti di Mac yang GPU-nya belum didukung, di kebanyakan VM, atau saat driver grafis gagal dimuat, Omarchy mematikan animasi, blur, dan bayangan untuk sesi itu dan memberi tahumu sekali lewat notifikasi. _Appearance > Animations On_ menghidupkannya kembali, dan Omarchy mengingatnya untuk sesi-sesi berikutnya juga.

Untuk memeriksa toggle dari skrip, gunakan `omarchy toggle enabled`, yang menjawab lewat kode keluarnya:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Kebanyakan toggle berupa file penanda di bawah `~/.local/state/omarchy/toggles/`. Penanda itu dinamai menurut keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi keberadaannya berarti fiturnya dinonaktifkan.

### Indikator di bilah atas

Saat sebuah mode menyala, kamu mendapat glif kecil di tengah bilah atas di sebelah jam. Klik glif itu untuk mematikan kembali modenya. Lihat [indikator](09-the-top-bar.md#indicators) untuk mengetahui arti masing-masing indikator dan cara membuatnya selalu terlihat.

### Cahaya malam

Cahaya malam menghangatkan layar ke 4000K, dan menyalakan toggle itu lagi akan mengembalikannya ke 6500K. Nyalakan dari menu toggle (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Fitur ini digerakkan oleh program bernama hyprsunset, yang akan dijalankan oleh toggle untukmu jika belum berjalan.

Secara default, layar tetap tidak tersentuh sampai kamu meminta kehangatan. Jika kamu lebih suka layar beralih mengikuti jam, buka _Setup > Config > Hyprsunset_ dan ganti profilnya dengan profil waktu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Lalu jalankan hyprsunset saat login dengan menambahkan `o.launch_on_start("hyprsunset")` ke `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang dipakai toggle itu tetap, jadi _Setup > Config > Hyprsunset_ juga tempat yang kamu tuju jika kamu ingin suhu yang berbeda.

### Jangan ganggu

`Super + Ctrl + Alt + ,` membisukan notifikasi, dan indikator lonceng yang dicoret ada di bilah atas selama mode itu menyala. Tidak ada yang hilang: notifikasi yang dibisukan akan ditahan, dan `Super + Shift + Alt + ,` menampilkan kembali beberapa notifikasi terakhir di layar. Lihat [membisukan notifikasi](12-notices.md#silencing-notifications) untuk mengetahui apa saja yang masih bisa lolos.

### Idle

Saat kamu berhenti menggunakan mesin, screensaver mulai setelah dua setengah menit dan layar terkunci setelah lima menit. Waktunya ada di blok `idle` tingkat atas di `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua angka itu adalah detik yang dihitung dari saat kamu mulai idle, bukan dari satu sama lain. Jadi dengan default-nya, layar kunci mengambil alih pada lima menit, baik screensaver sempat berjalan maupun tidak. Simpan file itu dan shell akan langsung memakai waktu yang baru.

Jika kamu menutup screensaver sebelum batas waktu kunci, itu dihitung sebagai aktivitas dan kunci yang tertunda dibatalkan. Kamu tidak akan terkunci hanya karena melirik mesismu.

Untuk menghentikan penguncian saat idle sepenuhnya, `Super + Ctrl + I` (atau `omarchy toggle idle`) menyalakan tetap terjaga, dan indikator cangkir kopi muncul di bilah atas. Itulah yang perlu ditekan sebelum presentasi panjang atau build yang ingin kamu tonton. Tekan lagi untuk kembali normal. `omarchy toggle idle status` mencetak keadaan saat ini sebagai JSON jika kamu membutuhkannya dari skrip.

Ini soal penguncian dan screensaver, bukan daya. Suspend dan hibernasi punya pengaturannya sendiri di [tidur sistem](37-system-sleep.md).

### Screensaver

Screensaver Omarchy adalah seni ASCII yang berjalan lewat efek teks acak, satu instans per monitor. Tombol apa pun, klik, scroll, atau gerakan mouse akan menutupnya.

Kamu bisa menjalankannya kapan pun dari _System > Screensaver_ (`Super + Esc` membuka menu System), yang memaksanya tampil bahkan jika kamu sudah mematikan screensaver idle. Secara default screensaver ini tidak punya tombol pintas sendiri.

`omarchy toggle screensaver` adalah yang mematikan screensaver idle, jika kamu lebih suka langsung beralih dari bekerja ke terkunci.

Logo yang digambarnya bisa kamu ubah, di bawah _Appearance > Branding > Screensaver_. Unggah png atau svg dan Omarchy akan mengubahnya menjadi ASCII. Lihat [branding](42-branding.md).

Yang satu itu bernama Terminal Effects, dan itu default-nya, tapi bukan satu-satunya. Pilih _Medusa_ di bawah _Appearance > Screensaver_ untuk ubur-ubur tembus cahaya yang berenang menuju cahaya, dalam warna temamu. Memilih salah satunya akan langsung menampilkannya.

_Install_ di bawah daftar menambahkan satu dari repositori git (`omarchy screensaver install <url>`), dan _Update_ serta _Remove_ muncul begitu kamu punya screensaver buatanmu sendiri. Atau minta agenmu membuatkan satu dari nol: minta toaster terbang, starfield, atau apa pun yang kamu ingat dengan sayang, dan skill omarchy-make-screensaver akan mengerjakannya dari sana. Screensaver buatan orang lain adalah kode yang berjalan di mesismu, seperti [plugin](46-shell-plugins.md), jadi pasanglah dari orang yang kamu percaya. Di mesin yang tidak punya GPU untuk menggambar, seperti kebanyakan VM, Omarchy menampilkan Terminal Effects apa pun pilihanmu.

### Layar kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan layar kunci dari shell Omarchy, mengosongkan tampilan, mereset tata letak keyboard-mu ke yang pertama agar kamu tidak mengetik kata sandi dalam alfabet yang salah, dan, jika kamu menjalankannya, mengunci 1Password saat keluar.

Layar kunci menerima kata sandi, dan juga akan menerima sidik jari begitu kamu sudah mengaturnya. Hal itu, dan cara-cara lain untuk mengautentikasi, dibahas di [autentikasi perangkat keras](38-hardware-authentication.md).

`omarchy lock screen layout` memilih tampilannya: `field` untuk kolom kata sandi saja, `clock` untuk jam besar di atasnya, `corner` untuk jam kecil di sudut, atau `splash` untuk layar yang sama dengan yang membuka drive-mu. `omarchy lock screen blur off` membiarkan wallpaper tetap tajam, dan `omarchy-shell lock preview` menampilkan hasilnya tanpa mengunci. Beberapa tema membawa layar kuncinya sendiri, dan layarmu kembali saat kamu beralih ke tema berikutnya. Jika kamu memilih tampilan lain di atasnya, `omarchy lock screen layout theme` akan kembali ke tampilan tema.
