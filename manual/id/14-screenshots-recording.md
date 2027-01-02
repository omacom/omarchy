# Tangkapan Layar & Perekaman

Semua yang bisa kamu ambil dari layar bergantung pada tombol `Print Screen`. Satu tombol itu saja mengambil gambar, dan tombol pengubahnya mengambil rekaman, warna, atau teks di dalam suatu wilayah. Jika keyboard-mu sama sekali tidak punya tombol `Print Screen`, `Super + Ctrl + Alt + C` mengambil tangkapan layar yang sama, dan `Super + Ctrl + C` membuka seluruh rangkaiannya sebagai menu.

| Hotkey | Fungsi |
| ------ | -------- |
| `Print Screen` | Tangkapan layar |
| `Super + Ctrl + Alt + C` | Tangkapan layar |
| `Alt + Print Screen` | Rekam layar (atau hentikan yang sedang berjalan) |
| `Super + Shift + Ctrl + Alt + C` | Rekam layar tanpa audio, melewatkan menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstrak teks dari suatu wilayah |
| `Super + Ctrl + C` | Menu tangkapan |
| `Super + Ctrl + .` | Transkode gambar atau video |

## Tangkapan Layar

Tekan `Print Screen` (atau `Super + Ctrl + Alt + C`) dan Omasnap, alat tangkapan layar Omarchy, menangkap monitor yang sedang fokus sebelum overlay-nya muncul, jadi tidak ada yang bergeser di bawahmu saat kamu membidik. Seret wilayah bebas, klik jendela untuk menangkapnya, atau klik ruang kosong untuk menangkap seluruh monitor. Tekan `S` sebelum menggambar untuk menangkap wilayah yang dapat digulir. Berubah pikiran? Tekan tombol yang sama lagi untuk menutup Omasnap.

Setelah kamu memilih area, Omasnap menyimpan tangkapan, menyalinnya ke clipboard, dan menampilkan notifikasi dengan thumbnail-nya, seperti yang dilakukan rekaman layar yang disimpan. Pilih Open untuk melihat hasil tangkapan yang disimpan di penampil gambarmu, atau Edit untuk menganotasinya.

Editor anotasi dapat menggambar panah, garis, bentuk, sorotan, penanda bernomor, teks, dan redaksi aman. Editor ini juga dapat memangkas atau memotong bagian gambar, mengekstrak teksnya, dan menambahkan latar. Di editor, tekan `Return` untuk menyalin dan menyimpan PNG yang sudah selesai, `Ctrl + C` untuk menyalinnya tanpa menyimpan, atau `Ctrl + S` untuk menyimpannya tanpa menyalin.

Tangkapan layar yang disimpan secara default masuk ke `~/Pictures/Screenshots`, dengan nama seperti `screenshot-2026-08-13_14-22-05-firefox.png`. Atur variabel lingkungan `OMASNAP_SCREENSHOT_DIR` untuk menggunakan direktori lain. Lihat [FAQ](51-faq.md) untuk mengetahui tempat menaruh variabel lingkungan. Omasnap membuat direktori itu saat menyimpan tangkapan pertama. Atur `[output] autosave = false` di `~/.config/omasnap/omasnap.conf` untuk menonaktifkan penyimpanan otomatis; tangkapan kemudian hanya disalin, dan ditampilkan dalam pratinjau selama 7 detik yang dapat kamu pertahankan di layar dengan tombol pin-nya atau `Ctrl + P`.

Dari terminal, `omarchy screenshot` membuka overlay yang sama, dan kamu dapat memilih mode awalnya: `omarchy capture screenshot region`, `windows`, `fullscreen`, atau `scroll`. Argumen kedua berupa `copy` atau `save` mengirim hasil tangkapan langsung ke tujuan itu. Untuk mengedit sebelum keluaran, gunakan `omarchy screenshot --editor=overlay` untuk editor layar penuh atau `omarchy screenshot --editor=window` untuk jendela terpisah.

### Mengendalikan pemilih dari keyboard

Saat pilihan sedang tampil, kamu tidak perlu menggunakan mouse sama sekali:

