# Monitor

Hampir semua perkara tentang skrin anda ditetapkan di satu tempat: panel paparan pada bar atas, yang anda buka dengan mengklik ikon paparan atau menekan `Super + Ctrl + D`. Panel ini menetapkan skala, kecerahan, resolusi, kadar segar semula, putaran dan kedudukan setiap monitor, serta saiz teks untuk seluruh desktop. Bab ini merangkumi panel tersebut, kekunci pintas yang seiring dengannya, dan fail konfigurasi untuk beberapa perkara yang tidak dapat dicapai oleh panel.

![Panel paparan dengan peluncur saiz teks, butang skala dari 1x hingga 4x, dan susun atur dua monitor](images/monitors-display-panel.webp)

### Penskalaan

Skala ialah sebesar mana segala-galanya dilukis. Omarchy membenarkan Hyprland memilih skala untuk setiap monitor, supaya paparan berketumpatan lebih rendah tidak dipaksa kepada 2x. Jika pilihan itu tidak menepati citarasa anda, katakan pada 4K 27" atau 32", tukarkannya:

- Pilih skala dalam panel paparan (`Super + Ctrl + D`), atau
- Langkaui skala utama (1x, 1.25x, 1.6x, 2x, 3x, 4x) dengan `Super + /` untuk pergi lebih tinggi dan `Super + Alt + /` untuk pergi lebih rendah.

Walau bagaimanapun caranya, perubahan itu hanya terpakai pada monitor yang anda fokuskan, jadi skrin komputer riba dan paparan luaran masing-masing boleh mempunyai skalanya sendiri.

Pilihan anda dalam panel disimpan bagi setiap monitor fizikal dalam `~/.local/state/omarchy/monitors/settings`, jadi pilihan itu kekal melepasi but semula dan mengikuti monitor ke mana-mana port atau dok yang dipasangkan selepas itu.

#### Apabila sesetengah aplikasi keluar terlalu besar

Aplikasi GTK dan X11 ialah pengecualian kepada penskalaan bagi setiap monitor. Aplikasi tersebut berkongsi satu skala untuk semua skrin, ditetapkan oleh pemboleh ubah persekitaran yang dipanggil `GDK_SCALE`, dan pada mulanya dilukis untuk paparan 2x sehingga anda memilih skala dalam panel paparan. Jadi pada paparan 1080p atau 1440p aplikasi itu boleh keluar terlalu besar.

Pembetulannya ialah memilih 1x untuk monitor itu dalam panel, kemudian keluar dan buka semula aplikasi yang terlalu besar itu, kerana perubahan itu hanya sampai kepada aplikasi yang dimulakan selepasnya. (Anda boleh menutup semua tetingkap sekali gus dengan `Ctrl + Alt + Del`!)

Sebaik sahaja anda telah memilih skala, `GDK_SCALE` mengikuti monitor dengan skala terendah, jadi dengan dua skrin yang berbeza, aplikasi ini keluar sedikit kecil pada skrin yang lebih padat dan bukannya terlalu besar pada skrin yang satu lagi.

### Membesarkan atau mengecilkan teks

Penskalaan monitor mengubah saiz segala-galanya. Jika yang anda mahu hanya _teks_ yang lebih besar atau lebih kecil, gunakan peluncur saiz teks dalam panel paparan, atau arahan di sebaliknya:

```
omarchy display text size 14
```

Arahan itu menerima saiz piksel antara 9 dan 20, dan menggerakkan shell Omarchy, aplikasi GTK, dan terminal anda bersama-sama, supaya seluruh desktop kekal seimbang. Jalankannya tanpa argumen untuk melihat kedudukan anda sekarang, dan `omarchy display text size reset` untuk kembali kepada lalai. Foot ialah satu-satunya yang ketinggalan: ia tidak mempunyai cara untuk memuatkan semula konfigurasinya, jadi terminal yang sedang berjalan mengekalkan saiz lamanya sehingga anda membuka terminal baharu.

### Mengawal kecerahan

Kecerahan monitor dikawal oleh kekunci fungsi khusus untuk kecerahan naik/turun. Tahan `Shift` semasa menekannya untuk pergi ke kecerahan maksimum atau minimum. Kekunci tersebut mengawal paparan yang anda fokuskan, jadi monitor luaran dilaraskan dengan cara yang sama seperti skrin komputer riba, sama ada melalui lampu latar kernel yang didedahkan oleh monitor atau melalui DDC/CI (standard untuk mengawal monitor melalui kabelnya).

### Memanjangkan dan mencerminkan paparan komputer riba

Apabila anda menyambungkan skrin luaran ke komputer riba anda, paparan dipanjangkan secara automatik. Anda boleh menukarkannya kepada pencerminan sebaliknya dengan _Extend_ | _Mirror_ dalam panel paparan, _Trigger > Hardware_ dalam menu Omarchy, atau `Super + Ctrl + Alt + Delete`. Ini amat membantu jika skrin luaran itu ialah projektor, dan anda mahu menunjukkan sesuatu semasa bekerja.

Apabila anda memanjangkan paparan, menutup penutup komputer riba akan mematikan skrin dalaman secara automatik, dan membuka penutup akan menghidupkannya semula. Anda juga boleh mengawal ini secara manual menggunakan _Trigger > Hardware_ dalam menu Omarchy atau `Super + Ctrl + Delete`.

Apa yang berlaku apabila penutup ditutup bergantung pada kuasa dan skrin:

