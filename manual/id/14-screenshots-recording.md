# Tangkapan Layar & Perekaman

Semua yang bisa Anda ambil dari layar bergantung pada tombol `Print Screen`. Tombol itu sendiri mengambil gambar, dan tombol pengubahnya mengambil rekaman, warna, atau teks di dalam suatu wilayah. Jika keyboard Anda sama sekali tidak memiliki tombol `Print Screen`, `Super + Ctrl + Alt + C` mengambil tangkapan layar yang sama, dan `Super + Ctrl + C` membuka seluruh rangkaian itu sebagai menu.

| Tombol Pintas | Fungsi |
| ------ | -------- |
| `Print Screen` | Tangkapan layar |
| `Super + Ctrl + Alt + C` | Tangkapan layar |
| `Alt + Print Screen` | Rekaman layar (atau hentikan yang sedang berjalan) |
| `Super + Shift + Ctrl + Alt + C` | Rekaman layar tanpa audio, melewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstrak teks dari suatu wilayah |
| `Super + Ctrl + C` | Menu tangkapan |
| `Super + Ctrl + .` | Transkode gambar atau video |

## Tangkapan Layar

Tekan `Print Screen` (atau `Super + Ctrl + Alt + C`) dan Omasnap, alat tangkapan layar Omarchy, menangkap monitor yang sedang fokus sebelum overlay-nya muncul, jadi tidak ada yang bergeser di bawah Anda saat Anda membidik. Seret wilayah bebas, klik jendela untuk menangkapnya, atau klik ruang terbuka untuk menangkap seluruh monitor. Tekan `S` sebelum menggambar untuk menangkap wilayah yang bergulir. Berubah pikiran? Tekan tombol yang sama lagi untuk menutup Omasnap.

Setelah Anda memilih suatu area, Omasnap menyimpan tangkapan, menyalinnya ke clipboard, dan menampilkan notifikasi dengan thumbnail-nya, seperti yang dilakukan rekaman layar yang disimpan. Pilih Open untuk melihat tangkapan yang disimpan di penampil gambar Anda, atau Edit untuk menganotasinya.

Editor anotasi dapat menggambar panah, garis, bentuk, sorotan, penanda bernomor, teks, dan redaksi aman. Editor itu juga dapat memangkas atau memotong sebagian gambar, mengekstrak teksnya, dan menambahkan latar belakang. Di editor, tekan `Return` untuk menyalin dan menyimpan PNG yang sudah selesai, `Ctrl + C` untuk menyalinnya tanpa menyimpan, atau `Ctrl + S` untuk menyimpannya tanpa menyalin.

Tangkapan layar yang disimpan masuk ke `~/Pictures/Screenshots` secara default, dengan nama seperti `screenshot-2026-08-13_14-22-05-firefox.png`. Atur variabel lingkungan `OMASNAP_SCREENSHOT_DIR` untuk menggunakan direktori lain. Lihat [FAQ](51-faq.md) untuk tempat menaruh variabel lingkungan. Omasnap membuat direktori itu saat menyimpan tangkapan pertama. Atur `[output] autosave = false` di `~/.config/omasnap/omasnap.conf` untuk menonaktifkan penyimpanan otomatis; tangkapan kemudian hanya disalin, dan ditampilkan dalam pratinjau selama 7 detik yang dapat Anda pertahankan di layar dengan tombol pin-nya atau `Ctrl + P`.

Dari terminal, `omarchy screenshot` membuka overlay yang sama, dan Anda dapat memilih mode awalnya: `omarchy capture screenshot region`, `windows`, `fullscreen`, atau `scroll`. Argumen kedua berupa `copy` atau `save` mengirim tangkapan langsung ke tujuan itu. Untuk mengedit sebelum keluaran, gunakan `omarchy screenshot --editor=overlay` untuk editor layar penuh atau `omarchy screenshot --editor=window` untuk jendela terpisah.

### Mengendalikan pemilih dari keyboard

Saat pilihan sedang tampil, Anda tidak perlu menggunakan mouse sama sekali:

