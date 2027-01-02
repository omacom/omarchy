# Monitor

Hampir semua hal tentang layar Anda diatur di satu tempat: panel tampilan di bar atas, yang Anda buka dengan mengeklik ikon tampilan atau menekan `Super + Ctrl + D`. Panel ini mengatur skala, kecerahan, resolusi, refresh rate, rotasi, dan posisi setiap monitor, plus ukuran teks untuk seluruh desktop. Bab ini membahas panel tersebut, hotkey yang menyertainya, dan file konfigurasi untuk beberapa hal yang tidak bisa dijangkau panel.

![Panel tampilan dengan slider ukuran teks, tombol skala dari 1x sampai 4x, dan tata letak dua monitor](images/monitors-display-panel.webp)

### Penskalaan

Skala adalah seberapa besar semuanya digambar. Omarchy membiarkan Hyprland memilih skala untuk setiap monitor, jadi layar dengan kepadatan lebih rendah tidak dipaksa ke 2x. Jika pilihan itu tidak sesuai selera Anda, misalnya pada 4K 27" atau 32", ubahlah:

- Pilih skala di panel tampilan (`Super + Ctrl + D`), atau
- Langkahi skala-skala utama (1x, 1.25x, 1.5x, 2x, 3x, 4x) dengan `Super + /` untuk naik dan `Super + Alt + /` untuk turun.

Bagaimanapun caranya, perubahan hanya berlaku pada monitor yang sedang Anda fokuskan, jadi layar laptop dan layar eksternal masing-masing bisa punya skala sendiri.

Pilihan Anda di panel disimpan per monitor fisik di `~/.local/state/omarchy/monitors/settings`, jadi pilihan itu tetap ada setelah reboot dan mengikuti monitor ke port atau dock mana pun tempat monitor itu dicolokkan berikutnya.

#### Ketika beberapa aplikasi tampil terlalu besar

Aplikasi GTK dan X11 berbagi satu skala untuk semua layar. Omarchy mengatur `GDK_SCALE` dari skala monitor terhubung yang paling rendah, dibulatkan ke bilangan bulat, bahkan sebelum Anda membuka panel tampilan. Pada dua layar yang berbeda, aplikasi-aplikasi itu bisa terlihat agak kecil di layar yang lebih padat.

Jika skala otomatis salah untuk layar Anda, pilih skala di panel dan restart aplikasi yang terlihat salah. Jika aplikasi yang dibuka dari launcher masih menggunakan skala sebelumnya, keluar dan masuk kembali. Anda juga bisa mengatur `GDK_SCALE` dengan baris seperti `hl.env("GDK_SCALE", "1")` di `~/.config/hypr/monitors.lua`. Skala yang disimpan di panel untuk monitor yang terhubung akan diutamakan.

### Membuat teks lebih besar atau lebih kecil

Penskalaan monitor mengubah ukuran semuanya. Jika yang Anda inginkan hanya _teks_ yang lebih besar atau lebih kecil, gunakan slider ukuran teks di panel tampilan, atau perintah di baliknya:

```
omarchy display text size 14
```

Itu menerima ukuran piksel antara 9 dan 20, dan menggerakkan shell Omarchy, aplikasi GTK, dan terminal Anda bersama-sama, jadi seluruh desktop tetap proporsional. Jalankan tanpa argumen untuk melihat posisi Anda saat ini, dan `omarchy display text size reset` untuk kembali ke default. Foot adalah satu-satunya yang tertinggal: ia tidak punya cara untuk memuat ulang konfigurasinya, jadi terminal yang sedang berjalan tetap memakai ukuran lama sampai Anda membuka yang baru.

### Mengontrol kecerahan

Kecerahan monitor dikontrol oleh tombol fungsi khusus untuk kecerahan naik/turun. Tahan `Shift` sambil menekannya untuk pergi ke kecerahan maksimum atau minimum. Tombol-tombol itu mengontrol layar yang sedang Anda fokuskan, jadi monitor eksternal diatur dengan cara yang sama seperti layar laptop, baik melalui backlight kernel yang diekspos monitor maupun melalui DDC/CI (standar untuk mengontrol monitor melalui kabelnya).

### Memperluas dan mencerminkan layar laptop

Ketika Anda menghubungkan layar eksternal ke laptop Anda, layar secara otomatis diperluas. Anda bisa mengubahnya menjadi pencerminan sebagai gantinya dengan _Extend_ | _Mirror_ di panel tampilan, _Trigger > Hardware_ di menu Omarchy, atau `Super + Ctrl + Alt + Delete`. Ini sangat membantu terutama jika layar eksternal itu adalah proyektor, dan Anda ingin menampilkan sesuatu sambil bekerja.

Ketika Anda sedang memperluas, menutup tutup laptop secara otomatis mematikan layar internal, dan membuka tutupnya menyalakannya kembali. Anda juga bisa mengontrol ini secara manual menggunakan _Trigger > Hardware_ di menu Omarchy atau `Super + Ctrl + Delete`.