| Situasi | Menutup penutup |
| --- | --- |
| Dipasangkan pada kuasa, skrin luaran disambungkan | Komputer riba kekal berjaga, walaupun skrin luaran terputus seketika |
| Dipasangkan pada kuasa, tiada skrin luaran | Komputer riba dikunci, tetapi tidak tidur |
| Menggunakan bateri | Komputer riba digantung seperti biasa |

### Menyusun berbilang skrin

Panel paparan melukis skrin anda di tempat ia berada: seret satu skrin ke sisi skrin lain untuk mengalihkannya ke sana, dan susunan itu disimpan bersama tetapan lain setiap monitor.

Untuk apa-apa yang tidak diliputi oleh panel, tambahkan entri `hl.monitor` pada `~/.config/hypr/monitors.lua`. Fail itu disertakan dengan contoh berkomen untuk mengekalkan monitor dalam keadaan mati, mod yang tidak ditawarkan oleh panel, warna 10-bit, dan kadar segar semula berubah, dan [dokumentasi monitor Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) mempunyai selebihnya. Anda juga boleh mencuba [Hyprmon](https://github.com/erans/hyprmon/), jika anda mahukan TUI untuk membantu anda dengan penentuan kedudukan berbilang skrin.

Omarchy tidak pernah menyunting `monitors.lua`, dan pilihan yang dibuat dalam panel mengambil keutamaan berbanding sebarang peraturan untuk monitor yang sama di dalamnya. Jika anda lebih suka menetapkan monitor anda sepenuhnya dalam fail itu, tambahkan `omarchy_monitor_panel_settings = false` padanya, dan perubahan panel hanya akan bertahan sehingga Hyprland dimuatkan semula.

### Berpindah antara skrin

Kekunci anak panah berfungsi merentas monitor yang berkongsi tepi dalam susun atur anda. Skrin yang hanya bersentuhan pada sudut, atau yang mempunyai jurang antaranya, bukanlah jiran, jadi gunakan `Ctrl + Alt + Tab` untuk berpindah antaranya.

| Kekunci pintas | Merentas monitor |
| --- | --- |
| `Super + Arrow` | Mengalihkan fokus ke monitor pada sisi itu sebaik sahaja tiada tetingkap lagi ke arah itu |
| `Super + Shift + Arrow` | Bertukar dengan tetingkap pada monitor pada sisi itu |
| `Super + Alt + Arrow` | Mengalihkan tetingkap ke dalam kumpulan pada monitor pada sisi itu |
| `Super + Shift + Ctrl + Arrow` | Mengalihkan tetingkap ke monitor pada sisi itu, ke ruang kerja yang sedang dipaparkannya |
| `Super + Shift + Alt + Arrow` | Mengalihkan ruang kerja ke monitor pada sisi itu, mengekalkan nombornya jika nombor itu bebas |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mengalihkan fokus ke monitor seterusnya atau sebelumnya, walau apa pun susun aturnya |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Kekal pada monitor yang anda gunakan |

### Ruang kerja pada setiap monitor

Setiap monitor mempunyai ruang kerja 1 hingga 10 sendiri, jadi `Super + 1` sentiasa bermaksud ruang kerja pertama monitor yang anda gunakan.

Anda hanya memerlukan selebihnya ini jika anda menulis [peraturan ruang kerja](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland atau peraturan tetingkap untuk monitor tertentu. Di sebalik tabir, Hyprland masih menomborkan ruang kerja merentas semua monitor: skrin komputer riba anda (atau monitor pertama) mendapat 1–10, monitor seterusnya 11–20, dan seterusnya, dan setiap monitor mengekalkan bloknya setiap kali anda memasangkannya. Gunakan nombor tersebut dalam peraturan anda, jadi ruang kerja 12 ialah ruang kerja kedua bagi monitor kedua anda. `~/.local/state/omarchy/monitors/workspaces` menyenaraikan blok yang dimiliki oleh setiap monitor.

### Paparan Apple

Jika anda menggunakan paparan Apple, kekunci kecerahan papan kekunci biasa juga berfungsi secara automatik apabila anda memfokuskannya. Ini dilakukan melalui lampu latar kernel apabila paparan mendedahkannya, dan melalui arahan `asdcontrol` sebaliknya.

Pada mesin Intel, sambung ke paparan Apple menggunakan kabel Thunderbolt biasa. Pada mesin lain tanpa Thunderbolt, anda biasanya perlu menggunakan [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) untuk menjadikannya berfungsi. Kabel itu juga yang menjadikan pembesar suara dan kamera web Studio Display berfungsi dengan boleh dipercayai.

Jika anda menggunakan paparan Apple 6K XDR, anda mungkin melihat skrin hantu dalam penyenaraian `hyprctl monitors` anda. Anda boleh mematikan ini dengan sesuatu seperti `hl.monitor({ output = "DP-2", disabled = true })` dalam `~/.config/hypr/monitors.lua`.

### Monitor mana yang patut dibeli

Omarchy berada pada tahap terbaiknya pada paparan kelas retina yang berkeupayaan 2x. Inilah yang anda perlukan untuk mendapatkan fon pengaturcara yang kemas dan tajam itu, dan inilah yang hampir semua komputer riba premium baharu dengan skrin resolusi tinggi dioptimumkan untuknya. Pada desktop, itu bermaksud [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 27" 5K atau [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) 32" 6K.
