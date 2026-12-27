# Bilah Atas

Jalur di sepanjang bagian atas layar Anda adalah bilah atas. Bilah ini menampilkan ruang kerja Anda, jam, serta status suara, jaringan, baterai, dan hal lainnya, dan setiap ikon di dalamnya membuka panel tempat Anda mengubah hal-hal tersebut. Ini satu-satunya bagian desktop yang selalu tampil di layar, jadi penting untuk mengetahui fungsi semua glif kecil itu.

Bilah atas adalah bagian dari shell Omarchy, program tunggal yang juga menggambar menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Itulah sebabnya temanya selaras sempurna dengan semua hal lainnya dan mengapa sebuah panel terbuka seketika alih-alih memulai aplikasi baru.

## Apa saja yang ada di dalamnya secara default

Bilah atas memiliki tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator ruang kerja.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (sebuah jam dunia), cuaca, dan lencana pembaruan Omarchy.
- **Kanan:** system tray (ikon dari aplikasi yang sedang berjalan), tata letak keyboard, agents, bluetooth, audio, jaringan, tampilan, dan daya.

![Bagian kiri bilah atas: logo Omarchy dan nomor ruang kerja](images/top-bar-left.webp)
![Bagian tengah bilah atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bilah atas: tray, lalu agents, bluetooth, audio, tampilan, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul ketika mereka punya sesuatu untuk disampaikan:

- Tata letak keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu tata letak atau metode input.
- Lencana pembaruan hanya muncul ketika ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan selama webcam Anda sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan selama mikrofon tersebut tercolok.

## Mengklik di sana-sini

Hampir setiap widget melakukan sesuatu saat diklik kiri, kanan, dan tengah, dan beberapa merespons pengguliran. Ini bagian yang sering dilewatkan orang: tombol kanan dan tengah adalah tempat banyak hal bagus tersembunyi.

| Widget | Kiri | Kanan | Tengah / gulir |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Ruang kerja | Fokuskan ruang kerja tersebut pada monitor ini | — | Gulir: ruang kerja berikutnya/sebelumnya |
| Jam | Popup kalender | Beralih format label secara berurutan | Tengah: pemilih zona waktu |
| Jam dunia | Panel jam dunia | Segarkan | Tengah: segarkan |
| Cuaca | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · gulir: volume |
| Mikrofon | Bisukan mikrofon | — | Tengah: panel audio · gulir: volume input |
| Jaringan | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Nyalakan/matikan radio | — |
| Tampilan | Panel tampilan | — | Gulir: kecerahan |
| Daya | Panel daya | Nyalakan/matikan persentase baterai | — |
| Media | Putar/jeda | Popup gambar sampul | Tengah: berikutnya · gulir: sebelum/berikutnya |
| Agents | Panel Agents | Luncurkan agent Anda | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk menampilkan laci | Klik kanan pada chevron untuk mengelola | — |
| Pembaruan Omarchy | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bilah atas Anda sejak awal. Widget media (apa yang sedang diputar sekarang, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya sudah terpasang tetapi mati secara default. Tambahkan jika Anda menginginkannya, seperti dijelaskan di [mengatur ulang bilah](#rearranging-the-bar).

## Panel

Mengklik sebuah ikon di bilah atas membuka sebuah panel, yaitu popup yang sesungguhnya dengan slider, daftar, dan navigasi keyboard, bukan sekadar tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak perlu membidik glif 16 piksel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Jaringan |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Tampilan |
| `Super + Ctrl + P` | Daya |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Jam dunia |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Nyalakan/matikan panel ke-n di bagian kanan |

Bluetooth, Audio, Display, dan Power juga ada di menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selama ikonnya ada di bilah.

Panel bukanlah sekadar tampilan informasi. Di situlah Anda benar-benar melakukan halnya:

- **Audio** memiliki slider volume utama, pemilih perangkat output, dan mixer per aplikasi, jadi Anda dapat mengecilkan satu tab browser itu tanpa menyentuh hal lainnya.
- **Jaringan** memindai Wi-Fi, menampilkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan hubungkan/putuskan dan level baterai. Memasangkan perangkat baru dibahas di [suara dan Bluetooth](#sound-and-bluetooth).
- **Daya** menampilkan muatan, ukuran, dan kesehatan baterai Anda, serta berapa banyak baterai yang digunakan selama tidur terakhir. Panel ini membuat grafik level baterai dan waktu menggunakan daya selama 24 jam terakhir (arahkan kursor ke satu jam untuk melihat apa yang digunakannya) di samping waktu layar menyala Anda. Panel ini juga membatasi pengisian daya untuk menghemat baterai (dengan pengisian satu kali hingga 100% untuk saat Anda bepergian), dan mengalihkan profil daya (panel ini mengingat pilihan terpisah untuk baterai dan AC).
- **Tampilan** menampilkan satu tampilan pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Dengan lebih dari satu layar, sebuah peta di bawah menampilkan semuanya pada ukuran relatifnya: seret satu di samping yang lain untuk mengaturnya, klik kanan satu untuk memutarnya, atau alihkan seluruh penataan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Jam** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **Jam dunia** menyimpan satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik dan beritahu di mana Anda berada. Pilih tempat di zona waktu lain dan jam sistem juga ikut pindah ke sana, yang praktis saat Anda bepergian. Arahkan kursor ke sebuah kota dan klik tombol orang untuk menyebutkan siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk ikut menampilkan wajah mereka.

Setiap panel menerima keyboard maupun mouse: tombol panah untuk bergerak, `Return` mengaktifkan, `Tab` beralih ke panel sebelahnya, dan `Esc` menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewati tray karena tray tidak memiliki panel sendiri. Jadi nomornya cocok dengan ikon yang akan Anda tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bilah atas hanya setelah Anda memasang layanan yang sesuai dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet Anda (jaringan pribadi yang dibuat Tailscale dari mesin-mesin Anda), beralih antar akun, dan memilih exit node, sebuah mesin yang dilalui lalu lintas internet Anda saat keluar (mesin Anda sendiri dan wilayah Mullvad sama-sama muncul di daftar itu).

Panel ini juga menelusuri mesin-mesin Anda. Dengan satu mesin dipilih, `s` mengirim file kepadanya melalui Taildrop, transfer file milik Tailscale, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin tersebut, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim di setiap baris mesin, jika Anda lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menampilkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru saja disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya dari bilah atas.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang Anda dengar dan apa yang mendengar Anda: Audio dengan `Super + Ctrl + A` dan Bluetooth dengan `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bilah atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Masukkan perangkat ke mode pemasangan. Biasanya dengan menekan lama tombol daya atau tombol Bluetooth-nya sampai lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel ini memindai segera setelah terbuka. Jika Bluetooth mati, nyalakan dulu di panel.
3. Temukan perangkat di bawah _AVAILABLE_ dan tekan _Pair_.

Hanya itu. Perangkat berpindah ke atas ke _CONNECTED_, dan sejak saat itu perangkat terhubung kembali dengan sendirinya ketika dinyalakan di dekatnya. Perangkat tetap berada di panel di bawah _PAIRED_ selama jauh, di mana Anda dapat _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara terus keluar dari laptop setelah headphone terhubung, pilih headphone tersebut sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio memiliki tiga bagian:

- _OUTPUT_ memiliki volume, dan setiap tempat suara dapat pergi: speaker laptop, headphone, monitor melalui HDMI, speaker Bluetooth. Klik satu untuk mengirim semuanya ke sana, termasuk yang sudah diputar. AirPods dengan noise cancelling juga menampilkan baterainya dan tiga mode mendengarkan di sini: _Noiseless_ memblokir dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat ini dengan volumenya sendiri, jadi Anda dapat mengecilkan satu tab browser atau sebuah game tanpa menyentuh sisanya. Bagian ini hanya muncul selama ada sesuatu yang diputar.

Di keyboard, tombol volume dan bisu melakukan apa yang Anda harapkan, dan `Alt` dengan volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol bisu mikrofon membisukan mikrofon.

### Dari terminal

| Perintah | Fungsinya |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth menyala, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingat setelah reboot |
| `omarchy bluetooth scan` | Cari perangkat di sekitar |
| `omarchy bluetooth pair "AirPods Pro"` | Pasangkan, percayai, dan hubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol-tombol pada panel |
| `omarchy audio output switch` | Lompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah yang lebih halus |
| `omarchy audio input mute` | Bisukan atau suarakan mikrofon |

Jika suara atau Bluetooth berhenti bekerja sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Gugus kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang telah Anda nyalakan: jangan ganggu, lampu malam, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan merah selama sudo tanpa kata sandi atau [login tanpa kata sandi](49-security.md#passwordless-login) menyala. Glif-glif ini menyala ketika mode aktif dan jika tidak, tetap tidak mengganggu. Arahkan kursor tepat di sampingnya, di tempat yang tidak aktif akan berada, dan yang tidak aktif itu akan muncul memudar dalam keadaan redup, jadi Anda dapat mengklik satu untuk menyalakannya tanpa mengetahui hotkey-nya. Mengklik yang aktif akan mematikannya kembali. Satu lagi hanya untuk status: sesi jarak jauh menyala merah selama seseorang terhubung ke mesin ini melalui gliff. Mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Jika Anda lebih suka mereka selalu terlihat, atur `alwaysShow` ke `true` pada entri `omarchy.indicators` di [file konfigurasi](#the-config-file). Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda dapat memiliki lebih dari satu widget indikator, jadi bagian yang berbeda dapat menampilkan subset yang berbeda.

## Mengatur ulang bilah

Anda tidak harus membuka file konfigurasi untuk memindahkan sesuatu. Anda melakukannya dengan mouse:

- **Pindahkan bilah.** Ambil bagian kosong bilah di sekitar tengah dan seret ke arah tepi layar lain, dan bilah berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan diri (bilah vertikal kembali ke bentuk ringkas hanya-ikon). Klik dan tahan memulai seretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali ruang kosong yang sama itu untuk mengalihkan latar belakang bilah secara berurutan dari bening ke seperti kaca ke buram.
- **Pindahkan widget.** Seret widget apa pun untuk menyusun ulang atau melemparkannya ke bagian lain. Widget lain akan bergeser terpisah untuk memberi ruang di tempat widget itu akan mendarat.

Bagian tengah bilah adalah sebuah kotak: apa pun di dalamnya tetap berada di tengah sebagai satu grup, dan widget di kedua sisinya menggantung dari tepinya. Selama Anda menyeret widget, kotak ditampilkan sebagai garis luar, atau garis melintasi bilah ketika kosong, dan Anda dapat menjatuhkannya ke dalamnya atau di sampingnya. Ketika jatuhan akan mendarat di kotak, kotak membesar untuk menerima widget tersebut.

Widget yang Anda inginkan tetap ada tetapi tidak selalu terlihat dapat masuk ke laci tray: seret ke tray, dan laci terbuka untuk menerimanya. Widget itu berada di sana setelah ikon aplikasi, muncul kapan pun laci muncul, dan menjaga lacinya tetap terbuka selama panelnya terbuka. Seret kembali keluar ke bilah untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, _Appearance > Menu Bar_ memiliki posisi, dan _Background_ memilih bagaimana bilah digambar: _Opaque_, _Glassy_ (tembus pandang, dengan apa yang ada di belakangnya diburamkan), atau _Clear_.

Hal yang sama memiliki perintah, yang Anda inginkan untuk penataan [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambahkan atau menghapus widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang diketahui shell beserta id-nya, lalu:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Taskbar atau menu bar

Tiga widget lagi sudah terpasang dan mati secara default, untuk bilah yang bekerja seperti bilah pada komputer asal Anda. Widget-widget ini tampil pada bilah di sepanjang atas atau bawah.

| Widget | Apa itu | Cara menyalakannya |
| --- | --- | --- |
| Window list | Jendela-jendela ruang kerja berdasarkan ikon dan judul. Klik satu untuk memfokuskannya, atau untuk meminimalkan yang sedang Anda gunakan; klik tengah menutupnya | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menu untuk aplikasi yang sedang Anda gunakan dan jendelanya, dan satu untuk sistem ketika menu Omarchy tidak ada di bilah | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Versi Omarchy dan memori yang bebas | `omarchy plugin enable omarchy.screen-title` |

Daftar jendela dan menu bar juga mengembalikan jendela yang diminimalkan. Tanpa keduanya, dock yang mati akan muncul selama ada jendela yang diminimalkan.

Menu Omarchy dapat menampilkan sebuah kata di samping logonya, seperti Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Menyembunyikan bilah

`Super + Shift + Space` menyalakan/mematikan bilah. Panel dan hotkey tetap berfungsi, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

## File konfigurasi

Semuanya disimpan di `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Berikut versi yang dipangkas:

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

Setiap widget adalah satu entri di salah satu dari lima array tata letak, dan pengaturannya berada sebaris pada entri tersebut. Tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (apa yang dialihkan klik kanan secara berurutan), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bilah: semua yang ada di dalamnya dipusatkan di layar sebagai satu grup. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, begitulah jam tetap berada tepat di tengah bahkan ketika cuaca dan lencana pembaruan datang dan pergi. Masukkan lebih dari satu widget ke `center` dan mereka dipusatkan bersama; biarkan kosong dan `centerBegin` serta `centerEnd` bertemu di tengah bilah.

Satu aturan yang patut diinternalisasi: **setelah Anda memiliki `shell.json` sendiri, file itulah yang berlaku**. Sampai Anda menyesuaikan apa pun, shell membaca file default Omarchy. Begitu Anda menyeret widget, menjalankan `omarchy bar`, atau mengedit file sendiri, Anda memilikinya. Omarchy tidak menggabungkan default-nya ke file Anda, jadi widget default baru dalam rilis Omarchy mendatang tidak akan muncul di bilah Anda secara otomatis. `omarchy bar defaults` mengembalikan tata letak bawaan kapan pun Anda menginginkan awal yang bersih.

File yang sama juga menyimpan pengaturan waktu idle Anda di level atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
