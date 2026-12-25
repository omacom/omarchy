# Bilah Atas

Jalur di sepanjang bagian atas layar Anda adalah bilah atas. Bilah ini menampilkan ruang kerja Anda, jam, dan status suara, jaringan, baterai, dan lainnya, dan setiap ikon di dalamnya membuka panel tempat Anda mengubah hal-hal tersebut. Ini satu-satunya bagian desktop yang selalu ada di layar, jadi layak untuk mengetahui fungsi semua glif kecil itu.

Bilah atas adalah bagian dari shell Omarchy, program tunggal yang juga menggambar menu, notifikasi, popup volume dan kecerahan, dan layar kunci. Itulah sebabnya temanya sangat selaras dengan segala hal lain dan mengapa panel terbuka seketika alih-alih memulai aplikasi baru.

## Apa saja isinya secara default

Bilah atas memiliki tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator ruang kerja.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana pembaruan Omarchy.
- **Kanan:** system tray (ikon dari aplikasi yang sedang berjalan), tata letak keyboard, agents, bluetooth, audio, jaringan, tampilan, dan daya.

![Bagian kiri bilah atas: logo Omarchy dan nomor ruang kerja](images/top-bar-left.webp)
![Bagian tengah bilah atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bilah atas: tray, lalu agents, bluetooth, audio, tampilan, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul ketika ada sesuatu yang perlu disampaikan:

- Tata letak keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu tata letak atau metode input.
- Lencana pembaruan hanya muncul ketika ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan saat webcam Anda sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan saat mikrofon tersebut tercolok.

## Mengklik ke sana kemari

Hampir setiap widget melakukan sesuatu saat diklik kiri, kanan, dan tengah, dan beberapa merespons guliran. Ini bagian yang sering dilewatkan orang: tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / gulir |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Ruang kerja | Fokuskan ruang kerja itu di monitor ini | — | Gulir: ruang kerja berikutnya/sebelumnya |
| Jam | Popup kalender | Ganti format label secara berputar | Tengah: pemilih zona waktu |
| Jam dunia | Panel jam dunia | Segarkan | Tengah: segarkan |
| Cuaca | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · gulir: volume |
| Mikrofon | Bisukan mikrofon | — | Tengah: panel audio · gulir: volume input |
| Jaringan | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktif/nonaktifkan radio | — |
| Tampilan | Panel tampilan | — | Gulir: kecerahan |
| Daya | Panel daya | Aktif/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul | Tengah: berikutnya · gulir: sebelumnya/berikutnya |
| Agents | Panel Agents | Luncurkan agent Anda | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk menampilkan laci | Klik kanan pada chevron untuk mengelola | — |
| Pembaruan Omarchy | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bilah atas Anda sejak awal. Widget media (apa yang sedang diputar sekarang, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya sudah terpasang tetapi nonaktif secara default. Tambahkan jika Anda menginginkannya, seperti yang dijelaskan di bawah [mengatur ulang bilah](#rearranging-the-bar).

## Panel-panelnya

Mengklik ikon di bilah atas membuka panel, yaitu popup yang sesungguhnya dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak perlu membidik glif 16 piksel:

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

Bluetooth, Audio, Display, dan Power juga ada di menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selama ikonnya ada di bilah.

Panel-panel itu bukan sekadar tampilan informasi. Di situlah Anda benar-benar melakukan halnya:

- **Audio** memiliki slider volume master, pemilih perangkat output, dan mixer per aplikasi, jadi Anda bisa mengecilkan satu tab browser itu tanpa menyentuh yang lainnya.
- **Network** memindai Wi-Fi, menampilkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan sambung/putuskan dan tingkat baterai. Memasangkan perangkat baru dibahas di bawah [suara dan Bluetooth](#sound-and-bluetooth).
- **Power** menampilkan daya, ukuran, dan kesehatan baterai Anda, serta berapa banyak baterai yang digunakan saat tidur terakhir. Ini membuat bagan tingkat baterai dan waktu menggunakan daya selama 24 jam terakhir (arahkan kursor ke satu jam untuk melihat apa yang digunakannya) di samping waktu layar menyala Anda. Ini juga membatasi pengisian daya untuk menghemat baterai (dengan pengisian satu kali hingga 100% untuk saat Anda bepergian), dan mengganti profil daya (ini mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menampilkan satu tampilan pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Dengan lebih dari satu layar, peta di bawah menampilkan semuanya pada ukuran relatifnya: seret satu di samping yang lain untuk mengaturnya, klik kanan satu untuk memutarnya, atau alihkan seluruh pengaturan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Clock** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menyimpan satu baris per kota, dengan cuaca dan bagaimana harinya berjalan di sana. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan katakan di mana Anda berada. Pilih tempat di zona waktu lain dan jam sistem juga berpindah ke sana, yang berguna saat Anda bepergian. Arahkan kursor ke kota dan klik tombol orang untuk mengatakan siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk membawa wajah mereka.

Setiap panel menerima keyboard maupun mouse: tombol panah untuk bergerak, `Return` mengaktifkan, `Tab` melangkah ke panel sebelahnya, dan `Esc` menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewati tray karena tray tidak memiliki panel sendiri. Jadi nomornya cocok dengan ikon yang akan Anda tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bilah atas hanya setelah Anda memasang layanan yang cocok dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet Anda (jaringan pribadi yang dibuat Tailscale dari mesin-mesin Anda), beralih antar akun, dan memilih exit node, yaitu mesin yang dilalui lalu lintas internet Anda saat keluar (mesin Anda sendiri dan wilayah Mullvad sama-sama muncul dalam daftar itu).

Ini juga menelusuri mesin Anda. Dengan satu mesin terpilih, `s` mengirim file ke mesin itu melalui Taildrop, transfer file dari Tailscale, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim pada setiap baris mesin, jika Anda lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menampilkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru saja disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya kembali dari bilah atas.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang Anda dengar dan apa yang mendengar Anda: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bilah atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Atur perangkat ke mode pairing. Biasanya dengan menekan lama tombol daya atau tombol Bluetooth-nya sampai lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel ini memindai segera setelah terbuka. Jika Bluetooth mati, nyalakan dulu di panel.
3. Temukan perangkat di bawah _AVAILABLE_ dan tekan _Pair_.

Itu saja. Perangkat berpindah ke _CONNECTED_, dan sejak saat itu perangkat terhubung kembali dengan sendirinya saat dinyalakan di dekatnya. Perangkat tetap ada di panel di bawah _PAIRED_ saat jauh, di mana Anda bisa _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara terus keluar dari laptop setelah headphone terhubung, pilih headphone sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio memiliki tiga bagian:

- _OUTPUT_ memiliki volume, dan setiap tempat suara bisa pergi: speaker laptop, headphone, monitor melalui HDMI, speaker Bluetooth. Klik satu untuk mengirim semuanya ke sana, termasuk yang sudah diputar.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat itu dengan volumenya sendiri, jadi Anda bisa mengecilkan satu tab browser atau game tanpa menyentuh yang lain. Ini hanya muncul saat ada sesuatu yang diputar.

Di keyboard, tombol volume dan bisu melakukan apa yang Anda harapkan, dan `Alt` dengan volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol bisu mikrofon membisukan mikrofon.

### Dari terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth menyala, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, tetap diingat setelah reboot |
| `omarchy bluetooth scan` | Cari perangkat di sekitar |
| `omarchy bluetooth pair "AirPods Pro"` | Pasangkan, percayai, dan hubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol di panel |
| `omarchy audio output switch` | Lompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Bisukan atau nyalakan mikrofon |

Jika suara atau Bluetooth berhenti bekerja sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Gugus kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang telah Anda nyalakan: jangan ganggu, lampu malam, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan merah saat sudo tanpa kata sandi atau [login tanpa kata sandi](49-security.md#passwordless-login) aktif. Glif-glif ini menyala saat mode aktif dan selain itu tidak menghalangi. Arahkan kursor tepat di sampingnya, di tempat yang tidak aktif akan berada, dan glif-glif itu memudar masuk dalam keadaan redup, jadi Anda bisa mengklik satu untuk menyalakannya tanpa mengetahui hotkey-nya. Mengklik yang aktif akan mematikannya kembali. Satu lagi hanya status: sesi jarak jauh menyala merah saat seseorang terhubung ke mesin ini melalui gliff. Mode-mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Jika Anda lebih suka glif-glif itu selalu terlihat, atur `alwaysShow` ke `true` pada entri `omarchy.indicators` di [file konfigurasi](#the-config-file). Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda bisa memiliki lebih dari satu widget indikator, jadi bagian yang berbeda bisa menampilkan subset yang berbeda.

## Mengatur ulang bilah

Anda tidak perlu membuka file konfigurasi untuk memindahkan sesuatu. Anda melakukannya dengan mouse:

- **Pindahkan bilah.** Ambil bagian kosong bilah di sekitar tengah dan seret ke arah tepi layar lain, dan bilah berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan (bilah vertikal kembali ke bentuk ringkas hanya ikon). Klik dan tahan memulai seretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali pada ruang kosong yang sama itu untuk mengganti latar belakang bilah secara berputar dari bening ke seperti kaca ke buram.
- **Pindahkan widget.** Seret widget mana pun untuk mengurutkannya kembali atau melemparkannya ke bagian lain. Widget lain bergeser membuka ruang di tempat widget itu akan mendarat.

Bagian tengah bilah adalah sebuah kotak: apa pun yang ada di dalamnya tetap terpusat sebagai satu grup, dan widget di kedua sisinya menggantung dari tepinya. Saat Anda menyeret widget, kotak ditampilkan sebagai garis luar, atau garis melintasi bilah saat kosong, dan Anda bisa menjatuhkannya ke dalamnya atau di sampingnya. Saat jatuhan akan mendarat di dalam kotak, kotak membesar untuk menerima widget itu.

Widget yang Anda inginkan ada di sekitar tetapi tidak selalu terlihat bisa masuk ke laci tray: seret ke tray, dan laci terbuka untuk menerimanya. Widget itu berada di sana setelah ikon aplikasi, muncul setiap kali laci muncul, dan menjaga lacinya tetap terbuka saat panelnya terbuka. Seret kembali keluar ke bilah untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, _Appearance > Menu Bar_ memiliki posisi, dan _Background_ memilih bagaimana bilah digambar: _Opaque_, _Glassy_ (tembus pandang, dengan yang ada di belakangnya diburamkan), atau _Clear_.

Hal yang sama memiliki perintah, yang Anda inginkan untuk pengaturan [dotfiles](44-dotfiles.md):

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

## Menyembunyikan bilah

`Super + Shift + Space` mengaktifkan dan menonaktifkan bilah. Panel dan hotkey tetap berfungsi, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

## File konfigurasi

Semua ini disimpan di `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Berikut versi yang dipangkas:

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

Setiap widget adalah satu entri dalam salah satu dari lima larik layout, dan pengaturannya berada sebaris pada entri itu. Tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang diganti oleh klik kanan secara berputar), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bilah: semua yang ada di dalamnya terpusat di layar sebagai satu grup. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, yang membuat jam tetap tepat di tengah bahkan saat cuaca dan lencana pembaruan datang dan pergi. Taruh lebih dari satu widget di `center` dan mereka terpusat bersama; biarkan kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bilah.

Satu aturan yang layak diinternalisasi: **setelah Anda memiliki `shell.json` sendiri, file itulah yang berlaku**. Sampai Anda menyesuaikan apa pun, shell membaca file default Omarchy. Saat Anda menyeret widget, menjalankan `omarchy bar`, atau mengedit file sendiri, Anda pemiliknya. Omarchy tidak menggabungkan default-nya ke dalam file Anda, jadi widget default baru dalam rilis Omarchy mendatang tidak akan muncul di bilah Anda secara otomatis. `omarchy bar defaults` mengembalikan layout bawaan kapan pun Anda ingin memulai dari bersih.

File yang sama juga menyimpan waktu idle Anda di tingkat atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
