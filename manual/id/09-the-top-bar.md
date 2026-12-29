# Bar Atas

Strip di sepanjang bagian atas layar Anda adalah bar atas. Bar ini menampilkan workspace Anda, jam, dan status suara, jaringan, baterai, dan hal-hal lainnya, dan setiap ikon di dalamnya membuka panel tempat Anda mengubah hal-hal tersebut. Ini satu-satunya bagian desktop yang selalu tampil di layar, jadi penting untuk tahu apa fungsi semua glyph kecil itu.

Bar atas adalah bagian dari shell Omarchy, program tunggal yang juga menggambar menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Itulah sebabnya temanya selaras sempurna dengan semua hal lainnya dan panel terbuka seketika alih-alih memulai aplikasi baru.

## Apa saja yang ada di dalamnya secara default

Bar atas memiliki tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator workspace.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan badge pembaruan Omarchy.
- **Kanan:** system tray (ikon dari aplikasi yang sedang berjalan), layout keyboard, agents, bluetooth, audio, jaringan, display, dan daya.

![Bagian kiri bar atas: logo Omarchy dan nomor workspace](images/top-bar-left.webp)
![Bagian tengah bar atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bar atas: tray, lalu agents, bluetooth, audio, display, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul saat ada hal yang perlu ditampilkan:

- Layout keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu layout atau metode input.
- Badge pembaruan hanya muncul saat ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan saat webcam Anda sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan saat mikrofon tersebut tercolok.

## Mengklik di sana-sini

Hampir setiap widget melakukan sesuatu saat diklik kiri, kanan, dan tengah, dan beberapa merespons scrolling. Ini bagian yang sering dilewatkan orang: tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / scroll |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Workspaces | Fokuskan workspace tersebut di monitor ini | — | Scroll: workspace berikutnya/sebelumnya |
| Jam | Popup kalender | Putar format label | Tengah: pemilih zona waktu |
| Jam dunia | Panel jam dunia | Segarkan | Tengah: segarkan |
| Cuaca | Popup prakiraan cuaca | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · scroll: volume |
| Mikrofon | Bisukan mikrofon | — | Tengah: panel audio · scroll: volume input |
| Jaringan | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktif/nonaktifkan radio | — |
| Display | Panel display | — | Scroll: kecerahan |
| Daya | Panel daya | Aktif/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul album | Tengah: berikutnya · scroll: sebelumnya/berikutnya |
| Agents | Panel Agents | Luncurkan agent Anda | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk membuka drawer | Klik kanan pada chevron untuk mengelola | — |
| Pembaruan Omarchy | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bar atas Anda sejak awal. Widget media (apa yang sedang diputar sekarang, dengan track dan artis yang bergulir) dan widget mikrofon keduanya sudah terpasang tetapi nonaktif secara default. Tambahkan jika Anda menginginkannya, seperti yang dijelaskan di bagian [mengatur ulang bar](#rearranging-the-bar).

## Panel-panelnya

Mengklik ikon di bar atas membuka panel, yaitu popup yang sesungguhnya dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak perlu membidik glyph 16 piksel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Jaringan |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Daya |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Jam dunia |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Aktif/nonaktifkan panel ke-n di bagian kanan |

Bluetooth, Audio, Display, dan Power juga ada di menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selama ikonnya ada di bar.

Panel-panel ini bukan sekadar tampilan informasi. Di sinilah Anda benar-benar melakukan sesuatu:

- **Audio** memiliki slider volume master, pemilih perangkat output, dan mixer per aplikasi, jadi Anda bisa mengecilkan satu tab browser itu tanpa mengubah hal lainnya.
- **Network** memindai Wi-Fi, menampilkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan opsi hubungkan/putuskan dan level baterai. Memasangkan perangkat baru dibahas di bagian [suara dan Bluetooth](#sound-and-bluetooth).
- **Power** menampilkan daya baterai Anda, ukuran, dan kesehatannya, serta berapa banyak baterai yang dipakai saat sleep terakhir. Panel ini membuat grafik level baterai selama 24 jam terakhir dan waktu saat terhubung ke daya (arahkan kursor ke satu jam untuk melihat berapa yang dipakainya) di samping waktu layar menyala Anda. Panel ini juga membatasi pengisian daya untuk menjaga baterai (dengan pengisian satu kali hingga 100% untuk saat Anda bepergian), dan mengganti profil daya (panel ini mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menampilkan satu display dalam satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Jika ada lebih dari satu layar, peta di bawahnya menampilkan semuanya dalam ukuran relatifnya: seret satu layar ke samping layar lain untuk mengaturnya, klik kanan satu layar untuk memutarnya, atau alihkan seluruh penyiapan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Clock** membuka grid bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menyimpan satu baris per kota, dengan cuaca dan bagaimana hari di kota itu berjalan. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan katakan di mana Anda berada. Pilih tempat di zona waktu lain dan jam sistem juga berpindah ke sana, yang berguna saat Anda bepergian. Arahkan kursor ke sebuah kota dan klik tombol orang untuk mengatakan siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk membawa serta wajah mereka.

Setiap panel menerima keyboard maupun mouse: tombol panah untuk bergerak, `Return` untuk mengaktifkan, `Tab` untuk berpindah ke panel di sebelahnya, dan `Esc` untuk menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewati tray karena tray tidak memiliki panelnya sendiri. Jadi angkanya cocok dengan ikon yang akan Anda tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bar atas hanya setelah Anda memasang layanan yang sesuai dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet Anda (jaringan pribadi yang dibuat Tailscale dari mesin-mesin Anda), beralih antar akun, dan memilih exit node, yaitu mesin tempat lalu lintas internet Anda keluar (mesin Anda sendiri dan wilayah Mullvad sama-sama muncul dalam daftar tersebut).

Panel ini juga menelusuri mesin-mesin Anda. Dengan satu mesin terpilih, `s` mengirim file ke mesin tersebut melalui Taildrop, transfer file milik Tailscale, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin tersebut, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim pada setiap baris mesin, jika Anda lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menampilkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru saja disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya dari bar atas lagi.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang Anda dengar dan apa yang mendengar Anda: Audio dengan `Super + Ctrl + A` dan Bluetooth dengan `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bar atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Masukkan perangkat ke mode pairing. Biasanya itu berarti menekan lama tombol daya atau Bluetooth-nya hingga lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel ini memindai segera setelah terbuka. Jika Bluetooth mati, nyalakan dulu di dalam panel.
3. Temukan perangkat tersebut di bawah _AVAILABLE_ dan tekan _Pair_.

Selesai. Perangkat berpindah ke _CONNECTED_, dan sejak saat itu perangkat akan terhubung kembali dengan sendirinya saat dinyalakan di dekat Anda. Perangkat tetap ada di panel di bawah _PAIRED_ saat sedang jauh, tempat Anda bisa _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara terus keluar dari laptop setelah headphone terhubung, pilih headphone tersebut sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio memiliki tiga bagian:

- _OUTPUT_ memiliki volume, dan setiap tempat tujuan suara: speaker laptop, headphone, monitor melalui HDMI, speaker Bluetooth. Klik salah satunya untuk mengirim semua suara ke sana, termasuk yang sudah sedang diputar. AirPods dengan noise cancelling juga menampilkan baterainya dan tiga mode mendengarkan di sini: _Noiseless_ menghalangi dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat ini dengan volumenya sendiri, jadi Anda bisa mengecilkan satu tab browser atau sebuah game tanpa mengubah sisanya. Bagian ini hanya muncul saat ada sesuatu yang sedang diputar.

Di keyboard, tombol volume dan bisu melakukan apa yang Anda harapkan, dan `Alt` dengan volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol bisu mikrofon membisukan mikrofon.

### Dari terminal

| Perintah | Apa yang dilakukannya |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth menyala, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingat setelah reboot |
| `omarchy bluetooth scan` | Mencari perangkat di sekitar |
| `omarchy bluetooth pair "AirPods Pro"` | Memasangkan, mempercayai, dan menghubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol-tombol di panel |
| `omarchy audio output switch` | Melompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Membisukan atau membunyikan mikrofon |

Jika suara atau Bluetooth berhenti berfungsi sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Kluster kecil di tengah adalah widget indikator. Ini adalah glyph status untuk mode yang telah Anda nyalakan: jangan ganggu, lampu malam, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan, berwarna merah di sebagian besar tema, saat sudo tanpa kata sandi atau [login tanpa kata sandi](49-security.md#passwordless-login) menyala. Glyph-glyph ini menyala saat mode aktif dan selain itu tidak menghalangi. Arahkan kursor tepat di sampingnya, tempat glyph yang tidak aktif akan berada, dan glyph-glyph tersebut akan muncul redup secara perlahan, jadi Anda bisa mengklik salah satunya untuk menyalakannya tanpa tahu hotkey-nya. Mengklik glyph yang aktif akan mematikannya kembali. Satu lagi hanya untuk status: sesi remote menyala merah saat seseorang terhubung ke mesin ini melalui gliff. Mode-mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Saat [Omarchy Dictation](15-text-extraction-dictation.md) sedang mendengarkan, sebuah mikrofon muncul di bar. Klik mikrofon tersebut untuk berhenti merekam dan menempelkan teksnya.

Jika Anda lebih suka glyph-glyph tersebut selalu terlihat, atur `alwaysShow` menjadi `true` pada entri `omarchy.indicators` di [file konfigurasi](#the-config-file). Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda bisa memiliki lebih dari satu widget indikator, jadi bagian yang berbeda bisa menampilkan subset yang berbeda.

## Mengatur ulang bar

Anda tidak perlu membuka file konfigurasi untuk memindahkan sesuatu. Anda melakukannya dengan mouse:

- **Pindahkan bar.** Pegang bagian kosong bar di sekitar tengah dan seret ke tepi layar lain, dan bar akan berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya bisa, dan setiap widget menyesuaikan diri (bar vertikal kembali ke bentuk ringkas hanya-ikon). Klik dan tahan memulai penyeretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali pada ruang kosong yang sama untuk memutar latar belakang bar dari transparan ke seperti kaca ke buram.
- **Pindahkan widget.** Seret widget mana pun untuk mengurutkannya kembali atau melemparkannya ke bagian lain. Widget lainnya bergeser membuka ruang di tempat widget tersebut akan mendarat.

Bagian tengah bar adalah sebuah kotak: apa pun yang ada di dalamnya tetap berada di tengah sebagai satu grup, dan widget di kedua sisinya menggantung di tepinya. Saat Anda menyeret widget, kotak tersebut tampil sebagai garis luar, atau garis melintasi bar saat kosong, dan Anda bisa menjatuhkannya ke dalam kotak atau di sampingnya. Saat peletakan akan mendarat di dalam kotak, kotak tersebut membesar untuk menerima widget itu.

Widget yang Anda inginkan tetap ada tetapi tidak selalu terlihat bisa masuk ke drawer tray: seret widget ke tray, dan drawer akan terbuka untuk menerimanya. Widget tersebut berada di sana setelah ikon aplikasi, muncul setiap kali drawer muncul, dan membuat drawer-nya tetap terbuka saat panelnya tampil. Seret kembali ke bar untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, _Appearance > Menu Bar_ memiliki posisinya, dan _Background_ memilih cara bar digambar: _Opaque_, _Glassy_ (tembus pandang, dengan apa yang ada di belakangnya diburamkan), atau _Clear_.

Hal yang sama memiliki perintah, yang Anda inginkan untuk penyiapan [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambahkan atau menghapus widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang diketahui shell beserta id-nya, dan kemudian:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Taskbar atau menu bar

Tiga widget lagi sudah terpasang dan nonaktif secara default, untuk bar yang bekerja seperti bar di komputer asal Anda. Widget-widget ini tampil di bar di sepanjang atas atau bawah.

| Widget | Apa ini | Cara menyalakannya |
| --- | --- | --- |
| Daftar jendela | Jendela-jendela workspace berdasarkan ikon dan judul. Klik salah satunya untuk memfokuskannya, atau untuk meminimalkan jendela yang sedang Anda gunakan; klik tengah menutupnya | `omarchy plugin enable omarchy.window-list` |
| Bar menu | Menu untuk aplikasi yang sedang Anda gunakan dan jendela-jendelanya, dan satu untuk sistem saat menu Omarchy tidak ada di bar | `omarchy plugin enable omarchy.menu-bar` |
| Judul layar | Versi Omarchy dan memori yang bebas | `omarchy plugin enable omarchy.screen-title` |

Daftar jendela dan bar menu juga mengembalikan jendela yang diminimalkan. Tanpa keduanya, dock yang mati akan muncul saat sebuah jendela diminimalkan.

Menu Omarchy bisa membawa sebuah kata di samping logonya, seperti Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu terbuka di tengah layar. Agar menu terbuka menempel pada tombolnya, seperti yang dilakukan menu start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Menyembunyikan bar

`Super + Shift + Space` mematikan bar dan menyalakannya kembali. Panel dan hotkey tetap bekerja, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

## File konfigurasi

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

Setiap widget adalah satu entri dalam salah satu dari lima array layout, dan pengaturannya berada inline pada entri tersebut. Tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang diputar oleh klik kanan), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bar: semua yang ada di dalamnya dipusatkan di layar sebagai satu grup. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, yang membuat jam tetap tepat di tengah bahkan saat cuaca dan badge pembaruan datang dan pergi. Taruh lebih dari satu widget di `center` dan widget-widget tersebut akan dipusatkan bersama; biarkan kosong dan `centerBegin` serta `centerEnd` akan bertemu di tengah bar.

Satu aturan yang patut diinternalisasi: **setelah Anda memiliki `shell.json` sendiri, file itulah yang berlaku**. Sampai Anda menyesuaikan apa pun, shell membaca file default Omarchy. Saat Anda menyeret widget, menjalankan `omarchy bar`, atau mengedit file itu sendiri, Anda memilikinya. Omarchy tidak menggabungkan default-nya ke dalam file Anda, jadi widget default baru dalam rilis Omarchy mendatang tidak akan muncul di bar Anda secara otomatis. `omarchy bar defaults` mengembalikan layout bawaan kapan pun Anda ingin memulai dari awal.

File yang sama juga menyimpan pengaturan waktu idle Anda di level atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
