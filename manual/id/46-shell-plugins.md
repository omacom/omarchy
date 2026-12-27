# Plugin Shell

Hampir semua yang kamu lihat di desktop Omarchy adalah plugin: bilah atas dan setiap widget di dalamnya, panel yang muncul turun darinya, overlay layar penuh seperti pemilih emoji dan pengelola clipboard, menu Omarchy itu sendiri, layar kunci, dan layanan latar belakang yang memantau bateraimu serta menghangatkan layarmu di malam hari. Semuanya berjalan di dalam satu program berumur panjang bernama `omarchy-shell`, yang dibangun di atas Quickshell.

Itu penting bagimu karena artinya kamu bisa mematikan bagian-bagian desktop, menggantinya, menambahkan plugin buatan orang lain, atau menulis pluginmu sendiri, tanpa menyentuh satu baris pun dari kode sumber Omarchy.

Ada dua jenis:

- **Plugin bawaan** disertakan bersama Omarchy dan berada di `$OMARCHY_PATH/shell/plugins/`. Semua id-nya diawali dengan `omarchy.`, seperti `omarchy.clock`, `omarchy.network`, dan `omarchy.notifications`. Awalan itu dicadangkan, jadi plugin milik siapa pun tidak bisa mengklaimnya.
- **Plugin pihak ketiga** adalah apa pun yang kamu tambahkan sendiri, eksperimenmu sendiri atau sesuatu yang kamu temukan online. Plugin ini berada di `~/.config/omarchy/plugins/`, dan mendapatkan pandangan shell yang lebih terbatas dibandingkan plugin bawaan.

## Melihat apa yang kamu miliki

```
omarchy plugin list
```

Perintah itu mencetak setiap plugin beserta id-nya, apakah plugin itu aktif, apakah plugin itu bawaan atau pihak ketiga, jenis-jenisnya, dan nama tampilannya. Tambahkan `--json` jika kamu memberikannya ke sesuatu yang lain.

## Mengaktifkan dan mematikannya

Gunakan _Setup > Plugins_ di menu Omarchy (`Super + Space`), yang memiliki Enable, Disable, Add, Clone, dan Remove, masing-masing dengan pemilih yang hanya menawarkan plugin yang masuk akal untuk tindakan tersebut. Atau dari terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bilah itu sendiri adalah plugin tanpa status mati. Selalu ada tepat satu bilah, jadi kamu menggantinya dengan mengaktifkan bilah lain. Di mana widget berada di bilah dibahas di [bilah atas](09-the-top-bar.md).

Prompt otorisasi desktop Omarchy (Polkit) membutuhkan layar kunci untuk mengonfirmasi bahwa kamu sudah membuka kunci. Jika kamu menonaktifkan `omarchy.lock` tanpa pengganti yang berfungsi, desktop menolak permintaan tanpa menampilkan prompt, bahkan saat kamu sedang menggunakan desktop. Jalankan `omarchy plugin enable omarchy.lock` dan coba lagi tindakannya. Ini tidak mengubah cara kerja `sudo` di terminal.

## Menambahkan plugin buatan orang lain

