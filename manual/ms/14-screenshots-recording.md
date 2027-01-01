# Tangkapan Skrin & Rakaman

Semua yang boleh anda tangkap dari skrin bergantung pada kekunci `Print Screen`. Satu kekunci sahaja mengambil gambar, dan pengubahnya mengambil rakaman, warna, atau teks di dalam sesebuah kawasan. Jika papan kekunci anda langsung tiada kekunci `Print Screen`, `Super + Ctrl + Alt + C` mengambil tangkapan skrin yang sama, dan `Super + Ctrl + C` membuka keseluruhan set itu sebagai menu.

| Kekunci pintas | Fungsi |
| ------ | -------- |
| `Print Screen` | Tangkapan skrin |
| `Super + Ctrl + Alt + C` | Tangkapan skrin |
| `Alt + Print Screen` | Rakaman skrin (atau hentikan rakaman yang sedang berjalan) |
| `Super + Shift + Ctrl + Alt + C` | Rakaman skrin tanpa audio, langkau menu (tekan lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstrak teks dari kawasan |
| `Super + Ctrl + C` | Menu tangkapan |
| `Super + Ctrl + .` | Transkod gambar atau video |

## Tangkapan skrin

Tekan `Print Screen` (atau `Super + Ctrl + Alt + C`) dan Omasnap, alat tangkapan skrin Omarchy, menangkap monitor yang difokuskan sebelum lapisannya muncul, jadi tiada apa-apa beralih di bawah anda semasa anda menyasar. Seret kawasan bebas, klik tetingkap untuk menangkapnya, atau klik ruang kosong untuk menangkap keseluruhan monitor. Tekan `S` sebelum melukis untuk menangkap kawasan tatalan. Berubah fikiran? Tekan kekunci yang sama sekali lagi untuk menutup Omasnap.

Selepas anda memilih sesebuah kawasan, Omasnap menyimpan tangkapan itu, menyalinnya ke papan keratan, dan menunjukkan pemberitahuan dengan lakaran kecilnya, seperti yang dilakukan oleh rakaman skrin yang disimpan. Pilih Open untuk melihat tangkapan yang disimpan dalam pemapar imej anda, atau Edit untuk menganotasinya.

Editor anotasi boleh melukis anak panah, garis, bentuk, serlahan, penanda bernombor, teks, dan redaksi selamat. Ia juga boleh memangkas atau memotong sebahagian imej, mengekstrak teksnya, dan menambah latar. Dalam editor, tekan `Return` untuk menyalin dan menyimpan PNG yang siap, `Ctrl + C` untuk menyalinnya tanpa menyimpan, atau `Ctrl + S` untuk menyimpannya tanpa menyalin.

Tangkapan skrin yang disimpan masuk ke `~/Pictures/Screenshots` secara lalai, dengan nama seperti `screenshot-2026-08-13_14-22-05-firefox.png`. Tetapkan pemboleh ubah persekitaran `OMASNAP_SCREENSHOT_DIR` untuk menggunakan direktori lain. Lihat [Soalan Lazim](51-faq.md) untuk tempat meletakkan pemboleh ubah persekitaran. Omasnap mencipta direktori itu apabila ia menyimpan tangkapan pertama. Tetapkan `[output] autosave = false` dalam `~/.config/omasnap/omasnap.conf` untuk melumpuhkan penyimpanan automatik; tangkapan kemudian hanya disalin, dan ditunjukkan dalam pratonton selama 7 saat yang boleh anda kekalkan pada skrin dengan butang pinnya atau `Ctrl + P`.

Dari terminal, `omarchy screenshot` membuka lapisan yang sama, dan anda boleh memilih mod permulaannya: `omarchy capture screenshot region`, `windows`, `fullscreen`, atau `scroll`. Argumen kedua `copy` atau `save` menghantar tangkapan itu terus ke destinasi tersebut. Untuk mengedit sebelum output, gunakan `omarchy screenshot --editor=overlay` untuk editor skrin penuh atau `omarchy screenshot --editor=window` untuk tetingkap berasingan.

### Mengawal pemilih dari papan kekunci

Semasa pilihan itu dipaparkan, anda langsung tidak perlu menggunakan tetikus:

| Kekunci | Fungsi |
| --- | -------- |
| `S` | Togol mod kawasan tatalan |
| `Super + Arrow keys` | Bergerak antara tetingkap dalam mod Window |
| `Return` | Tangkap tetingkap yang diserlahkan |
| `Ctrl + A` | Tangkap monitor penuh yang difokuskan |
| `R` | Pulihkan kawasan terakhir yang dilukis dalam sesi ini |
| `Esc` | Tutup Omasnap |

Ikatan ini hanya wujud semasa Omasnap dibuka, jadi ia tidak boleh bertembung dengan apa-apa dalam konfigurasi anda sendiri.

## Rakaman skrin

`Alt + Print Screen` membuka _Trigger > Capture > Screenrecord_, yang bertanya apa yang anda mahu pada runut bunyi: tiada audio, audio desktop, desktop campur mikrofon, atau desktop campur mikrofon campur kamera web. Pilihan terakhir itu hanya muncul jika anda benar-benar mempunyai kamera yang disambungkan. Pilih satu dan pemilih rakaman Omarchy membolehkan anda menyeret kawasan atau mengklik tetingkap atau monitor. Untuk melangkau menu dan merakam tanpa audio serta-merta, tekan `Super + Shift + Ctrl + Alt + C`.

Hasilnya ialah MP4 dalam `~/Videos`, dinamakan `screenrecording-2026-08-13_14-22-05.mp4`. Tetapkan `OMARCHY_SCREENRECORD_DIR` untuk menukarnya, tetapi ambil perhatian bahawa tidak seperti direktori tangkapan skrin, direktori ini mesti sudah wujud, atau rakaman enggan bermula.

Rakaman berjalan pada gpu-screen-recorder, yang mengekod pada GPU pada 60fps dan berbalik kepada CPU jika terpaksa. Apa-apa yang lebih besar daripada 4K dirakam pada 4K, supaya fail itu boleh dimainkan di mana-mana. Pada GPU yang tidak disokongnya, seperti Apple Silicon, Omarchy merakam dengan wf-recorder sebaliknya.

Semasa anda merakam, penunjuk kecil muncul dalam bar atas. Klik padanya untuk berhenti. Anda juga boleh berhenti dengan `Alt + Print Screen` sekali lagi, atau dengan entri _Stop Screenrecording_ di bawah _Trigger > Capture > Screenrecord_, yang hanya muncul semasa sesuatu benar-benar sedang dirakam.

Berhenti membuat sedikit kemasan sebelum menyerahkan fail itu kepada anda: bingkai pertama dipotong, dan jika ada audio, kenyaringannya diratakan (kepada -14 LUFS) dan bunyi pop pada permulaan sekali disenyapkan. Kemudian pemberitahuan muncul dengan lakaran kecil dari rakaman itu. Pilih _Open_ untuk memainkan fail itu dalam Omaview, atau _Cut_ untuk memotongnya dalam Omacut.

### Kekunci pintas yang kelihatan

Membuat siaran skrin? Hidupkan _Trigger > Toggle > Visible Hotkeys On_ (atau jalankan `omarchy toggle visible-hotkeys`), dan setiap kekunci pintas yang anda tekan muncul pada skrin sebagai sebaris kekunci. Hanya gabungan dengan `Super`, `Ctrl` atau `Alt` ditunjukkan, tidak pernah apa yang anda taip, jadi kata laluan tidak akan masuk ke dalam rakaman. _Visible Hotkeys Off_ di tempat yang sama mematikannya semula.

### Lapisan kamera web

Apabila anda merakam dengan kamera web, kamera itu muncul sebagai tetingkap potret tersemat dan terpangkas di sudut kanan bawah apa sahaja yang anda rakam. Jika ia berada di atas sesuatu yang anda perlukan, ubah saiznya dengan segera:

| Kekunci pintas | Fungsi |
| ------ | -------- |
| `Super + Alt + [` | Kecilkan lapisan kamera web |
| `Super + Alt + ]` | Besarkan lapisan kamera web |

Ada tiga saiz (kecil, sederhana, dan besar) dan kekunci pintas melangkah antaranya. Sederhana ialah lalai. Ia berkadar dengan rakaman, jadi kamera mengambil bahagian bingkai yang sama sama ada anda merakam monitor 1080p atau monitor 6K. Dan jika anda merakam kawasan dan bukannya keseluruhan paparan, lapisan itu berlabuh pada sudut kawasan itu dan bukannya sudut monitor, jadi ia kekal di dalam tangkapan.

Anda juga boleh memanggilnya terus dengan `omarchy capture webcam resize small`, atau `reset` untuk kembali kepada sederhana.

## Berkongsi skrin anda dalam panggilan

Apabila anda menekan butang kongsi dalam panggilan video, sama ada dalam Google Meet, Zoom, Teams, atau Slack dalam pelayar atau sebagai aplikasi web, Omarchy membuka pemilihnya sendiri dan bertanya apa yang patut dilihat oleh pihak sebelah sana. Ia mengikut tema anda, dan menunjukkan pratonton setiap pilihan.

1. Mula berkongsi dari panggilan itu, dengan cara yang sama seperti yang anda lakukan pada mana-mana sistem lain.
2. Pilih apa yang hendak dikongsi: salah satu skrin anda (itulah tab yang dibuka oleh pemilih), satu tetingkap, atau kawasan yang anda seret keluar.
3. Klik pratonton. Satu klik sudah cukup.

Berhenti berkongsi dari panggilan itu sendiri.

Pemilih yang sama muncul untuk mana-mana aplikasi lain yang meminta untuk menangkap skrin anda.

## Teks, kod QR, dan warna

`Super + Ctrl + Print Screen` memilih kawasan dan meletakkan teks di dalamnya pada papan keratan. Itu dibincangkan dalam [pengekstrakan teks](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ melakukan helah yang sama untuk kod QR. Pilih kawasan yang ada kod di dalamnya, dan nilai yang dinyahkod masuk ke papan keratan. Ia hanya mencari kod QR, bukan kod bar lain.

Nilai yang dinyahkod masuk ke papan keratan dan tidak ke tempat lain. Ia tidak dicetak, ia tidak ada dalam pemberitahuan, dan ia tidak kekal dalam [sejarah papan keratan](11-unified-clipboard-history.md#clipboard-history). Kod QR lazimnya membawa rahsia, seperti kod persediaan untuk pengesahan dua faktor, dan anda tidak mahu itu dalam log. Menampal masih berfungsi dengan baik.

`Super + Print Screen` (atau _Trigger > Capture > Color_) menukar kursor menjadi penitis mata. Klik apa sahaja pada skrin dan warna itu masuk ke papan keratan. Tekan kekunci pintas itu sekali lagi untuk berundur tanpa memilih.

## Mentranskod sebelum anda berkongsi

Rakaman skrin 4K atau HEIC mentah dari telefon anda selalunya terlalu besar untuk dihantar begitu sahaja. `Super + Ctrl + .` (atau _Trigger > Transcode_) membetulkannya. Ia menawarkan pemilih fail kabur kepada anda merentasi `~/Pictures` dan `~/Videos`, kemudian bertanya format dan saiz.

Gambar pergi ke jpg atau png pada tinggi, sederhana, atau rendah, yang mengehadkan lebar kepada 3160, 2160, dan 1080 piksel. Video pergi ke mp4 atau gif beranimasi pada 4k, 1080p, atau 720p. Fail yang ditukar ditulis di sebelah fail asal dengan resolusi dalam namanya (`demo-1080p.mp4`), dan laluan itu disalin ke papan keratan sebagai URI fail, jadi anda boleh menampalnya terus ke dalam aplikasi yang menerima jatuhan fail.

Ia juga berfungsi dari terminal, jika anda sudah tahu apa yang anda mahu: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ada juga `omarchy transcode ascii`, yang menukar imej menjadi seni ASCII. Yang itu kebanyakannya untuk [penjenamaan](42-branding.md).

### Penskalaan naik dan transkripsi

Dua lagi perintah menggunakan [model setempat](32-ai.md#local-models), jadi tiada apa-apa meninggalkan mesin anda:

- `omarchy media upscale photo.png --5k` membesarkan gambar, dan menyimpannya di sebelah fail asal. Sediakan model terlebih dahulu dengan `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` mencetak apa yang dikatakan dalam rakaman atau video, dan `omarchy media transcribe talk.mp4 -o talk.srt` membuat sari kata. Sediakan model terlebih dahulu dengan `omarchy models use best voice`.

## Menghantarnya ke suatu tempat

Sebaik sahaja anda mendapat fail itu, `Super + Ctrl + S` membuka menu Share dan menghantarnya kepada peranti lain pada rangkaian anda melalui LocalSend. Lihat [LocalSend](20-guis.md#localsend) untuk itu.
