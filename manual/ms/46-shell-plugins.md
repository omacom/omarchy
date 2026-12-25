# Plugin Shell

Hampir semua yang anda lihat pada desktop Omarchy ialah plugin: bar atas dan setiap widget di atasnya, panel yang jatuh ke bawah daripadanya, overlay skrin penuh seperti pemilih emoji dan pengurus papan keratan, menu Omarchy itu sendiri, skrin kunci, dan perkhidmatan latar belakang yang memantau bateri anda dan menghangatkan skrin anda pada waktu malam. Kesemuanya berjalan di dalam satu program jangka panjang bernama `omarchy-shell`, yang dibina berasaskan Quickshell.

Itu penting untuk anda kerana ia bermakna anda boleh mematikan bahagian desktop, menukarnya, menambah plugin yang dibuat orang lain, atau menulis plugin anda sendiri, tanpa menyentuh sebaris pun kod sumber Omarchy.

Terdapat dua jenis:

- **Plugin terbina dalam** disertakan dengan Omarchy dan berada dalam `$OMARCHY_PATH/shell/plugins/`. Id mereka semua bermula dengan `omarchy.`, seperti `omarchy.clock`, `omarchy.network`, dan `omarchy.notifications`. Awalan itu dikhaskan, jadi plugin orang lain tidak boleh menuntutnya.
- **Plugin pihak ketiga** ialah apa-apa yang anda tambah sendiri, eksperimen anda sendiri atau sesuatu yang anda temui dalam talian. Ia berada dalam `~/.config/omarchy/plugins/`, dan mendapat pandangan shell yang lebih terhad berbanding plugin terbina dalam.

## Melihat apa yang anda ada

```
omarchy plugin list
```

Itu mencetak setiap plugin dengan idnya, sama ada ia diaktifkan, sama ada ia terbina dalam atau pihak ketiga, jenis-jenisnya, dan nama paparannya. Tambah `--json` jika anda menyuapkannya kepada sesuatu yang lain.

## Menghidupkan dan mematikannya

Gunakan _Setup > Plugins_ dalam menu Omarchy (`Super + Space`), yang mempunyai Enable, Disable, Add, Clone, dan Remove, setiap satu dengan pemilih yang hanya menawarkan plugin yang masuk akal untuk tindakan itu. Atau dari terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bar itu sendiri ialah plugin tanpa keadaan mati. Sentiasa ada tepat satu bar, jadi anda menggantikannya dengan mengaktifkan bar lain. Tempat widget berada pada bar diterangkan dalam [bar atas](09-the-top-bar.md).

## Menambah plugin yang dibuat orang lain

