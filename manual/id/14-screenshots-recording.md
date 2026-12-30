# Tangkapan Layar & Perekaman

Semua yang bisa kamu ambil dari layar bergantung pada tombol `Print Screen`. Satu tombol saja mengambil gambar, dan tombol pengubahnya mengambil rekaman, warna, atau teks di dalam suatu wilayah. Jika keyboard-mu sama sekali tidak punya tombol `Print Screen`, `Super + Ctrl + Alt + C` mengambil tangkapan layar yang sama, dan `Super + Ctrl + C` membuka seluruh rangkaian itu sebagai menu.

| Tombol pintas | Fungsi |
| ------ | -------- |
| `Print Screen` | Tangkapan layar |
| `Super + Ctrl + Alt + C` | Tangkapan layar |
| `Alt + Print Screen` | Rekam layar (atau hentikan yang sedang berjalan) |
| `Super + Shift + Ctrl + Alt + C` | Rekam layar tanpa audio, melewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstrak teks dari suatu wilayah |
| `Super + Ctrl + C` | Menu tangkap |
| `Super + Ctrl + .` | Transkode gambar atau video |

## Tangkapan Layar

Tekan `Print Screen` (atau `Super + Ctrl + Alt + C`) dan Omasnap, alat tangkapan layar Omarchy, menangkap monitor yang sedang fokus sebelum overlay-nya muncul, jadi tidak ada yang bergeser di bawahmu saat kamu membidik. Seret wilayah bebas, klik jendela untuk menangkapnya, atau klik ruang kosong untuk menangkap seluruh monitor. Tekan `S` sebelum menggambar untuk menangkap wilayah yang bergulir. Berubah pikiran? Tekan tombol yang sama lagi untuk menutup Omasnap.

Setelah kamu memilih suatu area, Omasnap menyimpan tangkapan, menyalinnya ke clipboard, dan menampilkan notifikasi dengan thumbnail-nya, seperti yang dilakukan rekaman layar yang tersimpan. Pilih Open untuk melihat tangkapan yang tersimpan di penampil gambarmu, atau Edit untuk menganotasinya.

Editor anotasi bisa menggambar panah, garis, bentuk, sorotan, penanda bernomor, teks, dan redaksi aman. Editor ini juga bisa memotong atau memangkas sebagian gambar, mengekstrak teksnya, dan menambahkan latar belakang. Di editor, tekan `Return` untuk menyalin dan menyimpan PNG yang sudah jadi, `Ctrl + C` untuk menyalinnya tanpa menyimpan, atau `Ctrl + S` untuk menyimpannya tanpa menyalin.

Tangkapan layar yang tersimpan masuk ke `~/Pictures/Screenshots` secara default, dengan nama seperti `screenshot-2026-08-13_14-22-05-firefox.png`. Atur variabel lingkungan `OMASNAP_SCREENSHOT_DIR` untuk menggunakan direktori lain. Lihat [FAQ](51-faq.md) untuk tempat menaruh variabel lingkungan. Omasnap membuat direktori itu saat menyimpan tangkapan pertama. Atur `[output] autosave = false` di `~/.config/omasnap/omasnap.conf` untuk menonaktifkan penyimpanan otomatis; tangkapan kemudian hanya disalin, dan ditampilkan dalam pratinjau selama 7 detik yang bisa kamu pertahankan di layar dengan tombol pin-nya atau `Ctrl + P`.

Dari terminal, `omarchy screenshot` membuka overlay yang sama, dan kamu bisa memilih mode awalnya: `omarchy capture screenshot region`, `windows`, `fullscreen`, atau `scroll`. Argumen kedua `copy` atau `save` mengirim tangkapan langsung ke tujuan itu. Untuk mengedit sebelum keluaran, gunakan `omarchy screenshot --editor=overlay` untuk editor layar penuh atau `omarchy screenshot --editor=window` untuk jendela terpisah.

### Mengendalikan pemilih dari keyboard

Selama pemilih tampil, kamu tidak harus menggunakan mouse sama sekali:

| Tombol | Fungsi |
| --- | -------- |
| `S` | Alihkan mode wilayah bergulir |
| `Super + Arrow keys` | Bergerak di antara jendela dalam mode Window |
| `Return` | Tangkap jendela yang disorot |
| `Ctrl + A` | Tangkap monitor yang fokus secara penuh |
| `R` | Pulihkan wilayah terakhir yang digambar dalam sesi ini |
| `Esc` | Tutup Omasnap |

Ikatan ini hanya ada selama Omasnap terbuka, jadi tidak bisa bertabrakan dengan apa pun di config-mu sendiri.

## Perekaman layar

`Alt + Print Screen` membuka _Trigger > Capture > Screenrecord_, yang menanyakan apa yang kamu inginkan di soundtrack: tanpa audio, audio desktop, desktop plus mikrofon, atau desktop plus mikrofon plus webcam. Pilihan terakhir itu hanya muncul jika kamu benar-benar punya kamera yang terpasang. Pilih salah satu dan pemilih perekaman Omarchy memungkinkanmu menyeret suatu wilayah atau mengklik jendela atau monitor. Untuk melewati menu dan langsung merekam tanpa audio, tekan `Super + Shift + Ctrl + Alt + C`.

Hasilnya adalah MP4 di `~/Videos`, bernama `screenrecording-2026-08-13_14-22-05.mp4`. Atur `OMARCHY_SCREENRECORD_DIR` untuk mengubahnya, tetapi perhatikan bahwa tidak seperti direktori tangkapan layar, direktori ini harus sudah ada, atau perekaman menolak untuk mulai.

