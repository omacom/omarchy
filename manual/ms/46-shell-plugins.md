# Plugin Shell

Hampir semua yang anda lihat pada desktop Omarchy ialah plugin: bar atas dan setiap widget padanya, panel yang terbuka ke bawah daripadanya, hamparan skrin penuh seperti pemilih emoji dan pengurus papan keratan, menu Omarchy itu sendiri, skrin kunci, dan perkhidmatan latar belakang yang memerhatikan bateri anda dan menghangatkan skrin anda pada waktu malam. Kesemuanya berjalan di dalam satu program jangka hayat panjang bernama `omarchy-shell`, yang dibina berasaskan Quickshell.

Perkara itu penting bagi anda kerana ini bermakna anda boleh mematikan sebahagian desktop, menukarnya, menambah plugin buatan orang lain, atau menulis plugin anda sendiri, tanpa menyentuh sebaris pun kod sumber Omarchy.

Terdapat dua jenis:

- **Plugin terbina dalam** disertakan dengan Omarchy dan berada dalam `$OMARCHY_PATH/shell/plugins/`. Id kesemuanya bermula dengan `omarchy.`, seperti `omarchy.clock`, `omarchy.network`, dan `omarchy.notifications`. Awalan itu dikhaskan, jadi plugin orang lain tidak boleh menuntutnya.
- **Plugin pihak ketiga** ialah apa sahaja yang anda tambah sendiri, eksperimen anda sendiri atau sesuatu yang anda temui dalam talian. Plugin ini berada dalam `~/.config/omarchy/plugins/`, dan mendapat pandangan shell yang lebih terhad berbanding plugin terbina dalam.

## Melihat apa yang anda ada

```
omarchy plugin list
```

Itu mencetak setiap plugin bersama idnya, sama ada ia didayakan, sama ada ia terbina dalam atau pihak ketiga, jenisnya, dan nama paparannya. Tambah `--json` jika anda mahu menyalurkannya kepada sesuatu yang lain.

## Mendayakan dan menyahdayakannya

Gunakan _Setup > Plugins_ dalam menu Omarchy (`Super + Space`), yang mempunyai Enable, Disable, Add, Clone, dan Remove, masing-masing dengan pemilih yang hanya menawarkan plugin yang masuk akal untuk tindakan itu. Atau dari terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bar itu sendiri ialah plugin tanpa keadaan mati. Sentiasa ada tepat satu bar, jadi anda menggantikannya dengan mendayakan bar lain. Kedudukan widget pada bar dibincangkan dalam [bar atas](09-the-top-bar.md).

Gesaan kebenaran desktop Omarchy (Polkit) memerlukan skrin kunci untuk mengesahkan bahawa anda telah membuka kunci. Jika anda menyahdayakan `omarchy.lock` tanpa pengganti yang berfungsi, desktop akan menolak permintaan tanpa menunjukkan gesaan, walaupun ketika anda sedang menggunakan desktop. Jalankan `omarchy plugin enable omarchy.lock` dan cuba semula tindakan itu. Ini tidak mengubah cara `sudo` berfungsi dalam terminal.

## Menambah plugin buatan orang lain

