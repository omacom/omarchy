# Monitor

Hampir semua hal tentang layar Anda diatur di satu tempat: panel tampilan di bar atas, yang Anda buka dengan mengeklik ikon tampilan atau menekan `Super + Ctrl + D`. Panel ini mengatur skala, kecerahan, resolusi, laju refresh, rotasi, dan posisi setiap monitor, plus ukuran teks untuk seluruh desktop. Bab ini membahas panel tersebut, hotkey yang menyertainya, dan file konfigurasi untuk beberapa hal yang tidak dapat dijangkau panel.

![Panel tampilan dengan slider ukuran teks, tombol skala dari 1x hingga 4x, dan tata letak dua monitor](images/monitors-display-panel.webp)

### Penskalaan

Skala adalah seberapa besar semua hal digambar. Omarchy membiarkan Hyprland memilih skala untuk setiap monitor, jadi layar dengan kepadatan lebih rendah tidak dipaksa ke 2x. Jika pilihan itu tidak sesuai selera Anda, misalnya pada 4K 27" atau 32", ubahlah:

- Pilih skala di panel tampilan (`Super + Ctrl + D`), atau
- Telusuri skala-skala utama (1x, 1.25x, 1.5x, 2x, 3x, 4x) dengan `Super + /` untuk naik dan `Super + Alt + /` untuk turun.

Bagaimanapun caranya, perubahan hanya berlaku pada monitor yang sedang Anda fokuskan, jadi layar laptop dan layar eksternal masing-masing dapat memiliki skalanya sendiri.

Pilihan Anda di panel disimpan per monitor fisik di `~/.local/state/omarchy/monitors/settings`, jadi pilihan itu tetap ada melewati reboot dan mengikuti monitor ke port atau dock mana pun tempat monitor itu dicolokkan berikutnya.

#### Saat beberapa aplikasi tampil terlalu besar

Aplikasi GTK dan X11 adalah pengecualian untuk penskalaan per monitor. Aplikasi-aplikasi itu berbagi satu skala untuk semua layar, yang diatur oleh variabel lingkungan bernama `GDK_SCALE`, dan pada awalnya digambar untuk layar 2x sampai Anda memilih skala di panel tampilan. Jadi pada layar 1080p atau 1440p, aplikasi itu bisa tampil terlalu besar.

Perbaikannya adalah memilih 1x untuk monitor itu di panel, lalu keluar dan membuka kembali aplikasi yang terlalu besar, karena perubahan hanya menjangkau aplikasi yang dimulai setelahnya. (Anda dapat menutup semua jendela sekaligus dengan `Ctrl + Alt + Del`!)

Setelah Anda memilih skala, `GDK_SCALE` mengikuti monitor dengan skala terendah, jadi dengan dua layar yang berbeda, aplikasi-aplikasi ini tampil sedikit kecil di layar yang lebih padat, bukan terlalu besar di layar lainnya.

### Membuat teks lebih besar atau lebih kecil

Penskalaan monitor mengubah ukuran segalanya. Jika yang Anda inginkan hanya _teks_ yang lebih besar atau lebih kecil, gunakan slider ukuran teks di panel tampilan, atau perintah di baliknya:

```
omarchy display text size 14
```

Perintah itu menerima ukuran piksel antara 9 dan 20, dan menggerakkan shell Omarchy, aplikasi GTK, dan terminal Anda bersama-sama, jadi seluruh desktop tetap proporsional. Jalankan tanpa argumen untuk melihat posisi Anda saat ini, dan `omarchy display text size reset` untuk kembali ke default. Foot adalah satu-satunya yang tertinggal: ia tidak memiliki cara untuk memuat ulang konfigurasinya, jadi terminal yang sedang berjalan tetap mempertahankan ukuran lamanya sampai Anda membuka terminal baru.

### Mengontrol kecerahan

Kecerahan monitor dikontrol oleh tombol fungsi khusus untuk kecerahan naik/turun. Tahan `Shift` sambil menekannya untuk langsung ke kecerahan maksimum atau minimum. Tombol-tombol itu mengontrol layar yang sedang Anda fokuskan, jadi monitor eksternal disesuaikan dengan cara yang sama seperti layar laptop, baik melalui backlight kernel yang diekspos monitor maupun melalui DDC/CI (standar untuk mengontrol monitor melalui kabelnya).

### Memperluas dan mencerminkan layar laptop

Saat Anda menghubungkan layar eksternal ke laptop, layar secara otomatis diperluas. Anda dapat mengubahnya menjadi pencerminan sebagai gantinya dengan _Extend_ | _Mirror_ di panel tampilan, _Trigger > Hardware_ di menu Omarchy, atau `Super + Ctrl + Alt + Delete`. Ini sangat membantu terutama jika layar eksternal itu adalah proyektor, dan Anda ingin menampilkan sesuatu sambil bekerja.

Saat Anda memperluas, menutup penutup laptop secara otomatis mematikan layar internal, dan membuka penutup menyalakannya kembali. Anda juga dapat mengontrol ini secara manual menggunakan _Trigger > Hardware_ di menu Omarchy atau `Super + Ctrl + Delete`.

