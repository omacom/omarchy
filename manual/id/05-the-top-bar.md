# Bilah Atas

Garis di sepanjang bagian atas layar Anda adalah bilah Omarchy. Ini bukan bilah status yang ditempel begitu saja, melainkan bagian dari shell Omarchy, proses Quickshell tunggal yang berjalan lama dan juga menggambar menu, notifikasi, popup OSD, dan layar kunci. Itulah sebabnya temanya selaras sempurna dengan semua hal lainnya dan mengapa sebuah panel terbuka seketika alih-alih memunculkan aplikasi baru.

Ini juga satu-satunya bagian desktop yang selalu ada di layar, jadi layak untuk mengetahui apa fungsi semua glif kecil itu.

## Apa saja yang ada di dalamnya secara default

Bilah ini memiliki tiga bagian. Di sebelah kiri ada logo Omarchy (peluncur menu) dan indikator workspace. Di tengah Anda mendapatkan indikator status, jam, Elsewhen (jam dunia), cuaca, dan lencana pembaruan Omarchy. Di sebelah kanan: system tray, tata letak keyboard (ketika lebih dari satu tata letak atau metode input dikonfigurasi), agents, bluetooth, audio, network, display, dan power.

Beberapa di antaranya hanya muncul ketika mereka punya sesuatu untuk disampaikan. Tata letak keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu tata letak atau metode input. Lencana pembaruan hanya muncul ketika ada pembaruan Omarchy yang menunggu. Dua widget lagi berada di sebelah kanan dan hanya muncul ketika berlaku: widget kamera selagi webcam Anda sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya, dan widget Shure MV7+ selagi mikrofon itu terhubung.

## Mengklik di sana-sini

