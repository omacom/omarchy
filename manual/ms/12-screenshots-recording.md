# Tangkapan Skrin & Rakaman

Semua yang anda boleh ambil dari skrin bergantung pada kekunci Print Screen. Satu kekunci sahaja mengambil gambar, dan pengubah suai mengambil rakaman, warna, atau teks di dalam sesebuah rantau. Jika papan kekunci anda langsung tiada kekunci Print Screen, `Super + Ctrl + Alt + C` mengambil tangkapan skrin yang sama, dan `Super + Ctrl + C` membuka keseluruhan set sebagai menu.

| Kekunci pintas | Fungsi |
| ------ | -------- |
| `Print Screen` | Tangkapan skrin |
| `Super + Ctrl + Alt + C` | Tangkapan skrin |
| `Alt + Print Screen` | Rakaman skrin (atau hentikan yang sedang berjalan) |
| `Super + Shift + Ctrl + Alt + C` | Rakaman skrin tanpa audio, melangkau menu (tekan sekali lagi untuk berhenti) |
| `Super + Print Screen` | Pemilih warna |
| `Super + Ctrl + Print Screen` | Ekstrak teks daripada rantau |
| `Super + Ctrl + C` | Menu tangkapan |
| `Super + Ctrl + .` | Transkod gambar atau video |

## Tangkapan Skrin

Tekan `Print Screen` (atau `Super + Ctrl + Alt + C`) dan Omasnap menangkap monitor yang difokuskan sebelum hamparannya muncul, jadi tiada apa-apa beralih di bawah anda semasa anda menyasar. Seret rantau bentuk bebas, klik tetingkap untuk menangkapnya, atau klik ruang kosong untuk menangkap keseluruhan monitor. Tekan `S` sebelum melukis untuk menangkap rantau tatalan. Berubah fikiran? Tekan kekunci yang sama sekali lagi untuk menutup Omasnap.

Selepas anda memilih kawasan, Omasnap menyimpan tangkapan, menyalinnya ke papan klip, dan menunjukkan pemberitahuan dengan lakaran kecilnya, seperti rakaman skrin yang disimpan. Pilih Open untuk melihat tangkapan yang disimpan dalam pemapar imej anda, atau Edit untuk menganotasinya.

Editor anotasi boleh melukis anak panah, garis, bentuk, sorotan, penanda bernombor, teks, dan redaksi selamat; memangkas atau memotong keluar sebahagian imej; meng-OCR teksnya; dan menambah latar. Dalam editor, tekan `Enter` untuk menyalin dan menyimpan PNG yang siap, `Ctrl + C` untuk menyalinnya tanpa menyimpan, atau `Ctrl + S` untuk menyimpannya tanpa menyalin.

Tangkapan skrin yang disimpan mendarat di `~/Pictures/Screenshots` secara lalai, dengan nama seperti `screenshot-2026-08-13_14-22-05-firefox.png`. Tetapkan `OMASNAP_SCREENSHOT_DIR` untuk menggunakan direktori lain — lihat [FAQ](46-faq.md) untuk tempat meletakkan pemboleh ubah persekitaran sesi. Omasnap mencipta direktori itu apabila ia menyimpan tangkapan pertama. Tetapkan `[output] autosave = false` dalam `~/.config/omasnap/omasnap.conf` untuk melumpuhkan penyimpanan automatik; tangkapan kemudian hanya disalin, dan ditunjukkan dalam pratonton selama 7 saat yang boleh anda kekalkan pada skrin dengan butang pinnya atau `Ctrl + P`.

Dari terminal, `omarchy screenshot` membuka hamparan yang sama, dan anda boleh memilih mod permulaannya: `omarchy capture screenshot region`, `windows`, `fullscreen`, atau `scroll`. Argumen kedua `copy` atau `save` menghantar tangkapan terus ke destinasi itu. Untuk menyunting sebelum output, gunakan `omarchy screenshot --editor=overlay` untuk editor skrin penuh atau `omarchy screenshot --editor=window` untuk tetingkap berasingan.

### Mengendalikan pemilih dari papan kekunci

Semasa pilihan dipaparkan, anda langsung tidak perlu menggunakan tetikus:

| Kekunci | Fungsi |
| --- | -------- |
| `S` | Togol mod rantau tatalan |
| `Super + Arrow keys` | Bergerak antara tetingkap dalam mod Tetingkap |
| `Return` | Tangkap tetingkap yang disorot |
| `Ctrl + A` | Tangkap keseluruhan monitor yang difokuskan |
| `R` | Pulihkan rantau terakhir yang dilukis dalam sesi ini |
| `Esc` | Tutup Omasnap |

Ikatan ini hanya wujud semasa Omasnap terbuka, jadi ia tidak boleh bertembung dengan apa-apa dalam konfigurasi anda sendiri.

## Rakaman skrin

`Alt + Print Screen` membuka _Trigger > Capture > Screenrecord_, yang bertanya apa yang anda mahu pada runut bunyi: tiada audio, audio desktop, desktop ditambah mikrofon, atau desktop ditambah mikrofon ditambah webcam. Pilihan terakhir itu hanya muncul jika anda benar-benar mempunyai kamera yang dipasang. Pilih satu dan pemilih rakaman Omarchy membolehkan anda menyeret rantau atau mengklik tetingkap atau monitor. Untuk melangkau menu dan merakam tanpa audio serta-merta, tekan `Super + Shift + Ctrl + Alt + C`.