Apa yang dilakukan menutup penutup tergantung pada daya dan layar:

| Situasi | Menutup penutup |
| --- | --- |
| Terhubung ke daya, layar eksternal terpasang | Laptop tetap terjaga, bahkan jika layar eksternal terputus sebentar |
| Terhubung ke daya, tidak ada layar eksternal | Laptop terkunci, tetapi tidak tidur |
| Menggunakan baterai | Laptop ditangguhkan seperti biasa |

### Mengatur beberapa layar

Panel tampilan menggambar layar Anda di posisi tempatnya berada: seret satu layar ke sisi layar lain untuk memindahkannya ke sana, dan susunan itu disimpan bersama pengaturan lain setiap monitor.

Untuk hal apa pun yang tidak dicakup panel, tambahkan entri `hl.monitor` ke `~/.config/hypr/monitors.lua`. File itu disertai contoh yang dikomentari untuk membuat monitor tetap mati, mode yang tidak ditawarkan panel, warna 10-bit, dan variable refresh rate, dan [dokumentasi monitor Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) memiliki sisanya. Anda juga dapat melihat [Hyprmon](https://github.com/erans/hyprmon/), jika Anda menginginkan TUI untuk membantu Anda memposisikan beberapa layar.

Omarchy tidak pernah mengedit `monitors.lua`, dan pilihan yang dibuat di panel diutamakan atas aturan apa pun untuk monitor yang sama di dalamnya. Jika Anda lebih suka mengatur monitor sepenuhnya di file itu, tambahkan `omarchy_monitor_panel_settings = false` ke dalamnya, dan perubahan panel hanya akan bertahan sampai Hyprland dimuat ulang.

### Berpindah antarlayar

Tombol panah bekerja melintasi monitor yang berbagi tepi dalam tata letak Anda. Layar yang hanya bersentuhan di sudut, atau yang memiliki celah di antaranya, bukanlah tetangga, jadi gunakan `Ctrl + Alt + Tab` untuk berpindah di antaranya.

| Hotkey | Melintasi monitor |
| --- | --- |
| `Super + Arrow` | Memindahkan fokus ke monitor di sisi itu setelah tidak ada lagi jendela ke arah tersebut |
| `Super + Shift + Arrow` | Bertukar dengan jendela di monitor di sisi itu |
| `Super + Alt + Arrow` | Memindahkan jendela ke dalam grup di monitor di sisi itu |
| `Super + Shift + Ctrl + Arrow` | Memindahkan jendela ke monitor di sisi itu, ke workspace yang sedang ditampilkannya |
| `Super + Shift + Alt + Arrow` | Memindahkan workspace ke monitor di sisi itu, mempertahankan nomornya jika kosong |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Memindahkan fokus ke monitor berikutnya atau sebelumnya, apa pun tata letaknya |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Tetap di monitor tempat Anda berada |

### Workspace di setiap monitor

Setiap monitor memiliki workspace 1 sampai 10 sendiri, jadi `Super + 1` selalu berarti workspace pertama dari monitor tempat Anda berada.

Anda hanya memerlukan bagian selanjutnya ini jika Anda menulis [aturan workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland atau aturan jendela untuk monitor tertentu. Di balik layar, Hyprland tetap menomori workspace melintasi semua monitor: layar laptop Anda (atau monitor pertama) mendapat 1–10, monitor berikutnya 11–20, dan seterusnya, dan setiap monitor mempertahankan bloknya setiap kali Anda mencolokkannya. Gunakan nomor-nomor itu dalam aturan Anda, jadi workspace 12 adalah workspace kedua dari monitor kedua Anda. `~/.local/state/omarchy/monitors/workspaces` mencantumkan blok mana yang dimiliki setiap monitor.

### Layar Apple

Jika Anda menggunakan layar Apple, tombol kecerahan keyboard biasa juga bekerja secara otomatis saat Anda fokus padanya. Ini dilakukan melalui backlight kernel saat layar mengeksposnya, dan melalui perintah `asdcontrol` jika tidak.

Pada mesin Intel, hubungkan ke layar Apple menggunakan kabel Thunderbolt biasa. Pada mesin lain tanpa Thunderbolt, Anda biasanya harus menggunakan [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) agar berfungsi. Kabel itu juga yang membuat speaker dan webcam Studio Display bekerja dengan andal.

Jika Anda menggunakan layar Apple 6K XDR, Anda mungkin melihat layar hantu di daftar `hyprctl monitors` Anda. Anda dapat mematikannya dengan sesuatu seperti `hl.monitor({ output = "DP-2", disabled = true })` di `~/.config/hypr/monitors.lua`.

### Monitor mana yang harus dibeli

Omarchy berada pada kondisi terbaiknya di layar kelas retina yang mampu 2x. Inilah yang Anda butuhkan untuk mendapatkan font programmer yang bagus dan tajam itu, dan inilah yang menjadi sasaran optimasi hampir semua laptop premium baru dengan layar beresolusi tinggi. Di desktop, itu berarti 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) atau 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