Hampir setiap widget melakukan sesuatu pada klik kiri, kanan, dan tengah, dan beberapa merespons guliran. Ini bagian yang sering dilewatkan orang — tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / gulir |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Workspaces | Fokuskan workspace itu pada monitor ini | — | Gulir: workspace berikutnya/sebelumnya |
| Clock | Popup kalender | Siklus format label | Tengah: pemilih zona waktu |
| World clock | Panel jam dunia | Segarkan | Tengah: segarkan |
| Weather | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · gulir: volume |
| Microphone | Bisukan mikrofon | — | Tengah: panel audio · gulir: volume input |
| Network | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktif/nonaktifkan radio | — |
| Display | Panel tampilan | — | Gulir: kecerahan |
| Power | Panel daya | Aktif/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul album | Tengah: berikutnya · gulir: sebelumnya/berikutnya |
| Agents | Panel Agents | Luncurkan agent Anda | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk menampilkan laci | Klik kanan pada chevron untuk mengelola | — |
| Omarchy update | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bilah Anda sejak awal. Widget media (MPRIS yang sedang diputar, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya sudah terpasang tetapi nonaktif secara default — tambahkan jika Anda menginginkannya, seperti dijelaskan di bawah ini.

## Panel-panelnya

Mengklik ikon bilah membuka sebuah panel, yang merupakan popup sungguhan dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak perlu membidik glif 16 piksel:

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

Panel-panel itu bukan sekadar tampilan informasi. Di situlah Anda benar-benar melakukan halnya:

- **Audio** memiliki slider volume utama, pemilih perangkat output, dan mixer per aplikasi, jadi Anda bisa mengecilkan satu tab browser itu tanpa menyentuh yang lainnya.
- **Network** memindai Wi-Fi, menunjukkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan hubungkan/putuskan dan level baterai.
- **Power** menunjukkan muatan, ukuran, dan kesehatan baterai Anda, membuat grafik level baterai 24 jam terakhir dan waktu terhubung ke daya (arahkan kursor ke satu jam untuk melihat apa yang digunakannya) di samping waktu layar menyala Anda, menunjukkan berapa banyak baterai yang digunakan tidur terakhir, membatasi pengisian daya untuk menghemat baterai (dengan pengisian satu kali hingga 100% untuk saat Anda bepergian), dan beralih profil daya (ia mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menampilkan satu tampilan pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Dengan lebih dari satu layar, peta di bawah menampilkan semuanya pada ukuran relatifnya: seret satu di samping yang lain untuk mengaturnya, klik kanan satu untuk memutarnya, atau alihkan seluruh penataan antara Extend dan Mirror. Lihat [monitor](33-monitors.md) untuk cerita yang lebih mendalam.
- **Clock** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menyimpan satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota-kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik dan beritahu di mana Anda berada; pilih tempat di zona waktu lain dan jam sistem juga ikut pindah ke sana, yang berguna saat Anda bepergian. Arahkan kursor ke sebuah kota dan klik tombol orang untuk memberi tahu siapa yang tinggal di sana — nama biasa, atau handle GitHub `@` untuk membawa serta wajah mereka.

Setiap panel menerima keyboard maupun mouse: tombol panah bergerak, Return mengaktifkan, Tab melangkah ke panel sebelah, dan Escape menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewatkan tray karena tray tidak memiliki panelnya sendiri. Jadi angkanya cocok dengan ikon yang akan Anda tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bilah hanya setelah Anda menginstal layanan yang cocok dari **Install → Service**, dan keduanya layak diketahui karena mereka melakukan lebih dari sekadar melaporkan status.

Panel **Tailscale** menghubungkan dan memutuskan tailnet, beralih antar akun, dan memilih exit node (mesin Anda sendiri dan wilayah Mullvad sama-sama muncul dalam daftar itu). Panel ini juga menelusuri mesin-mesin Anda — dan dengan satu mesin terpilih, `s` mengirim file kepadanya melalui Taildrop, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim pada setiap baris mesin, jika Anda lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** menangani login, menunjukkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya dari bilah lagi.

## Indikator

Kelompok kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang telah Anda aktifkan: jangan ganggu, lampu malam, [pengingat](09-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan merah selagi sudo tanpa kata sandi atau [login tanpa kata sandi](48-security.md#passwordless-login) aktif. Mereka menyala ketika mode aktif dan jika tidak, tetap tidak menghalangi — arahkan kursor tepat di sampingnya, di tempat yang tidak aktif akan berada, untuk mengintip yang tidak aktif itu. Mengklik sebuah indikator mengaktifkan/menonaktifkan mode itu. Satu lagi hanya status: sesi jarak jauh menyala merah selagi seseorang terhubung ke mesin ini melalui gliff.

Jika Anda lebih suka mereka selalu terlihat, setel `alwaysShow` ke `true` pada widget. Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda dapat memiliki lebih dari satu widget indikator, jadi bagian yang berbeda dapat menunjukkan subset yang berbeda.

## Menata Ulang Bilah

Bilah mengonfigurasi dirinya sendiri. Anda tidak perlu membuka file konfigurasi untuk memindahkan sesuatu.

Pegang bagian kosong bilah di sekitar tengah dan seret ke tepi layar lain, dan bilah pindah ke sana — kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget beradaptasi (bilah vertikal beralih ke bentuk ringkas hanya-ikon). Klik-dan-tahan memulai seretan yang sama. Klik dua kali kiri pada ruang kosong yang sama untuk mengsiklus latar belakang bilah dari jernih ke kaca ke buram. Dan seret widget apa pun untuk menata ulangnya atau melemparkannya ke bagian lain; widget lainnya bergeser untuk memberi ruang di tempat ia akan mendarat.

Bagian tengah bilah adalah sebuah kotak: apa pun yang ada di dalamnya tetap terpusat sebagai satu kelompok, dan widget di kedua sisinya menggantung dari tepinya. Selagi Anda menyeret widget, kotak tampil sebagai garis luar, atau garis melintasi bilah ketika kosong, dan Anda dapat menjatuhkannya ke dalamnya atau di sampingnya. Ketika jatuhan akan mendarat di kotak, kotak membesar untuk menerima widget itu.

Widget yang Anda inginkan tetap ada tetapi tidak selalu terlihat dapat masuk ke laci tray: seret ke tray, dan laci terbuka untuk menerimanya. Ia berada di sana setelah ikon aplikasi, muncul setiap kali laci muncul, dan menjaga lacinya tetap terbuka selagi panelnya terbuka. Seret kembali keluar ke bilah untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, **Appearance → Menu Bar** memiliki posisinya, dan **Bar Background** memilih bagaimana bilah digambar: **Opaque Bar**, **Glassy Bar** (tembus pandang, dengan apa yang ada di belakangnya dikaburkan), atau **Clear Bar**.

Hal yang sama memiliki perintah, yang merupakan yang Anda inginkan untuk penataan [dotfiles](31-dotfiles.md):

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

## Menyembunyikan Bilah

`Super + Shift + Space` mengaktifkan/menonaktifkan bilah tanpa mematikan shell — panel dan hotkey tetap berfungsi, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah **Appearance → Menu Bar → Hide Bar**.

## File Konfigurasi

Semua itu disimpan di `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Berikut versi yang dipangkas:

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

Setiap widget adalah satu entri dalam salah satu dari lima array tata letak, dan pengaturannya berada sebaris pada entri itu — tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang disiklus oleh klik kanan), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bilah: semua yang ada di dalamnya terpusat di layar sebagai satu kelompok. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, yang merupakan cara jam tetap tepat di tengah bahkan ketika cuaca dan lencana pembaruan datang dan pergi. Letakkan lebih dari satu widget di `center` dan mereka terpusat bersama; biarkan kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bilah.

Satu aturan yang layak diinternalisasi: **setelah Anda memiliki `shell.json` Anda sendiri, file itu kanonis**. Hingga Anda menyesuaikan apa pun, shell membaca file default Omarchy. Begitu Anda menyeret widget, menjalankan `omarchy bar`, atau mengedit file sendiri, Anda memilikinya — tidak ada penggabungan mendalam, jadi widget default baru dalam rilis Omarchy mendatang tidak akan muncul di bilah Anda secara otomatis. `omarchy bar defaults` mengembalikan tata letak bawaan kapan pun Anda menginginkan awal yang bersih.

File yang sama juga menyimpan waktu idle Anda di level atas, di luar kunci `bar`: `idle.screensaver` dan `idle.lock`, keduanya dalam detik sejak Anda idle. Jadi screensaver default aktif pada 150 detik dan kunci pada 300.
