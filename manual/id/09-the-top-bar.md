# Bar Atas

Setrip di sepanjang bagian atas layar Anda adalah bar atas. Bar ini menunjukkan workspace Anda, jam, dan keadaan suara, jaringan, baterai, dan hal lainnya, dan setiap ikon di dalamnya membuka panel tempat Anda mengubah hal-hal tersebut. Ini satu-satunya bagian desktop yang selalu ada di layar, jadi layak untuk mengetahui fungsi semua glif kecil itu.

Bar atas adalah bagian dari shell Omarchy, program tunggal yang juga menggambar menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Itulah sebabnya temanya menyatu sempurna dengan semua hal lain dan mengapa sebuah panel terbuka seketika alih-alih memulai aplikasi baru.

## Apa yang ada di dalamnya secara bawaan

Bar atas memiliki tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator workspace.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana pembaruan Omarchy.
- **Kanan:** baki sistem (ikon dari aplikasi yang sedang berjalan), tata letak keyboard, agen, bluetooth, audio, jaringan, layar, dan daya.

![Bagian kiri bar atas: logo Omarchy dan nomor-nomor workspace](images/top-bar-left.webp)
![Bagian tengah bar atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bar atas: baki, lalu agen, bluetooth, audio, layar, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul ketika mereka punya sesuatu untuk disampaikan:

- Tata letak keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu tata letak atau metode input.
- Lencana pembaruan hanya muncul ketika ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan selama webcam Anda sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan selama mikrofon itu tercolok.

## Mengeklik di sekitar

Hampir setiap widget melakukan sesuatu pada klik kiri, kanan, dan tengah, dan beberapa merespons guliran. Ini bagian yang sering dilewatkan orang: tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / gulir |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Workspaces | Fokuskan workspace itu di monitor ini | — | Gulir: workspace berikutnya/sebelumnya |
| Clock | Popup kalender | Menggilir format label | Tengah: pemilih zona waktu |
| World clock | Panel jam dunia | Segarkan | Tengah: segarkan |
| Weather | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · gulir: volume |
| Microphone | Bisukan mikrofon | — | Tengah: panel audio · gulir: volume input |
| Network | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktifkan/nonaktifkan radio | — |
| Display | Panel layar | — | Gulir: kecerahan |
| Power | Panel daya | Aktifkan/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul album | Tengah: berikutnya · gulir: sebelumnya/berikutnya |
| Agents | Panel agen | Luncurkan agen Anda | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk menampilkan laci | Klik kanan pada chevron untuk mengelola | — |
| Omarchy update | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bar atas Anda sejak awal. Widget media (apa yang sedang diputar sekarang, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya bawaan tetapi mati secara bawaan. Tambahkan jika Anda menginginkannya, seperti dijelaskan di bawah [mengatur ulang bar](#rearranging-the-bar).

## Panel-panel

Mengeklik ikon di bar atas membuka sebuah panel, yaitu popup yang sesungguhnya dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak pernah harus membidik glif 16 piksel:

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
| `Super + Ctrl + 1-9` | Aktifkan/nonaktifkan panel ke-n di bagian kanan |

Bluetooth, Audio, Display, dan Power juga ada di menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selama ikonnya ada di bar.

Panel-panel itu bukan sekadar tampilan baca-saja. Di sanalah Anda benar-benar melakukan halnya:

- **Audio** memiliki slider volume utama, pemilih perangkat output, dan mixer per aplikasi, jadi Anda dapat menurunkan suara satu tab browser itu tanpa menyentuh semua hal lainnya.
- **Network** memindai Wi-Fi, menunjukkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan hubungkan/putuskan dan tingkat baterai. Memasangkan perangkat baru dibahas di bawah [suara dan Bluetooth](#sound-and-bluetooth).
- **Power** menunjukkan muatan baterai Anda, ukurannya, dan kesehatannya, dan berapa banyak baterai yang digunakan oleh tidur terakhir. Panel ini membuat grafik tingkat baterai 24 jam terakhir dan waktu menggunakan daya (arahkan kursor ke satu jam untuk melihat apa yang digunakannya) bersama waktu layar-menyala Anda. Panel ini juga membatasi pengisian daya untuk menghemat baterai (dengan pengisian satu kali hingga 100% untuk saat Anda bepergian), dan mengganti profil daya (panel ini mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menunjukkan satu layar pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Dengan lebih dari satu layar, sebuah peta di bawah menunjukkan semuanya pada ukuran relatifnya: seret satu di samping yang lain untuk mengaturnya, klik kanan satu untuk memutarnya, atau alihkan seluruh penyiapan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Clock** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menjaga satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan katakan di mana Anda berada. Pilih tempat di zona waktu lain dan jam sistem juga berpindah ke sana, yang berguna saat Anda bepergian. Arahkan kursor ke sebuah kota dan klik tombol orang untuk mengatakan siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk membawa wajah mereka ikut serta.

Setiap panel menerima keyboard maupun mouse: tombol panah bergerak, `Return` mengaktifkan, `Tab` melangkah ke panel tetangga, dan `Esc` menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewatkan baki karena baki tidak memiliki panelnya sendiri. Jadi nomornya cocok dengan ikon yang akan Anda tunjuk.

### Tailscale dan Dropbox

Dua widget lagi muncul di bar atas hanya setelah Anda menginstal layanan yang cocok dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet Anda (jaringan pribadi yang dibuat Tailscale dari mesin-mesin Anda), beralih antar akun, dan memilih exit node, sebuah mesin yang dilalui lalu lintas internet Anda untuk keluar (mesin Anda sendiri dan wilayah Mullvad sama-sama muncul dalam daftar itu).

Panel ini juga menelusuri mesin-mesin Anda. Dengan satu mesin terpilih, `s` mengirim file kepadanya melalui Taildrop, transfer file Tailscale, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin itu, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim pada setiap baris mesin, jika Anda lebih suka mengeklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menunjukkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru-baru ini disinkronkan.

Menghapus salah satu layanan akan mengambil kembali widgetnya dari bar atas.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang Anda dengar dan apa yang mendengar Anda: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bar atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Masukkan perangkat ke mode pemasangan. Itu biasanya menekan lama tombol daya atau Bluetooth-nya sampai lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel ini memindai segera setelah terbuka. Jika Bluetooth mati, nyalakan dulu di panel.
3. Temukan perangkat di bawah _AVAILABLE_ dan tekan _Pair_.

Itu saja. Perangkat berpindah naik ke _CONNECTED_, dan mulai saat itu perangkat terhubung kembali dengan sendirinya ketika dinyalakan di dekat Anda. Perangkat tetap ada di panel di bawah _PAIRED_ selama ia jauh, tempat Anda dapat _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara terus keluar dari laptop setelah headphone terhubung, pilih headphone sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio memiliki tiga bagian:

- _OUTPUT_ memiliki volume, dan setiap tempat suara dapat pergi: speaker laptop, headphone, monitor melalui HDMI, speaker Bluetooth. Klik satu untuk mengirim semuanya ke sana, termasuk yang sudah sedang diputar. AirPods dengan peredam bising juga menunjukkan baterainya dan tiga mode mendengarkan di sini: _Noiseless_ menghalangi dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat ini dengan volumenya sendiri, jadi Anda dapat menurunkan suara satu tab browser atau game tanpa menyentuh sisanya. Bagian ini hanya muncul selama ada sesuatu yang diputar.

Di keyboard, tombol volume dan bisu melakukan apa yang Anda harapkan, dan `Alt` dengan volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol bisu mikrofon membisukan mikrofon.

### Dari terminal

| Perintah | Apa yang dilakukannya |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth nyala, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingat antar reboot |
| `omarchy bluetooth scan` | Mencari perangkat di dekat Anda |
| `omarchy bluetooth pair "AirPods Pro"` | Memasangkan, mempercayai, dan menghubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol-tombol panel |
| `omarchy audio output switch` | Melompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Membisukan atau membunyikan mikrofon |

Jika suara atau Bluetooth berhenti bekerja sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Gugus kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang telah Anda nyalakan: jangan ganggu, lampu malam, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan merah selama sudo tanpa kata sandi atau [login tanpa kata sandi](49-security.md#passwordless-login) menyala. Mereka menyala ketika mode aktif dan jika tidak, mereka tidak menghalangi. Arahkan kursor tepat di samping mereka, tempat yang tidak aktif akan berada, dan yang tidak aktif itu memudar masuk dalam keadaan redup, jadi Anda dapat mengeklik satu untuk menyalakannya tanpa mengetahui hotkey-nya. Mengeklik yang aktif akan mematikannya kembali. Satu lagi hanya status: sesi jarak jauh menyala merah selama seseorang terhubung ke mesin ini melalui gliff. Mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Selama [Omarchy Dictation](15-text-extraction-dictation.md) sedang mendengarkan, sebuah mikrofon muncul di bar. Klik mikrofon itu untuk berhenti merekam dan menempelkan teks.

Jika Anda lebih suka mereka selalu terlihat, atur `alwaysShow` ke `true` pada entri `omarchy.indicators` di [file konfigurasi](#the-config-file). Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda dapat memiliki lebih dari satu widget indikator, jadi bagian yang berbeda dapat menunjukkan subset yang berbeda.

## Mengatur ulang bar

Anda tidak harus membuka file konfigurasi untuk memindahkan sesuatu. Anda melakukannya dengan mouse:

- **Pindahkan bar.** Pegang bagian kosong bar di sekitar tengah dan seret ke tepi layar lain, dan bar berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget beradaptasi (bar vertikal kembali ke bentuk ringkas hanya-ikon). Klik dan tahan memulai seretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali ruang kosong yang sama itu untuk menggilir latar belakang bar dari jernih ke berkaca ke opak.
- **Pindahkan widget.** Seret widget apa pun untuk mengurutkannya ulang atau melemparkannya ke bagian lain. Widget lain bergeser terpisah untuk memberi ruang di tempat widget itu akan mendarat.

Bagian tengah bar adalah sebuah kotak: apa pun yang ada di dalamnya tetap berada di tengah sebagai satu kelompok, dan widget di kedua sisinya menggantung dari tepinya. Selama Anda menyeret widget, kotak ditampilkan sebagai garis luar, atau garis melintasi bar ketika kotak kosong, dan Anda dapat menjatuhkan ke dalamnya atau di sampingnya. Ketika jatuhan akan mendarat di dalam kotak, kotak membesar untuk menerima widget itu masuk.

Widget yang Anda inginkan ada di sekitar tetapi tidak selalu terlihat dapat masuk ke laci baki: seret widget itu ke baki, dan laci terbuka untuk menerimanya. Widget itu berada di sana setelah ikon aplikasi, muncul setiap kali laci muncul, dan menjaga lacinya tetap terbuka selama panelnya naik. Seret kembali keluar ke bar untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, _Appearance > Menu Bar_ memiliki posisinya, dan _Background_ memilih bagaimana bar digambar: _Opaque_, _Glassy_ (tembus pandang, dengan apa yang ada di belakangnya dikaburkan), atau _Clear_.

Hal yang sama memiliki perintah, yang merupakan apa yang Anda inginkan untuk penyiapan [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambah atau menghapus widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang diketahui shell beserta id-nya, dan kemudian:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Taskbar atau menu bar

Tiga widget lagi adalah bawaan dan mati secara bawaan, untuk bar yang bekerja seperti bar di komputer asal Anda. Mereka tampil di bar di sepanjang bagian atas atau bawah.

| Widget | Apa ini | Cara mengaktifkannya |
| --- | --- | --- |
| Window list | Jendela-jendela workspace berdasarkan ikon dan judul. Klik satu untuk memfokuskannya, atau untuk meminimalkan jendela yang sedang Anda gunakan; klik tengah menutupnya | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menu untuk aplikasi yang sedang Anda gunakan dan jendela-jendelanya, dan satu untuk sistem ketika menu Omarchy tidak ada di bar | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Versi Omarchy dan memori yang bebas | `omarchy plugin enable omarchy.screen-title` |

Daftar jendela dan menu bar juga membawa kembali jendela yang diminimalkan. Tanpa keduanya, dock yang mati akan keluar selama jendela diminimalkan.

Menu Omarchy dapat membawa sebuah kata di samping logonya, seperti Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Menyembunyikan bar

`Super + Shift + Space` mengaktifkan/menonaktifkan bar. Panel dan hotkey tetap bekerja, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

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

Setiap widget adalah satu entri di salah satu dari lima array tata letak, dan pengaturannya berada sebaris pada entri itu. Tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (apa yang digilir oleh klik kanan), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bar: semua yang ada di dalamnya dipusatkan di layar sebagai satu kelompok. `centerBegin` dan `centerEnd` menggantung dari kedua sisi kotak, yang merupakan cara jam tetap berada tepat di tengah bahkan ketika cuaca dan lencana pembaruan datang dan pergi. Taruh lebih dari satu widget di `center` dan mereka dipusatkan bersama; biarkan kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bar.

Satu aturan yang layak diinternalisasi: **begitu Anda memiliki `shell.json` Anda sendiri, itulah yang berlaku**. Sampai Anda menyesuaikan apa pun, shell membaca file bawaan Omarchy. Begitu Anda menyeret widget, menjalankan `omarchy bar`, atau mengedit file sendiri, Anda pemiliknya. Omarchy tidak menggabungkan bawaan-bawaannya ke dalam file Anda, jadi widget bawaan baru di rilis Omarchy mendatang tidak akan muncul di bar Anda secara otomatis. `omarchy bar defaults` mengembalikan tata letak bawaan kapan pun Anda menginginkan lembaran bersih.

File yang sama juga menyimpan waktu idle Anda di tingkat atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