| Tombol | Fungsi |
| --- | -------- |
| `S` | Alihkan mode wilayah bergulir |
| `Super + Arrow keys` | Bergerak di antara jendela dalam mode Window |
| `Return` | Tangkap jendela yang disorot |
| `Ctrl + A` | Tangkap monitor yang sedang fokus secara penuh |
| `R` | Pulihkan wilayah terakhir yang digambar dalam sesi ini |
| `Esc` | Tutup Omasnap |

Ikatan ini hanya ada saat Omasnap terbuka, jadi ikatan itu tidak dapat bertabrakan dengan apa pun di konfigurasi Anda sendiri.

## Perekaman layar

`Alt + Print Screen` membuka _Trigger > Capture > Screenrecord_, yang menanyakan apa yang Anda inginkan pada jalur suaranya: tanpa audio, audio desktop, desktop plus mikrofon, atau desktop plus mikrofon plus webcam. Pilihan terakhir itu hanya muncul jika Anda benar-benar memiliki kamera yang terhubung. Pilih salah satu dan pemilih perekaman Omarchy memungkinkan Anda menyeret suatu wilayah atau mengklik jendela atau monitor. Untuk melewati menu dan langsung merekam tanpa audio, tekan `Super + Shift + Ctrl + Alt + C`.

Hasilnya adalah MP4 di `~/Videos`, bernama `screenrecording-2026-08-13_14-22-05.mp4`. Atur `OMARCHY_SCREENRECORD_DIR` untuk mengubahnya, tetapi perhatikan bahwa tidak seperti direktori tangkapan layar, direktori ini harus sudah ada, atau perekaman menolak untuk dimulai.

Perekaman berjalan pada gpu-screen-recorder, yang mengenkode pada GPU pada 60fps dan beralih ke CPU jika harus. Apa pun yang lebih besar dari 4K direkam pada 4K, jadi berkasnya dapat diputar di mana saja. Pada GPU yang tidak didukungnya, seperti Apple Silicon, Omarchy merekam dengan wf-recorder sebagai gantinya.

Saat Anda merekam, indikator kecil muncul di bilah atas. Klik indikator itu untuk berhenti. Anda juga dapat berhenti dengan `Alt + Print Screen` lagi, atau dengan entri _Stop Screenrecording_ di bawah _Trigger > Capture > Screenrecord_, yang hanya muncul saat sesuatu benar-benar sedang direkam.

Berhenti melakukan sedikit perapian sebelum menyerahkan berkasnya kepada Anda: bingkai pertama dipangkas, dan jika ada audio, kenyaringannya diratakan (ke -14 LUFS) dan letupan di awal sekali dibisukan. Kemudian notifikasi muncul dengan thumbnail dari rekaman. Pilih _Open_ untuk memutar berkas di Omaview, atau _Cut_ untuk memangkasnya di Omacut.

### Tombol pintas yang terlihat

Membuat screencast? Nyalakan _Trigger > Toggle > Visible Hotkeys On_ (atau jalankan `omarchy toggle visible-hotkeys`), dan setiap tombol pintas yang Anda tekan muncul di layar sebagai sederet tombol. Hanya kombinasi dengan `Super`, `Ctrl` atau `Alt` yang ditampilkan, tidak pernah apa yang Anda ketik, jadi kata sandi tidak akan berakhir di rekaman. _Visible Hotkeys Off_ di tempat yang sama mematikannya lagi.

### Overlay webcam

Saat Anda merekam dengan webcam, kamera muncul sebagai jendela potret yang disematkan dan dipangkas di sudut kanan bawah apa pun yang Anda rekam. Jika kamera itu berada di atas sesuatu yang Anda butuhkan, ubah ukurannya dengan cepat:

| Tombol Pintas | Fungsi |
| ------ | -------- |
| `Super + Alt + [` | Perkecil overlay webcam |
| `Super + Alt + ]` | Perbesar overlay webcam |

