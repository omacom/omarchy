# Bilah Atas

Jalur di sepanjang bagian atas layar Anda adalah bilah atas. Bilah ini menampilkan workspace Anda, jam, dan keadaan suara, jaringan, baterai, dan sisanya, dan setiap ikon di dalamnya membuka panel tempat Anda mengubah hal-hal tersebut. Ini adalah satu-satunya bagian desktop yang selalu ada di layar, jadi ada baiknya mengetahui fungsi semua glif kecil itu.

Bilah atas adalah bagian dari shell Omarchy, program tunggal yang juga menggambar menu, notifikasi, popup volume dan kecerahan, dan layar kunci. Itulah mengapa temanya sangat pas dengan semua hal lainnya dan mengapa sebuah panel terbuka seketika alih-alih memulai aplikasi baru.

## Apa saja yang ada di dalamnya secara default

Bilah atas memiliki tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator workspace.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana pembaruan Omarchy.
- **Kanan:** system tray (ikon dari aplikasi yang sedang berjalan), tata letak keyboard, agents, bluetooth, audio, jaringan, tampilan, dan daya.

![Bagian kiri bilah atas: logo Omarchy dan nomor workspace](images/top-bar-left.webp)
![Bagian tengah bilah atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bilah atas: tray, lalu agents, bluetooth, audio, tampilan, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul saat mereka memiliki sesuatu untuk dikatakan:

- Tata letak keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu tata letak atau metode input.
- Lencana pembaruan hanya muncul saat ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di kanan saat webcam Anda sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya.
- Widget Shure MV7+ muncul di kanan saat mikrofon itu terpasang.

## Mengklik sana-sini

Hampir setiap widget melakukan sesuatu pada klik kiri, kanan, dan tengah, dan beberapa merespons guliran. Ini adalah bagian yang terlewatkan orang: tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / gulir |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Workspaces | Fokuskan workspace itu di monitor ini | — | Gulir: workspace berikutnya/sebelumnya |
| Jam | Popup kalender | Gilir format label | Tengah: pemilih zona waktu |
| Jam dunia | Panel jam dunia | Segarkan | Tengah: segarkan |
| Cuaca | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · gulir: volume |
| Mikrofon | Bisukan mic | — | Tengah: panel audio · gulir: volume input |
| Jaringan | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktifkan/nonaktifkan radio | — |
| Tampilan | Panel tampilan | — | Gulir: kecerahan |
| Daya | Panel daya | Aktifkan/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul album | Tengah: berikutnya · gulir: sebelumnya/berikutnya |
| Agents | Panel Agents | Luncurkan agent Anda | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk menampilkan laci | Klik kanan pada chevron untuk mengelola | — |
| Pembaruan Omarchy | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bilah atas Anda sejak awal. Widget media (apa yang sedang diputar sekarang, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya sudah terpasang tetapi nonaktif secara default. Tambahkan jika Anda menginginkannya, seperti dijelaskan di bawah [mengatur ulang bilah](#rearranging-the-bar).

## Panel-panelnya

Mengklik ikon di bilah atas membuka panel, yaitu popup yang sesungguhnya dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak perlu membidik glif 16 piksel:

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
| `Super + Ctrl + 1-9` | Aktifkan/nonaktifkan panel ke-n di bagian kanan |

Panel-panel itu bukan sekadar tampilan bacaan. Di sanalah Anda benar-benar melakukan halnya:

- **Audio** memiliki slider volume master, pemilih perangkat output, dan mixer per aplikasi, jadi Anda dapat mengecilkan satu tab browser itu tanpa menyentuh semua hal lainnya.
- **Network** memindai Wi-Fi, menunjukkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan hubungkan/putuskan dan level baterai. Memasangkan perangkat baru dibahas di bawah [suara dan Bluetooth](#sound-and-bluetooth).
- **Power** menunjukkan muatan, ukuran, dan kesehatan baterai Anda, serta berapa banyak baterai yang digunakan tidur terakhir. Ini membuat grafik level baterai 24 jam terakhir dan waktu menggunakan daya (arahkan kursor ke satu jam untuk melihat apa yang digunakannya) di samping waktu layar menyala Anda. Ini juga membatasi pengisian daya untuk menghemat baterai (dengan pengisian satu kali hingga 100% untuk saat Anda bepergian), dan mengganti profil daya (ia mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menunjukkan satu tampilan pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Dengan lebih dari satu layar, peta di bawah menunjukkan semuanya pada ukuran relatifnya: seret satu di samping yang lain untuk mengaturnya, klik kanan satu untuk memutarnya, atau alihkan seluruh pengaturan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Clock** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menyimpan satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan katakan di mana Anda berada. Pilih tempat di zona waktu lain dan jam sistem juga ikut pindah ke sana, yang berguna saat Anda bepergian. Arahkan kursor ke kota dan klik tombol orang untuk mengatakan siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk membawa serta wajah mereka.

Setiap panel menerima keyboard maupun mouse: tombol panah bergerak, `Return` mengaktifkan, `Tab` melangkah ke panel sebelahnya, dan `Esc` menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewati tray karena tray tidak memiliki panel sendiri. Jadi angkanya cocok dengan ikon yang akan Anda tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bilah atas hanya setelah Anda memasang layanan yang cocok dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet Anda (jaringan pribadi yang dibuat Tailscale dari mesin-mesin Anda), beralih antar akun, dan memilih exit node, mesin yang menjadi tempat lalu lintas internet Anda keluar (mesin Anda sendiri dan wilayah Mullvad sama-sama muncul dalam daftar itu).

Panel ini juga menelusuri mesin-mesin Anda. Dengan satu mesin terpilih, `s` mengirim file ke mesin itu melalui Taildrop, transfer file Tailscale, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim di setiap baris mesin, jika Anda lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menunjukkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru saja disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya dari bilah atas.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang Anda dengar dan apa yang mendengar Anda: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bilah atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Masukkan perangkat ke mode pemasangan. Itu biasanya menekan lama tombol daya atau tombol Bluetooth-nya hingga lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel memindai segera setelah terbuka. Jika Bluetooth mati, nyalakan dulu di panel.
3. Temukan perangkat di bawah _AVAILABLE_ dan tekan _Pair_.

Selesai. Perangkat berpindah ke atas ke _CONNECTED_, dan sejak saat itu perangkat terhubung kembali dengan sendirinya saat dinyalakan di dekat Anda. Perangkat tetap ada di panel di bawah _PAIRED_ saat sedang jauh, di mana Anda dapat _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara terus keluar dari laptop setelah headphone terhubung, pilih headphone sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio memiliki tiga bagian:

- _OUTPUT_ memiliki volume, dan setiap tempat suara bisa pergi: speaker laptop, headphone, monitor melalui HDMI, speaker Bluetooth. Klik satu untuk mengirim semuanya ke sana, termasuk yang sudah sedang diputar.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat ini dengan volumenya sendiri, jadi Anda dapat mengecilkan satu tab browser atau game tanpa menyentuh yang lainnya. Ini hanya muncul saat ada sesuatu yang sedang diputar.

Di keyboard, tombol volume dan bisu melakukan apa yang Anda harapkan, dan `Alt` dengan volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol bisu mikrofon membisukan mic.

### Dari terminal

| Perintah | Apa fungsinya |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth menyala, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingat di seluruh reboot |
| `omarchy bluetooth scan` | Cari perangkat di sekitar |
| `omarchy bluetooth pair "AirPods Pro"` | Pasangkan, percayai, dan hubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol-tombol panel |
| `omarchy audio output switch` | Lompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Bisukan atau suarakan mikrofon |

Jika suara atau Bluetooth berhenti bekerja sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Gugus kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang telah Anda aktifkan: jangan ganggu, lampu malam, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, ditambah peringatan merah saat sudo tanpa kata sandi atau [login tanpa kata sandi](49-security.md#passwordless-login) aktif. Mereka menyala saat mode aktif dan selain itu tidak menghalangi. Arahkan kursor tepat di samping mereka, di tempat yang tidak aktif akan duduk, dan yang tidak aktif itu memudar masuk dalam keadaan redup, jadi Anda dapat mengklik satu untuk mengaktifkannya tanpa mengetahui hotkey-nya. Mengklik yang aktif akan mematikannya kembali. Satu lagi hanya status: sesi jarak jauh menyala merah saat seseorang terhubung ke mesin ini melalui gliff. Mode-mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Jika Anda lebih suka mereka selalu terlihat, atur `alwaysShow` ke `true` pada entri `omarchy.indicators` di [file konfigurasi](#the-config-file). Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda dapat memiliki lebih dari satu widget indikator, jadi bagian yang berbeda dapat menampilkan subset yang berbeda.

## Mengatur ulang bilah

Anda tidak harus membuka file konfigurasi untuk memindahkan sesuatu. Anda melakukannya dengan mouse:

- **Pindahkan bilah.** Ambil bagian kosong bilah di sekitar tengah dan seret ke tepi layar lain, dan bilah berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya bekerja, dan setiap widget beradaptasi (bilah vertikal kembali ke bentuk ringkas hanya-ikon). Klik-dan-tahan memulai seretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali ruang kosong yang sama itu untuk menggilir latar belakang bilah dari bening ke seperti kaca ke buram.
- **Pindahkan widget.** Seret widget apa pun untuk mengurutkannya ulang atau lemparkan ke bagian lain. Widget lain bergeser terpisah untuk memberi ruang di tempat widget itu akan mendarat.

Bagian tengah bilah adalah sebuah kotak: apa pun yang ada di dalamnya tetap terpusat sebagai satu grup, dan widget di kedua sisinya menggantung dari tepinya. Saat Anda menyeret widget, kotak ditampilkan sebagai outline, atau garis melintasi bilah saat kosong, dan Anda dapat menjatuhkannya ke dalamnya atau di sampingnya. Saat jatuhan akan mendarat di kotak, kotak membesar untuk menerima widget itu.

Widget yang Anda inginkan ada di sekitar tetapi tidak selalu terlihat dapat masuk ke laci tray: seret ke tray, dan laci terbuka untuk menerimanya. Widget itu duduk di sana setelah ikon aplikasi, muncul kapan pun laci muncul, dan tetap membuka lacinya saat panelnya terbuka. Seret kembali keluar ke bilah untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, _Appearance > Menu Bar_ memiliki posisi, dan _Background_ memilih bagaimana bilah digambar: _Opaque_, _Glassy_ (tembus pandang, dengan apa yang ada di belakangnya diburamkan), atau _Clear_.

Hal yang sama memiliki perintah, yang merupakan apa yang Anda inginkan untuk pengaturan [dotfiles](44-dotfiles.md):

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

## Menyembunyikan bilah

`Super + Shift + Space` mengaktifkan/nonaktifkan bilah. Panel dan hotkey tetap bekerja, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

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

Setiap widget adalah satu entri di salah satu dari lima array tata letak, dan pengaturannya duduk sebaris pada entri itu. Tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang digilir klik kanan), dan `verticalFormat` jam semuanya tinggal tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bilah: semua yang ada di dalamnya terpusat di layar sebagai satu grup. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, yang merupakan cara jam tetap tepat di tengah bahkan saat cuaca dan lencana pembaruan datang dan pergi. Masukkan lebih dari satu widget di `center` dan mereka terpusat bersama; biarkan kosong dan `centerBegin` serta `centerEnd` bertemu di tengah bilah.

Satu aturan yang layak diinternalisasi: **setelah Anda memiliki `shell.json` Anda sendiri, itulah yang berlaku**. Sampai Anda menyesuaikan apa pun, shell membaca file default Omarchy. Begitu Anda menyeret widget, menjalankan `omarchy bar`, atau mengedit file sendiri, Anda memilikinya. Omarchy tidak menggabungkan default-nya ke file Anda, jadi widget default baru dalam rilis Omarchy mendatang tidak akan muncul di bilah Anda secara otomatis. `omarchy bar defaults` mengembalikan tata letak bawaan kapan pun Anda menginginkan lembaran bersih.

File yang sama juga menyimpan waktu idle Anda di level atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
