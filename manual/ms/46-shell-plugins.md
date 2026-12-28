# Plugin Shell

Hampir semua yang anda lihat pada desktop Omarchy ialah plugin: bar atas dan setiap widget padanya, panel yang terjun turun daripadanya, tindanan skrin penuh seperti pemilih emoji dan pengurus papan keratan, menu Omarchy itu sendiri, skrin kunci, dan perkhidmatan latar belakang yang memantau bateri anda dan menghangatkan skrin anda pada waktu malam. Kesemuanya berjalan dalam satu program yang berterusan lama bernama `omarchy-shell`, yang dibina berasaskan Quickshell.

Hal itu penting bagi anda kerana ia bermakna anda boleh mematikan bahagian desktop, menukarnya, menambah plugin buatan orang lain, atau menulis plugin anda sendiri, tanpa menyentuh walau sebaris pun kod sumber Omarchy.

Terdapat dua jenis:

- **Plugin terbina dalam** disertakan bersama Omarchy dan berada dalam `$OMARCHY_PATH/shell/plugins/`. ID mereka semuanya bermula dengan `omarchy.`, seperti `omarchy.clock`, `omarchy.network`, dan `omarchy.notifications`. Awalan itu dikhaskan, jadi plugin orang lain tidak boleh menuntutnya.
- **Plugin pihak ketiga** ialah apa sahaja yang anda tambah sendiri, eksperimen anda sendiri atau sesuatu yang anda temui dalam talian. Plugin ini berada dalam `~/.config/omarchy/plugins/`, dan mendapat pandangan shell yang lebih terhad berbanding plugin terbina dalam.

## Melihat apa yang anda ada

```
omarchy plugin list
```

Perintah itu mencetak setiap plugin bersama ID-nya, sama ada ia diaktifkan, sama ada ia terbina dalam atau pihak ketiga, jenis-jenisnya, dan nama paparannya. Tambah `--json` jika anda menyalurkannya kepada sesuatu yang lain.

## Menghidupkan dan mematikannya

Gunakan _Setup > Plugins_ dalam menu Omarchy (`Super + Space`), yang menyediakan Enable, Disable, Add, Clone, dan Remove, setiap satunya dengan pemilih yang hanya menawarkan plugin yang masuk akal untuk tindakan tersebut. Atau daripada terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bar itu sendiri ialah plugin tanpa keadaan mati. Sentiasa ada tepat satu bar, jadi anda menggantikannya dengan mengaktifkan bar lain. Kedudukan widget pada bar dibincangkan dalam [bar atas](09-the-top-bar.md).

Gesaan kebenaran desktop Omarchy (Polkit) memerlukan skrin kunci untuk mengesahkan bahawa anda sudah membuka kunci. Jika anda melumpuhkan `omarchy.lock` tanpa pengganti yang berfungsi, desktop akan menolak permintaan tanpa menunjukkan gesaan, walaupun semasa anda sedang menggunakan desktop. Jalankan `omarchy plugin enable omarchy.lock` dan cuba semula tindakan itu. Ini tidak mengubah cara `sudo` berfungsi dalam terminal.

## Menambah plugin buatan orang lain

