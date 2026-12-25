# Plugin Shell

Hampir semua yang Anda lihat di desktop Omarchy adalah plugin: bilah atas dan setiap widget di atasnya, panel yang muncul turun darinya, overlay layar penuh seperti pemilih emoji dan manajer clipboard, menu Omarchy itu sendiri, layar kunci, dan layanan latar belakang yang memantau baterai Anda dan menghangatkan layar Anda di malam hari. Semuanya berjalan di dalam satu program berumur panjang bernama `omarchy-shell`, yang dibangun di atas Quickshell.

Itu penting bagi Anda karena artinya Anda bisa mematikan bagian-bagian desktop, menggantinya, menambahkan yang dibuat orang lain, atau menulis sendiri, tanpa menyentuh sebaris pun kode sumber Omarchy.

Ada dua jenis:

- **Plugin bawaan** dikirim bersama Omarchy dan tinggal di `$OMARCHY_PATH/shell/plugins/`. Id mereka semua dimulai dengan `omarchy.`, seperti `omarchy.clock`, `omarchy.network`, dan `omarchy.notifications`. Awalan itu dicadangkan, jadi plugin orang lain tidak bisa mengklaimnya.
- **Plugin pihak ketiga** adalah apa pun yang Anda tambahkan sendiri, eksperimen Anda sendiri atau sesuatu yang Anda temukan online. Mereka tinggal di `~/.config/omarchy/plugins/`, dan mendapatkan tampilan shell yang lebih terbatas dibandingkan plugin bawaan.

## Melihat apa yang Anda miliki

```
omarchy plugin list
```

Perintah itu mencetak setiap plugin dengan id-nya, apakah diaktifkan, apakah bawaan atau pihak ketiga, jenis-jenisnya, dan nama tampilannya. Tambahkan `--json` jika Anda memberikannya ke program lain.

## Mengaktifkan dan menonaktifkannya

Gunakan _Setup > Plugins_ di menu Omarchy (`Super + Space`), yang punya Enable, Disable, Add, Clone, dan Remove, masing-masing dengan pemilih yang hanya menawarkan plugin yang masuk akal untuk tindakan itu. Atau dari terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bilah itu sendiri adalah plugin tanpa keadaan mati. Selalu ada tepat satu bilah, jadi Anda menggantinya dengan mengaktifkan yang lain. Di mana widget berada di bilah dibahas di [bilah atas](09-the-top-bar.md).

## Menambahkan plugin buatan orang lain

