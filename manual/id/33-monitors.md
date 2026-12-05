# Monitor

Omarchy paling bagus di layar kelas retina yang mampu 2x. Ini yang kamu butuhkan untuk mendapatkan font programmer yang bagus dan tajam itu. Untuk inilah hampir semua laptop premium baru dengan layar resolusi tinggi dioptimalkan. Inilah yang ingin kamu pakai di 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) atau 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy membiarkan Hyprland memilih skala untuk tiap monitor, jadi layar dengan kepadatan lebih rendah tidak dipaksa ke 2x. Jika pilihan itu tidak sesuai selera kamu, misalnya di 4K 27" atau 32", pilih skala pecahan dari panel layar di bilah atas (`Super + Ctrl + D`), atau tetapkan default untuk setiap monitor dengan membuka `~/.config/hypr/monitors.lua` dan beralih ke rekomendasi untuk kombinasi tersebut:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Aplikasi GTK dan X11 adalah pengecualian: aplikasi tersebut awalnya digambar untuk layar 2x sampai kamu memilih skala di panel layar. Jika kamu menggunakan layar 1080p atau 1440p dan aplikasi tersebut tampil terlalu besar, pilih 1x di panel, atau atur sendiri:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Perubahan pada `GDK_SCALE` berlaku untuk aplikasi yang dimulai setelah perubahan (dan GTK hanya menerima bilangan bulat, jadi jaga tetap di bilangan bulat terdekat dari skala monitor kamu). Jadi pastikan kamu menutup jendela yang terlalu besar setelah perubahan (atau tutup semua jendela dengan `Ctrl + Alt + Del`!).

Kamu juga bisa dengan cepat melangkah melalui rasio penskalaan monitor utama (1x, 1.25x, 1.6x, 2x, 3x, 4x) menggunakan `Super + /` untuk naik dan `Super + Alt + /` untuk turun, atau pilih satu dari panel layar di bilah atas. Ini hanya mengubah monitor yang sedang kamu fokuskan, jadi layar laptop dan layar eksternal masing-masing bisa punya skalanya sendiri. Panel itu juga mengatur kecerahan, resolusi, refresh rate, dan rotasi tiap monitor, dan memiliki slider ukuran teks yang dijelaskan di bawah. Pilihan kamu disimpan untuk monitor fisik tersebut di `~/.local/state/omarchy/monitors/settings`, jadi tetap bertahan setelah reboot dan mengikuti monitor ke port atau dock mana pun monitor itu dicolokkan berikutnya. Pilihan tersebut diutamakan di atas aturan apa pun untuk monitor yang sama di `~/.config/hypr/monitors.lua`, yang tidak pernah diedit Omarchy. Jika kamu lebih suka mengatur monitor sepenuhnya di file itu, tambahkan `omarchy_monitor_panel_settings = false` ke file itu, dan perubahan panel hanya akan bertahan sampai Hyprland dimuat ulang. Karena `GDK_SCALE` adalah satu nilai untuk semua layar, skala yang dipilih menetapkannya dari monitor dengan skala terendah, jadi aplikasi X11 tampil sedikit kecil di layar yang lebih padat daripada terlalu besar di layar lainnya.

### Membuat teks lebih besar atau lebih kecil

Penskalaan monitor mengubah ukuran segalanya. Jika yang kamu inginkan hanya _teks_ yang lebih besar atau lebih kecil, ada satu kendali untuk itu:

```
omarchy display text size 14
```

Itu menerima ukuran piksel antara 9 dan 20, dan menggerakkan shell Omarchy, aplikasi GTK, dan terminal kamu bersamaan, jadi seluruh desktop tetap proporsional. Jalankan tanpa argumen untuk melihat posisi kamu saat ini, dan `omarchy display text size reset` untuk kembali ke default. Foot adalah satu-satunya yang tertinggal: ia tidak punya cara untuk memuat ulang konfigurasinya, jadi terminal yang sedang berjalan tetap memakai ukuran lama sampai kamu membuka yang baru.

### Memperluas dan mencerminkan layar laptop

Saat kamu menghubungkan layar eksternal ke laptop, layar otomatis diperluas. Tapi kamu bisa mengubahnya menjadi pencerminan dengan _Extend_ | _Mirror_ di panel layar di bilah atas, _Trigger > Hardware_ di menu Omarchy, atau `Super + Ctrl + Alt + Delete`. Ini sangat membantu terutama jika layar eksternal itu adalah proyektor, dan kamu ingin menampilkan sesuatu sambil bekerja.