Mula di [plugins.omarchy.org](https://plugins.omarchy.org), pasaran untuk plugin shell Omarchy. Plugin pihak ketiga hanyalah repo git dengan `manifest.json` pada akarnya, jadi anda menambahnya menggunakan URL-nya, daripada _Setup > Plugins > Add_ atau terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum melakukan apa-apa, ia menunjukkan URL kepada anda dan meminta anda mengesahkannya. Ambil perkara itu dengan serius: plugin ialah kod tanpa kotak pasir yang berjalan dalam desktop anda, dengan semua yang boleh dicapai oleh akaun pengguna anda. Omarchy menjauhkan perkhidmatan pengesahannya daripada capaian plugin pihak ketiga, tetapi hanya itulah dindingnya. Hanya tambah repo yang anda sanggup jalankan, dan bacanya sebelum anda mengaktifkannya.

Menambah plugin hanya menyalin fail. Ia memuat turun repo, menyemak bahawa ia plugin yang sah, menolak jika plugin lain sudah menuntut ID yang sama, dan memindahkannya ke dalam `~/.config/omarchy/plugins/<id>/`. Ia tidak pernah menjalankan apa-apa daripada plugin, tidak pernah melaksanakan cangkuk pemasangan, dan tidak pernah meminta sudo. Tanpa `--enable`, ia akan bertanya sama ada anda mahu mengaktifkannya sekarang, dan anda boleh menolak serta membaca kodnya dahulu.

Untuk menyatakan kedudukan widget bar, berikan penempatan kepadanya: `--section tray`, `--index 2`, atau `--before`/`--after` widget lain. Itu akan mengaktifkannya di situ serta-merta, tanpa bertanya.

### Mengemas kini

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa ID, ia mengemas kini setiap plugin yang anda tambah daripada git. Ia menunjukkan diff kepada anda sebelum menggunakannya, menolak untuk mengemas kini jika anda mempunyai perubahan setempat yang tidak dapat dilangkauinya dengan fast-forward, dan membuat rollback jika versi baharu gagal dalam pengesahan.

### Membuang

```
omarchy plugin remove acme.weather
```

Pembuangan melumpuhkan plugin terlebih dahulu, kemudian memadamnya jika ia datang daripada git (repo itu masih dalam talian), atau menyahpautkannya jika ia symlink. Folder plugin buatan tangan tanpa repo git akan dipindahkan ke sandaran bertanda masa dalam direktori plugin, bukannya dipadam terus.

## Mengklon plugin terbina dalam untuk mengubahnya

Inilah bahagian kegemaran saya. Jika anda mahu mengubah cara widget terbina dalam berfungsi, jangan edit fail di bawah `$OMARCHY_PATH`. Fail tersebut milik pakej dan kemas kini seterusnya akan menimpanya. Klonkannya sebaliknya:

```
omarchy plugin clone omarchy.clock
```

Perintah itu menyalin keseluruhan plugin ke dalam `~/.config/omarchy/plugins/dhh.clock` (nama pengguna anda, bukan nama saya), menamakannya semula kepada "My Clock", mengaktifkannya, dan menukar shell daripada plugin terbina dalam kepada salinan anda, sambil mengekalkan kedudukan dan tetapan widget bar sedia ada. Tambah `--edit` untuk membuka direktori baharu dalam `$EDITOR` anda serta-merta, iaitu perkara yang dilakukan oleh _Setup > Plugins > Clone_ dalam menu untuk anda.

Awalan nama pengguna memastikan ID klon anda kekal milik anda, jadi perkongsiannya tidak bercanggah dengan sesiapa pun. Apa-apa sahaja yang merujuk kepada `omarchy.clock` akan dialihkan kepada klon anda, jadi tiada apa lain yang perlu dikemas kini. Dan jika anda mengacaukannya, `omarchy plugin remove dhh.clock` akan mengembalikan plugin terbina dalam.

Menyimpan fail di mana-mana sahaja di bawah `~/.config/omarchy/plugins/` akan memuatkan semula plugin secara automatik, jadi anda boleh membiarkan editor terbuka dan melihat perubahan anda berkuat kuasa.

## Menulis plugin anda sendiri

Plugin ialah direktori dengan `manifest.json` dan sedikit QML, bahasa yang digunakan untuk menulis antara muka Quickshell. Manifes itu mengisytiharkan `schemaVersion: 1`, `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk kepada fail QML bagi setiap jenis:

| Jenis | Maksudnya |
|------|------------|
| `bar-widget` | Komponen yang boleh dimasukkan oleh bar aktif ke dalam satu bahagian |
| `panel` | Tetingkap terapung yang berterusan atau dipanggil |
| `overlay` | Tindanan skrin penuh |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton tanpa kepala tanpa UI |
| `bar` | Bar penuh yang menggantikan bar terbina dalam |

Plugin boleh mengisytiharkan beberapa jenis sekali gus: plugin media ialah `service` dan juga `bar-widget`. Widget bar mendapat blok `barWidget` tambahan dengan nama paparan, kategori, `defaultSection` pilihan, dan `allowMultiple`, yang menyatakan sama ada masuk akal untuk mempunyai lebih daripada satu pada bar. Kebanyakan widget menetapkannya kepada `false`; spacer dan penunjuk menetapkannya kepada `true`.

Sebelum anda menerbitkan apa-apa, semaknya:

```
omarchy plugin validate ./my-plugin
```

Perintah itu menjalankan semakan yang sama yang dilakukan shell semasa memuatkan: versi skema, medan yang diperlukan, ID yang tidak dikhaskan, titik masuk yang merupakan laluan relatif yang selamat dan benar-benar wujud, titik masuk untuk setiap jenis yang anda tuntut, dan tiada symlink di mana-mana dalam folder itu.

Untuk pembangunan plugin, lihat [rujukan shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog plugin pihak pertama](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Perkara yang boleh dan tidak boleh dilakukan oleh plugin pihak ketiga

- Plugin pihak ketiga mendapat antara muka yang skopnya terhad kepada perkhidmatan dan kitaran hayatnya sendiri, tanpa akses terus kepada perkhidmatan pengesahan. Plugin visual masih berkongsi adegan QML shell, dan semua kod plugin berjalan dengan semua yang boleh dicapai oleh akaun pengguna anda.
- Klon plugin terbina dalam hanya mengekalkan konfigurasi dan panggilan UI yang diperlukan oleh asalnya.
- Bar gantian boleh menunjukkan widget yang dipasang, tetapi widget pihak ketiga yang bergantung pada perkhidmatan latar belakangnya sendiri mungkin mempunyai fungsi yang berkurangan di situ, kerana bar itu tidak dibenarkan meminta perkhidmatan langsung plugin lain. Beralih semula kepada `omarchy.bar` terbina dalam jika widget seperti itu memerlukan perkhidmatan pendampingnya.

### Cara keadaan diaktifkan disimpan

Keadaan diaktifkan disimpan dalam `~/.config/omarchy/shell.json`. Plugin pihak ketiga diaktifkan tepat apabila ID-nya muncul di suatu tempat dalam fail itu: sebagai entri susun atur bar, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Plugin terbina dalam yang bukan widget bar adalah sebaliknya: plugin ini aktif secara lalai dan hanya dimatikan dengan disenaraikan dalam `disabledPlugins[]`.

## Berkongsi plugin anda dengan dunia

Setelah anda membuat sesuatu yang anda suka, letakkannya dalam repo git awam. Itulah keseluruhan mekanisme pengedarannya: sesiapa sahaja kemudian boleh menjalankan `omarchy plugin add` terhadap URL anda dan menjalankannya dalam beberapa saat.

Untuk membantu orang benar-benar menemuinya, senaraikannya di [plugins.omarchy.org](https://plugins.omarchy.org). Ia juga tempat pertama untuk dilihat apabila anda tertanya-tanya sama ada seseorang sudah membina widget yang hendak anda tulis. Semak di sana sebelum anda bermula!