Ada tiga ukuran (kecil, sedang, dan besar) dan tombol pintas bergerak di antara ukuran-ukuran itu. Sedang adalah default-nya. Ukuran-ukuran itu proporsional terhadap rekaman, jadi kamera menempati bagian bingkai yang sama entah Anda merekam monitor 1080p atau 6K. Dan jika Anda merekam suatu wilayah bukan seluruh tampilan, overlay berlabuh ke sudut wilayah itu bukan ke sudut monitor, jadi tetap berada di dalam tangkapan.

Anda juga dapat memanggilnya langsung dengan `omarchy capture webcam resize small`, atau `reset` untuk kembali ke sedang.

## Berbagi layar dalam panggilan

Saat Anda menekan tombol berbagi dalam panggilan video, entah itu di Google Meet, Zoom, Teams, atau Slack di browser atau sebagai aplikasi web, Omarchy membuka pemilihnya sendiri dan menanyakan apa yang harus dilihat pihak lain. Pemilih itu mengikuti tema Anda, dan menampilkan pratinjau setiap pilihan.

1. Mulai berbagi dari panggilan, dengan cara yang sama seperti yang Anda lakukan pada sistem lain mana pun.
2. Pilih apa yang akan dibagikan: salah satu layar Anda (itu tab tempat pemilih terbuka), satu jendela, atau wilayah yang Anda seret.
3. Klik pratinjau. Satu klik saja cukup.

Hentikan berbagi dari panggilan itu sendiri.

Pemilih yang sama muncul untuk aplikasi lain mana pun yang meminta untuk menangkap layar Anda.

## Teks, kode QR, dan warna

`Super + Ctrl + Print Screen` memilih suatu wilayah dan menaruh teks di dalamnya ke clipboard. Itu dibahas di [ekstraksi teks](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ melakukan trik yang sama untuk kode QR. Pilih wilayah yang berisi kode itu, dan nilai yang didekode masuk ke clipboard. Itu hanya mencari kode QR, bukan barcode lain.

Nilai yang didekode masuk ke clipboard dan tidak ke tempat lain. Nilai itu tidak dicetak, tidak ada di notifikasi, dan tidak tertinggal di [riwayat clipboard](11-unified-clipboard-history.md#clipboard-history). Kode QR secara rutin membawa rahasia, seperti kode penyiapan untuk autentikasi dua faktor, dan Anda tidak ingin itu ada di log. Menempel tetap berfungsi dengan baik.

`Super + Print Screen` (atau _Trigger > Capture > Color_) mengubah kursor menjadi pipet. Klik apa pun di layar dan warnanya masuk ke clipboard. Tekan tombol pintas lagi untuk keluar tanpa memilih.

## Transkode sebelum Anda berbagi

Rekaman layar 4K atau HEIC mentah dari ponsel Anda sering terlalu besar untuk langsung dikirim. `Super + Ctrl + .` (atau _Trigger > Transcode_) memperbaiki itu. Itu menawarkan Anda pemilih berkas fuzzy atas `~/Pictures` dan `~/Videos`, lalu menanyakan format dan ukuran.

Gambar menjadi jpg atau png pada tinggi, sedang, atau rendah, yang membatasi lebar pada 3160, 2160, dan 1080 piksel. Video menjadi mp4 atau gif animasi pada 4k, 1080p, atau 720p. Berkas yang dikonversi ditulis di sebelah aslinya dengan resolusi pada namanya (`demo-1080p.mp4`), dan jalurnya disalin ke clipboard sebagai URI berkas, jadi Anda dapat menempelnya langsung ke aplikasi yang menerima jatuhan berkas.

Itu juga berfungsi dari terminal, jika Anda sudah tahu apa yang Anda inginkan: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ada juga `omarchy transcode ascii`, yang mengubah gambar menjadi seni ASCII. Yang itu sebagian besar untuk [branding](42-branding.md).

## Mengirimnya ke suatu tempat

Setelah Anda mendapatkan berkasnya, `Super + Ctrl + S` membuka menu Share dan mengirimnya ke perangkat lain di jaringan Anda melalui LocalSend. Lihat [LocalSend](20-guis.md#localsend) untuk itu.
