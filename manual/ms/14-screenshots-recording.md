# Tangkapan Skrin & Rakaman

Segala yang boleh anda capai daripada skrin bergantung pada kekunci `Print Screen`. Satu kekunci itu sahaja mengambil gambar, dan pengubahnya mengambil rakaman, warna, atau teks di dalam sesuatu kawasan. Jika papan kekunci anda langsung tiada kekunci `Print Screen`, `Super + Ctrl + Alt + C` mengambil tangkapan skrin yang sama, dan `Super + Ctrl + C` membuka keseluruhan set itu sebagai menu.

| Kekunci pintas | Fungsi |
| ------ | -------- |
| `Print Screen` | Tangkapan skrin |
| `Super + Ctrl + Alt + C` | Tangkapan skrin |
| `Alt + Print Screen` | Rakaman skrin (atau hentikan rakaman yang sedang berjalan) |
| `Super + Shift + Ctrl + Alt + C` | Rakaman skrin tanpa audio, melangkau menu (tekan sekali lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstrak teks daripada kawasan |
| `Super + Ctrl + C` | Menu tangkapan |
| `Super + Ctrl + .` | Transkod gambar atau video |

## Tangkapan skrin

Tekan `Print Screen` (atau `Super + Ctrl + Alt + C`) dan Omasnap, alat tangkapan skrin Omarchy, merakam monitor yang difokuskan sebelum tindanannya muncul, supaya tiada apa-apa beralih di bawah anda semasa anda menyasar. Seret kawasan bebas bentuk, klik tetingkap untuk merakamnya, atau klik ruang kosong untuk merakam keseluruhan monitor. Tekan `S` sebelum melukis untuk merakam kawasan tatalan. Berubah fikiran? Tekan kekunci yang sama sekali lagi untuk menutup Omasnap.

Selepas anda memilih kawasan, Omasnap menyimpan tangkapan itu, menyalinnya ke papan keratan, dan memaparkan pemberitahuan dengan lakaran kecilnya, seperti yang dilakukan oleh rakaman skrin yang disimpan. Pilih Open untuk melihat tangkapan yang disimpan dalam pemapar imej anda, atau Edit untuk menganotasinya.

Editor anotasi boleh melukis anak panah, garisan, bentuk, sorotan, penanda bernombor, teks, dan redaksi selamat. Ia juga boleh memangkas atau memotong sebahagian imej, mengekstrak teksnya, dan menambah latar. Dalam editor, tekan `Return` untuk menyalin dan menyimpan PNG yang siap, `Ctrl + C` untuk menyalinnya tanpa menyimpan, atau `Ctrl + S` untuk menyimpannya tanpa menyalin.

Tangkapan skrin yang disimpan masuk ke `~/Pictures/Screenshots` secara lalai, dengan nama seperti `screenshot-2026-08-13_14-22-05-firefox.png`. Tetapkan pemboleh ubah persekitaran `OMASNAP_SCREENSHOT_DIR` untuk menggunakan direktori lain. Lihat [Soalan Lazim](51-faq.md) untuk tempat meletakkan pemboleh ubah persekitaran. Omasnap mencipta direktori itu apabila ia menyimpan tangkapan pertama. Tetapkan `[output] autosave = false` dalam `~/.config/omasnap/omasnap.conf` untuk melumpuhkan penyimpanan automatik; tangkapan kemudian hanya disalin, dan dipaparkan dalam pratonton selama 7 saat yang boleh anda kekalkan pada skrin dengan butang pinnya atau `Ctrl + P`.

Daripada terminal, `omarchy screenshot` membuka tindanan yang sama, dan anda boleh memilih mod permulaannya: `omarchy capture screenshot region`, `windows`, `fullscreen`, atau `scroll`. Argumen kedua `copy` atau `save` menghantar tangkapan itu terus ke destinasi tersebut. Untuk mengedit sebelum output, gunakan `omarchy screenshot --editor=overlay` untuk editor skrin penuh atau `omarchy screenshot --editor=window` untuk tetingkap berasingan.

### Mengendalikan pemilih daripada papan kekunci

Semasa pilihan itu dipaparkan, anda langsung tidak perlu menggunakan tetikus:

| Kekunci | Fungsi |
| --- | -------- |
| `S` | Togol mod kawasan tatalan |
| `Super + Arrow keys` | Bergerak antara tetingkap dalam mod Window |
| `Return` | Rakam tetingkap yang disorot |
| `Ctrl + A` | Rakam keseluruhan monitor yang difokuskan |
| `R` | Pulihkan kawasan terakhir yang dilukis dalam sesi ini |
| `Esc` | Tutup Omasnap |

Ikatan ini hanya wujud semasa Omasnap dibuka, jadi ia tidak boleh berlanggar dengan apa-apa dalam konfigurasi anda sendiri.

## Rakaman skrin

`Alt + Print Screen` membuka _Trigger > Capture > Screenrecord_, yang bertanya apa yang anda mahu pada runut bunyi: tiada audio, audio desktop, desktop serta mikrofon, atau desktop serta mikrofon serta kamera web. Pilihan terakhir itu hanya muncul jika anda benar-benar mempunyai kamera yang dipasang. Pilih satu dan pemilih rakaman Omarchy membolehkan anda menyeret kawasan atau mengklik tetingkap atau monitor. Untuk melangkau menu dan merakam tanpa audio serta-merta, tekan `Super + Shift + Ctrl + Alt + C`.

Hasilnya ialah MP4 dalam `~/Videos`, bernama `screenrecording-2026-08-13_14-22-05.mp4`. Tetapkan `OMARCHY_SCREENRECORD_DIR` untuk mengubahnya, tetapi ambil perhatian bahawa tidak seperti direktori tangkapan skrin, direktori ini mesti sudah wujud, atau rakaman enggan bermula.

Rakaman berjalan pada gpu-screen-recorder, yang mengekod pada GPU pada 60fps dan berbalik kepada CPU jika terpaksa. Apa-apa yang lebih besar daripada 4K dirakam pada 4K, supaya fail itu boleh dimainkan di mana-mana. Pada GPU yang tidak disokongnya, seperti GPU Apple Silicon, Omarchy sebaliknya merakam dengan wf-recorder.

Semasa anda merakam, penunjuk kecil muncul di bar atas. Klik penunjuk itu untuk berhenti. Anda juga boleh berhenti dengan `Alt + Print Screen` sekali lagi, atau dengan entri _Stop Screenrecording_ di bawah _Trigger > Capture > Screenrecord_, yang hanya muncul semasa sesuatu benar-benar sedang dirakam.

Menghentikan rakaman membuat sedikit kemasan sebelum menyerahkan fail itu kepada anda: bingkai pertama dipangkas, dan jika ada audio, kenyaringannya diratakan (kepada -14 LUFS) dan bunyi pop pada permulaan sekali disenyapkan. Kemudian pemberitahuan muncul dengan lakaran kecil daripada rakaman itu. Pilih _Open_ untuk memainkan fail itu dalam Omaview, atau _Cut_ untuk memangkasnya dalam Omacut.

### Tindanan kamera web

Apabila anda merakam dengan kamera web, kamera itu muncul sebagai tetingkap potret tersemat dan terpangkas di sudut kanan bawah apa sahaja yang anda rakam. Jika ia berada di atas sesuatu yang anda perlukan, ubah saiznya dengan segera:

| Kekunci pintas | Fungsi |
| ------ | -------- |
| `Super + Alt + [` | Kecilkan tindanan kamera web |
| `Super + Alt + ]` | Besarkan tindanan kamera web |

Terdapat tiga saiz (kecil, sederhana, dan besar) dan kekunci pintas bergerak antara saiz-saiz itu. Sederhana ialah lalai. Saiz itu berkadar dengan rakaman, supaya kamera mengambil bahagian bingkai yang sama sama ada anda merakam monitor 1080p atau monitor 6K. Dan jika anda merakam kawasan dan bukannya keseluruhan paparan, tindanan itu berlabuh pada sudut kawasan itu dan bukannya sudut monitor, supaya ia kekal di dalam tangkapan.

Anda juga boleh memanggilnya terus dengan `omarchy capture webcam resize small`, atau `reset` untuk kembali kepada sederhana.

## Berkongsi skrin anda dalam panggilan

Apabila anda menekan butang kongsi dalam panggilan video, sama ada dalam Google Meet, Zoom, Teams, atau Slack dalam pelayar atau sebagai aplikasi web, Omarchy membuka pemilihnya sendiri dan bertanya apa yang patut dilihat oleh pihak satu lagi. Ia mengikut tema anda, dan memaparkan pratonton bagi setiap pilihan.

1. Mula berkongsi daripada panggilan itu, sama seperti yang anda lakukan pada mana-mana sistem lain.
2. Pilih apa yang hendak dikongsi: salah satu skrin anda (itulah tab yang dibuka oleh pemilih), satu tetingkap, atau kawasan yang anda seret keluar.
3. Klik pratonton itu. Satu klik sudah cukup.

Berhenti berkongsi daripada panggilan itu sendiri.

Pemilih yang sama muncul untuk mana-mana aplikasi lain yang meminta untuk merakam skrin anda.

## Teks, kod QR, dan warna

`Super + Ctrl + Print Screen` memilih kawasan dan meletakkan teks di dalamnya pada papan keratan. Itu dibincangkan dalam [pengekstrakan teks](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ melakukan helah yang sama untuk kod QR. Pilih kawasan yang mempunyai kod itu di dalamnya, dan nilai yang dinyahkod masuk ke papan keratan. Ia hanya mencari kod QR, bukan kod bar lain.

Nilai yang dinyahkod masuk ke papan keratan dan tidak ke tempat lain. Ia tidak dicetak, ia tidak ada dalam pemberitahuan, dan ia tidak kekal dalam [sejarah papan keratan](11-unified-clipboard-history.md#clipboard-history). Kod QR lazimnya membawa rahsia, seperti kod persediaan untuk pengesahan dua faktor, dan anda tidak mahu itu dalam log. Menampal masih berfungsi dengan baik.

`Super + Print Screen` (atau _Trigger > Capture > Color_) menukar kursor menjadi penitis mata. Klik apa sahaja pada skrin dan warna itu masuk ke papan keratan. Tekan kekunci pintas itu sekali lagi untuk berundur tanpa memilih.

## Mentranskod sebelum anda berkongsi

Rakaman skrin 4K atau HEIC mentah daripada telefon anda selalunya terlalu besar untuk dihantar begitu sahaja. `Super + Ctrl + .` (atau _Trigger > Transcode_) membetulkannya. Ia menawarkan pemilih fail kabur merentasi `~/Pictures` dan `~/Videos`, kemudian bertanya format dan saiz.

Gambar pergi ke jpg atau png pada tinggi, sederhana, atau rendah, yang mengehadkan lebar kepada 3160, 2160, dan 1080 piksel. Video pergi ke mp4 atau gif animasi pada 4k, 1080p, atau 720p. Fail yang ditukar ditulis di sebelah fail asal dengan resolusi dalam namanya (`demo-1080p.mp4`), dan laluan itu disalin ke papan keratan sebagai URI fail, supaya anda boleh menampalnya terus ke dalam aplikasi yang menerima jatuhan fail.

Ia juga berfungsi daripada terminal, jika anda sudah tahu apa yang anda mahu: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Terdapat juga `omarchy transcode ascii`, yang menukar imej menjadi seni ASCII. Yang itu kebanyakannya untuk [penjenamaan](42-branding.md).

## Menghantarnya ke suatu tempat

Sebaik sahaja anda mendapat fail itu, `Super + Ctrl + S` membuka menu Share dan menghantarnya ke peranti lain pada rangkaian anda melalui LocalSend. Lihat [LocalSend](20-guis.md#localsend) untuk itu.
