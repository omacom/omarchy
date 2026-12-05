# Notis

Pemberitahuan muncul di sudut kanan atas paparan yang difokuskan. Anda juga boleh mengakses tarikh dan masa, status bateri, serta cuaca semasa dengan pantas menggunakan notis kekunci pintas.

## Pemberitahuan

Pemberitahuan daripada aplikasi atau laman yang sama disusun bertindan menjadi satu dek, jadi saluran Slack yang riuh tidak akan menolak kegagalan binaan anda keluar daripada skrin. Layangkan kursor di atas dek untuk mengembangkannya; tiada yang baharu meluncur masuk di bawah penunjuk anda semasa anda sedang membaca. Klik kad untuk melompat ke tempat asalnya, klik kanan, klik tengah, atau tekan ✕ untuk mengetepikannya.

Kad menawarkan apa yang dibawanya: _Salin kod_ untuk kod pengesahan (tidak disimpan dalam [sejarah papan keratan](08-unified-clipboard-history.md) dan dipadamkan selepas seminit), serta sebarang butang yang disediakan oleh aplikasi itu. Pautan dalam teks pemberitahuan akan dibuka apabila diklik.

`Super + ,` mengetepikan pemberitahuan terbaharu, atau membuka apa yang ditunjuknya apabila pilihan itu ditawarkan, `Super + Alt + ,` mengetepikan yang terakhir sahaja, `Super + Shift + ,` mengetepikan kesemuanya, dan `Super + Shift + Alt + ,` membuka sejarah. Untuk menggunakannya tanpa tetikus, tekan `Super + Ctrl + ,`. Pemberitahuan terbaharu dipilih dan butang-butangnya dinomborkan: tekan nombor untuk menggunakan satu butang, `Enter` untuk mengklik pemberitahuan, `↑` dan `↓` untuk bergerak antara pemberitahuan, `Delete` untuk mengetepikan satu pemberitahuan, dan `Esc` untuk memulangkan papan kekunci. Ia juga melepaskan sendiri selepas beberapa saat terbiar.

Menyenyapkan pemberitahuan menahannya, kecuali pengesahan Omarchy sendiri, amaran kecemasan, dan kod pengesahan, yang anda minta sebentar tadi. Pemberitahuan ditahan dengan cara yang sama semasa tetingkap berada dalam skrin penuh pada paparan itu, jadi permainan atau video tidak akan diganggu. Paparkan semula beberapa yang terakhir pada skrin, sama ada ditahan atau tidak, dengan `Super + Shift + Alt + ,`. Sejarah disimpan selama sehari.

## Notis kekunci pintas

### Tarikh & Masa

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Cuaca

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokasi dikesan daripada alamat IP anda, yang biasanya cukup hampir, tetapi tidak selalunya. Anda boleh menentukannya dengan lebih tepat dengan `omarchy weather location --set Malibu`, atau menjadi tepat mengenainya dengan menambah koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Jalankan `omarchy weather location` dengan sendirinya untuk melihat lokasi yang difikirkannya anda berada, dan `--clear` untuk kembali kepada pengesanan automatik.

Unit mengikut negara tempat yang dipinkan apabila satu negara disimpan, dan memilih cadangan carian akan menyimpan negaranya untuk anda. Daripada CLI, berikan kod dua huruf: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` mengekalkan Melbourne dalam °C pada sesi `en_US` walaupun wttr.in tidak tersedia. Tanpa negara yang disimpan, unit mengikut negara yang dilaporkan oleh wttr.in, kemudian lokal sesi.

### Bateri

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
