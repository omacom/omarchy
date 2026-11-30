# Bilah Atas

Jalur di sepanjang bagian atas layar Anda adalah bilah Omarchy. Ini bukan bilah status yang ditempel belakangan, melainkan bagian dari shell Omarchy, proses Quickshell tunggal yang berjalan lama dan juga menggambar menu, notifikasi, popup OSD, dan layar kunci. Itulah sebabnya temanya menyatu sempurna dengan semua hal lain dan panel bisa terbuka seketika alih-alih memunculkan aplikasi baru.

Itu juga satu-satunya bagian desktop yang selalu tampil di layar, jadi layak diketahui apa fungsi semua glif kecil itu.

## Apa saja yang ada di dalamnya secara default

Bilah ini memiliki tiga bagian. Di sebelah kiri ada logo Omarchy (peluncur menu) dan indikator workspace. Di tengah Anda mendapatkan indikator status, jam, Elsewhen (jam dunia), cuaca, dan lencana pembaruan Omarchy. Di sebelah kanan: baki sistem, tata letak keyboard (ketika lebih dari satu tata letak atau metode input dikonfigurasi), agents, bluetooth, jaringan, audio, tampilan, dan daya.

Beberapa di antaranya hanya muncul ketika ada sesuatu yang perlu disampaikan. Tata letak keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu tata letak atau metode input. Lencana pembaruan hanya muncul ketika ada pembaruan Omarchy yang menunggu.

## Mengklik di sana-sini

