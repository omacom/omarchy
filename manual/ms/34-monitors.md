# Monitor

Hampir semua perkara tentang skrin anda ditetapkan di satu tempat: panel paparan di bar atas, yang anda buka dengan mengklik ikon paparan atau menekan `Super + Ctrl + D`. Ia menetapkan skala, kecerahan, resolusi, kadar segar semula, putaran, dan kedudukan setiap monitor, serta saiz teks untuk seluruh desktop. Bab ini merangkumi panel tersebut, kekunci pintas yang seiring dengannya, dan fail konfigurasi untuk beberapa perkara yang tidak dapat dicapai oleh panel.

![Panel paparan dengan peluncur saiz teks, butang skala dari 1x hingga 4x, dan susun atur dua monitor](images/monitors-display-panel.webp)

### Penskalaan

Skala ialah sejauh mana besar semua benda dilukis. Omarchy membenarkan Hyprland memilih skala untuk setiap monitor, jadi paparan berkepadatan lebih rendah tidak dipaksa kepada 2x. Jika pilihan itu tidak menepati citarasa anda, katakan pada 27" atau 32" 4K, tukarkannya:

- Pilih skala dalam panel paparan (`Super + Ctrl + D`), atau
- Beralih antara skala utama (1x, 1.25x, 1.6x, 2x, 3x, 4x) dengan `Super + /` untuk pergi lebih tinggi dan `Super + Alt + /` untuk pergi lebih rendah.

Walau bagaimanapun caranya, perubahan itu hanya terpakai pada monitor yang anda fokuskan, jadi skrin komputer riba dan paparan luaran masing-masing boleh mempunyai skalanya sendiri.

Pilihan anda dalam panel disimpan bagi setiap monitor fizikal dalam `~/.local/state/omarchy/monitors/settings`, jadi ia kekal selepas but semula dan mengikuti monitor itu ke mana-mana port atau dok yang dipasangkan selepas ini.

#### Apabila sesetengah aplikasi keluar terlalu besar

Aplikasi GTK dan X11 ialah pengecualian kepada penskalaan bagi setiap monitor. Ia berkongsi satu skala untuk semua skrin, yang ditetapkan oleh pemboleh ubah persekitaran bernama `GDK_SCALE`, dan ia bermula dengan dilukis untuk paparan 2x sehingga anda memilih skala dalam panel paparan. Jadi pada paparan 1080p atau 1440p ia boleh keluar terlalu besar.

Penyelesaiannya ialah pilih 1x untuk monitor itu dalam panel, kemudian tutup dan buka semula aplikasi yang terlalu besar itu, kerana perubahan itu hanya sampai kepada aplikasi yang dimulakan selepasnya. (Anda boleh menutup semua tetingkap serentak dengan `Ctrl + Alt + Del`!)

Sebaik sahaja anda memilih skala, `GDK_SCALE` akan mengikuti monitor dengan skala terendah, jadi dengan dua skrin yang berbeza, aplikasi ini akan keluar sedikit kecil pada skrin yang lebih padat dan bukannya terlalu besar pada skrin yang satu lagi.

### Membesarkan atau mengecilkan teks

Penskalaan monitor mengubah saiz semua benda. Jika yang anda mahukan hanya _teks_ yang lebih besar atau lebih kecil, gunakan peluncur saiz teks dalam panel paparan, atau arahan di sebaliknya:

```
omarchy display text size 14
```

Ia mengambil saiz piksel antara 9 dan 20, dan menggerakkan cangkerang Omarchy, aplikasi GTK, dan terminal anda bersama-sama, jadi seluruh desktop kekal seimbang. Jalankannya tanpa argumen untuk melihat kedudukan anda sekarang, dan `omarchy display text size reset` untuk kembali kepada lalai. Foot ialah satu-satunya yang ketinggalan: ia tidak mempunyai cara untuk memuat semula konfigurasinya, jadi terminal yang sedang berjalan mengekalkan saiz lamanya sehingga anda membuka yang baharu.

### Mengawal kecerahan

Kecerahan monitor dikawal oleh kekunci fungsi khusus untuk menaikkan/menurunkan kecerahan. Tahan `Shift` sambil menekannya untuk pergi ke kecerahan maksimum atau minimum. Kekunci tersebut mengawal paparan yang anda fokuskan, jadi monitor luaran yang menggunakan DDC/CI (standard untuk mengawal monitor melalui kabelnya) dilaraskan dengan cara yang sama seperti skrin komputer riba.

### Memanjangkan dan mencerminkan paparan komputer riba

Apabila anda menyambungkan skrin luaran kepada komputer riba anda, paparan akan dipanjangkan secara automatik. Anda boleh menukarkannya kepada pencerminan sebaliknya dengan _Extend_ | _Mirror_ dalam panel paparan, _Trigger > Hardware_ dalam menu Omarchy, atau `Super + Ctrl + Alt + Delete`. Ini sangat membantu terutamanya jika skrin luaran itu ialah projektor, dan anda mahu menunjukkan sesuatu sambil bekerja.

Apabila anda memanjangkan paparan, menutup penutup komputer riba akan mematikan skrin dalaman secara automatik, dan membuka penutup akan menghidupkannya semula. Anda juga boleh mengawal ini secara manual menggunakan _Trigger > Hardware_ dalam menu Omarchy atau `Super + Ctrl + Delete`.