| Key | Fungsi |
| --- | -------- |
| `S` | Alihkan mode wilayah bergulir |
| `Super + Arrow keys` | Berpindah antarjendela dalam mode Window |
| `Return` | Tangkap jendela yang disorot |
| `Ctrl + A` | Tangkap monitor yang sedang fokus secara penuh |
| `R` | Pulihkan wilayah terakhir yang digambar dalam sesi ini |
| `Esc` | Tutup Omasnap |

Binding ini hanya ada saat Omasnap terbuka, jadi tidak akan bertabrakan dengan apa pun di config-mu sendiri.

## Perekaman layar

`Alt + Print Screen` membuka _Trigger > Capture > Screenrecord_, yang menanyakan apa yang kamu inginkan pada soundtrack: tanpa audio, audio desktop, desktop plus mikrofon, atau desktop plus mikrofon plus webcam. Pilihan terakhir itu hanya muncul jika kamu benar-benar punya kamera yang tercolok. Pilih salah satu dan pemilih perekaman Omarchy memungkinkanmu menyeret wilayah atau mengklik jendela atau monitor. Untuk melewatkan menu dan langsung merekam tanpa audio, tekan `Super + Shift + Ctrl + Alt + C`.

Hasilnya adalah MP4 di `~/Videos`, bernama `screenrecording-2026-08-13_14-22-05.mp4`. Atur `OMARCHY_SCREENRECORD_DIR` untuk mengubahnya, tetapi perhatikan bahwa tidak seperti direktori tangkapan layar, direktori ini harus sudah ada, atau perekaman akan menolak untuk dimulai.

Perekaman berjalan di gpu-screen-recorder, yang mengenkode pada GPU pada 60fps dan beralih ke CPU jika terpaksa. Apa pun yang lebih besar dari 4K direkam pada 4K, jadi file-nya dapat diputar di mana saja. Pada GPU yang tidak didukungnya, seperti Apple Silicon, Omarchy merekam dengan wf-recorder sebagai gantinya.

Saat kamu merekam, indikator kecil muncul di bilah atas. Klik indikator itu untuk berhenti. Kamu juga dapat berhenti dengan `Alt + Print Screen` lagi, atau dengan entri _Stop Screenrecording_ di bawah _Trigger > Capture > Screenrecord_, yang hanya muncul saat sesuatu benar-benar sedang direkam.

Berhenti melakukan sedikit perapian sebelum memberikan file kepadamu: frame pertama dipangkas, dan jika ada audio, kenyaringannya diratakan (ke -14 LUFS) dan bunyi pop di awal sekali dibisukan. Kemudian notifikasi muncul dengan thumbnail dari rekaman. Pilih _Open_ untuk memutar file di Omaview, atau _Cut_ untuk memangkasnya di Omacut.

### Hotkey yang terlihat

Membuat screencast? Aktifkan _Trigger > Toggle > Visible Hotkeys On_ (atau jalankan `omarchy toggle visible-hotkeys`), dan setiap hotkey yang kamu tekan muncul di layar sebagai barisan tombol. Hanya kombinasi dengan `Super`, `Ctrl`, atau `Alt` yang ditampilkan, tidak pernah apa yang kamu ketik, jadi kata sandi tidak akan masuk ke rekaman. _Visible Hotkeys Off_ di tempat yang sama mematikannya lagi.

### Overlay webcam

Saat kamu merekam dengan webcam, kamera muncul sebagai jendela potret yang disematkan dan dipangkas di sudut kanan bawah dari apa pun yang kamu rekam. Jika posisinya menutupi sesuatu yang kamu butuhkan, ubah ukurannya secara langsung:

| Hotkey | Fungsi |
| ------ | -------- |
| `Super + Alt + [` | Buat overlay webcam lebih kecil |
| `Super + Alt + ]` | Buat overlay webcam lebih besar |

Ada tiga ukuran (kecil, sedang, dan besar) dan hotkey melangkah di antaranya. Sedang adalah default-nya. Ukurannya proporsional terhadap rekaman, jadi kamera menempati bagian frame yang sama baik kamu merekam monitor 1080p maupun 6K. Dan jika kamu merekam suatu wilayah bukan seluruh layar, overlay berlabuh ke sudut wilayah itu bukan sudut monitor, jadi tetap berada di dalam tangkapan.