Rakaman berjalan pada gpu-screen-recorder, yang mengekod pada GPU pada 60fps dan berundur kepada CPU jika terpaksa. Apa-apa yang lebih besar daripada 4K dirakam pada 4K, jadi fail itu boleh dimainkan di mana-mana. Pada GPU yang tidak disokongnya, seperti Apple Silicon, Omarchy merakam dengan wf-recorder pula. Hasilnya ialah MP4 dalam `~/Videos`, dinamakan `screenrecording-2026-08-13_14-22-05.mp4`. Tetapkan `OMARCHY_SCREENRECORD_DIR` untuk menukarnya — tetapi ambil perhatian bahawa tidak seperti direktori tangkapan skrin, direktori ini mesti sudah wujud, atau rakaman enggan bermula.

Semasa anda merakam, penunjuk kecil muncul di bar. Klik untuk berhenti. Anda juga boleh berhenti dengan `Alt + Print Screen` sekali lagi, atau dengan entri _Stop Screenrecording_ di bawah _Trigger > Capture > Screenrecord_, yang hanya muncul semasa sesuatu benar-benar sedang dirakam.

Menghentikan membuat sedikit kemasan sebelum menyerahkan fail kepada anda: bingkai pertama dipangkas, dan jika ada audio ia dinormalkan kepada -14 LUFS dengan bunyi pop tangkapan PipeWire pada permulaan sekali disenyapkan. Kemudian pemberitahuan muncul dengan lakaran kecil daripada rakaman. Pilih _Open_ untuk memainkan fail dalam Omaview, atau _Cut_ untuk memangkasnya dalam Omacut.

### Hamparan webcam

Apabila anda merakam dengan webcam, kamera muncul sebagai tetingkap potret yang disemat dan dipangkas di penjuru kanan bawah apa sahaja yang anda rakam. Jika ia berada di atas sesuatu yang anda perlukan, ubah saiznya dengan segera:

| Kekunci pintas | Fungsi |
| ------ | -------- |
| `Super + Alt + [` | Jadikan hamparan webcam lebih kecil |
| `Super + Alt + ]` | Jadikan hamparan webcam lebih besar |

Ada tiga saiz — kecil, sederhana, dan besar — dan kekunci pintas melangkah antaranya. Sederhana ialah lalai. Ia berkadar dengan rakaman, jadi kamera mengambil bahagian bingkai yang sama sama ada anda merakam monitor 1080p atau 6K. Dan jika anda merakam rantau dan bukannya keseluruhan paparan, hamparan itu berlabuh pada penjuru rantau itu dan bukannya monitor, jadi ia kekal di dalam tangkapan.

Anda juga boleh memanggilnya terus dengan `omarchy-capture-webcam-resize small`, atau `reset` untuk kembali kepada sederhana.

## Teks, kod QR, dan warna

`Super + Ctrl + Print Screen` memilih rantau dan meng-OCR-nya ke papan klip. Itu dibincangkan dengan betul dalam [Pengekstrakan Teks & Diktasi](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ melakukan helah yang sama untuk kod QR. Pilih rantau yang mengandungi kod itu, dan nilai yang dinyahkod pergi ke papan klip. Ia hanya mencari kod QR — kandungan skrin yang padat mempunyai tabiat positif palsu sebagai kod bar jika sebaliknya. Perlu diketahui: nilai yang dinyahkod pergi ke papan klip dan tidak ke tempat lain. Ia tidak dicetak, ia tidak ada dalam pemberitahuan, dan ia ditandakan sensitif supaya ia tidak kekal lama dalam [sejarah papan klip](08-unified-clipboard-history.md). Kod QR lazimnya membawa rahsia — URI `otpauth://` di sebalik kod persediaan 2FA, sebagai satu contoh — dan anda tidak mahu itu dalam log. Menampal masih berfungsi dengan baik.

`Super + Print Screen` (atau _Trigger > Capture > Color_) menukar kursor menjadi penitis mata. Klik apa sahaja pada skrin dan warna itu mendarat pada papan klip. Tekan kekunci pintas sekali lagi untuk keluar tanpa memilih.

## Mentranskod sebelum anda berkongsi

Rakaman skrin 4K atau HEIC mentah dari telefon anda selalunya terlalu besar untuk dihantar begitu sahaja. `Super + Ctrl + .` (atau _Trigger > Transcode_) membetulkannya. Ia menawarkan pemilih fail kabur kepada anda merentasi `~/Pictures` dan `~/Videos`, kemudian meminta format dan saiz.

Gambar pergi ke jpg atau png pada tinggi, sederhana, atau rendah, yang mengehadkan lebar kepada 3160, 2160, dan 1080 piksel. Video pergi ke mp4 atau gif beranimasi pada 4k, 1080p, atau 720p. Fail yang ditukar ditulis di sebelah yang asal dengan resolusi dalam nama — `demo-1080p.mp4` — dan laluan disalin ke papan klip sebagai URI fail, jadi anda boleh menampalnya terus ke dalam aplikasi yang menerima jatuhan fail.

Ia juga berfungsi dari terminal, jika anda sudah tahu apa yang anda mahu: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ada juga `omarchy transcode ascii`, yang menukar imej menjadi seni ASCII — yang itu kebanyakannya untuk [penjenamaan](41-branding.md).

## Menghantarnya ke suatu tempat

Sebaik sahaja anda mendapat fail itu, `Super + Ctrl + S` membuka menu Share dan menghantarnya ke peranti lain pada rangkaian anda melalui LocalSend. Lihat [GUI](22-guis.md) untuk itu.