Saat sedang memperluas, menutup tutup laptop akan otomatis mematikan layar internal. Membuka tutup akan menyalakannya kembali. Kamu juga bisa mengontrol ini secara manual menggunakan _Trigger > Hardware_ di menu Omarchy atau `Super + Ctrl + Delete`.

Selama laptop tercolok daya, menutup tutup tidak pernah membuatnya tidur, jadi laptop yang ter-dock tetap terjaga bahkan jika layar eksternal sempat terputus. Tanpa layar eksternal terpasang, menutup tutup saat terhubung daya hanya menguncinya. Saat menggunakan baterai, menutup tutup akan suspend seperti biasa.

### Mengatur beberapa layar

Hyprland bekerja sangat baik dengan beberapa layar. Panel layar di bilah atas menggambarkannya di posisi duduknya: seret satu ke sisi yang lain untuk memindahkannya ke sana, dan susunannya disimpan bersama pengaturan lain tiap monitor. Untuk apa pun yang tidak dicakup panel, baca lebih lanjut tentang cara menatanya di [dokumentasi monitor Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). Di Omarchy, ini masuk ke `~/.config/hypr/monitors.lua` sebagai entri `hl.monitor` — file itu dikirim dengan contoh yang dikomentari untuk menonaktifkan monitor, mode yang tidak ditawarkan panel, warna 10-bit, dan variable refresh rate.

Setiap monitor punya workspace 1 sampai 10 sendiri, jadi `Super + 1` selalu berarti workspace pertama dari monitor tempat kamu berada. Di balik layar, Hyprland tetap menomori workspace di semua monitor: layar laptop kamu (atau monitor pertama) mendapat 1–10, monitor berikutnya 11–20, dan seterusnya, dan tiap monitor mempertahankan bloknya setiap kali kamu mencolokkannya. Gunakan nomor-nomor itu jika kamu menulis [aturan workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) atau aturan jendela untuk monitor tertentu, jadi workspace 12 adalah workspace kedua dari monitor kedua kamu. `~/.local/state/omarchy/monitors/workspaces` mencantumkan blok mana yang dimiliki tiap monitor.

Tombol panah bekerja di antara monitor yang berbagi tepi dalam tata letak kamu. Layar yang hanya bersentuhan di sudut, atau yang ada celah di antaranya, bukanlah tetangga, jadi gunakan `Ctrl + Alt + Tab` untuk berpindah di antaranya.

| Tombol pintas | Di antara monitor |
| --- | --- |
| `Super + Arrow` | Memindahkan fokus ke monitor di sisi tersebut setelah tidak ada lagi jendela ke arah itu |
| `Super + Shift + Arrow` | Bertukar dengan jendela di monitor di sisi tersebut |
| `Super + Alt + Arrow` | Memindahkan jendela ke dalam grup di monitor di sisi tersebut |
| `Super + Shift + Ctrl + Arrow` | Memindahkan jendela ke monitor di sisi tersebut, ke workspace yang sedang ditampilkannya |
| `Super + Shift + Alt + Arrow` | Memindahkan workspace ke monitor di sisi tersebut, mempertahankan nomornya jika kosong |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Memindahkan fokus ke monitor berikutnya atau sebelumnya, apa pun tata letaknya |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Tetap di monitor tempat kamu berada |

Kamu juga bisa melihat [Hyprmon](https://github.com/erans/hyprmon/), jika kamu ingin TUI untuk membantumu memposisikan beberapa layar.

### Mengontrol kecerahan

Kecerahan monitor dikontrol oleh tombol fungsi khusus untuk kecerahan naik/turun. Jika kamu menahan shift saat menekan tombol ini, kamu akan langsung ke kecerahan maksimum atau minimum. Tombol tersebut mengontrol layar yang sedang kamu fokuskan, jadi monitor eksternal yang mendukung DDC/CI disesuaikan dengan cara yang sama seperti layar laptop.

### Layar Apple

Jika kamu menggunakan layar Apple, tombol kecerahan keyboard biasa juga akan otomatis bekerja, jika kamu sedang fokus pada layar Apple. Ini dilakukan melalui perintah `asdcontrol`.

Perhatikan bahwa jika kamu menggunakan layar Apple 6K XDR, kamu mungkin melihat layar hantu di daftar `hyprctl monitors` kamu. Kamu bisa mematikannya dengan sesuatu seperti `hl.monitor({ output = "DP-2", disabled = true })` di `~/.config/hypr/monitors.lua`.

Di mesin Intel, kamu harus menghubungkan ke layar Apple menggunakan kabel Thunderbolt biasa. Di mesin lain tanpa Thunderbolt, kamu biasanya harus menggunakan [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) agar bisa bekerja.
