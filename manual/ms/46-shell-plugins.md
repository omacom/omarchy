# Pemalam Shell

Hampir semua yang anda lihat pada desktop Omarchy ialah pemalam: bar atas dan setiap widget di atasnya, panel yang jatuh ke bawah daripadanya, tindanan skrin penuh seperti pemilih emoji dan pengurus papan keratan, menu Omarchy itu sendiri, skrin kunci, dan perkhidmatan latar yang memerhati bateri anda dan menghangatkan skrin anda pada waktu malam. Kesemuanya berjalan di dalam satu program yang berpanjangan bernama `omarchy-shell`, dibina berasaskan Quickshell.

Itu penting untuk anda kerana ia bermakna anda boleh mematikan bahagian-bahagian desktop, menukarnya, menambah pemalam yang dibuat oleh orang lain, atau menulis pemalam anda sendiri, tanpa menyentuh sebaris pun kod sumber Omarchy.

Ada dua jenis:

- **Pemalam terbina dalam** disertakan bersama Omarchy dan tinggal di `$OMARCHY_PATH/shell/plugins/`. Id mereka semua bermula dengan `omarchy.`, seperti `omarchy.clock`, `omarchy.network`, dan `omarchy.notifications`. Awalan itu dikhaskan, jadi pemalam orang lain tidak boleh menuntutnya.
- **Pemalam pihak ketiga** ialah apa-apa sahaja yang anda tambah sendiri, eksperimen anda sendiri atau sesuatu yang anda temui dalam talian. Ia tinggal di `~/.config/omarchy/plugins/`, dan mendapat pandangan shell yang lebih terhad berbanding pemalam terbina dalam.

## Melihat apa yang anda ada

```
omarchy plugin list
```

Itu mencetak setiap pemalam bersama idnya, sama ada ia didayakan, sama ada ia terbina dalam atau pihak ketiga, jenis-jenisnya, dan nama paparannya. Tambah `--json` jika anda memberikannya kepada sesuatu yang lain.

## Menghidupkan dan mematikannya

Gunakan _Persediaan > Pemalam_ dalam menu Omarchy (`Super + Space`), yang mempunyai Dayakan, Nyahdayakan, Tambah, Klon, dan Buang, setiap satunya dengan pemilih yang hanya menawarkan pemalam yang masuk akal untuk tindakan itu. Atau dari terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bar itu sendiri ialah pemalam yang tiada keadaan mati. Sentiasa ada tepat satu bar, jadi anda menggantikannya dengan mendayakan bar yang lain. Tempat widget terletak pada bar dibincangkan dalam [bar atas](09-the-top-bar.md).

## Menambah pemalam yang dibuat oleh orang lain