Hampir setiap widget melakukan sesuatu saat klik kiri, kanan, dan tengah, dan beberapa merespons guliran. Inilah bagian yang sering terlewat orang — tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / gulir |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Workspaces | Fokuskan workspace itu di monitor ini | — | Gulir: workspace berikutnya/sebelumnya |
| Jam | Popup kalender | Putar format label | Tengah: pemilih zona waktu |
| Jam dunia | Panel jam dunia | Segarkan | Tengah: segarkan |
| Cuaca | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · gulir: volume |
| Mikrofon | Bisukan mikrofon | — | Tengah: panel audio · gulir: volume input |
| Jaringan | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktif/nonaktifkan radio | — |
| Tampilan | Panel tampilan | — | Gulir: kecerahan |
| Daya | Panel daya | Aktif/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul album | Tengah: berikutnya · gulir: sebelumnya/berikutnya |
| Agents | Panel Agents | Luncurkan agent Anda | Tengah: segarkan penggunaan |
| Baki | Arahkan kursor untuk menampilkan laci | Klik kanan pada chevron untuk mengelola | — |
| Pembaruan Omarchy | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bilah Anda sejak awal. Widget media (MPRIS yang sedang diputar, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya bawaan tetapi nonaktif secara default — tambahkan jika Anda menginginkannya, seperti dijelaskan di bawah.

## Panel-panelnya

Mengklik ikon bilah membuka panel, yaitu popup yang sesungguhnya dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak perlu membidik glif 16 piksel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Aktif/nonaktifkan panel ke-n di bagian kanan |

Panel bukanlah sekadar tampilan informasi. Di situlah Anda benar-benar melakukan sesuatu:

- **Audio** memiliki slider volume master, pemilih perangkat output, dan mixer per aplikasi, jadi Anda bisa mengecilkan satu tab browser itu tanpa menyentuh yang lain.
- **Jaringan** memindai Wi-Fi, menunjukkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan hubungkan/putuskan dan tingkat baterai.
- **Daya** menunjukkan statistik baterai, membuat grafik tingkat baterai dan waktu menggunakan daya selama 24 jam terakhir (arahkan kursor ke suatu jam untuk melihat apa yang digunakannya) di samping waktu layar menyala Anda, membatasi pengisian daya untuk menghemat baterai, beralih profil daya (ia mengingat pilihan terpisah untuk baterai dan AC), dan mencetak beberapa info sistem.
- **Tampilan** membawa slider kecerahan, ukuran teks, preset penskalaan monitor, dan — ketika Anda memiliki lebih dari satu layar — kontrol per monitor. Lihat [monitor](33-monitors.md) untuk kisah yang lebih mendalam.
- **Jam** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **Jam dunia** menyimpan satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan katakan di mana Anda berada; pilih tempat di zona waktu lain dan jam sistem juga ikut berpindah ke sana, yang berguna saat Anda bepergian. Arahkan kursor ke sebuah kota dan klik tombol orang untuk mengatakan siapa yang tinggal di sana — nama biasa, atau handle GitHub `@` untuk membawa serta wajah mereka.

Setiap panel menerima keyboard maupun mouse: tombol panah untuk bergerak, Return untuk mengaktifkan, Tab untuk melangkah ke panel tetangga, dan Escape untuk menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewati baki karena baki tidak memiliki panelnya sendiri. Jadi nomornya cocok dengan ikon yang akan Anda tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bilah hanya setelah Anda menginstal layanan yang cocok dari **Install → Service**, dan keduanya layak diketahui karena fungsinya lebih dari sekadar melaporkan status.

Panel **Tailscale** menghubungkan dan memutuskan tailnet, beralih antar akun, dan memilih exit node (mesin Anda sendiri dan wilayah Mullvad sama-sama muncul di daftar itu). Panel ini juga menelusuri mesin-mesin Anda — dan dengan satu mesin terpilih, `s` mengirim file ke mesin itu melalui Taildrop, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim di setiap baris mesin, jika Anda lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** menangani login, menunjukkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya dari bilah lagi.

## Indikator

Gugusan kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang telah Anda aktifkan: jangan ganggu, lampu malam, [pengingat](09-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan saat sudo tanpa kata sandi aktif atau seseorang terhubung ke sesi jarak jauh. Mereka menyala saat mode aktif dan selain itu tidak mengganggu — arahkan kursor tepat di sampingnya, di tempat yang tidak aktif akan berada, untuk mengintipnya. Mengklik indikator akan mengaktifkan/menonaktifkan mode itu. Satu lagi hanya status: sesi jarak jauh menyala merah saat seseorang terhubung ke mesin ini melalui gliff.

Jika Anda lebih suka mereka selalu terlihat, atur `alwaysShow` menjadi `true` pada widget. Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda dapat memiliki lebih dari satu widget indikator, sehingga bagian yang berbeda dapat menampilkan subset yang berbeda.

## Mengatur ulang bilah

Bilah mengonfigurasi dirinya sendiri. Anda tidak perlu membuka file konfigurasi untuk memindahkan sesuatu.

Ambil bagian kosong bilah di sekitar tengah dan seret ke tepi layar lain, dan bilah akan berpindah ke sana — kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan diri (bilah vertikal beralih ke bentuk ringkas hanya-ikon). Klik-dan-tahan memulai seretan yang sama. Klik kiri dua kali pada ruang kosong yang sama untuk memutar latar belakang bilah dari bening ke seperti kaca ke buram. Dan seret widget apa pun untuk menyusun ulang atau melemparkannya ke bagian lain; widget lain akan bergeser untuk memberi ruang di tempat ia akan mendarat.

Bagian tengah bilah adalah sebuah kotak: apa pun yang ada di dalamnya tetap terpusat sebagai satu kelompok, dan widget di kedua sisinya menggantung di tepinya. Saat Anda menyeret widget, kotak ditampilkan sebagai garis luar, atau garis melintasi bilah saat kosong, dan Anda dapat menjatuhkannya ke dalamnya atau di sampingnya. Saat jatuhan akan mendarat di kotak, kotak akan membesar untuk menerima widget itu.

Widget yang Anda inginkan ada di sekitar tetapi tidak selalu terlihat dapat masuk ke laci baki: seret ke baki, dan laci akan terbuka untuk menerimanya. Ia berada di sana setelah ikon aplikasi, muncul setiap kali laci muncul, dan tetap membuka lacinya saat panelnya terbuka. Seret kembali keluar ke bilah untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, **Appearance → Menu Bar** memiliki posisi, dan **Bar Background** memilih cara bilah digambar: **Opaque Bar**, **Glassy Bar** (tembus pandang, dengan yang di belakangnya diburamkan), atau **Clear Bar**.

Hal yang sama memiliki perintah, yang merupakan yang Anda inginkan untuk pengaturan [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambah atau menghapus widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang diketahui shell beserta id-nya, lalu:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Menyembunyikan bilah

`Super + Shift + Space` mengaktifkan/menonaktifkan bilah tanpa mematikan shell — panel dan hotkey tetap berfungsi, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah **Appearance → Menu Bar → Hide Bar**.

## File konfigurasi

Semua disimpan di `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Berikut versi yang dipangkas:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Setiap widget adalah satu entri di salah satu dari lima array layout, dan pengaturannya berada sebaris pada entri itu — tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang dirotasi klik kanan), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bilah: semua yang ada di dalamnya terpusat di layar sebagai satu kelompok. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, begitulah jam tetap tepat di tengah bahkan saat cuaca dan lencana pembaruan datang dan pergi. Letakkan lebih dari satu widget di `center` dan mereka terpusat bersama; biarkan kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bilah.

Satu aturan yang layak diinternalisasi: **setelah Anda memiliki `shell.json` sendiri, file itulah yang kanonis**. Hingga Anda menyesuaikan apa pun, shell membaca file default Omarchy. Begitu Anda menyeret widget, menjalankan `omarchy bar`, atau mengedit file sendiri, Anda pemiliknya — tidak ada penggabungan mendalam, jadi widget default baru di rilis Omarchy mendatang tidak akan muncul di bilah Anda secara otomatis. `omarchy bar defaults` mengembalikan layout bawaan kapan pun Anda ingin mulai dari awal.

File yang sama juga menyimpan waktu idle Anda di tingkat atas, di luar kunci `bar`: `idle.screensaver` dan `idle.lock`, keduanya dalam detik sejak Anda menjadi idle. Jadi screensaver default aktif pada 150 detik dan kunci pada 300.
