# Pemalam Shell

Desktop Omarchy berjalan sebagai satu proses Quickshell yang berhayat panjang dipanggil `omarchy-shell`, dan hampir semua yang anda lihat pada skrin ialah pemalam di dalamnya. Bar ialah pemalam. Begitu juga panel yang menurun daripadanya, tindanan skrin penuh seperti pemilih emoji dan pengurus papan keratan, menu Omarchy itu sendiri, skrin kunci, dialog polkit, dan perkhidmatan tanpa antara muka yang memerhati bateri anda dan menghangatkan skrin anda pada waktu malam.

Itu bukan sekadar butiran pelaksanaan. Ini bermakna anda boleh mematikan bahagian desktop, menukarnya, atau menulis pemalam anda sendiri tanpa menyentuh sebaris pun kod sumber Omarchy.

Pemalam pihak pertama dibekalkan bersama Omarchy dan berada di `$OMARCHY_PATH/shell/plugins/`. Apa-apa yang anda tambah sendiri — eksperimen anda sendiri, atau sesuatu yang anda temui di GitHub — berada di `~/.config/omarchy/plugins/`. Kedua-duanya ditemui dengan cara yang sama semasa permulaan, tetapi pemalam terbina dalam menerima antara muka shell yang dipercayai manakala pemalam pihak ketiga menerima antara muka terhad yang diskopkan kepada perkhidmatan dan kitar hayatnya sendiri. Klon pemalam terbina dalam hanya mengekalkan konfigurasi khusus sumber dan panggilan UI yang diperlukan untuk tingkah laku asal.

## Melihat apa yang anda ada

```
omarchy plugin list
```

Arahan itu mencetak setiap pemalam yang ditemui bersama idnya, sama ada ia diaktifkan, sama ada ia pihak pertama atau pihak ketiga, jenisnya, dan nama paparannya. Tambah `--json` jika anda menyalurkannya kepada sesuatu yang lain.