Mulakan di [plugins.omarchy.org](https://plugins.omarchy.org), pasar untuk pemalam shell Omarchy. Pemalam pihak ketiga hanyalah repo git dengan `manifest.json` pada akarnya, jadi anda menambahnya dengan URL-nya, dari _Persediaan > Pemalam > Tambah Pemalam_ atau terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum ia melakukan apa-apa, ia menunjukkan URL kepada anda dan meminta anda mengesahkannya. Ambil itu dengan serius: pemalam ialah kod tanpa kotak pasir yang berjalan di dalam desktop anda, dengan semua yang boleh dicapai oleh akaun pengguna anda. Omarchy menjauhkan perkhidmatan pengesahannya daripada capaian pemalam pihak ketiga, tetapi itulah satu-satunya dinding. Hanya tambah repo yang anda sanggup jalankan, dan bacanya sebelum anda mendayakannya.

Menambah pemalam hanya menyalin fail. Ia memuat turun repo, menyemak bahawa ia pemalam yang sah, menolak jika pemalam lain sudah menuntut id yang sama, dan memindahkannya ke `~/.config/omarchy/plugins/<id>/`. Ia tidak pernah menjalankan apa-apa daripada pemalam, tidak pernah melaksanakan cangkuk pemasangan, dan tidak pernah meminta sudo. Tanpa `--enable` ia bertanya sama ada anda mahu menghidupkannya sekarang, dan anda boleh berkata tidak dan pergi membaca kodnya dahulu.

Untuk menyatakan tempat widget bar pergi, berikan penempatan kepadanya: `--section tray`, `--index 2`, atau `--before`/`--after` widget lain. Itu menghidupkannya betul-betul di sana, tanpa bertanya.

### Mengemas kini

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa id ia mengemas kini setiap pemalam yang anda tambah dari git. Ia menunjukkan perbezaan kepada anda sebelum menggunakannya, menolak untuk mengemas kini jika anda mempunyai perubahan setempat yang tidak boleh dilaluinya dengan fast-forward, dan membuat gulung balik jika versi baharu gagal pengesahan.

### Membuang

```
omarchy plugin remove acme.weather
```

Pembuangan menyahdayakan pemalam dahulu, kemudian memadamnya jika ia datang dari git (repo itu masih dalam talian), atau menyahpautnya jika ia symlink. Folder pemalam buatan tangan tanpa repo git dipindahkan ke sandaran bertanda masa di dalam direktori pemalam dan bukannya dipadam terus.

## Mengklon pemalam terbina dalam untuk mengubah suainya

Ini bahagian kegemaran saya. Jika anda mahu mengubah cara widget terbina dalam berkelakuan, jangan edit fail di bawah `$OMARCHY_PATH`. Fail-fail itu milik pakej dan kemas kini seterusnya akan menimpanya. Klonnya sebaliknya:

```
omarchy plugin clone omarchy.clock
```

Itu menyalin keseluruhan pemalam ke `~/.config/omarchy/plugins/dhh.clock` (nama pengguna anda, bukan nama saya), menamakannya semula kepada "Jam Saya", mendayakannya, dan menukar shell daripada pemalam terbina dalam kepada salinan anda, sambil mengekalkan kedudukan dan tetapan widget bar sedia ada. Tambah `--edit` untuk membuka direktori baharu dalam `$EDITOR` anda dengan segera, iaitu apa yang _Persediaan > Pemalam > Klon Pemalam_ pada menu lakukan untuk anda.

Awalan nama pengguna memastikan id klon anda kekal milik anda, jadi perkongsiannya tidak bercanggah dengan sesiapa pun. Apa-apa sahaja yang merujuk kepada `omarchy.clock` dihalakan kepada klon anda, jadi tiada apa-apa lagi yang perlu dikemas kini. Dan jika anda mengacaukannya, `omarchy plugin remove dhh.clock` akan mengembalikan pemalam terbina dalam.

Menyimpan fail di mana-mana di bawah `~/.config/omarchy/plugins/` memuat semula pemalam secara automatik, jadi anda boleh membiarkan penyunting terbuka dan melihat perubahan anda berkuat kuasa.

## Menulis pemalam anda sendiri

Pemalam ialah direktori dengan `manifest.json` dan sedikit QML, bahasa yang digunakan untuk menulis antara muka Quickshell. Manifes mengisytiharkan `schemaVersion: 1`, satu `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk kepada fail QML untuk setiap jenis:

| Kind | Apa maksudnya |
|------|------------|
| `bar-widget` | Komponen yang boleh diletakkan oleh bar aktif ke dalam sesuatu bahagian |
| `panel` | Tetingkap terapung yang berterusan atau dipanggil |
| `overlay` | Tindanan skrin penuh |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton tanpa kepala tanpa UI |
| `bar` | Bar penuh yang menggantikan bar terbina dalam |

Pemalam boleh mengisytiharkan beberapa jenis sekali gus: pemalam media ialah kedua-dua `service` dan `bar-widget`. Widget bar mendapat blok `barWidget` tambahan dengan nama paparan, kategori, `defaultSection` pilihan, dan `allowMultiple`, yang menyatakan sama ada masuk akal untuk mempunyai lebih daripada satu pada bar. Kebanyakan widget menetapkannya kepada `false`; penjarak dan penunjuk menetapkannya kepada `true`.

Sebelum anda menerbitkan apa-apa, semaknya:

```
omarchy plugin validate ./my-plugin
```

Itu menjalankan semakan yang sama seperti yang dilakukan oleh shell pada masa muat: versi skema, medan yang diperlukan, id yang tidak dikhaskan, titik masuk yang merupakan laluan relatif yang selamat dan benar-benar wujud, titik masuk untuk setiap jenis yang anda tuntut, dan tiada symlink di mana-mana di dalam folder.

Untuk pembangunan pemalam, lihat [rujukan shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog pemalam pihak pertama](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Apa yang boleh dan tidak boleh dilakukan oleh pemalam pihak ketiga

- Pemalam pihak ketiga mendapat antara muka yang diskopkan kepada perkhidmatan dan kitaran hayatnya sendiri, tanpa akses langsung kepada perkhidmatan pengesahan. Pemalam visual masih berkongsi adegan QML shell, dan semua kod pemalam berjalan dengan semua yang boleh dicapai oleh akaun pengguna anda.
- Klon pemalam terbina dalam hanya mengekalkan panggilan konfigurasi dan UI yang diperlukan oleh asalnya.
- Bar gantian boleh menunjukkan widget yang dipasang, tetapi widget pihak ketiga yang bergantung pada perkhidmatan latarnya sendiri mungkin mempunyai fungsi yang berkurangan di sana, kerana bar tidak dibenarkan meminta perkhidmatan langsung pemalam lain. Tukar kembali kepada `omarchy.bar` terbina dalam jika widget seperti itu memerlukan perkhidmatan pendampingnya.

### Bagaimana keadaan didayakan disimpan

Keadaan didayakan tinggal di `~/.config/omarchy/shell.json`. Pemalam pihak ketiga didayakan tepat apabila idnya muncul di suatu tempat dalam fail itu: sebagai entri susun atur bar, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Pemalam terbina dalam yang bukan widget bar adalah sebaliknya: ia hidup secara lalai dan hanya mati dengan disenaraikan dalam `disabledPlugins[]`.

## Berkongsi karya anda dengan dunia

Sebaik sahaja anda telah membuat sesuatu yang anda sukai, letakkannya dalam repo git awam. Itulah keseluruhan mekanisme pengedaran: sesiapa sahaja kemudian boleh menjalankan `omarchy plugin add` terhadap URL anda dan membolehkannya berjalan dalam beberapa saat.

Untuk membantu orang benar-benar menemuinya, senaraikannya di [plugins.omarchy.org](https://plugins.omarchy.org). Ia juga tempat pertama untuk dilihat apabila anda tertanya-tanya sama ada seseorang telah membina widget yang bakal anda tulis. Layarinya sebelum anda bermula!
