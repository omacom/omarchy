# Bar Atas

Strip di sepanjang bagian atas layar kamu adalah bar atas. Bar ini menampilkan workspace kamu, jam, dan status suara, jaringan, baterai, dan sisanya, dan setiap ikon di dalamnya membuka panel tempat kamu mengubah hal-hal tersebut. Ini satu-satunya bagian desktop yang selalu ada di layar, jadi layak untuk mengetahui fungsi semua glif kecil itu.

Bar atas adalah bagian dari shell Omarchy, satu program yang juga menggambar menu, notifikasi, popup volume dan kecerahan, serta layar kunci. Itulah sebabnya temanya selaras sempurna dengan semua hal lain dan panel bisa terbuka seketika alih-alih memulai aplikasi baru.

## Apa saja yang ada secara default

Bar atas memiliki tiga bagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan indikator workspace.
- **Tengah:** [indikator](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan badge pembaruan Omarchy.
- **Kanan:** system tray (ikon dari aplikasi yang sedang berjalan), tata letak keyboard, agents, bluetooth, audio, jaringan, display, dan daya.

![Bagian kiri bar atas: logo Omarchy dan nomor workspace](images/top-bar-left.webp)
![Bagian tengah bar atas: indikator status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bagian kanan bar atas: tray, lalu agents, bluetooth, audio, display, jaringan, dan daya](images/top-bar-right.webp)

Beberapa di antaranya hanya muncul ketika ada yang perlu disampaikan:

- Tata letak keyboard hanya muncul jika kamu telah mengonfigurasi lebih dari satu tata letak atau metode input.
- Badge pembaruan hanya muncul ketika ada pembaruan Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan saat webcam kamu sedang digunakan, dengan gamma, contrast, dan saturation untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan saat mikrofon tersebut terpasang.

## Soal klik

Hampir setiap widget melakukan sesuatu saat diklik kiri, kanan, dan tengah, dan beberapa merespons scroll. Ini bagian yang sering dilewatkan orang: tombol kanan dan tengah adalah tempat banyak hal bagus bersembunyi.

| Widget | Kiri | Kanan | Tengah / scroll |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baru | — |
| Workspaces | Fokus ke workspace itu di monitor ini | — | Scroll: workspace berikutnya/sebelumnya |
| Clock | Popup kalender | Berganti-ganti format label | Tengah: pemilih zona waktu |
| World clock | Panel jam dunia | Segarkan | Tengah: segarkan |
| Weather | Popup prakiraan cuaca | Cuaca lengkap sebagai notifikasi | Tengah: segarkan |
| Audio | Panel audio | Bisukan | Tengah: panel · scroll: volume |
| Microphone | Bisukan mic | — | Tengah: panel audio · scroll: volume input |
| Network | Panel jaringan | — | — |
| Bluetooth | Panel Bluetooth | Aktif/nonaktifkan radio | — |
| Display | Panel display | — | Scroll: kecerahan |
| Power | Panel daya | Aktif/nonaktifkan persentase baterai | — |
| Media | Putar/jeda | Popup cover-art | Tengah: berikutnya · scroll: sebelumnya/berikutnya |
| Agents | Panel Agents | Luncurkan agent kamu | Tengah: segarkan penggunaan |
| Tray | Arahkan kursor untuk membuka drawer | Klik kanan pada chevron untuk mengelola | — |
| Omarchy update | Jalankan pembaruan | — | — |

Tidak semua yang ada di tabel itu ada di bar atas kamu sejak awal. Widget media (apa yang sedang diputar sekarang, dengan track dan artis yang bergulir) dan widget mikrofon keduanya sudah terpasang bawaan tapi nonaktif secara default. Tambahkan jika kamu menginginkannya, seperti dijelaskan di bagian [mengatur ulang bar](#rearranging-the-bar).

## Panel

Mengklik ikon di bar atas akan membuka panel, yaitu popup yang sesungguhnya dengan slider, daftar, dan navigasi keyboard, bukan tooltip. Masing-masing juga memiliki hotkey, jadi kamu tidak perlu membidik glif 16 piksel:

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

Bluetooth, Audio, Display, dan Power juga ada di menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selama ikonnya ada di bar.

Panel bukan sekadar tampilan informasi. Di situlah kamu benar-benar melakukan halnya:

- **Audio** memiliki slider volume master, pemilih perangkat output, dan mixer per aplikasi, jadi kamu bisa mengecilkan satu tab browser itu tanpa menyentuh semua hal lain.
- **Network** memindai Wi-Fi, menampilkan kekuatan sinyal, menghubungkan, dan memungkinkan kamu memilih penyedia DNS.
- **Bluetooth** mencantumkan perangkat kamu dengan connect/disconnect dan level baterai. Memasangkan perangkat baru dibahas di bagian [suara dan Bluetooth](#sound-and-bluetooth).
- **Power** menampilkan daya, ukuran, dan kesehatan baterai kamu, serta berapa banyak baterai yang digunakan sleep terakhir. Panel ini membuat grafik level baterai dan waktu menggunakan daya selama 24 jam terakhir (arahkan kursor ke satu jam untuk melihat apa yang digunakannya) di samping waktu screen-on kamu. Panel ini juga membatasi pengisian daya untuk menjaga baterai (dengan pengisian satu kali hingga 100% untuk saat kamu bepergian), dan mengganti profil daya (panel ini mengingat pilihan terpisah untuk baterai dan AC).
- **Display** menampilkan satu display pada satu waktu, dengan kecerahan, ukuran teks, skala, resolusi, dan refresh rate-nya. Dengan lebih dari satu layar, peta di bawahnya menampilkan semuanya pada ukuran relatifnya: seret satu di samping yang lain untuk mengaturnya, klik kanan satu untuk memutarnya, atau alihkan seluruh penataan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk selengkapnya.
- **Clock** membuka kisi bulan dengan nomor minggu ISO dan perpindahan bulan.
- **World clock** menyimpan satu baris per kota, dengan cuacanya dan bagaimana harinya berjalan. Pencarian menemukan kota kecil maupun zona waktu, jadi Fort Lauderdale adalah Fort Lauderdale dan bukan New York. Jika baris di bagian atas menyebutkan kota yang salah, klik baris itu dan katakan di mana kamu berada. Pilih tempat di zona waktu lain dan jam sistem juga berpindah ke sana, yang berguna saat kamu bepergian. Arahkan kursor ke sebuah kota dan klik tombol orang untuk mengatakan siapa yang tinggal di sana: nama biasa, atau handle GitHub `@` untuk membawa serta wajah mereka.

Setiap panel juga menerima keyboard selain mouse: tombol panah untuk bergerak, `Return` untuk mengaktifkan, `Tab` untuk berpindah ke panel di sebelahnya, dan `Esc` untuk menutup.

`Super + Ctrl + 1-9` menghitung panel dari kiri ke kanan di bagian kanan, melewati tray karena tray tidak memiliki panelnya sendiri. Jadi nomornya cocok dengan ikon yang akan kamu tuju.

### Tailscale dan Dropbox

Dua widget lagi muncul di bar atas hanya setelah kamu menginstal layanan yang cocok dari _Install > Service_, dan keduanya melakukan lebih dari sekadar melaporkan status. Lihat [aplikasi & layanan komersial](22-commercial-apps-services.md) untuk layanan itu sendiri.

Panel **Tailscale** menghubungkan dan memutuskan tailnet kamu (jaringan pribadi yang dibuat Tailscale dari mesin-mesin kamu), beralih antar akun, dan memilih exit node, yaitu mesin yang dilalui trafik internet kamu untuk keluar (mesin kamu sendiri dan wilayah Mullvad sama-sama muncul dalam daftar itu).

Panel ini juga menelusuri mesin-mesin kamu. Dengan satu mesin dipilih, `s` mengirim file ke mesin itu melalui Taildrop, transfer file dari Tailscale, yang merupakan cara tercepat untuk memindahkan file ke ponsel atau laptop lain kamu. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS lengkapnya. Ada juga tombol kirim pada setiap baris mesin, kalau kamu lebih suka mengklik. Hal yang sama dari terminal adalah `omarchy tailscale send <machine> [file...]`. Lihat [jaringan](36-networking.md) untuk selengkapnya.

Panel **Dropbox** menangani login, menunjukkan berapa banyak penyimpanan yang telah kamu gunakan, dan mencantumkan file yang baru saja disinkronkan.

Menghapus salah satu layanan akan menghilangkan widgetnya kembali dari bar atas.

## Suara dan Bluetooth

Dua panel mencakup semua hal tentang apa yang kamu dengar dan apa yang mendengar kamu: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Keduanya juga terbuka dari ikonnya di bar atas.

### Menghubungkan headphone, speaker, mouse, dan keyboard Bluetooth

1. Atur perangkat ke mode pairing. Biasanya dengan menekan lama tombol daya atau tombol Bluetooth-nya hingga lampu berkedip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Panel ini memindai segera setelah terbuka. Jika Bluetooth mati, nyalakan dulu di panel.
3. Temukan perangkat di bawah _AVAILABLE_ dan tekan _Pair_.

Itu saja. Perangkat berpindah naik ke _CONNECTED_, dan sejak saat itu perangkat terhubung kembali dengan sendirinya saat dinyalakan di dekat kamu. Perangkat tetap berada di panel di bawah _PAIRED_ saat sedang jauh, tempat kamu bisa _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk memulai dari awal.

Jika suara terus keluar dari laptop setelah headphone terhubung, pilih headphone sebagai output di panel Audio.

### Memilih dari mana suara keluar dan masuk

Panel Audio memiliki tiga bagian:

- _OUTPUT_ memiliki volume, dan setiap tempat suara bisa pergi: speaker laptop, headphone, monitor melalui HDMI, speaker Bluetooth. Klik satu untuk mengirim semuanya ke sana, termasuk yang sudah sedang diputar. AirPods dengan noise cancelling juga menampilkan baterai dan tiga mode mendengarkannya di sini: _Noiseless_ memblokir dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan hal yang sama untuk mikrofon.
- _SOURCES_ mencantumkan setiap aplikasi yang sedang mengeluarkan suara saat ini dengan volumenya sendiri, jadi kamu bisa mengecilkan satu tab browser atau game tanpa menyentuh sisanya. Bagian ini hanya muncul saat ada sesuatu yang sedang diputar.

Di keyboard, tombol volume dan mute melakukan apa yang kamu harapkan, dan `Alt` dengan volume naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output berikutnya, yang merupakan cara cepat untuk beralih antara speaker dan headphone. Tombol mute mikrofon membisukan mic.

### Dari terminal

| Command | Apa yang dilakukannya |
| --- | --- |
| `omarchy bluetooth status` | Apakah Bluetooth aktif, dan apa yang terhubung |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingat di seluruh reboot |
| `omarchy bluetooth scan` | Mencari perangkat di sekitar |
| `omarchy bluetooth pair "AirPods Pro"` | Memasangkan, mempercayai, dan menghubungkan perangkat, berdasarkan nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti tombol di panel |
| `omarchy audio output switch` | Melompat ke output berikutnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Membisukan atau membunyikan mikrofon |

Jika suara atau Bluetooth berhenti bekerja sama sekali, lihat [pemecahan masalah](50-troubleshooting.md).

## Indikator

Gugusan kecil di tengah adalah widget indikator. Ini adalah glif status untuk mode yang telah kamu aktifkan: do not disturb, night light, [pengingat](13-reminders.md) yang mengantre, perekaman layar yang aktif, dan stay awake, ditambah peringatan merah saat passwordless sudo atau [login tanpa kata sandi](49-security.md#passwordless-login) aktif. Glif-glif ini menyala saat mode aktif dan selain itu tidak menghalangi. Arahkan kursor tepat di sebelahnya, tempat yang tidak aktif akan berada, dan glif-glif itu akan muncul memudar dalam keadaan redup, jadi kamu bisa mengklik satu untuk mengaktifkannya tanpa mengetahui hotkey-nya. Mengklik yang aktif akan mematikannya kembali. Satu lagi hanya untuk status: sesi remote menyala merah saat seseorang terhubung ke mesin ini melalui gliff. Mode itu sendiri dibahas di [toggle](16-toggles-idle-screensaver.md).

Jika kamu lebih suka glif-glif itu selalu terlihat, atur `alwaysShow` ke `true` pada entri `omarchy.indicators` di [file konfigurasi](#the-config-file). Dan jika kamu hanya peduli pada beberapa di antaranya, cantumkan yang kamu inginkan di `items`: `["Dnd", "Reminder", "NightLight"]`. Kamu bisa memiliki lebih dari satu widget indikator, jadi bagian yang berbeda bisa menampilkan subset yang berbeda.

## Mengatur ulang bar

Kamu tidak perlu membuka file konfigurasi untuk memindahkan sesuatu. Kamu melakukannya dengan mouse:

- **Pindahkan bar.** Ambil bagian kosong bar di sekitar tengah dan seret ke arah tepi layar lain, dan bar akan berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya bisa, dan setiap widget menyesuaikan diri (bar vertikal kembali ke bentuk ringkas hanya-ikon). Klik dan tahan memulai seretan yang sama.
- **Ubah latar belakangnya.** Klik kiri dua kali pada ruang kosong yang sama itu untuk mengganti-ganti latar belakang bar dari clear ke glassy ke opaque.
- **Pindahkan widget.** Seret widget apa pun untuk menyusun ulang atau melemparkannya ke bagian lain. Widget lain akan bergeser membuka ruang tempat widget itu akan mendarat.

Bagian tengah bar adalah sebuah kotak: apa pun yang ada di dalamnya tetap berada di tengah sebagai satu grup, dan widget di kedua sisinya menggantung dari tepi-tepinya. Saat kamu menyeret widget, kotak itu tampil sebagai outline, atau garis melintasi bar saat kosong, dan kamu bisa menjatuhkannya ke dalam kotak itu atau di sebelahnya. Saat jatuhan akan mendarat di dalam kotak, kotak itu membesar untuk menerima widget tersebut.

Widget yang kamu inginkan ada di sekitar tapi tidak selalu terlihat bisa masuk ke drawer tray: seret ke atas tray, dan drawer akan terbuka untuk menerimanya. Widget itu berada di sana setelah ikon aplikasi, muncul kapan pun drawer muncul, dan menjaga drawer-nya tetap terbuka saat panelnya terbuka. Seret kembali keluar ke bar untuk mengembalikannya.

Jika kamu lebih suka memilih dari menu, _Appearance > Menu Bar_ memiliki posisi, dan _Background_ memilih bagaimana bar digambar: _Opaque_, _Glassy_ (tembus pandang, dengan yang ada di belakangnya diburamkan), atau _Clear_.

Hal yang sama memiliki perintah, yang merupakan apa yang kamu inginkan untuk penataan [dotfiles](44-dotfiles.md):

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

## Menyembunyikan bar

`Super + Shift + Space` mengaktifkan dan menonaktifkan bar. Panel dan hotkey tetap bekerja, kamu hanya mendapatkan kembali pikselnya. Ini juga ada di menu di bawah _Appearance > Menu Bar > Hide_.

## File konfigurasi

Semua itu disimpan di `~/.config/omarchy/shell.json`, di bawah key `bar`. Berikut versi yang dipangkas:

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

Setiap widget adalah satu entri dalam salah satu dari lima array layout, dan pengaturannya berada inline pada entri itu. Tidak ada file pengaturan terpisah dan tidak ada sub-objek `config`. `format`, `formatAlt` (yang diganti-ganti oleh klik kanan), dan `verticalFormat` milik jam semuanya berada tepat di sana pada `{ "id": "omarchy.clock" }`.

`center` adalah kotak di tengah bar: semua yang ada di dalamnya berada di tengah layar sebagai satu grup. `centerBegin` dan `centerEnd` menggantung di kedua sisi kotak, yang membuat jam tetap berada tepat di tengah bahkan saat cuaca dan badge pembaruan datang dan pergi. Masukkan lebih dari satu widget ke dalam `center` dan mereka akan berada di tengah bersama-sama; biarkan kosong dan `centerBegin` serta `centerEnd` bertemu di tengah bar.

Satu aturan yang layak diinternalisasi: **begitu kamu memiliki `shell.json` sendiri, file itulah yang berlaku**. Hingga kamu menyesuaikan apa pun, shell membaca file default Omarchy. Begitu kamu menyeret widget, menjalankan `omarchy bar`, atau mengedit file sendiri, kamu yang memilikinya. Omarchy tidak menggabungkan default-nya ke dalam file kamu, jadi widget default baru dalam rilis Omarchy mendatang tidak akan muncul di bar kamu secara otomatis. `omarchy bar defaults` mengembalikan layout bawaan kapan pun kamu menginginkan awal yang bersih.

File yang sama juga menyimpan waktu idle kamu pada level teratas, di luar key `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