Apa yang dilakukan menutup tutup tergantung pada daya dan layar:

| Situasi | Menutup tutup |
| --- | --- |
| Dicolokkan, layar eksternal terpasang | Laptop tetap terjaga, bahkan jika layar eksternal sempat terputus |
| Dicolokkan, tidak ada layar eksternal | Laptop terkunci, tapi tidak tidur |
| Menggunakan baterai | Laptop suspend seperti biasa |

### Mengatur beberapa layar

Panel tampilan menggambar layar Anda di tempat mereka berada: seret satu layar ke sisi layar lain untuk memindahkannya ke sana, dan susunannya disimpan bersama pengaturan lain setiap monitor.

Untuk apa pun yang tidak dicakup panel, tambahkan entri `hl.monitor` ke `~/.config/hypr/monitors.lua`. File itu disertai contoh yang dikomentari untuk menjaga monitor tetap mati, mode yang tidak ditawarkan panel, warna 10-bit, dan variable refresh rate, dan [dokumentasi monitor Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) punya sisanya. Anda juga bisa melihat [Hyprmon](https://github.com/erans/hyprmon/), jika Anda ingin TUI untuk membantu Anda memposisikan beberapa layar.

Omarchy tidak pernah mengedit `monitors.lua`, dan pilihan yang dibuat di panel diutamakan atas aturan apa pun untuk monitor yang sama di dalamnya. Jika Anda lebih suka mengatur monitor Anda sepenuhnya di file itu, tambahkan `omarchy_monitor_panel_settings = false` ke dalamnya, dan perubahan panel hanya akan bertahan sampai Hyprland memuat ulang.

### Berpindah antar layar

Tombol panah bekerja melintasi monitor yang berbagi tepi dalam tata letak Anda. Layar yang hanya bersentuhan di sudut, atau yang punya celah di antaranya, bukanlah tetangga, jadi gunakan `Ctrl + Alt + Tab` untuk berpindah di antaranya.

| Hotkey | Melintasi monitor |
| --- | --- |
| `Super + Arrow` | Memindahkan fokus ke monitor di sisi itu begitu tidak ada jendela tersisa ke arah itu |
| `Super + Shift + Arrow` | Bertukar dengan jendela di monitor di sisi itu |
| `Super + Alt + Arrow` | Memindahkan jendela ke dalam grup di monitor di sisi itu |
| `Super + Shift + Ctrl + Arrow` | Memindahkan jendela ke monitor di sisi itu, ke workspace yang sedang ditampilkannya |
| `Super + Shift + Alt + Arrow` | Memindahkan workspace ke monitor di sisi itu, mempertahankan nomornya jika bebas |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Memindahkan fokus ke monitor berikutnya atau sebelumnya, apa pun tata letaknya |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Tetap di monitor tempat Anda berada |

### Workspace di setiap monitor

Setiap monitor punya workspace 1 sampai 10 sendiri, jadi `Super + 1` selalu berarti workspace pertama dari monitor tempat Anda berada.

Anda hanya membutuhkan sisanya ini jika Anda menulis [aturan workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland atau aturan jendela untuk monitor tertentu. Di balik layar, Hyprland tetap menomori workspace melintasi semua monitor: layar laptop Anda (atau monitor pertama) mendapat 1–10, monitor berikutnya 11–20, dan seterusnya, dan setiap monitor mempertahankan bloknya setiap kali Anda mencolokkannya. Gunakan nomor-nomor itu dalam aturan Anda, jadi workspace 12 adalah workspace kedua dari monitor kedua Anda. `~/.local/state/omarchy/monitors/workspaces` mencantumkan blok mana yang dimiliki setiap monitor.

### Layar Apple

Jika Anda menggunakan layar Apple, tombol kecerahan keyboard biasa juga bekerja secara otomatis ketika Anda fokus padanya. Ini dilakukan melalui backlight kernel ketika layar mengeksposnya, dan melalui perintah `asdcontrol` jika tidak.

Pada mesin Intel, hubungkan ke layar Apple menggunakan kabel Thunderbolt biasa. Pada mesin lain tanpa Thunderbolt, Anda biasanya harus menggunakan [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) agar bisa bekerja. Kabel itu juga yang membuat speaker dan webcam Studio Display bekerja dengan andal.

Jika Anda menggunakan layar Apple 6K XDR, Anda mungkin melihat layar hantu di daftar `hyprctl monitors` Anda. Anda bisa mematikannya dengan sesuatu seperti `hl.monitor({ output = "DP-2", disabled = true })` di `~/.config/hypr/monitors.lua`.

### Monitor mana yang harus dibeli

Omarchy paling baik pada layar kelas retina yang mampu 2x. Inilah yang Anda butuhkan untuk mendapatkan font programmer yang bagus dan tajam itu, dan inilah yang dioptimalkan oleh hampir semua laptop premium baru dengan layar resolusi tinggi. Di desktop, itu berarti 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) atau 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