Apa yang berlaku apabila penutup ditutup bergantung pada kuasa dan skrin:

| Situasi | Menutup penutup |
| --- | --- |
| Dipasang pada kuasa, skrin luaran disambungkan | Komputer riba kekal berjaga, walaupun skrin luaran terputus seketika |
| Dipasang pada kuasa, tiada skrin luaran | Komputer riba terkunci, tetapi tidak tidur |
| Menggunakan bateri | Komputer riba digantung seperti biasa |

### Menyusun berbilang skrin

Panel paparan melukis skrin anda di mana ia berada: seret satu skrin ke sisi skrin lain untuk mengalihkannya ke sana, dan susunan itu disimpan bersama tetapan lain setiap monitor.

Untuk apa-apa yang tidak diliputi oleh panel, tambahkan entri `hl.monitor` ke dalam `~/.config/hypr/monitors.lua`. Fail itu disertakan dengan contoh yang dikomen untuk memastikan monitor dimatikan, mod yang tidak ditawarkan oleh panel, warna 10-bit, dan kadar segar semula berubah, dan [dokumentasi monitor Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) mempunyai selebihnya. Anda juga boleh melihat [Hyprmon](https://github.com/erans/hyprmon/), jika anda mahukan TUI untuk membantu anda dengan penentuan kedudukan berbilang skrin.

Omarchy tidak pernah menyunting `monitors.lua`, dan pilihan yang dibuat dalam panel mengambil keutamaan mengatasi mana-mana peraturan untuk monitor yang sama di dalamnya. Jika anda lebih suka menetapkan monitor anda sepenuhnya dalam fail itu, tambahkan `omarchy_monitor_panel_settings = false` ke dalamnya, dan perubahan panel hanya akan bertahan sehingga Hyprland dimuat semula.

### Beralih antara skrin

Kekunci anak panah berfungsi merentas monitor yang berkongsi tepi dalam susun atur anda. Skrin yang hanya bersentuhan di sudut, atau yang mempunyai jurang di antaranya, bukanlah jiran, jadi gunakan `Ctrl + Alt + Tab` untuk beralih antara skrin tersebut.

| Kekunci pintas | Merentas monitor |
| --- | --- |
| `Super + Arrow` | Mengalihkan fokus ke monitor di sebelah itu sebaik sahaja tiada lagi tetingkap ke arah itu |
| `Super + Shift + Arrow` | Bertukar dengan tetingkap pada monitor di sebelah itu |
| `Super + Alt + Arrow` | Mengalihkan tetingkap ke dalam kumpulan pada monitor di sebelah itu |
| `Super + Shift + Ctrl + Arrow` | Mengalihkan tetingkap ke monitor di sebelah itu, ke ruang kerja yang dipaparkannya |
| `Super + Shift + Alt + Arrow` | Mengalihkan ruang kerja ke monitor di sebelah itu, mengekalkan nombornya jika ia kosong |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mengalihkan fokus ke monitor berikutnya atau sebelumnya, apa pun susun aturnya |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Kekal pada monitor yang anda gunakan |

### Ruang kerja pada setiap monitor

Setiap monitor mempunyai ruang kerja 1 hingga 10 sendiri, jadi `Super + 1` sentiasa bermaksud ruang kerja pertama monitor yang anda gunakan.

Anda hanya perlukan selebihnya ini jika anda menulis [peraturan ruang kerja](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland atau peraturan tetingkap untuk monitor tertentu. Di sebalik tabir, Hyprland masih menomborkan ruang kerja merentas semua monitor: skrin komputer riba anda (atau monitor pertama) mendapat 1–10, monitor berikutnya 11–20, dan seterusnya, dan setiap monitor mengekalkan bloknya setiap kali anda memasangkannya. Gunakan nombor tersebut dalam peraturan anda, jadi ruang kerja 12 ialah ruang kerja kedua monitor kedua anda. `~/.local/state/omarchy/monitors/workspaces` menyenaraikan blok yang dimiliki oleh setiap monitor.

### Paparan Apple

Jika anda menggunakan paparan Apple, kekunci kecerahan papan kekunci biasa juga berfungsi secara automatik apabila anda memfokus padanya. Ini dilakukan melalui arahan `asdcontrol`.

Pada mesin Intel, sambungkan ke paparan Apple menggunakan kabel Thunderbolt biasa. Pada mesin lain tanpa Thunderbolt, anda biasanya perlu menggunakan [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) untuk menjadikannya berfungsi. Kabel itu juga yang membuatkan pembesar suara dan kamera web Studio Display berfungsi dengan boleh diharap.

Jika anda menggunakan paparan Apple 6K XDR, anda mungkin melihat skrin hantu dalam penyenaraian `hyprctl monitors` anda. Anda boleh mematikannya dengan sesuatu seperti `hl.monitor({ output = "DP-2", disabled = true })` dalam `~/.config/hypr/monitors.lua`.

### Monitor mana yang perlu dibeli

Omarchy berada pada tahap terbaiknya pada paparan kelas retina yang berkeupayaan 2x. Inilah yang anda perlukan untuk mendapatkan fon pengatur cara yang cantik dan tajam itu, dan inilah yang dioptimumkan untuk hampir semua komputer riba premium baharu dengan skrin resolusi tinggi. Pada desktop, itu bermaksud 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) atau 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
