# Tangkapan Layar & Perekaman

Semua yang bisa kamu ambil dari layar bergantung pada tombol Print Screen. Satu tombol saja mengambil gambar, dan tombol pengubahnya mengambil rekaman, warna, atau teks di dalam suatu wilayah. Jika keyboard kamu sama sekali tidak punya tombol Print Screen, `Super + Ctrl + Alt + C` mengambil tangkapan layar yang sama, dan `Super + Ctrl + C` membuka seluruh rangkaian itu sebagai menu.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Tangkapan layar |
| `Super + Ctrl + Alt + C` | Tangkapan layar |
| `Alt + Print Screen` | Rekaman layar (atau hentikan yang sedang berjalan) |
| `Super + Shift + Ctrl + Alt + C` | Rekaman layar tanpa audio, lewati menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstrak teks dari suatu wilayah |
| `Super + Ctrl + C` | Menu tangkapan |
| `Super + Ctrl + .` | Transkode gambar atau video |

## Tangkapan Layar

Tekan `Print Screen` (atau `Super + Ctrl + Alt + C`) dan Omasnap menangkap monitor yang sedang fokus sebelum overlay-nya muncul, jadi tidak ada yang bergeser di bawah kamu saat kamu membidik. Seret wilayah bebas, klik jendela untuk menangkapnya, atau klik ruang terbuka untuk menangkap seluruh monitor. Tekan `S` sebelum menggambar untuk menangkap wilayah yang bisa digulir. Berubah pikiran? Tekan tombol yang sama lagi untuk menutup Omasnap.

Setelah kamu memilih area, Omasnap menyimpan tangkapan, menyalinnya ke clipboard, dan menampilkan notifikasi dengan thumbnail-nya, seperti rekaman layar yang disimpan. Pilih Open untuk melihat tangkapan yang disimpan di penampil gambar kamu, atau Edit untuk menganotasinya.

Editor anotasi bisa menggambar panah, garis, bentuk, sorotan, penanda bernomor, teks, dan redaksi aman; memotong atau menghilangkan sebagian gambar; melakukan OCR pada teksnya; dan menambahkan latar belakang. Di editor, tekan `Enter` untuk menyalin dan menyimpan PNG yang sudah selesai, `Ctrl + C` untuk menyalinnya tanpa menyimpan, atau `Ctrl + S` untuk menyimpannya tanpa menyalin.

Tangkapan layar yang disimpan masuk ke `~/Pictures/Screenshots` secara default, dengan nama seperti `screenshot-2026-08-13_14-22-05-firefox.png`. Atur `OMASNAP_SCREENSHOT_DIR` untuk menggunakan direktori lain — lihat [FAQ](46-faq.md) untuk tahu di mana menaruh variabel lingkungan sesi. Omasnap membuat direktori itu saat menyimpan tangkapan pertama. Atur `[output] autosave = false` di `~/.config/omasnap/omasnap.conf` untuk menonaktifkan penyimpanan otomatis; tangkapan kemudian hanya disalin, dan ditampilkan dalam pratinjau selama 7 detik yang bisa kamu pertahankan di layar dengan tombol pin-nya atau `Ctrl + P`.

Dari terminal, `omarchy screenshot` membuka overlay yang sama, dan kamu bisa memilih mode awalnya: `omarchy capture screenshot region`, `windows`, `fullscreen`, atau `scroll`. Argumen kedua berupa `copy` atau `save` mengirim tangkapan langsung ke tujuan itu. Untuk mengedit sebelum output, gunakan `omarchy screenshot --editor=overlay` untuk editor layar penuh atau `omarchy screenshot --editor=window` untuk jendela terpisah.

### Mengendalikan pemilih dari keyboard

Selagi pilihan ditampilkan, kamu sama sekali tidak harus menggunakan mouse:

| Key | Function |
| --- | -------- |
| `S` | Alihkan mode wilayah gulir |
| `Super + Arrow keys` | Bergerak di antara jendela dalam mode Jendela |
| `Return` | Tangkap jendela yang disorot |
| `Ctrl + A` | Tangkap monitor yang sedang fokus secara penuh |
| `R` | Pulihkan wilayah terakhir yang digambar dalam sesi ini |
| `Esc` | Tutup Omasnap |

Ikatan tombol ini hanya ada selagi Omasnap terbuka, jadi tidak akan bertabrakan dengan apa pun di config kamu sendiri.

## Perekaman layar

`Alt + Print Screen` membuka _Trigger > Capture > Screenrecord_, yang menanyakan apa yang kamu inginkan di soundtrack: tanpa audio, audio desktop, desktop plus mikrofon, atau desktop plus mikrofon plus webcam. Yang terakhir itu hanya muncul jika kamu benar-benar punya kamera yang terhubung. Pilih salah satu dan pemilih perekaman Omarchy memungkinkan kamu menyeret wilayah atau mengklik jendela atau monitor. Untuk melewati menu dan langsung merekam tanpa audio, tekan `Super + Shift + Ctrl + Alt + C`.

