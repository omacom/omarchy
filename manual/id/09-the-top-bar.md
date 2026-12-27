# Bilah Atas

Jalur di sepanjang bagian atas layarmu adalah bilah atas. Bilah ini menampilkan ruang kerjamu, jam, dan status suara, jaringan, baterai, dan hal lainnya, dan setiap ikon di dalamnya membuka panel tempat kamu mengubah hal-hal tersebut. Ini satu-satunya bagian desktop yang selalu tampil di layar, jadi penting untuk tahu apa fungsi semua glif kecil itu.

Bilah atas adalah bagian dari shell Omarchy, satu program yang juga menggambar menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Itulah kenapa temanya sangat pas dengan semua hal lain dan kenapa panel terbuka seketika alih-alih memulai aplikasi baru.

## Apa saja yang ada secara bawaan

Bilah atas punya tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator ruang kerja.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana pembaruan Omarchy.
- **Kanan:** baki sistem (ikon dari aplikasi yang berjalan), tata letak keyboard, agen, bluetooth, audio, jaringan, layar, dan daya.

![Bagian kiri bilah atas: logo Omarchy dan nomor ruang kerja](images/top-bar-left.webp)
![Bagian tengah bilah atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bilah atas: baki, lalu agen, bluetooth, audio, layar, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul saat ada sesuatu yang perlu disampaikan:

- Tata letak keyboard hanya muncul jika kamu sudah mengonfigurasi lebih dari satu tata letak atau metode input.
- Lencana pembaruan hanya muncul saat ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan saat webcam-mu sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan saat mikrofon itu terhubung.

## Mengklik di sana-sini

Hampir setiap widget melakukan sesuatu saat diklik kiri, klik kanan, dan klik tengah, dan beberapa merespons guliran. Ini bagian yang sering terlewat orang: tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / gulir |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Ruang kerja | Fokus ke ruang kerja itu di monitor ini | — | Gulir: ruang kerja berikutnya/sebelumnya |
| Jam | Popup kalender | Menggilir format label | Tengah: pemilih zona waktu |
| Jam dunia | Panel jam dunia | Segarkan | Tengah: segarkan |
| Cuaca | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · gulir: volume |
| Mikrofon | Bisukan mikrofon | — | Tengah: panel audio · gulir: volume input |
| Jaringan | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktif/nonaktifkan radio | — |
| Layar | Panel layar | — | Gulir: kecerahan |
| Daya | Panel daya | Aktif/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul album | Tengah: berikutnya · gulir: sebelumnya/berikutnya |
| Agen | Panel agen | Luncurkan agenmu | Tengah: segarkan penggunaan |
| Baki | Arahkan kursor untuk menampilkan laci | Klik kanan pada chevron untuk mengelola | — |
| Pembaruan Omarchy | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bilah atasmu langsung dari awal. Widget media (apa yang sedang diputar sekarang, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya sudah terpasang tetapi mati secara bawaan. Tambahkan jika kamu menginginkannya, seperti dijelaskan di bagian [mengatur ulang bilah](#rearranging-the-bar).

## Panel-panelnya

Mengklik ikon di bilah atas membuka panel, yaitu popup sungguhan dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Setiap panel juga punya hotkey, jadi kamu tidak perlu membidik glif 16 piksel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Jaringan |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Layar |
| `Super + Ctrl + P` | Daya |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Jam dunia |
| `Super + Ctrl + X` | Agen |
| `Super + Ctrl + 1-9` | Aktif/nonaktifkan panel ke-n di bagian kanan |

Bluetooth, Audio, Layar, dan Daya juga ada di menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selama ikonnya ada di bilah.

Panel-panel itu bukan sekadar tampilan informasi. Di sanalah kamu benar-benar melakukan sesuatu:

- **Audio** punya slider volume master, pemilih perangkat output, dan mixer per aplikasi, jadi kamu bisa mengecilkan satu tab browser itu tanpa menyentuh yang lainnya.
- **Network** memindai Wi-Fi, menampilkan kekuatan sinyal, menghubungkan, dan memungkinkanmu memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkatmu dengan hubungkan/putuskan dan tingkat baterai. Memasangkan perangkat baru dibahas di bagian [suara dan Bluetooth](#sound-and-bluetooth).
- **Power** menampilkan muatan, ukuran, dan kesehatan bateraimu, dan berapa banyak baterai yang dipakai tidur terakhir. Panel ini memetakan 24 jam terakhir tingkat baterai dan waktu saat terhubung ke daya (arahkan kursor ke satu jam untuk melihat apa yang dipakainya) di samping waktu layar menyalamu. Panel ini juga membatasi pengisian daya untuk menjaga baterai (dengan pengisian satu kali hingga 100% untuk saat kamu bepergian), dan mengganti profil daya (panel ini mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menampilkan satu layar pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan laju penyegarannya. Dengan lebih dari satu layar, peta di bawah menampilkan semuanya pada ukuran relatifnya: seret satu di samping yang lain untuk mengaturnya, klik kanan satu untuk memutarnya, atau ganti seluruh penyiapan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Clock** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menjaga satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan beritahu di mana kamu berada. Pilih tempat di zona waktu lain dan jam sistem ikut berpindah ke sana juga, yang praktis saat kamu bepergian. Arahkan kursor ke kota dan klik tombol orang untuk memberi tahu siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk membawa wajah mereka ikut serta.

Setiap panel menerima keyboard maupun mouse: tombol panah bergerak, `Return` mengaktifkan, `Tab` melangkah ke panel sebelahnya, dan `Esc` menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewati baki karena baki tidak punya panel sendiri. Jadi nomornya cocok dengan ikon yang akan kamu tunjuk.

### Tailscale dan Dropbox

Dua widget lagi muncul di bilah atas hanya setelah kamu memasang layanan yang cocok dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet-mu (jaringan pribadi yang dibuat Tailscale dari mesin-mesinmu), beralih antar akun, dan memilih exit node, yaitu mesin yang dilalui lalu lintas internetmu untuk keluar (mesin milikmu sendiri dan wilayah Mullvad sama-sama muncul di daftar itu).

Panel ini juga menjelajahi mesin-mesinmu. Dengan satu mesin terpilih, `s` mengirim berkas ke mesin itu lewat Taildrop, transfer berkas dari Tailscale, yang merupakan cara tercepat untuk memindahkan berkas ke ponselmu atau laptop lain. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim di setiap baris mesin, kalau kamu lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menampilkan berapa banyak penyimpanan yang sudah kamu pakai, dan mencantumkan berkas yang baru disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya dari bilah atas lagi.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang kamu dengar dan apa yang mendengarmu: Audio di `Super + Ctrl + A` dan Bluetooth di `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bilah atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Letakkan perangkat dalam mode pemasangan. Biasanya itu berarti menekan lama tombol daya atau tombol Bluetooth-nya sampai lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel memindai segera setelah dibuka. Jika Bluetooth mati, nyalakan dulu di panel.
3. Temukan perangkat di bawah _AVAILABLE_ dan tekan _Pair_.

Selesai. Perangkat berpindah ke _CONNECTED_, dan mulai saat itu perangkat terhubung kembali sendiri saat dinyalakan di dekatmu. Perangkat tetap ada di panel di bawah _PAIRED_ saat sedang jauh, di mana kamu bisa _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara tetap keluar dari laptop setelah headphone terhubung, pilih headphone sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio punya tiga bagian:

- _OUTPUT_ punya volume, dan setiap tempat suara bisa pergi: speaker laptop, headphone, monitor lewat HDMI, speaker Bluetooth. Klik satu untuk mengirim semua suara ke sana, termasuk yang sudah diputar. AirPods dengan peredam bising juga menampilkan baterainya dan tiga mode mendengarkan di sini: _Noiseless_ memblokir dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat ini dengan volumenya sendiri, jadi kamu bisa mengecilkan satu tab browser atau game tanpa menyentuh yang lain. Bagian ini hanya muncul saat ada sesuatu yang diputar.

Di keyboard, tombol volume dan bisu melakukan apa yang kamu harapkan, dan `Alt` dengan volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol bisu mikrofon membisukan mikrofon.

### Dari terminal

| Perintah | Apa fungsinya |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth menyala, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingat setelah reboot |
| `omarchy bluetooth scan` | Cari perangkat di sekitar |
| `omarchy bluetooth pair "AirPods Pro"` | Pasangkan, percayai, dan hubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol di panel |
| `omarchy audio output switch` | Lompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Bisukan atau nyalakan mikrofon |

Jika suara atau Bluetooth berhenti bekerja sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Kelompok kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang sudah kamu nyalakan: jangan ganggu, lampu malam, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan merah saat sudo tanpa kata sandi atau [login tanpa kata sandi](49-security.md#passwordless-login) menyala. Glif menyala saat mode aktif dan jika tidak, glif tetap tidak mengganggu. Arahkan kursor tepat di sampingnya, di tempat glif yang tidak aktif akan duduk, dan glif yang tidak aktif itu memudar masuk dalam keadaan redup, jadi kamu bisa mengklik satu untuk menyalakannya tanpa tahu hotkey-nya. Mengklik yang aktif mematikannya lagi. Satu lagi hanya untuk status: sesi jarak jauh menyala merah saat seseorang terhubung ke mesin ini lewat gliff. Mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Jika kamu lebih suka glif selalu terlihat, tetapkan `alwaysShow` ke `true` pada entri `omarchy.indicators` di [berkas konfigurasi](#the-config-file). Dan jika kamu hanya peduli pada beberapa di antaranya, cantumkan yang kamu inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Kamu bisa punya lebih dari satu widget indikator, jadi bagian yang berbeda bisa menampilkan subset yang berbeda.

## Mengatur ulang bilah

Kamu tidak perlu membuka berkas konfigurasi untuk memindahkan sesuatu. Kamu melakukannya dengan mouse:

- **Pindahkan bilah.** Ambil bagian kosong bilah di sekitar tengah dan seret ke tepi layar lain, dan bilah berpindah ke sana. Kiri, kanan, atas, atau bawah semua bisa, dan setiap widget menyesuaikan (bilah vertikal kembali ke bentuk ringkas hanya-ikon). Klik-dan-tahan memulai seretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali pada ruang kosong yang sama untuk menggilir latar belakang bilah dari bening menjadi seperti kaca menjadi buram.
- **Pindahkan widget.** Seret widget apa pun untuk menyusun ulang atau melemparkannya ke bagian lain. Widget lain bergeser terpisah untuk memberi ruang di tempat widget itu akan mendarat.

Bagian tengah bilah adalah sebuah kotak: apa pun yang ada di dalamnya tetap terpusat sebagai satu kelompok, dan widget di kedua sisinya menggantung di tepinya. Saat kamu menyeret widget, kotak tampil sebagai garis luar, atau garis melintasi bilah saat kosong, dan kamu bisa menjatuhkannya ke dalam kotak atau di sampingnya. Saat jatuhan akan mendarat di kotak, kotak membesar untuk menerima widget itu.

Widget yang kamu inginkan ada di sekitar tetapi tidak selalu terlihat bisa masuk ke laci baki: seret ke baki, dan laci terbuka untuk menerimanya. Widget duduk di sana setelah ikon aplikasi, muncul setiap kali laci muncul, dan menjaga lacinya tetap terbuka saat panelnya terbuka. Seret kembali keluar ke bilah untuk mengembalikannya.

Jika kamu lebih suka memilih dari menu, _Appearance > Menu Bar_ punya posisi, dan _Background_ memilih cara bilah digambar: _Opaque_, _Glassy_ (tembus pandang, dengan apa yang ada di belakangnya dikaburkan), atau _Clear_.

Hal yang sama punya perintah, yang merupakan pilihan yang kamu inginkan untuk penyiapan [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambah atau menghapus widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang diketahui shell dengan id-nya, lalu:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Bilah tugas atau bilah menu

Tiga widget lagi sudah terpasang dan mati secara bawaan, untuk bilah yang bekerja seperti bilah di komputer asalmu. Widget-widget itu tampil di bilah di sepanjang atas atau bawah.

| Widget | Apa itu | Cara menyalakannya |
| --- | --- | --- |
| Daftar jendela | Jendela ruang kerja berdasarkan ikon dan judul. Klik satu untuk memfokuskannya, atau untuk meminimalkan jendela yang sedang kamu pakai; klik tengah menutupnya | `omarchy plugin enable omarchy.window-list` |
| Bilah menu | Menu untuk aplikasi yang sedang kamu pakai dan jendelanya, dan satu untuk sistem saat menu Omarchy tidak ada di bilah | `omarchy plugin enable omarchy.menu-bar` |
| Judul layar | Versi Omarchy dan memori yang bebas | `omarchy plugin enable omarchy.screen-title` |

Daftar jendela dan bilah menu juga mengembalikan jendela yang diminimalkan, jadi dengan salah satunya menyala kamu bisa mematikan dock dan tetap bisa meminimalkan.

Menu Omarchy bisa membawa kata di samping logonya, seperti Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Menyembunyikan bilah

`Super + Shift + Space` mengaktifkan dan menonaktifkan bilah. Panel dan hotkey tetap bekerja, kamu hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

## Berkas konfigurasi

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

Setiap widget adalah satu entri di salah satu dari lima array tata letak, dan pengaturannya duduk sebaris pada entri itu. Tidak ada berkas pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang digilir klik kanan), dan `verticalFormat` milik jam semuanya hidup tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bilah: semua yang ada di dalamnya terpusat di layar sebagai satu kelompok. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, yang membuat jam tetap tepat di tengah bahkan saat cuaca dan lencana pembaruan datang dan pergi. Letakkan lebih dari satu widget di `center` dan widget-widget itu terpusat bersama; biarkan kosong dan `centerBegin` serta `centerEnd` bertemu di tengah bilah.

Satu aturan yang patut diinternalisasi: **setelah kamu punya `shell.json` milikmu sendiri, berkas itulah yang berlaku**. Sampai kamu menyesuaikan apa pun, shell membaca berkas bawaan Omarchy. Begitu kamu menyeret widget, menjalankan `omarchy bar`, atau mengedit berkas sendiri, kamu memilikinya. Omarchy tidak menggabungkan bawaan-bawaannya ke berkasmu, jadi widget bawaan baru di rilis Omarchy mendatang tidak akan muncul di bilahmu secara otomatis. `omarchy bar defaults` mengembalikan tata letak bawaan kapan pun kamu menginginkan lembaran bersih.

Berkas yang sama juga menyimpan waktu idle-mu di tingkat atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
