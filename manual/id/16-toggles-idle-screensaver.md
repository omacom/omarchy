# Toggle, Idle & Screensaver

Banyak hal yang kamu ubah sehari-hari sebenarnya bukan sebuah pengaturan. Itu adalah mode yang kamu nyalakan selama satu jam lalu matikan lagi: night light saat kamu bekerja sampai larut, jangan ganggu saat kamu presentasi, tetap terjaga saat kamu menonton sesuatu. Omarchy menyebutnya toggle, dan semuanya bekerja dengan cara yang sama: sebuah hotkey, sebuah entri menu, dan sebuah perintah, semuanya mengenai sakelar yang sama.

Bab ini juga membahas apa yang terjadi saat kamu meninggalkan mesin: screensaver, kunci idle, dan layar kunci.

### Menu toggle

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara langsung, atau kamu bisa berjalan ke sana dari menu Omarchy (`Super + Space`). Sakelar untuk tampilan desktop berada di sampingnya, di bawah _Appearance_.

Dari terminal, sakelar yang sama adalah `omarchy toggle <thing>`. Jalankan `omarchy toggle` sendiri untuk melihat seluruh grupnya.

| Toggle | Hotkey | Perintah |
| ------ | ------ | ------- |
| Night light | — | `omarchy toggle nightlight` |
| Menyenyapkan notifikasi | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Tetap terjaga (tanpa kunci idle) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Penangkapan crash | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| Sinkronisasi tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar atas | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop layar penuh (tanpa bar, tanpa celah) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, blur dan bayangan | — | `omarchy toggle animations` |
| Touchpad | Tombol `Touchpad Toggle` | `omarchy device touchpad` |
| Layar sentuh | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| GPU Hybrid | — | `omarchy device gpu hybrid` |

Sakelar touchpad, layar sentuh, dan GPU hybrid berada di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) bukan di bawah Toggle, karena mereka hanya muncul saat kamu benar-benar memiliki hardware tersebut. Touchpad atau layar sentuh yang kamu matikan tetap mati setelah restart.

_Appearance_ menampung bar atas (di bawah _Menu Bar_) dan animasi, plus beberapa hal yang bukan perintah `omarchy toggle` tetapi berperilaku sama: persentase baterai di bar atas, layout workspace default, dan di bawah _Windows_, celah jendela (`Super + Shift + Backspace`) dan aspek persegi 1-jendela (`Super + Ctrl + Backspace`).

Saat desktop tidak memiliki GPU untuk menggambar dan harus menggambar menggunakan CPU sebagai gantinya, seperti pada Mac yang GPU-nya belum didukung, di sebagian besar virtual machine, atau saat driver grafis gagal dimuat, Omarchy mematikan animasi, blur dan bayangan untuk sesi itu dan memberi tahumu sekali melalui sebuah notifikasi. _Appearance > Animations On_ mengembalikannya, dan Omarchy mengingatnya untuk sesi-sesi berikutnya juga.

Untuk memeriksa sebuah toggle dari skrip, gunakan `omarchy toggle enabled`, yang menjawab dengan kode exit-nya:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Sebagian besar toggle adalah file flag di bawah `~/.local/state/omarchy/toggles/`. Flag diberi nama berdasarkan keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi keberadaannya berarti fitur tersebut dinonaktifkan.

### Indikator di bar atas