Mulailah di [plugins.omarchy.org](https://plugins.omarchy.org), marketplace untuk plugin shell Omarchy. Plugin pihak ketiga hanyalah repo git dengan `manifest.json` di root-nya, jadi kamu menambahkan satu plugin dengan URL-nya, dari _Setup > Plugins > Add_ atau terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum melakukan apa pun, ia menunjukkan URL itu kepadamu dan meminta konfirmasimu. Anggap itu serius: plugin adalah kode tanpa sandbox yang berjalan di dalam desktopmu, dengan semua yang bisa dijangkau akun penggunamu. Omarchy menjaga layanan autentikasinya tetap di luar jangkauan plugin pihak ketiga, tetapi hanya itu satu-satunya dinding. Tambahkan hanya repo yang bersedia kamu jalankan, dan bacalah sebelum kamu mengaktifkannya.

Menambahkan plugin hanya menyalin file. Ia mengunduh repo, memeriksa bahwa itu plugin yang valid, menolak jika plugin lain sudah mengklaim id yang sama, dan memindahkannya ke `~/.config/omarchy/plugins/<id>/`. Ia tidak pernah menjalankan apa pun dari plugin, tidak pernah mengeksekusi hook instalasi, dan tidak pernah meminta sudo. Tanpa `--enable`, ia bertanya apakah kamu ingin mengaktifkannya sekarang, dan kamu bisa mengatakan tidak lalu membaca kodenya terlebih dahulu.

Untuk menentukan di mana widget bilah berada, berikan penempatan kepadanya: `--section tray`, `--index 2`, atau `--before`/`--after` widget lain. Itu mengaktifkannya langsung di sana, tanpa bertanya.

### Memperbarui

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa id, ia memperbarui setiap plugin yang kamu tambahkan dari git. Ia menunjukkan diff kepadamu sebelum menerapkannya, menolak memperbarui jika kamu memiliki perubahan lokal yang tidak bisa ia fast-forward lewati, dan melakukan rollback jika versi baru gagal validasi.

### Menghapus

```
omarchy plugin remove acme.weather
```

Penghapusan menonaktifkan plugin terlebih dahulu, lalu menghapusnya jika plugin itu berasal dari git (repo-nya masih online), atau membatalkan tautannya jika itu symlink. Folder plugin buatan tangan tanpa repo git dipindahkan ke backup bertanda waktu di dalam direktori plugin, bukan dihapus langsung.

## Mengkloning plugin bawaan untuk memodifikasinya

Ini bagian favorit saya. Jika kamu ingin mengubah perilaku widget bawaan, jangan edit file di bawah `$OMARCHY_PATH`. File-file itu milik paket dan pembaruan berikutnya akan menimpanya. Kloning saja sebagai gantinya:

```
omarchy plugin clone omarchy.clock
```

Itu menyalin seluruh plugin ke `~/.config/omarchy/plugins/dhh.clock` (nama penggunamu, bukan nama pengguna saya), mengganti namanya menjadi "My Clock", mengaktifkannya, dan mengalihkan shell dari plugin bawaan ke salinanmu, dengan tetap mempertahankan posisi dan pengaturan widget bilah yang sudah ada. Tambahkan `--edit` untuk membuka direktori baru di `$EDITOR` milikmu segera, yang merupakan hal yang dilakukan menu _Setup > Plugins > Clone_ untukmu.

Awalan nama pengguna membuat id kloningmu tetap milikmu, jadi membagikannya tidak bertabrakan dengan milik siapa pun. Apa pun yang merujuk ke `omarchy.clock` diarahkan ke kloningmu, jadi tidak ada hal lain yang perlu diperbarui. Dan jika kamu mengacaukannya, `omarchy plugin remove dhh.clock` mengembalikan plugin bawaan.

Menyimpan file di mana pun di bawah `~/.config/omarchy/plugins/` memuat ulang plugin secara otomatis, jadi kamu bisa membiarkan editor tetap terbuka dan melihat perubahanmu diterapkan.

## Menulis pluginmu sendiri

Plugin adalah direktori dengan `manifest.json` dan beberapa QML, bahasa yang digunakan untuk menulis antarmuka Quickshell. Manifest mendeklarasikan `schemaVersion: 1`, sebuah `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk ke file QML untuk setiap jenis:

| Jenis | Apa itu |
|------|------------|
| `bar-widget` | Komponen yang bisa dimasukkan bilah aktif ke dalam sebuah bagian |
| `panel` | Jendela melayang yang persisten atau dipanggil |
| `overlay` | Overlay layar penuh |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton headless tanpa UI |
| `bar` | Bilah penuh yang menggantikan bilah bawaan |

Plugin dapat mendeklarasikan beberapa jenis sekaligus: plugin media adalah `service` sekaligus `bar-widget`. Widget bilah mendapatkan blok `barWidget` tambahan dengan nama tampilan, kategori, `defaultSection` opsional, dan `allowMultiple`, yang menyatakan apakah masuk akal untuk memiliki lebih dari satu di bilah. Sebagian besar widget mengaturnya ke `false`; pemberi jarak dan indikator mengaturnya ke `true`.

Sebelum kamu mempublikasikan apa pun, periksalah:

```
omarchy plugin validate ./my-plugin
```

Itu menjalankan pemeriksaan yang sama yang dilakukan shell saat memuat: versi schema, field yang diperlukan, id yang tidak dicadangkan, entry point yang merupakan path relatif yang aman dan benar-benar ada, entry point untuk setiap jenis yang kamu klaim, dan tidak ada symlink di mana pun di dalam folder.

Untuk pengembangan plugin, lihat [referensi shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog plugin pihak pertama](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Apa yang bisa dan tidak bisa dilakukan plugin pihak ketiga

- Plugin pihak ketiga mendapatkan antarmuka yang dicakupkan ke layanan dan siklus hidupnya sendiri, tanpa akses langsung ke layanan autentikasi. Plugin visual tetap berbagi scene QML shell, dan semua kode plugin berjalan dengan semua yang bisa dijangkau akun penggunamu.
- Kloning plugin bawaan hanya mempertahankan konfigurasi dan panggilan UI yang dibutuhkan aslinya.
- Bilah pengganti bisa menampilkan widget yang terinstal, tetapi widget pihak ketiga yang bergantung pada layanan latar belakangnya sendiri mungkin memiliki fungsionalitas yang berkurang di sana, karena bilah tidak diizinkan meminta layanan aktif plugin lain. Beralihlah kembali ke `omarchy.bar` bawaan jika widget seperti itu membutuhkan layanan pendampingnya.

### Bagaimana status aktif disimpan

Status aktif berada di `~/.config/omarchy/shell.json`. Plugin pihak ketiga aktif tepat ketika id-nya muncul di suatu tempat dalam file itu: sebagai entri tata letak bilah, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Plugin bawaan yang bukan widget bilah berlaku sebaliknya: plugin tersebut aktif secara default dan hanya mati dengan dicantumkan dalam `disabledPlugins[]`.

## Membagikan milikmu kepada dunia

Setelah kamu membuat sesuatu yang kamu sukai, taruhlah di repo git publik. Itulah seluruh mekanisme distribusinya: siapa pun kemudian bisa menjalankan `omarchy plugin add` terhadap URL milikmu dan menjalankannya dalam hitungan detik.

Untuk membantu orang benar-benar menemukannya, daftarkan di [plugins.omarchy.org](https://plugins.omarchy.org). Itu juga tempat pertama untuk melihat ketika kamu bertanya-tanya apakah seseorang sudah membuat widget yang akan kamu tulis. Jelajahi tempat itu sebelum kamu mulai!