Mulakan di [plugins.omarchy.org](https://plugins.omarchy.org), pasaran untuk plugin shell Omarchy. Plugin pihak ketiga hanyalah repo git dengan `manifest.json` di akarnya, jadi anda menambahnya dengan URLnya, dari _Setup > Plugins > Add_ atau terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum ia melakukan apa-apa, ia menunjukkan URL kepada anda dan meminta anda mengesahkannya. Ambil itu secara serius: plugin ialah kod tanpa kotak pasir yang berjalan di dalam desktop anda, dengan segala yang boleh dicapai oleh akaun pengguna anda. Omarchy menghalang perkhidmatan pengesahannya daripada jangkauan plugin pihak ketiga, tetapi itulah satu-satunya dinding. Tambah hanya repo yang anda sanggup jalankan, dan baca repo tersebut sebelum anda mengaktifkannya.

Menambah plugin hanya menyalin fail. Ia memuat turun repo, menyemak sama ada ia plugin yang sah, menolak jika plugin lain sudah menuntut id yang sama, dan mengalihkannya ke `~/.config/omarchy/plugins/<id>/`. Ia tidak pernah menjalankan apa-apa daripada plugin, tidak pernah melaksanakan cangkuk pemasangan, dan tidak pernah meminta sudo. Tanpa `--enable` ia akan bertanya sama ada anda mahu menghidupkannya sekarang, dan anda boleh menolak dan pergi membaca kodnya dahulu.

Untuk menyatakan di mana widget bar harus diletakkan, berikan peletakan kepadanya: `--section tray`, `--index 2`, atau `--before`/`--after` widget lain. Itu menghidupkannya betul-betul di situ, tanpa bertanya.

### Mengemas kini

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa id ia mengemas kini setiap plugin yang anda tambah dari git. Ia menunjukkan diff kepada anda sebelum menggunakannya, menolak untuk mengemas kini jika anda mempunyai perubahan setempat yang tidak dapat dilangkau secara fast-forward, dan membuat rollback jika versi baharu gagal pengesahan.

### Membuang

```
omarchy plugin remove acme.weather
```

Pembuangan menyahaktifkan plugin terlebih dahulu, kemudian memadamnya jika ia datang dari git (repo masih dalam talian), atau menyahpautnya jika ia symlink. Folder plugin buatan tangan tanpa repo git dialihkan ke sandaran bertanda masa di dalam direktori plugin dan bukannya dipadam terus.

## Mengklon plugin terbina dalam untuk mengubahnya

Ini bahagian kegemaran saya. Jika anda mahu mengubah cara widget terbina dalam berfungsi, jangan edit fail di bawah `$OMARCHY_PATH`. Fail tersebut milik pakej dan kemas kini seterusnya akan menimpanya. Klon sebaliknya:

```
omarchy plugin clone omarchy.clock
```

Itu menyalin keseluruhan plugin ke `~/.config/omarchy/plugins/dhh.clock` (nama pengguna anda, bukan nama saya), menamakannya semula kepada "My Clock", mengaktifkannya, dan menukar shell daripada plugin terbina dalam kepada salinan anda, sambil mengekalkan kedudukan dan tetapan widget bar sedia ada. Tambah `--edit` untuk membuka direktori baharu dalam `$EDITOR` anda dengan segera, yang mana itulah yang dilakukan oleh _Setup > Plugins > Clone_ dalam menu untuk anda.

Awalan nama pengguna memastikan id klon anda kekal milik anda, jadi perkongsiannya tidak bercanggah dengan sesiapa pun. Apa-apa yang merujuk kepada `omarchy.clock` dihalakan ke klon anda, jadi tiada apa lagi yang perlu dikemas kini. Dan jika anda mengacaukannya, `omarchy plugin remove dhh.clock` akan mengembalikan plugin terbina dalam.

Menyimpan fail di mana-mana di bawah `~/.config/omarchy/plugins/` akan memuatkan semula plugin secara automatik, jadi anda boleh membiarkan editor terbuka dan melihat perubahan anda berkuat kuasa.

## Menulis plugin anda sendiri

Plugin ialah direktori dengan `manifest.json` dan sedikit QML, bahasa yang digunakan untuk menulis antara muka Quickshell. Manifest mengisytiharkan `schemaVersion: 1`, satu `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk kepada fail QML untuk setiap jenis:

| Jenis | Apakah itu |
|------|------------|
| `bar-widget` | Komponen yang boleh diletakkan oleh bar aktif ke dalam satu bahagian |
| `panel` | Tetingkap terapung yang berterusan atau dipanggil |
| `overlay` | Overlay skrin penuh |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton tanpa kepala tanpa UI |
| `bar` | Bar penuh yang menggantikan bar terbina dalam |

Plugin boleh mengisytiharkan beberapa jenis sekaligus: plugin media ialah `service` dan juga `bar-widget`. Widget bar mendapat blok `barWidget` tambahan dengan nama paparan, kategori, `defaultSection` pilihan, dan `allowMultiple`, yang menyatakan sama ada masuk akal untuk mempunyai lebih daripada satu pada bar. Kebanyakan widget menetapkannya kepada `false`; spacer dan penunjuk menetapkannya kepada `true`.

Sebelum anda menerbitkan apa-apa, semaknya:

```
omarchy plugin validate ./my-plugin
```

Itu menjalankan semakan yang sama yang dilakukan oleh shell semasa memuatkan: versi skema, medan yang diperlukan, id yang tidak dikhaskan, titik masuk yang merupakan laluan relatif yang selamat dan benar-benar wujud, titik masuk untuk setiap jenis yang anda tuntut, dan tiada symlink di mana-mana di dalam folder.

Untuk pembangunan plugin, lihat [rujukan shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog plugin pihak pertama](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Apa yang plugin pihak ketiga boleh dan tidak boleh lakukan

- Plugin pihak ketiga mendapat antara muka yang dilingkungi kepada perkhidmatan dan kitaran hayatnya sendiri, tanpa akses terus kepada perkhidmatan pengesahan. Plugin visual masih berkongsi adegan QML shell, dan semua kod plugin berjalan dengan segala yang boleh dicapai oleh akaun pengguna anda.
- Klon plugin terbina dalam hanya mengekalkan panggilan konfigurasi dan UI yang diperlukan oleh asalnya.
- Bar gantian boleh menunjukkan widget yang dipasang, tetapi widget pihak ketiga yang bergantung pada perkhidmatan latar belakangnya sendiri mungkin mempunyai fungsi yang berkurangan di situ, kerana bar tidak dibenarkan meminta perkhidmatan langsung plugin lain. Tukar kembali kepada `omarchy.bar` terbina dalam jika widget sedemikian memerlukan perkhidmatan pendampingnya.

### Cara keadaan diaktifkan disimpan

Keadaan diaktifkan disimpan dalam `~/.config/omarchy/shell.json`. Plugin pihak ketiga diaktifkan tepat apabila idnya muncul di suatu tempat dalam fail itu: sebagai entri susun atur bar, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Plugin terbina dalam yang bukan widget bar adalah sebaliknya: ia hidup secara lalai dan hanya mati apabila disenaraikan dalam `disabledPlugins[]`.

## Berkongsi karya anda dengan dunia

Setelah anda membuat sesuatu yang anda sukai, masukkannya ke dalam repo git awam. Itulah keseluruhan mekanisme pengedaran: sesiapa sahaja kemudian boleh menjalankan `omarchy plugin add` terhadap URL anda dan menjalankannya dalam beberapa saat.

Untuk membantu orang benar-benar menemuinya, senaraikannya di [plugins.omarchy.org](https://plugins.omarchy.org). Ia juga tempat pertama untuk dilihat apabila anda tertanya-tanya sama ada seseorang sudah membina widget yang hendak anda tulis. Layari dahulu sebelum anda bermula!