Saat sebuah mode menyala, kamu mendapatkan glif kecil di tengah bar atas di sebelah jam. Klik glif itu untuk mematikan mode kembali. Lihat [indikator](09-the-top-bar.md#indicators) untuk mengetahui arti masing-masing dan cara membuatnya selalu terlihat.

### Night light

Night light menghangatkan layar ke 4000K, dan menyalakannya lagi mengembalikannya ke 6500K. Aktifkan dari menu toggle (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Ini digerakkan oleh program bernama hyprsunset, yang akan dijalankan oleh toggle untukmu jika belum berjalan.

Secara default, layar tetap tidak tersentuh sampai kamu meminta kehangatan. Jika kamu lebih suka layar beralih mengikuti jam, buka _Setup > Config > Hyprsunset_ dan ganti profilnya dengan profil waktu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian jalankan hyprsunset saat login dengan menambahkan `o.launch_on_start("hyprsunset")` ke `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan toggle bersifat tetap, jadi _Setup > Config > Hyprsunset_ juga tempat yang kamu tuju jika kamu menginginkan suhu yang berbeda.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan notifikasi, dan indikator bel yang dicoret berada di bar atas selama mode ini menyala. Tidak ada yang hilang: notifikasi yang disenyapkan ditahan, dan `Super + Shift + Alt + ,` mengembalikan beberapa notifikasi terakhir ke layar. Lihat [menyenyapkan notifikasi](12-notices.md#silencing-notifications) untuk mengetahui apa saja yang masih bisa lolos.

### Idle

Saat kamu berhenti menggunakan mesin, screensaver mulai setelah dua setengah menit dan layar terkunci setelah lima menit. Waktunya adalah blok `idle` tingkat atas di `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua angka tersebut adalah detik yang dihitung sejak saat kamu mulai idle, bukan dari satu sama lain. Jadi dengan default, layar kunci mengambil alih pada menit kelima, baik screensaver berjalan atau tidak. Simpan file dan shell akan mengambil waktu baru itu seketika.

Jika kamu menutup screensaver sebelum batas waktu kunci, itu dihitung sebagai aktivitas dan kunci yang tertunda dibatalkan. Kamu tidak akan terkunci hanya karena melirik mesinmu.

Untuk menghentikan penguncian saat idle sepenuhnya, `Super + Ctrl + I` (atau `omarchy toggle idle`) menyalakan tetap terjaga, dan indikator cangkir kopi muncul di bar atas. Itu yang harus ditekan sebelum presentasi panjang atau build yang ingin kamu tonton. Tekan lagi untuk kembali normal. `omarchy toggle idle status` mencetak keadaan saat ini sebagai JSON jika kamu membutuhkannya dari skrip.

Ini tentang penguncian dan screensaver, bukan daya. Suspend dan hibernasi memiliki pengaturannya sendiri di [tidur sistem](37-system-sleep.md).

### Screensaver

Screensaver Omarchy adalah seni ASCII yang berjalan melalui efek teks acak, satu instance per monitor. Sembarang tombol, klik, scroll atau gerakan mouse akan menutupnya.

Kamu bisa menjalankannya sesuai permintaan dari _System > Screensaver_ (`Super + Esc` membuka menu System), yang memaksanya muncul bahkan jika kamu telah mematikan screensaver idle. Secara default ia tidak memiliki hotkey sendiri.

`omarchy toggle screensaver` adalah yang mematikan yang idle, jika kamu lebih suka langsung dari bekerja ke terkunci.

Logo yang digambarnya bisa kamu ubah, di bawah _Appearance > Branding > Screensaver_. Unggah png atau svg dan Omarchy akan mengubahnya menjadi ASCII. Lihat [branding](42-branding.md).

Yang itu disebut Terminal Effects, dan itu adalah default, tetapi bukan satu-satunya. Pilih _Medusa_ di bawah _Appearance > Screensaver_ untuk ubur-ubur tembus pandang yang berenang menuju cahaya, dalam warna temamu. Memilih salah satu akan langsung menampilkannya.

_Install_ di bawah daftar menambahkan satu dari repositori git (`omarchy screensaver install <url>`), dan _Update_ serta _Remove_ muncul begitu kamu memiliki beberapa milikmu sendiri. Atau minta agenmu membuat satu dari nol: mintalah flying toasters, starfield, atau apa pun yang kamu ingat dengan sayang, dan skill omarchy-make-screensaver akan melanjutkannya dari sana. Screensaver yang dibuat orang lain adalah kode yang berjalan di mesinmu, seperti [plugin](46-shell-plugins.md), jadi instal dari orang yang kamu percaya. Pada mesin tanpa GPU untuk menggambar, seperti sebagian besar virtual machine, Omarchy menampilkan Terminal Effects apa pun yang kamu pilih.

### Layar kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan layar kunci dari shell Omarchy, mengosongkan tampilan, mengatur ulang layout keyboard-mu ke yang pertama agar kamu tidak mengetik kata sandimu dalam alfabet yang salah, dan, jika kamu menjalankannya, mengunci 1Password dalam perjalanan keluar.

Layar kunci menerima kata sandi, dan ia juga akan menerima sidik jari begitu kamu telah mengaturnya. Itu, dan cara lain untuk mengautentikasi, dibahas di [autentikasi hardware](38-hardware-authentication.md).

`omarchy lock screen layout` memilih tampilannya: `field` untuk bidang kata sandi saja, `clock` untuk jam besar di atasnya, `corner` untuk jam kecil di sudut, atau `splash` untuk layar yang sama yang membuka drive-mu. `omarchy lock screen blur off` membuat wallpaper tetap tajam, dan `omarchy-shell lock preview` menampilkan hasilnya tanpa mengunci. Beberapa tema membawa layar kunci mereka sendiri, dan milikmu kembali saat kamu beralih ke tema berikutnya.