Kamu juga dapat memanggilnya langsung dengan `omarchy capture webcam resize small`, atau `reset` untuk kembali ke sedang.

## Berbagi layar dalam panggilan

Saat kamu menekan tombol berbagi dalam panggilan video, baik itu di Google Meet, Zoom, Teams, atau Slack di browser atau sebagai aplikasi web, Omarchy membuka pemilihnya sendiri dan menanyakan apa yang harus dilihat pihak lain. Pemilih ini mengikuti temamu, dan menampilkan pratinjau untuk setiap pilihan.

1. Mulai berbagi dari panggilan, dengan cara yang sama seperti yang kamu lakukan di sistem lain mana pun.
2. Pilih apa yang akan dibagikan: salah satu layarmu (itulah tab tempat pemilih terbuka), satu jendela, atau wilayah yang kamu seret.
3. Klik pratinjau. Satu klik saja sudah cukup.

Hentikan berbagi dari panggilannya sendiri.

Pemilih yang sama muncul untuk aplikasi lain mana pun yang meminta untuk menangkap layarmu.

## Teks, kode QR, dan warna

`Super + Ctrl + Print Screen` memilih wilayah dan menaruh teks di dalamnya ke clipboard. Itu dibahas di [ekstraksi teks](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ melakukan trik yang sama untuk kode QR. Pilih wilayah yang berisi kode itu, dan nilai yang terdekode masuk ke clipboard. Ini hanya mencari kode QR, bukan barcode lain.

Nilai yang terdekode masuk ke clipboard dan tidak ke tempat lain. Nilai itu tidak dicetak, tidak ada di notifikasi, dan tidak tertinggal di [riwayat clipboard](11-unified-clipboard-history.md#clipboard-history). Kode QR secara rutin membawa rahasia, seperti kode penyiapan untuk autentikasi dua faktor, dan kamu tidak ingin itu ada di log. Menempel tetap berfungsi dengan baik.

`Super + Print Screen` (atau _Trigger > Capture > Color_) mengubah kursor menjadi pipet. Klik apa saja di layar dan warnanya masuk ke clipboard. Tekan hotkey itu lagi untuk mundur tanpa memilih.

## Transkode sebelum kamu berbagi

Rekaman layar 4K atau HEIC mentah dari ponselmu sering kali terlalu besar untuk langsung dikirim. `Super + Ctrl + .` (atau _Trigger > Transcode_) memperbaikinya. Ini menawarkan pemilih file fuzzy atas `~/Pictures` dan `~/Videos`, kemudian menanyakan format dan ukuran.

Gambar diubah ke jpg atau png pada tinggi, sedang, atau rendah, yang membatasi lebar pada 3160, 2160, dan 1080 piksel. Video diubah ke mp4 atau gif animasi pada 4k, 1080p, atau 720p. File yang dikonversi ditulis di samping file asli dengan resolusi dalam namanya (`demo-1080p.mp4`), dan path-nya disalin ke clipboard sebagai URI file, jadi kamu dapat menempelkannya langsung ke aplikasi yang menerima file yang dijatuhkan.

Ini juga berfungsi dari terminal, jika kamu sudah tahu apa yang kamu inginkan: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ada juga `omarchy transcode ascii`, yang mengubah gambar menjadi seni ASCII. Yang satu itu kebanyakan untuk [branding](42-branding.md).

### Peningkatan skala dan transkripsi

Dua perintah lagi menggunakan [model lokal](32-ai.md#local-models), jadi tidak ada yang meninggalkan mesinmu:

- `omarchy media upscale photo.png --5k` membuat gambar lebih besar, dan menyimpannya di samping file asli. Siapkan model terlebih dahulu dengan `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` mencetak apa yang dikatakan dalam rekaman atau video, dan `omarchy media transcribe talk.mp4 -o talk.srt` membuat subtitle. Siapkan model terlebih dahulu dengan `omarchy models use best voice`.

## Mengirimnya ke suatu tempat

Setelah kamu punya file-nya, `Super + Ctrl + S` membuka menu Share dan mengirimnya ke perangkat lain di jaringanmu via LocalSend. Lihat [LocalSend](20-guis.md#localsend) untuk itu.
