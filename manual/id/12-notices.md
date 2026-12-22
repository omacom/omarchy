# Notifikasi & Pemberitahuan

Notifikasi dari aplikasi dan dari Omarchy sendiri muncul di pojok kanan atas layar yang sedang terfokus. Pemberitahuan adalah notifikasi yang kamu minta dengan tombol pintas: tanggal dan waktu, status baterai, dan cuaca saat ini.

## Notifikasi

Notifikasi dari aplikasi atau situs yang sama menumpuk menjadi satu setumpuk, jadi channel Slack yang cerewet tidak akan menggeser notifikasi kegagalan build-mu dari layar. Arahkan kursor ke setumpuk itu untuk melebarkannya; tidak ada yang baru menyelinap masuk di bawah pointer-mu saat kamu sedang membaca. Klik sebuah kartu untuk melompat ke asal notifikasi itu. Klik kanan, klik tengah, atau tekan ✕ untuk menutupnya.

Kartu menawarkan apa yang dibawanya: _Salin kode_ untuk kode verifikasi (disimpan di luar [riwayat clipboard](11-unified-clipboard-history.md) dan dihapus setelah satu menit), plus tombol apa pun yang disediakan aplikasi. Tautan di dalam teks notifikasi terbuka saat diklik.

### Tombol pintas notifikasi

| Tombol Pintas | Fungsi |
| --- | --- |
| `Super + ,` | Tutup notifikasi terbaru, atau buka tujuan yang ditunjuknya saat tersedia |
| `Super + Alt + ,` | Tutup hanya yang terakhir |
| `Super + Shift + ,` | Tutup semuanya |
| `Super + Shift + Alt + ,` | Buka riwayat |
| `Super + Ctrl + ,` | Kontrol notifikasi dengan keyboard |
| `Super + Ctrl + Alt + ,` | Bisukan notifikasi, atau berhenti membisukannya |

`Super + Ctrl + ,` memungkinkanmu menggunakan notifikasi tanpa mouse. Notifikasi terbaru dipilih dan tombol-tombolnya diberi nomor: tekan sebuah angka untuk menggunakan salah satunya, `Return` untuk mengklik notifikasi, `↑` dan `↓` untuk berpindah antar-notifikasi, `Delete` untuk menutup satu notifikasi, dan `Esc` untuk mengembalikan keyboard. Ia juga lepas sendiri setelah beberapa detik tidak digunakan.

### Membisukan notifikasi

`Super + Ctrl + Alt + ,` membisukan notifikasi (jangan ganggu). Tidak ada yang muncul selama aktif, dan indikator lonceng yang dicoret berada di bilah atas untuk mengingatkanmu mengapa desktop menjadi sunyi. Ini juga ada di bawah _Trigger > Toggle_ di menu Omarchy, bersama [pengalih](16-toggles-idle-screensaver.md) lainnya.

Tiga jenis pesan tetap bisa masuk: konfirmasi Omarchy sendiri untuk sesuatu yang baru saja kamu lakukan ("Tema diubah", "Tangkapan layar disimpan"), peringatan kritis yang dikirim dari baris perintah, dan kode verifikasi. Aplikasi chat yang menandai semuanya sebagai kritis demi memaksa masuk ke hadapanmu tidak termasuk.

Notifikasi ditahan dengan cara yang sama saat sebuah jendela dalam mode fullscreen di layar tersebut, jadi game atau video tidak terganggu.

Tapi tidak ada yang hilang. Tampilkan kembali beberapa notifikasi terakhir di layar, ditahan atau tidak, dengan `Super + Shift + Alt + ,`. Riwayat disimpan selama satu hari.

## Pemberitahuan tombol pintas

### Tanggal & Waktu

`Super + Ctrl + Alt + T`

![Pemberitahuan yang menunjukkan hari, waktu, tanggal, dan nomor minggu](images/notice-datetime.webp)

### Cuaca

`Super + Ctrl + Alt + W`

![Pemberitahuan cuaca dengan suhu saat ini, angin, kelembapan, dan prakiraan tiga hari](images/notice-weather.webp)

Lokasi terdeteksi dari alamat IP-mu, yang biasanya cukup dekat, tapi tidak selalu. Kamu bisa menetapkannya dengan `omarchy weather location --set Malibu`, atau persis dengan menambahkan koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Jalankan `omarchy weather location` sendiri untuk melihat di mana ia mengira kamu berada, dan `--clear` untuk kembali ke deteksi otomatis.

Satuan (°C atau °F) mengikuti negara tempat yang ditetapkan saat ada yang disimpan, dan memilih saran pencarian akan menyimpan negaranya untukmu. Dari terminal, berikan kode negara dua huruf: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` membuat Melbourne tetap dalam °C bahkan saat bahasa sistemmu adalah bahasa Inggris AS. Tanpa negara yang disimpan, satuan mengikuti negara yang dilaporkan layanan cuaca, lalu bahasa dan format sistemmu.

### Baterai

`Super + Ctrl + Alt + B`

![Pemberitahuan yang menunjukkan persentase baterai, waktu hingga penuh, dan konsumsi daya](images/notice-battery.webp)
