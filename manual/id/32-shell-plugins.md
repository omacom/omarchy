# Plugin Shell

Desktop Omarchy berjalan sebagai satu proses Quickshell berumur panjang bernama `omarchy-shell`, dan hampir semua yang kamu lihat di layar adalah plugin di dalamnya. Bar adalah plugin. Begitu juga panel-panel yang turun darinya, overlay fullscreen seperti emoji picker dan clipboard manager, menu Omarchy itu sendiri, lock screen, dialog polkit, dan layanan headless yang memantau bateraimu dan menghangatkan layarmu di malam hari.

Itu bukan sekadar detail implementasi. Artinya kamu bisa mematikan bagian-bagian desktop, menukarnya, atau menulis milikmu sendiri tanpa menyentuh sebaris pun source Omarchy.

Plugin first-party disertakan bersama Omarchy dan tinggal di `$OMARCHY_PATH/shell/plugins/`. Apa pun yang kamu tambahkan sendiri — eksperimenmu sendiri, atau sesuatu yang kamu temukan di GitHub — tinggal di `~/.config/omarchy/plugins/`. Keduanya ditemukan dengan cara yang sama saat startup, tetapi plugin bawaan menerima antarmuka shell tepercaya sedangkan plugin pihak ketiga menerima antarmuka terbatas yang dibatasi pada layanan dan lifecycle miliknya sendiri. Clone dari plugin bawaan hanya mempertahankan konfigurasi spesifik-source dan panggilan UI yang diperlukan untuk perilaku aslinya.

## Melihat apa yang kamu punya

```
omarchy plugin list
```

Perintah itu mencetak setiap plugin yang ditemukan beserta id-nya, apakah plugin itu aktif, apakah itu first-party atau pihak ketiga, kinds-nya, dan nama tampilannya. Tambahkan `--json` jika kamu memberikannya ke sesuatu yang lain.

Id plugin menggunakan namespace. Semua plugin bawaan diawali dengan `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — dan namespace itu dipesan, jadi plugin pihak ketiga tidak akan pernah bisa mengklaimnya.

## Mengaktifkan dan menonaktifkannya

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Atau gunakan menu: _Setup > Plugins_ memiliki Enable, Disable, Add, Clone, dan Remove, masing-masing dengan picker yang hanya menawarkan plugin yang masuk akal untuk tindakan tersebut.

Status aktif disimpan di `~/.config/omarchy/shell.json`, dan aturannya sedikit berbeda untuk dua jenis plugin. Plugin pihak ketiga aktif tepat ketika id-nya muncul di suatu tempat dalam file itu — sebagai entri layout bar, sebagai entri di `plugins[]`, atau sebagai `bar.id`. Plugin first-party yang bukan widget bar berlaku sebaliknya: mereka aktif secara default dan hanya mati dengan dicantumkan di `disabledPlugins[]`.

Plugin bar penuh tidak memiliki status mati sama sekali. Selalu ada tepat satu bar, jadi kamu menggantinya dengan mengaktifkan bar lain. Penempatan widget bar dibahas di [bar atas](05-the-top-bar.md).

## Menambahkan plugin dari git

Plugin pihak ketiga hanyalah repo git dengan `manifest.json` di root-nya.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum melakukan apa pun, perintah itu memberitahumu secara blak-blakan bahwa plugin berjalan sebagai kode arbitrer tanpa sandbox di dalam proses shell berumur panjang milikmu, menunjukkan URL-nya kepadamu, dan memintamu untuk mengonfirmasi. Anggap itu serius. Antarmuka plugin pihak ketiga tidak secara langsung mengekspos layanan autentikasi, dan bar pengganti hanya menerima kemampuan terbatas untuk UI non-autentikasi yang dikonfigurasi. Plugin visual tetap berbagi scene QML shell dan dapat menelusuri objek parent biasa, sementara semua kode plugin berjalan dengan segala sesuatu yang dapat dijangkau akun penggunamu. Status autentikasi dilindungi secara terpisah dengan menjaga layanan-layanan tersebut di luar graf objek host yang dapat dijangkau. Hanya tambahkan repo yang bersedia kamu jalankan, dan baca repo itu sebelum kamu mengaktifkannya.

Bar pengganti dapat merender widget yang terpasang, tetapi widget pihak ketiga yang didukung layanan mungkin memiliki fungsionalitas yang berkurang di sana karena bar tidak diizinkan meminta objek layanan live milik plugin lain. Beralihlah kembali ke `omarchy.bar` bawaan jika widget semacam itu membutuhkan layanan pendampingnya.

Kemudian perintah itu meng-clone repo ke direktori staging, memvalidasi manifest, menolak instalasi jika plugin lain sudah mengklaim id tersebut, dan memindahkannya ke `~/.config/omarchy/plugins/<id>/`. Tanpa `--enable`, perintah itu menanyakan apakah kamu ingin mengaktifkannya sekarang, dan kamu bisa menjawab tidak lalu membaca kodenya terlebih dahulu. Untuk menentukan di mana widget bar ditempatkan, berikan penempatan — `--section tray`, `--index 2`, atau `--before`/`--after` widget lain — yang mengaktifkannya langsung di sana, tanpa pertanyaan apa pun. Perintah itu tidak pernah menjalankan apa pun dari plugin, tidak pernah mengeksekusi hook instalasi, dan tidak pernah meminta sudo — perintah itu meng-clone file, memeriksa manifest, dan membalik satu bit melalui IPC.

Pembaruan adalah pull fast-forward dari checkout yang sama itu:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa id, perintah itu memperbarui setiap plugin yang dikelola git yang kamu miliki. Perintah itu menunjukkan diff kepadamu sebelum menerapkannya, menolak memperbarui jika kamu memiliki perubahan lokal yang tidak dapat dilewati dengan fast-forward, dan melakukan rollback jika revisi baru gagal validasi.

```
omarchy plugin remove acme.weather
```

Penghapusan menonaktifkan plugin terlebih dahulu, kemudian menghapusnya jika itu adalah checkout git (repo masih ada di upstream) atau memutuskan tautannya jika itu adalah symlink. Folder plugin buatan tangan tanpa repo git dipindahkan ke backup bertanda waktu di dalam direktori plugin alih-alih dihapus langsung.

## Meng-clone plugin bawaan untuk memodifikasinya

Ini bagian favoritku. Jika kamu ingin mengubah cara widget bawaan berperilaku, jangan edit file di bawah `$OMARCHY_PATH` — file-file itu milik paket dan pembaruan berikutnya akan menimpanya. Clone saja sebagai gantinya:

```
omarchy plugin clone omarchy.clock
```

Itu menyalin seluruh plugin ke `~/.config/omarchy/plugins/dhh.clock` (username-mu, bukan milikku), mengganti namanya menjadi "My Clock", mengaktifkannya, dan mengalihkan shell dari plugin bawaan ke salinanmu — dengan mempertahankan posisi dan pengaturan widget bar yang sudah ada. Tambahkan `--edit` untuk membuka direktori baru di `$EDITOR`-mu segera, yang dilakukan menu _Setup > Plugins > Clone Plugin_ untukmu.

Awalan username membuat id clone-mu tetap milikmu, jadi membagikannya tidak akan bertabrakan dengan milik orang lain. Panggilan yang dibuat ke id bawaan asli dialihkan ke clone-mu, jadi tidak ada yang merujuk ke `omarchy.clock` yang perlu diperbarui. Dan jika kamu mengacaukannya, `omarchy plugin remove dhh.clock` mengembalikan plugin bawaannya.

Menyimpan file di mana pun di bawah `~/.config/omarchy/plugins/` memuat ulang kode plugin secara otomatis, jadi kamu dapat membiarkan editor terbuka dan menyaksikan perubahanmu diterapkan.

## Menulis pluginmu sendiri

Plugin adalah direktori dengan `manifest.json` dan beberapa QML. Manifest mendeklarasikan `schemaVersion: 1`, sebuah `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk ke file QML untuk setiap kind:

| Kind | Apa itu |
|------|------------|
| `bar-widget` | Komponen yang dapat ditempatkan bar aktif ke dalam sebuah section |
| `panel` | Jendela mengambang yang persisten atau dipanggil |
| `overlay` | Overlay fullscreen |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton headless tanpa UI |
| `bar` | Bar penuh yang menggantikan bar bawaan |

Sebuah plugin dapat mendeklarasikan beberapa kind sekaligus — plugin media adalah `service` sekaligus `bar-widget`. Widget bar mendapatkan blok `barWidget` tambahan dengan nama tampilan, kategori, `defaultSection` opsional, dan `allowMultiple`, yang menyatakan apakah masuk akal untuk memiliki lebih dari satu di bar. Kebanyakan widget mengaturnya ke `false`; spacer dan indikator mengaturnya ke `true`.

Sebelum kamu menerbitkan apa pun, periksalah:

```
omarchy plugin validate ./my-plugin
```

Itu menjalankan pemeriksaan yang sama seperti yang dilakukan shell saat waktu pemuatan: versi skema, field yang wajib, id yang tidak dipesan, entry point yang merupakan path relatif yang aman dan benar-benar ada, entry point untuk setiap kind yang kamu klaim, dan tidak ada symlink di mana pun di dalam folder.

Untuk pengembangan plugin, lihat [referensi shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog plugin first-party](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Membagikan milikmu ke dunia

Setelah kamu membuat sesuatu yang kamu sukai, masukkan ke repo git publik. Itulah seluruh mekanisme distribusinya — siapa pun kemudian dapat menjalankan `omarchy plugin add` terhadap URL-mu dan menjalankannya dalam hitungan detik.

Untuk membantu orang benar-benar menemukannya, daftarkan di [plugins.omarchy.org](https://plugins.omarchy.org). Itu adalah marketplace untuk plugin shell Omarchy, dan itu adalah tempat pertama yang harus dilihat ketika kamu bertanya-tanya apakah seseorang sudah membuat widget yang akan kamu tulis. Jelajahi sebelum kamu mulai!