Mula di [plugins.omarchy.org](https://plugins.omarchy.org), pasaran untuk plugin shell Omarchy. Plugin pihak ketiga hanyalah repo git dengan `manifest.json` di akarnya, jadi anda menambahnya menggunakan URL-nya, dari _Setup > Plugins > Add_ atau terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum ia melakukan apa-apa, ia menunjukkan URL kepada anda dan meminta anda mengesahkannya. Ambil perkara itu dengan serius: plugin ialah kod tanpa sandbox yang berjalan di dalam desktop anda, dengan semua yang boleh dicapai oleh akaun pengguna anda. Omarchy menjauhkan perkhidmatan pengesahannya daripada jangkauan plugin pihak ketiga, tetapi itulah satu-satunya dinding. Tambah hanya repo yang anda sanggup jalankan, dan baca repo itu sebelum anda mendayakannya.

Menambah plugin hanya menyalin fail. Ia memuat turun repo, menyemak bahawa ia plugin yang sah, menolak jika plugin lain sudah menuntut id yang sama, dan memindahkannya ke `~/.config/omarchy/plugins/<id>/`. Ia tidak pernah menjalankan apa-apa daripada plugin, tidak pernah melaksanakan cangkuk pemasangan, dan tidak pernah meminta sudo. Tanpa `--enable` ia akan bertanya sama ada anda mahu mendayakannya sekarang, dan anda boleh menolak dan membaca kodnya dahulu.

Untuk menentukan ke mana widget bar diletakkan, berikan peletakan kepadanya: `--section tray`, `--index 2`, atau `--before`/`--after` widget lain. Itu terus mendayakannya di situ, tanpa bertanya.

### Mengemas kini

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa id, ia mengemas kini setiap plugin yang anda tambah dari git. Ia menunjukkan diff kepada anda sebelum menggunakannya dan menolak kemas kini yang akan menimpa suntingan setempat atau fail yang diabaikan. Ia mengesahkan kemas kini bersama-sama sebarang suntingan setempat yang dikekalkan sebelum mengubah salinan yang dipasang. Jika pengesahan gagal, versi yang dipasang dan suntingan setempat kekal seperti sebelumnya.

### Mengalih keluar

```
omarchy plugin remove acme.weather
```

Pengalihan keluar menyahdayakan plugin dahulu, kemudian memadamnya jika ia berasal dari git (repo itu masih dalam talian), atau menyahpautnya jika ia symlink. Folder plugin buatan tangan tanpa repo git akan dipindahkan ke sandaran bertanda masa di dalam direktori plugin dan bukannya dipadam terus.

## Mengklon plugin terbina dalam untuk mengubahnya

Ini bahagian kegemaran saya. Jika anda mahu mengubah cara widget terbina dalam berkelakuan, jangan sunting fail di bawah `$OMARCHY_PATH`. Fail itu milik pakej dan kemas kini seterusnya akan menimpanya. Klonkannya sebaliknya:

```
omarchy plugin clone omarchy.clock
```

Itu menyalin keseluruhan plugin ke `~/.config/omarchy/plugins/dhh.clock` (nama pengguna anda, bukan nama saya), menamakannya semula kepada "My Clock", mendayakannya, dan menukar shell daripada versi terbina dalam kepada salinan anda, sambil mengekalkan kedudukan dan tetapan widget bar yang sedia ada. Tambah `--edit` untuk membuka direktori baharu dalam `$EDITOR` anda dengan segera, iaitu perkara yang dilakukan oleh _Setup > Plugins > Clone_ pada menu untuk anda.

Awalan nama pengguna memastikan id klon anda kekal milik anda, jadi perkongsiannya tidak bertembung dengan orang lain. Apa sahaja yang merujuk kepada `omarchy.clock` akan dihalakan ke klon anda, jadi tiada apa lain yang perlu dikemas kini. Dan jika anda mengacaukannya, `omarchy plugin remove dhh.clock` akan mengembalikan versi terbina dalam.

Menyimpan fail di mana-mana sahaja di bawah `~/.config/omarchy/plugins/` akan memuat semula plugin secara automatik, jadi anda boleh membiarkan editor terbuka dan melihat perubahan anda berkuat kuasa.

## Menulis plugin anda sendiri

Plugin ialah direktori dengan `manifest.json` dan sedikit QML, bahasa yang digunakan untuk menulis antara muka Quickshell. Manifest mengisytiharkan `schemaVersion: 1`, `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk kepada fail QML untuk setiap jenis:

| Jenis | Maksudnya |
|------|------------|
| `bar-widget` | Komponen yang boleh diletakkan oleh bar aktif ke dalam satu bahagian |
| `panel` | Tetingkap terapung yang kekal atau dipanggil muncul |
| `overlay` | Hamparan skrin penuh |
| `menu` | Permukaan menu yang dipanggil muncul |
| `service` | Singleton tanpa antara muka yang berjalan di latar belakang |
| `bar` | Bar penuh yang menggantikan bar terbina dalam |

Plugin boleh mengisytiharkan beberapa jenis sekali gus: plugin media ialah `service` dan `bar-widget` pada masa yang sama. Widget bar mendapat blok `barWidget` tambahan dengan nama paparan, kategori, `defaultSection` pilihan, dan `allowMultiple`, yang menyatakan sama ada masuk akal untuk mempunyai lebih daripada satu widget itu pada bar. Kebanyakan widget menetapkannya kepada `false`; penjarak dan penunjuk menetapkannya kepada `true`.

Sebelum anda menerbitkan apa-apa, semaknya:

```
omarchy plugin validate ./my-plugin
```

Itu menjalankan semakan yang sama yang dijalankan oleh shell semasa memuatkan: versi skema, medan yang diperlukan, id yang tidak dikhaskan, titik masuk yang merupakan laluan relatif yang selamat dan benar-benar wujud, titik masuk untuk setiap jenis yang anda tuntut, dan tiada symlink di mana-mana dalam folder.

Untuk pembangunan plugin, lihat [rujukan shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog plugin pihak pertama](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Perkara yang boleh dan tidak boleh dilakukan oleh plugin pihak ketiga

- Plugin pihak ketiga mendapat antara muka yang diskopkan kepada perkhidmatan dan kitaran hayatnya sendiri, tanpa akses terus kepada perkhidmatan pengesahan. Plugin visual masih berkongsi scene QML shell, dan semua kod plugin berjalan dengan semua yang boleh dicapai oleh akaun pengguna anda.
- Klon plugin terbina dalam hanya mengekalkan konfigurasi dan panggilan UI yang diperlukan oleh asalnya.
- Bar pengganti boleh menunjukkan widget yang dipasang, tetapi widget pihak ketiga yang bergantung pada perkhidmatan latar belakangnya sendiri mungkin mempunyai fungsi yang berkurang di situ, kerana bar tidak dibenarkan meminta perkhidmatan langsung plugin lain. Tukar kembali kepada `omarchy.bar` terbina dalam jika widget sedemikian memerlukan perkhidmatan pendampingnya.

### Cara keadaan didayakan disimpan

Keadaan didayakan disimpan dalam `~/.config/omarchy/shell.json`. Plugin pihak ketiga didayakan tepat apabila idnya muncul di suatu tempat dalam fail itu: sebagai entri susun atur bar, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Plugin terbina dalam yang bukan widget bar adalah sebaliknya: ia didayakan secara lalai dan hanya dimatikan apabila disenaraikan dalam `disabledPlugins[]`.

## Berkongsi plugin anda dengan dunia

Sebaik sahaja anda membuat sesuatu yang anda suka, letakkannya dalam repo git awam. Itulah keseluruhan mekanisme pengedaran: sesiapa sahaja kemudian boleh menjalankan `omarchy plugin add` terhadap URL anda dan menjalankannya dalam beberapa saat.

Untuk membantu orang benar-benar menemuinya, senaraikannya di [plugins.omarchy.org](https://plugins.omarchy.org). Itu juga tempat pertama untuk dilihat apabila anda tertanya-tanya sama ada seseorang sudah membina widget yang bakal anda tulis. Layari di sana sebelum anda bermula!