Perekaman berjalan di gpu-screen-recorder, yang melakukan encoding di GPU pada 60fps dan beralih ke CPU jika terpaksa. Apa pun yang lebih besar dari 4K direkam pada 4K, jadi filenya bisa diputar di mana saja. Pada GPU yang tidak didukungnya, seperti Apple Silicon, Omarchy merekam dengan wf-recorder sebagai gantinya. Hasilnya adalah MP4 di `~/Videos`, bernama `screenrecording-2026-08-13_14-22-05.mp4`. Atur `OMARCHY_SCREENRECORD_DIR` untuk mengubahnya — tapi perhatikan bahwa tidak seperti direktori tangkapan layar, direktori ini harus sudah ada, atau perekaman menolak untuk mulai.

Selagi kamu merekam, indikator kecil muncul di bar. Klik untuk berhenti. Kamu juga bisa berhenti dengan `Alt + Print Screen` lagi, atau dengan entri _Stop Screenrecording_ di bawah _Trigger > Capture > Screenrecord_, yang hanya muncul selagi ada sesuatu yang benar-benar sedang direkam.

Berhenti melakukan sedikit perapian sebelum memberikan filenya kepadamu: frame pertama dipangkas, dan jika ada audio, audionya dinormalisasi ke -14 LUFS dengan letupan tangkapan PipeWire di paling awal dibisukan. Lalu notifikasi muncul dengan thumbnail dari rekaman. Pilih _Open_ untuk memutar file di Omaview, atau _Cut_ untuk memangkasnya di Omacut.

### Overlay webcam

Ketika kamu merekam dengan webcam, kamera muncul sebagai jendela potret yang disematkan dan dipotong di sudut kanan bawah dari apa pun yang kamu rekam. Jika dia menutupi sesuatu yang kamu butuhkan, ubah ukurannya secara langsung:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Buat overlay webcam lebih kecil |
| `Super + Alt + ]` | Buat overlay webcam lebih besar |

Ada tiga ukuran — kecil, sedang, dan besar — dan tombol pintasnya melangkah di antaranya. Sedang adalah default-nya. Ukurannya proporsional terhadap rekaman, jadi kamera menempati porsi frame yang sama baik kamu merekam monitor 1080p maupun 6K. Dan jika kamu merekam wilayah bukan seluruh tampilan, overlay berlabuh ke sudut wilayah itu bukan monitornya, jadi tetap berada di dalam tangkapan.

Kamu juga bisa memanggilnya langsung dengan `omarchy-capture-webcam-resize small`, atau `reset` untuk kembali ke sedang.

## Teks, kode QR, dan warna

`Super + Ctrl + Print Screen` memilih wilayah dan melakukan OCR ke clipboard. Itu dibahas dengan benar di [Ekstraksi Teks & Dikte](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ melakukan trik yang sama untuk kode QR. Pilih wilayah yang ada kodenya, dan nilai yang didekode masuk ke clipboard. Dia hanya mencari kode QR — konten layar yang padat punya kebiasaan false-positive sebagai barcode jika tidak begitu. Perlu diketahui: nilai yang didekode masuk ke clipboard dan tidak ke mana pun lagi. Tidak dicetak, tidak ada di notifikasi, dan ditandai sensitif jadi tidak menetap di [riwayat clipboard](08-unified-clipboard-history.md). Kode QR rutin membawa rahasia — URI `otpauth://` di balik kode setup 2FA, misalnya — dan kamu tidak mau itu ada di log. Menempel tetap bekerja dengan baik.

`Super + Print Screen` (atau _Trigger > Capture > Color_) mengubah kursor menjadi eyedropper. Klik apa pun di layar dan warnanya masuk ke clipboard. Tekan tombol pintas lagi untuk mundur tanpa memilih.

## Melakukan transkode sebelum berbagi

Rekaman layar 4K atau HEIC mentah dari ponsel kamu sering terlalu besar untuk langsung dikirim. `Super + Ctrl + .` (atau _Trigger > Transcode_) memperbaiki itu. Dia menawarkan pemilih file fuzzy di `~/Pictures` dan `~/Videos`, lalu menanyakan format dan ukuran.

Gambar menjadi jpg atau png pada tinggi, sedang, atau rendah, yang membatasi lebar pada 3160, 2160, dan 1080 piksel. Video menjadi mp4 atau gif animasi pada 4k, 1080p, atau 720p. File yang dikonversi ditulis di samping aslinya dengan resolusi di namanya — `demo-1080p.mp4` — dan path-nya disalin ke clipboard sebagai URI file, jadi kamu bisa menempelnya langsung ke aplikasi yang menerima drop file.

Itu bekerja dari terminal juga, jika kamu sudah tahu apa yang kamu inginkan: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ada juga `omarchy transcode ascii`, yang mengubah gambar menjadi seni ASCII — yang itu kebanyakan untuk [branding](41-branding.md).

## Mengirimnya ke suatu tempat

Setelah kamu punya filenya, `Super + Ctrl + S` membuka menu Share dan mengirimnya ke perangkat lain di jaringan kamu via LocalSend. Lihat [GUIs](22-guis.md) untuk itu.
