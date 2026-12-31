# Notifikasi & Pemberitahuan

Notifikasi dari aplikasi dan dari Omarchy sendiri muncul di pojok kanan atas layar yang sedang difokuskan, kecuali tema Anda menempatkannya di tempat lain. Pemberitahuan adalah notifikasi yang Anda minta dengan hotkey: tanggal dan waktu, status baterai, dan cuaca saat ini.

## Notifikasi

Notifikasi dari aplikasi atau situs yang sama ditumpuk menjadi satu dek, jadi channel Slack yang cerewet tidak akan menggeser notifikasi kegagalan build Anda keluar layar. Arahkan kursor ke sebuah dek untuk membentangkannya; tidak ada yang baru meluncur masuk di bawah pointer Anda saat Anda sedang membaca. Klik sebuah kartu untuk melompat ke asal notifikasi itu. Klik kanan, klik tengah, atau tekan ✕ untuk menutupnya.

Kartu menawarkan apa yang dibawanya: _Copy code_ untuk kode verifikasi (disimpan di luar [riwayat clipboard](11-unified-clipboard-history.md) dan dihapus setelah satu menit), ditambah tombol apa pun yang disediakan aplikasi. Tautan di dalam teks notifikasi akan terbuka saat diklik.

### Hotkey notifikasi

| Hotkey | Fungsi |
| --- | --- |
| `Super + ,` | Tutup notifikasi terbaru, atau buka tujuan yang ditunjuknya saat notifikasi menawarkan opsi itu |
| `Super + Alt + ,` | Tutup hanya yang terakhir |
| `Super + Shift + ,` | Tutup semuanya |
| `Super + Shift + Alt + ,` | Buka riwayat |
| `Super + Ctrl + ,` | Kontrol notifikasi dengan keyboard |
| `Super + Ctrl + Alt + ,` | Senyapkan notifikasi, atau berhenti menyenyapkannya |

`Super + Ctrl + ,` memungkinkan Anda menggunakan notifikasi tanpa mouse. Notifikasi terbaru dipilih dan tombol-tombolnya diberi nomor: tekan sebuah angka untuk menggunakan salah satunya, `Return` untuk mengklik notifikasi, `↑` dan `↓` untuk berpindah antar-notifikasi, `Delete` untuk menutup satu notifikasi, dan `Esc` untuk mengembalikan keyboard. Fitur ini juga melepaskan sendiri setelah beberapa detik tidak digunakan.

### Menyenapkan notifikasi

`Super + Ctrl + Alt + ,` menyenyapkan notifikasi (do not disturb). Tidak ada yang muncul selama fitur ini aktif, dan indikator lonceng tercoret berada di bilah atas untuk mengingatkan Anda mengapa desktop menjadi senyap. Fitur ini juga ada di bawah _Trigger > Toggle_ di menu Omarchy, bersama [toggle](16-toggles-idle-screensaver.md) lainnya.

Tiga jenis pesan tetap bisa masuk: konfirmasi Omarchy sendiri untuk sesuatu yang baru saja Anda lakukan ("Theme changed", "Screenshot saved"), peringatan kritis yang dikirim dari command line, dan kode verifikasi. Aplikasi chat yang menandai semuanya sebagai kritis untuk memaksakan diri tampil di depan Anda tidak memenuhi syarat.

Notifikasi ditahan dengan cara yang sama saat sebuah jendela berada dalam mode fullscreen di layar tersebut, jadi game atau video tidak akan terganggu.

Meski begitu, tidak ada yang hilang. Tampilkan kembali beberapa notifikasi terakhir ke layar, ditahan atau tidak, dengan `Super + Shift + Alt + ,`. Riwayat disimpan selama satu hari.

## Pemberitahuan hotkey

### Tanggal & Waktu

`Super + Ctrl + Alt + T`

![Pemberitahuan yang menampilkan hari, waktu, tanggal, dan nomor minggu](images/notice-datetime.webp)

### Cuaca

`Super + Ctrl + Alt + W`

![Pemberitahuan cuaca dengan suhu saat ini, angin, kelembapan, dan prakiraan tiga hari](images/notice-weather.webp)

Lokasi terdeteksi dari alamat IP Anda, yang biasanya cukup akurat, tetapi tidak selalu. Anda bisa menetapkannya secara pasti dengan `omarchy weather location --set Malibu`, atau lebih tepat lagi dengan menambahkan koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Jalankan `omarchy weather location` sendiri untuk melihat lokasi yang dianggap sebagai lokasi Anda, dan `--clear` untuk kembali ke deteksi otomatis.

Satuan (°C atau °F) mengikuti negara dari tempat yang ditetapkan saat negara tersebut tersimpan, dan memilih saran pencarian akan menyimpan negaranya untuk Anda. Dari terminal, berikan kode negara dua huruf: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` membuat Melbourne tetap dalam °C bahkan saat bahasa sistem Anda adalah US English. Tanpa negara yang tersimpan, satuan mengikuti negara yang dilaporkan layanan cuaca, lalu bahasa dan format sistem Anda.

### Baterai

`Super + Ctrl + Alt + B`

![Pemberitahuan yang menampilkan persentase baterai, waktu hingga penuh, dan konsumsi daya](images/notice-battery.webp)