Mulailah di [plugins.omarchy.org](https://plugins.omarchy.org), marketplace untuk plugin shell Omarchy. Plugin pihak ketiga hanyalah repo git dengan `manifest.json` di akarnya, jadi Anda menambahkan satu dengan URL-nya, dari _Setup > Plugins > Add_ atau terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum melakukan apa pun, perintah itu menunjukkan URL kepada Anda dan meminta Anda mengonfirmasi. Anggap itu serius: plugin adalah kode tanpa sandbox yang berjalan di dalam desktop Anda, dengan semua yang bisa dijangkau akun pengguna Anda. Omarchy menjaga layanan autentikasinya tetap di luar jangkauan plugin pihak ketiga, tapi itulah satu-satunya dinding. Tambahkan hanya repo yang bersedia Anda jalankan, dan bacalah sebelum Anda mengaktifkannya.

Menambahkan plugin hanya menyalin file. Perintah itu mengunduh repo, memeriksa bahwa itu plugin yang valid, menolak jika plugin lain sudah mengklaim id yang sama, dan memindahkannya ke `~/.config/omarchy/plugins/<id>/`. Perintah itu tidak pernah menjalankan apa pun dari plugin, tidak pernah mengeksekusi hook instalasi, dan tidak pernah meminta sudo. Tanpa `--enable` perintah itu bertanya apakah Anda ingin mengaktifkannya sekarang, dan Anda bisa bilang tidak dan pergi membaca kodenya dulu.

Untuk menentukan di mana widget bilah berada, berikan penempatan: `--section tray`, `--index 2`, atau `--before`/`--after` widget lain. Itu mengaktifkannya langsung di sana, tanpa bertanya.

### Memperbarui

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa id, perintah itu memperbarui setiap plugin yang Anda tambahkan dari git. Perintah itu menunjukkan diff kepada Anda sebelum menerapkannya, menolak memperbarui jika Anda punya perubahan lokal yang tidak bisa di-fast-forward melewatinya, dan melakukan rollback jika versi baru gagal validasi.

### Menghapus

```
omarchy plugin remove acme.weather
```

Penghapusan menonaktifkan plugin terlebih dahulu, lalu menghapusnya jika berasal dari git (repo masih online), atau melepas tautannya jika itu symlink. Folder plugin buatan tangan tanpa repo git dipindahkan ke cadangan bertanda waktu di dalam direktori plugin alih-alih dihapus langsung.

## Mengkloning plugin bawaan untuk memodifikasinya

Ini bagian favorit saya. Jika Anda ingin mengubah cara widget bawaan berperilaku, jangan edit file di bawah `$OMARCHY_PATH`. File-file itu milik paket dan pembaruan berikutnya akan menimpanya. Kloning saja sebagai gantinya:

```
omarchy plugin clone omarchy.clock
```

Perintah itu menyalin seluruh plugin ke `~/.config/omarchy/plugins/dhh.clock` (nama pengguna Anda, bukan saya), mengganti namanya menjadi "My Clock", mengaktifkannya, dan mengalihkan shell dari plugin bawaan ke salinan Anda, sambil mempertahankan posisi dan pengaturan widget bilah yang sudah ada. Tambahkan `--edit` untuk membuka direktori baru di `$EDITOR` Anda langsung, yang dilakukan menu _Setup > Plugins > Clone_ untuk Anda.

Awalan nama pengguna menjaga id kloningan Anda tetap milik Anda, jadi membagikannya tidak bertabrakan dengan milik orang lain. Apa pun yang merujuk ke `omarchy.clock` diarahkan ke kloningan Anda, jadi tidak ada lagi yang perlu diperbarui. Dan jika Anda mengacaukannya, `omarchy plugin remove dhh.clock` mengembalikan plugin bawaan.

Menyimpan file di mana pun di bawah `~/.config/omarchy/plugins/` memuat ulang plugin secara otomatis, jadi Anda bisa membiarkan editor tetap terbuka dan melihat perubahan Anda diterapkan.

## Menulis plugin Anda sendiri

Plugin adalah direktori dengan `manifest.json` dan beberapa QML, bahasa yang digunakan untuk menulis antarmuka Quickshell. Manifest mendeklarasikan `schemaVersion: 1`, sebuah `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk ke file QML untuk setiap jenis:

| Jenis | Apa itu |
|------|------------|
| `bar-widget` | Komponen yang bisa diletakkan bilah aktif ke dalam sebuah bagian |
| `panel` | Jendela melayang yang persisten atau dipanggil |
| `overlay` | Overlay layar penuh |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton headless tanpa UI |
| `bar` | Bilah penuh yang menggantikan bilah bawaan |

Sebuah plugin bisa mendeklarasikan beberapa jenis sekaligus: plugin media adalah `service` sekaligus `bar-widget`. Widget bilah mendapatkan blok `barWidget` ekstra dengan nama tampilan, kategori, `defaultSection` opsional, dan `allowMultiple`, yang menyatakan apakah masuk akal untuk memiliki lebih dari satu di bilah. Sebagian besar widget menyetelnya ke `false`; spacer dan indikator menyetelnya ke `true`.

Sebelum Anda menerbitkan apa pun, periksalah:

```
omarchy plugin validate ./my-plugin
```

Perintah itu menjalankan pemeriksaan yang sama seperti yang dilakukan shell saat memuat: versi skema, bidang yang wajib, id yang tidak dicadangkan, entry point yang merupakan path relatif yang aman dan benar-benar ada, entry point untuk setiap jenis yang Anda klaim, dan tidak ada symlink di mana pun di dalam folder.

Untuk pengembangan plugin, lihat [referensi shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog plugin pihak pertama](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Apa yang bisa dan tidak bisa dilakukan plugin pihak ketiga

- Plugin pihak ketiga mendapatkan antarmuka yang dicakupkan ke layanan dan siklus hidupnya sendiri, tanpa akses langsung ke layanan autentikasi. Plugin visual tetap berbagi scene QML shell, dan semua kode plugin berjalan dengan semua yang bisa dijangkau akun pengguna Anda.
- Kloningan plugin bawaan hanya mempertahankan konfigurasi dan panggilan UI yang dibutuhkan aslinya.
- Bilah pengganti bisa menampilkan widget yang terinstal, tapi widget pihak ketiga yang bergantung pada layanan latar belakangnya sendiri mungkin fungsionalitasnya berkurang di sana, karena bilah tidak diizinkan meminta layanan aktif plugin lain. Kembali ke `omarchy.bar` bawaan jika widget semacam itu membutuhkan layanan pendampingnya.

### Bagaimana keadaan aktif disimpan

Keadaan aktif tinggal di `~/.config/omarchy/shell.json`. Plugin pihak ketiga aktif tepat ketika id-nya muncul di suatu tempat dalam file itu: sebagai entri tata letak bilah, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Plugin bawaan yang bukan widget bilah adalah kebalikannya: mereka aktif secara default dan hanya mati dengan terdaftar dalam `disabledPlugins[]`.

## Membagikan milik Anda ke dunia

Setelah Anda membuat sesuatu yang Anda sukai, taruh di repo git publik. Itulah seluruh mekanisme distribusinya: siapa pun kemudian bisa menjalankan `omarchy plugin add` terhadap URL Anda dan menjalankannya dalam hitungan detik.

Untuk membantu orang benar-benar menemukannya, daftarkan di [plugins.omarchy.org](https://plugins.omarchy.org). Itu juga tempat pertama yang harus dilihat ketika Anda bertanya-tanya apakah seseorang sudah membuat widget yang akan Anda tulis. Jelajahi dulu sebelum Anda mulai!