Id pemalam mempunyai ruang nama. Semua pemalam terbina dalam bermula dengan `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — dan ruang nama itu dikhaskan, jadi pemalam pihak ketiga tidak akan sesekali boleh menuntutnya.

## Menghidupkan dan mematikannya

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Atau gunakan menu: _Setup > Plugins_ mempunyai Enable, Disable, Add, Clone, dan Remove, setiap satu dengan pemilih yang hanya menawarkan pemalam yang masuk akal untuk tindakan itu.

Keadaan diaktifkan disimpan dalam `~/.config/omarchy/shell.json`, dan peraturannya berbeza sedikit untuk kedua-dua jenis pemalam. Pemalam pihak ketiga diaktifkan tepat apabila idnya muncul di suatu tempat dalam fail itu — sebagai entri susun atur bar, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Pemalam pihak pertama yang bukan widget bar adalah sebaliknya: ia hidup secara lalai dan hanya mati apabila disenaraikan dalam `disabledPlugins[]`.

Pemalam bar penuh tidak mempunyai keadaan mati langsung. Sentiasa ada tepat satu bar, jadi anda menggantikannya dengan mengaktifkan bar yang lain. Peletakan widget bar diliputi dalam [bar atas](05-the-top-bar.md).

## Menambah pemalam daripada git

Pemalam pihak ketiga hanyalah repo git dengan `manifest.json` di akarnya.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Sebelum ia melakukan apa-apa, ia memberitahu anda dengan jelas bahawa pemalam berjalan sebagai kod sewenang-wenangnya dan tanpa kotak pasir di dalam proses shell anda yang berhayat panjang, menunjukkan URL kepada anda, dan meminta anda mengesahkannya. Ambil itu dengan serius. Antara muka pemalam pihak ketiga tidak mendedahkan perkhidmatan pengesahan secara langsung, dan bar gantian hanya menerima keupayaan terhad untuk UI bukan pengesahan yang dikonfigurasikan. Pemalam visual masih berkongsi adegan QML shell dan boleh menyusuri objek induk biasa, manakala semua kod pemalam berjalan dengan segala-galanya yang boleh dicapai oleh akaun pengguna anda. Keadaan pengesahan dilindungi secara berasingan dengan mengekalkan perkhidmatan tersebut di luar graf objek hos yang boleh dicapai. Hanya tambah repo yang anda sanggup jalankan, dan bacanya sebelum anda mengaktifkannya.

Bar gantian boleh memaparkan widget yang dipasang, tetapi widget pihak ketiga yang disokong perkhidmatan mungkin mempunyai fungsi yang berkurangan di sana kerana bar tidak dibenarkan meminta objek perkhidmatan langsung pemalam lain. Tukar kembali kepada `omarchy.bar` terbina dalam jika widget seperti itu memerlukan perkhidmatan pendampingnya.

Kemudian ia mengklon repo ke dalam direktori pementasan, mengesahkan manifest, menolak pemasangan jika pemalam lain sudah menuntut id itu, dan memindahkannya ke dalam `~/.config/omarchy/plugins/<id>/`. Tanpa `--enable` ia bertanya sama ada anda mahu menghidupkannya sekarang, dan anda boleh berkata tidak dan pergi membaca kodnya dahulu. Untuk menyatakan di mana widget bar diletakkan, berikannya peletakan — `--section tray`, `--index 2`, atau `--before`/`--after` widget lain — yang menghidupkannya di situ juga, tanpa sebarang soalan. Ia tidak pernah menjalankan apa-apa daripada pemalam, tidak pernah melaksanakan cangkuk pemasangan, dan tidak pernah meminta sudo — ia mengklon fail, menyemak manifest, dan menterbalikkan satu bit melalui IPC.

Pengemaskinian ialah tarikan fast-forward pada checkout yang sama itu:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Tanpa id ia mengemas kini setiap pemalam terurus git yang anda ada. Ia menunjukkan diff kepada anda sebelum menggunakannya, menolak untuk mengemas kini jika anda mempunyai perubahan setempat yang tidak boleh dilaluinya dengan fast-forward, dan membuat gulung balik jika semakan baharu gagal pengesahan.

```
omarchy plugin remove acme.weather
```

Pembuangan menyahaktifkan pemalam dahulu, kemudian memadamnya jika ia checkout git (repo masih berada di huluan) atau menyahpautnya jika ia pautan simbolik. Folder pemalam buatan tangan tanpa repo git akan dipindahkan ke sandaran bertanda masa di dalam direktori pemalam dan bukannya dipadam terus.

## Mengklon pemalam terbina dalam untuk mengubahnya

Ini bahagian kegemaran saya. Jika anda mahu menukar cara widget terbina dalam berkelakuan, jangan edit fail di bawah `$OMARCHY_PATH` — fail itu milik pakej dan kemas kini seterusnya akan menulis gantinya. Klonnya sebaliknya:

```
omarchy plugin clone omarchy.clock
```

Arahan itu menyalin keseluruhan pemalam ke dalam `~/.config/omarchy/plugins/dhh.clock` (nama pengguna anda, bukan nama saya), menamakan semulanya kepada "My Clock", mengaktifkannya, dan menukar shell daripada pemalam terbina dalam kepada salinan anda — mengekalkan kedudukan dan tetapan widget bar sedia ada. Tambah `--edit` untuk membuka direktori baharu dalam `$EDITOR` anda dengan segera, seperti yang dilakukan oleh _Setup > Plugins > Clone Plugin_ dalam menu untuk anda.

Awalan nama pengguna memastikan id klon anda kekal milik anda, jadi perkongsiannya tidak bercanggah dengan klon orang lain. Panggilan yang dibuat kepada id terbina dalam asal dihalakan kepada klon anda, jadi tiada apa-apa yang merujuk kepada `omarchy.clock` perlu dikemas kini. Dan jika anda mengacaukannya, `omarchy plugin remove dhh.clock` akan mengembalikan pemalam terbina dalam.

Menyimpan fail di mana-mana di bawah `~/.config/omarchy/plugins/` memuat semula kod pemalam secara automatik, jadi anda boleh membiarkan penyunting terbuka dan melihat perubahan anda berkuat kuasa.

## Menulis pemalam anda sendiri

Pemalam ialah direktori dengan `manifest.json` dan sedikit QML. Manifest mengisytiharkan `schemaVersion: 1`, satu `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk kepada fail QML bagi setiap jenis:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponen yang boleh diselitkan oleh bar aktif ke dalam satu bahagian |
| `panel` | Tetingkap terapung yang berterusan atau dipanggil |
| `overlay` | Tindanan skrin penuh |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton tanpa antara muka tanpa UI |
| `bar` | Bar penuh yang menggantikan bar terbina dalam |

Pemalam boleh mengisytiharkan beberapa jenis sekaligus — pemalam media ialah kedua-dua `service` dan `bar-widget`. Widget bar mendapat blok `barWidget` tambahan dengan nama paparan, kategori, `defaultSection` pilihan, dan `allowMultiple`, yang menyatakan sama ada masuk akal untuk mempunyai lebih daripada satu pada bar. Kebanyakan widget menetapkannya kepada `false`; penjarak dan penunjuk menetapkannya kepada `true`.

Sebelum anda menerbitkan apa-apa, semaknya:

```
omarchy plugin validate ./my-plugin
```

Arahan itu menjalankan semakan yang sama yang dijalankan oleh shell semasa waktu muat: versi skema, medan yang diperlukan, id yang tidak dikhaskan, titik masuk yang merupakan laluan relatif yang selamat dan benar-benar wujud, titik masuk bagi setiap jenis yang anda tuntut, dan tiada pautan simbolik di mana-mana di dalam folder.

Untuk pembangunan pemalam, lihat [rujukan shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) dan [katalog pemalam pihak pertama](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Berkongsi pemalam anda dengan dunia

Sebaik sahaja anda menghasilkan sesuatu yang anda sukai, letakkannya dalam repo git awam. Itulah keseluruhan mekanisme pengedaran — sesiapa sahaja kemudian boleh menjalankan `omarchy plugin add` terhadap URL anda dan menjalankannya dalam beberapa saat.

Untuk membantu orang benar-benar menemuinya, senaraikannya di [plugins.omarchy.org](https://plugins.omarchy.org). Itulah pasar untuk pemalam shell Omarchy, dan itulah tempat pertama untuk melihat apabila anda tertanya-tanya sama ada seseorang telah membina widget yang hendak anda tulis. Layarinya sebelum anda bermula!