Perekaman berjalan di gpu-screen-recorder, yang mengenkode di GPU pada 60fps dan beralih ke CPU jika terpaksa. Apa pun yang lebih besar dari 4K direkam pada 4K, jadi file-nya bisa diputar di mana saja. Di GPU yang tidak didukungnya, seperti Apple Silicon, Omarchy merekam dengan wf-recorder sebagai gantinya.

Selama kamu merekam, indikator kecil muncul di bar atas. Klik untuk berhenti. Kamu juga bisa berhenti dengan `Alt + Print Screen` lagi, atau dengan entri _Stop Screenrecording_ di bawah _Trigger > Capture > Screenrecord_, yang hanya muncul selama sesuatu benar-benar sedang direkam.

Menghentikan melakukan sedikit perapian sebelum menyerahkan file-nya kepadamu: frame pertama dipangkas, dan jika ada audio, kekerasan suaranya diratakan (ke -14 LUFS) dan letupan di paling awal dibisukan. Kemudian notifikasi muncul dengan thumbnail dari rekaman. Pilih _Open_ untuk memutar file di Omaview, atau _Cut_ untuk memangkasnya di Omacut.

### Overlay webcam

Saat kamu merekam dengan webcam, kamera muncul sebagai jendela potret yang disematkan dan dipotong di sudut kanan bawah dari apa pun yang kamu rekam. Jika posisinya menutupi sesuatu yang kamu butuhkan, ubah ukurannya secara langsung:

| Tombol pintas | Fungsi |
| ------ | -------- |
| `Super + Alt + [` | Buat overlay webcam lebih kecil |
| `Super + Alt + ]` | Buat overlay webcam lebih besar |

Ada tiga ukuran (kecil, sedang, dan besar) dan tombol pintas melangkah di antaranya. Sedang adalah default-nya. Ukurannya proporsional terhadap rekaman, jadi kamera mengambil porsi frame yang sama baik kamu merekam monitor 1080p maupun 6K. Dan jika kamu merekam suatu wilayah bukan seluruh layar, overlay berlabuh ke sudut wilayah itu bukan sudut monitor, jadi tetap berada di dalam tangkapan.

Kamu juga bisa memanggilnya langsung dengan `omarchy capture webcam resize small`, atau `reset` untuk kembali ke sedang.

## Berbagi layar dalam panggilan

Saat kamu menekan tombol bagikan dalam panggilan video, baik itu di Google Meet, Zoom, Teams, atau Slack di browser atau sebagai web app, Omarchy membuka pemilihnya sendiri dan menanyakan apa yang harus dilihat pihak lain. Pemilih ini mengikuti temamu, dan menampilkan pratinjau setiap pilihan.

1. Mulai berbagi dari panggilan, dengan cara yang sama seperti yang kamu lakukan di sistem lain mana pun.
2. Pilih apa yang akan dibagikan: salah satu layarmu (itu tab yang dibuka pemilih pertama kali), satu jendela, atau wilayah yang kamu seret.
3. Klik pratinjau. Satu klik saja cukup.

Hentikan berbagi dari panggilannya sendiri.

Pemilih yang sama muncul untuk aplikasi lain mana pun yang meminta untuk menangkap layarmu.

## Teks, kode QR, dan warna

`Super + Ctrl + Print Screen` memilih suatu wilayah dan meletakkan teks di dalamnya ke clipboard. Itu dibahas di [ekstraksi teks](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ melakukan trik yang sama untuk kode QR. Pilih wilayah yang berisi kode itu, dan nilai yang didekode masuk ke clipboard. Ini hanya mencari kode QR, bukan barcode lain.

Nilai yang didekode masuk ke clipboard dan tidak ke mana pun lainnya. Nilai itu tidak dicetak, tidak ada di notifikasi, dan tidak tertinggal di [riwayat clipboard](11-unified-clipboard-history.md#clipboard-history). Kode QR rutin membawa rahasia, seperti kode setup untuk autentikasi dua faktor, dan kamu tidak mau itu ada di log. Menempel tetap berfungsi dengan baik.

`Super + Print Screen` (atau _Trigger > Capture > Color_) mengubah kursor menjadi eyedropper. Klik apa pun di layar dan warnanya masuk ke clipboard. Tekan tombol pintas lagi untuk keluar tanpa memilih.

## Transkode sebelum kamu berbagi

Rekaman layar 4K atau HEIC mentah dari ponselmu sering terlalu besar untuk langsung dikirim. `Super + Ctrl + .` (atau _Trigger > Transcode_) memperbaiki itu. Ini menawarkan pemilih file fuzzy atas `~/Pictures` dan `~/Videos`, lalu menanyakan format dan ukuran.

Gambar menjadi jpg atau png pada tinggi, sedang, atau rendah, yang membatasi lebar pada 3160, 2160, dan 1080 piksel. Video menjadi mp4 atau gif animasi pada 4k, 1080p, atau 720p. File yang dikonversi ditulis di samping aslinya dengan resolusi dalam namanya (`demo-1080p.mp4`), dan path-nya disalin ke clipboard sebagai URI file, jadi kamu bisa menempelnya langsung ke aplikasi yang menerima jatuhan file.

Ini juga berfungsi dari terminal, jika kamu sudah tahu apa yang kamu inginkan: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ada juga `omarchy transcode ascii`, yang mengubah gambar menjadi seni ASCII. Yang satu itu kebanyakan untuk [branding](42-branding.md).

## Mengirimnya ke suatu tempat

Setelah kamu punya file-nya, `Super + Ctrl + S` membuka menu Share dan mengirimnya ke perangkat lain di jaringanmu via LocalSend. Lihat [LocalSend](20-guis.md#localsend) untuk itu.
