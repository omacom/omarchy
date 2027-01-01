# Bilah Atas

Jalur di sepanjang bagian atas layar Anda adalah bilah atas. Bilah ini menampilkan workspace Anda, jam, serta keadaan suara, jaringan, baterai, dan hal-hal lainnya, dan setiap ikon di dalamnya membuka panel tempat Anda mengubah hal-hal tersebut. Ini satu-satunya bagian desktop yang selalu ada di layar, jadi ada baiknya Anda tahu apa fungsi semua glif kecil itu.

Bilah atas adalah bagian dari shell Omarchy, program tunggal yang juga menggambar menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Karena itulah temanya selaras sempurna dengan semua hal lainnya dan panel bisa terbuka seketika alih-alih memulai aplikasi baru.

## Apa saja yang ada di dalamnya secara default

Bilah atas memiliki tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator workspace.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana pembaruan Omarchy.
- **Kanan:** system tray (ikon dari aplikasi yang sedang berjalan), layout keyboard, agents, bluetooth, audio, jaringan, display, dan daya. Ketika beberapa orang [berbagi komputer](49-security.md#sharing-a-computer), ada ikon di ujungnya untuk beralih di antara mereka.

![Bagian kiri bilah atas: logo Omarchy dan nomor workspace](images/top-bar-left.webp)
![Bagian tengah bilah atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bilah atas: tray, lalu agents, bluetooth, audio, display, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul ketika mereka punya sesuatu untuk disampaikan:

- Layout keyboard hanya muncul jika Anda telah mengonfigurasi lebih dari satu layout atau metode input.
- Lencana pembaruan hanya muncul ketika ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di kanan saat webcam Anda sedang digunakan, dengan gamma, kontras, dan saturasi untuk gambarnya.
- Widget Shure MV7+ muncul di kanan saat mikrofon itu terhubung.

## Mengklik sana-sini

Hampir setiap widget melakukan sesuatu pada klik kiri, kanan, dan tengah, dan beberapa di antaranya merespons scroll. Ini bagian yang sering dilewatkan orang: tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / scroll |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Workspaces | Fokuskan workspace itu di monitor ini | — | Scroll: workspace berikutnya/sebelumnya |
| Clock | Popup kalender | Gilir format label | Tengah: pemilih zona waktu |
| World clock | Panel jam dunia | Segarkan | Tengah: segarkan |
| Weather | Popup prakiraan | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · scroll: volume |
| Microphone | Bisukan mic | — | Tengah: panel audio · scroll: volume input |
| Network | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktifkan/nonaktifkan radio | — |
| Display | Panel display | — | Scroll: kecerahan |
| Power | Panel daya | Aktifkan/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup sampul album | Tengah: berikutnya · scroll: sebelumnya/berikutnya |
| Agents | Panel Agents | Luncurkan agent Anda | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk menampilkan drawer | Klik kanan pada chevron untuk mengelola | — |
| Omarchy update | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu langsung ada di bilah atas Anda sejak awal. Widget media (apa yang sedang diputar sekarang, dengan trek dan artis yang bergulir) dan widget mikrofon keduanya sudah bawaan tetapi nonaktif secara default. Tambahkan keduanya jika Anda menginginkannya, seperti dijelaskan di bawah [mengatur ulang bilah](#rearranging-the-bar).

## Panel-panelnya

Mengklik ikon di bilah atas membuka panel, yaitu popup sungguhan dengan slider, daftar, dan navigasi keyboard alih-alih tooltip. Masing-masing juga memiliki hotkey, jadi Anda tidak perlu membidik glif 16 piksel:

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

Bluetooth, Audio, Display, dan Power juga ada di menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selama ikonnya ada di bilah.

Panel-panel itu bukan sekadar tampilan. Di situlah Anda benar-benar melakukan halnya:

- **Audio** memiliki slider volume utama, pemilih perangkat output, dan mixer per aplikasi, jadi Anda bisa menurunkan suara satu tab browser itu tanpa menyentuh hal lainnya.
- **Network** memindai Wi-Fi, menunjukkan kekuatan sinyal, menghubungkan, dan memungkinkan Anda memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat Anda dengan hubungkan/putuskan dan tingkat baterai. Memasangkan perangkat baru dibahas di bawah [suara dan Bluetooth](#sound-and-bluetooth).
- **Power** menunjukkan tingkat daya baterai Anda, ukuran, dan kesehatannya, serta berapa banyak baterai yang digunakan oleh tidur terakhir. Panel ini membuat grafik tingkat baterai selama 24 jam terakhir dan waktu saat menggunakan daya listrik (arahkan kursor ke satu jam untuk melihat apa yang digunakannya) di samping waktu layar menyala Anda. Panel ini juga membatasi pengisian daya untuk menghemat baterai (dengan pengisian satu kali hingga 100% untuk saat Anda bepergian), dan beralih profil daya (ia mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menunjukkan satu display pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Dengan lebih dari satu layar, peta di bawahnya menunjukkan semuanya pada ukuran relatifnya: seret satu layar ke samping layar lain untuk mengaturnya, klik kanan satu layar untuk memutarnya, atau alihkan seluruh penataan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Clock** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menyimpan satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan beritahu di mana Anda berada. Pilih tempat di zona waktu lain dan jam sistem juga berpindah ke sana, yang berguna saat Anda bepergian. Arahkan kursor ke sebuah kota dan klik tombol orang untuk mengatakan siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk membawa wajah mereka ikut serta.

Setiap panel menerima keyboard maupun mouse: tombol panah untuk bergerak, `Return` untuk mengaktifkan, `Tab` untuk melangkah ke panel sebelahnya, dan `Esc` untuk menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, dengan melewati tray karena tray tidak memiliki panel sendiri. Jadi nomornya cocok dengan ikon yang akan Anda tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bilah atas hanya setelah Anda menginstal layanan yang cocok dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan-layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet Anda (jaringan pribadi yang dibuat Tailscale dari mesin-mesin Anda), beralih antar akun, dan memilih exit node, yaitu mesin tempat lalu lintas internet Anda keluar (mesin Anda sendiri dan wilayah Mullvad keduanya muncul di daftar itu).

Panel ini juga menelusuri mesin-mesin Anda. Dengan satu mesin dipilih, `s` mengirim file ke mesin itu melalui Taildrop, transfer file dari Tailscale, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain Anda. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS lengkapnya. Ada tombol kirim di setiap baris mesin juga, jika Anda lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menunjukkan berapa banyak penyimpanan yang telah Anda gunakan, dan mencantumkan file yang baru saja disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya dari bilah atas.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang Anda dengar dan apa yang mendengar Anda: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bilah atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Masukkan perangkat ke mode pairing. Itu biasanya berarti menekan lama tombol daya atau tombol Bluetooth-nya hingga sebuah lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel ini langsung memindai begitu terbuka. Jika Bluetooth mati, nyalakan dulu di panel.
3. Temukan perangkat di bawah _AVAILABLE_ dan tekan _Pair_.

Selesai. Perangkat berpindah ke _CONNECTED_, dan mulai saat itu ia terhubung kembali dengan sendirinya saat dinyalakan di dekat Anda. Ia tetap berada di panel di bawah _PAIRED_ saat sedang jauh, di mana Anda bisa _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara terus keluar dari laptop setelah headphone terhubung, pilih headphone sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio memiliki tiga bagian:

- _OUTPUT_ memiliki volume, dan setiap tempat suara bisa diarahkan: speaker laptop, headphone, monitor melalui HDMI, speaker Bluetooth. Klik satu tempat untuk mengirim semuanya ke sana, termasuk yang sudah sedang diputar. AirPods dengan noise cancelling juga menunjukkan baterainya dan tiga mode mendengarkan di sini: _Noiseless_ memblokir dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat ini dengan volumenya sendiri, jadi Anda bisa menurunkan suara satu tab browser atau sebuah game tanpa menyentuh yang lainnya. Bagian ini hanya muncul saat ada sesuatu yang sedang diputar.

Di keyboard, tombol volume dan bisu melakukan apa yang Anda harapkan, dan `Alt` bersama volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol bisu mikrofon membisukan mic.

### Dari terminal

| Perintah | Apa fungsinya |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth menyala, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingat di seluruh reboot |
| `omarchy bluetooth scan` | Mencari perangkat di sekitar |
| `omarchy bluetooth pair "AirPods Pro"` | Memasangkan, memercayai, dan menghubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol-tombol di panel |
| `omarchy audio output switch` | Melompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Membisukan atau membunyikan mikrofon |

Jika suara atau Bluetooth berhenti bekerja sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Gugusan kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode-mode yang telah Anda nyalakan: jangan ganggu, lampu malam, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan tetap terjaga, plus peringatan, berwarna merah di sebagian besar tema, saat sudo tanpa kata sandi atau [login tanpa kata sandi](49-security.md#passwordless-login) menyala. Glif-glif ini menyala saat mode aktif dan selain itu tidak mengganggu. Arahkan kursor tepat di sampingnya, di tempat glif yang tidak aktif akan berada, dan glif yang tidak aktif itu akan memudar masuk dalam keadaan redup, jadi Anda bisa mengklik satu untuk menyalakannya tanpa mengetahui hotkey-nya. Mengklik glif yang aktif akan mematikannya kembali. Satu lagi hanya berupa status: sesi remote menyala merah saat seseorang terhubung ke mesin ini melalui gliff. Mode-mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Saat [Omarchy Dictation](15-text-extraction-dictation.md) sedang mendengarkan, sebuah mikrofon muncul di bilah. Klik mikrofon itu untuk berhenti merekam dan menempelkan teksnya.

Jika Anda lebih suka glif-glif itu selalu terlihat, atur `alwaysShow` ke `true` pada entri `omarchy.indicators` di [file konfigurasi](#the-config-file). Dan jika Anda hanya peduli pada beberapa di antaranya, cantumkan yang Anda inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Anda bisa memiliki lebih dari satu widget indikator, jadi bagian yang berbeda bisa menampilkan subset yang berbeda.

## Mengatur ulang bilah

Anda tidak perlu membuka file konfigurasi untuk memindahkan sesuatu. Anda melakukannya dengan mouse:

- **Pindahkan bilah.** Ambil bagian kosong bilah di sekitar tengah dan seret ke tepi layar lain, dan bilah akan berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya bisa, dan setiap widget menyesuaikan diri (bilah vertikal kembali ke bentuk ringkas hanya-ikon). Klik dan tahan memulai seretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali ruang kosong yang sama itu untuk menggilir latar belakang bilah dari transparan ke seperti kaca ke buram.
- **Pindahkan widget.** Seret widget apa pun untuk mengurutkannya ulang atau melemparkannya ke bagian lain. Widget-widget lain akan bergeser membuka ruang di tempat widget itu akan mendarat.

Bagian tengah bilah adalah sebuah kotak: apa pun di dalamnya tetap terpusat sebagai satu grup, dan widget di kedua sisinya menggantung di tepi-tepinya. Saat Anda menyeret sebuah widget, kotak ditampilkan sebagai garis luar, atau sebagai garis melintasi bilah saat kotak itu kosong, dan Anda bisa menjatuhkan widget ke dalamnya atau di sampingnya. Saat sebuah jatuhan akan mendarat di dalam kotak, kotak itu membesar untuk menerima widget tersebut.

Widget yang Anda inginkan tetap ada tetapi tidak selalu terlihat bisa dimasukkan ke drawer tray: seret widget itu ke tray, dan drawer akan terbuka untuk menerimanya. Widget itu berada di sana setelah ikon-ikon aplikasi, muncul kapan pun drawer muncul, dan menjaga drawer-nya tetap terbuka saat panelnya sedang terbuka. Seret widget itu kembali keluar ke bilah untuk mengembalikannya.

Jika Anda lebih suka memilih dari menu, _Appearance > Menu Bar_ menyediakan posisinya, dan _Background_ memilih bagaimana bilah digambar: _Opaque_, _Glassy_ (tembus pandang, dengan apa yang ada di belakangnya diburamkan), atau _Clear_.

Hal yang sama juga memiliki perintah, yang Anda perlukan untuk penataan [dotfiles](44-dotfiles.md):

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

### Taskbar atau bilah menu

Tiga widget lagi sudah bawaan dan nonaktif secara default, untuk bilah yang bekerja seperti bilah di komputer asal Anda. Widget-widget ini tampil di bilah di sepanjang bagian atas atau bawah.

| Widget | Apa itu | Cara menyalakannya |
| --- | --- | --- |
| Window list | Jendela-jendela workspace berdasarkan ikon dan judul. Klik satu untuk memfokuskannya, atau untuk meminimalkan jendela yang sedang Anda gunakan; klik tengah menutupnya | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menu untuk aplikasi yang sedang Anda gunakan dan jendela-jendelanya, dan satu menu untuk sistem saat menu Omarchy tidak ada di bilah | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Versi Omarchy dan memori yang bebas | `omarchy plugin enable omarchy.screen-title` |

Daftar jendela dan bilah menu juga membawa kembali jendela yang diminimalkan. Tanpa keduanya, dock yang nonaktif akan keluar saat sebuah jendela diminimalkan.

Menu Omarchy bisa membawa sebuah kata di samping logonya, seperti Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu terbuka di tengah layar. Agar menu terbuka menempel pada tombolnya, seperti yang dilakukan menu start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Menyembunyikan bilah

`Super + Shift + Space` mengaktifkan/menonaktifkan bilah. Panel dan hotkey tetap berfungsi, Anda hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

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

Setiap widget adalah satu entri di salah satu dari lima array layout, dan pengaturannya berada sebaris pada entri itu. Tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang digilir oleh klik kanan), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bilah: semua yang ada di dalamnya terpusat di layar sebagai satu grup. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, dan begitulah jam tetap tepat di tengah bahkan saat cuaca dan lencana pembaruan datang dan pergi. Letakkan lebih dari satu widget di `center` dan widget-widget itu akan terpusat bersama; biarkan `center` kosong dan `centerBegin` serta `centerEnd` akan bertemu di tengah bilah.

Satu aturan yang patut Anda internalisasi: **setelah Anda memiliki `shell.json` sendiri, file itulah yang berlaku**. Hingga Anda menyesuaikan apa pun, shell membaca file default Omarchy. Begitu Anda menyeret sebuah widget, menjalankan `omarchy bar`, atau mengedit file itu sendiri, file itu menjadi milik Anda. Omarchy tidak menggabungkan default-nya ke dalam file Anda, jadi widget default baru di rilis Omarchy mendatang tidak akan muncul di bilah Anda secara otomatis. `omarchy bar defaults` mengembalikan layout bawaan kapan pun Anda menginginkan awal yang bersih.

File yang sama juga menyimpan pengaturan waktu idle Anda di tingkat atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
