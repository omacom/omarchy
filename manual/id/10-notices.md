# Pemberitahuan

Notifikasi muncul di sudut kanan atas layar yang sedang difokuskan. Anda juga bisa mengakses tanggal dan waktu, status baterai, dan cuaca saat ini dengan cepat menggunakan pemberitahuan hotkey.

## Notifikasi

Notifikasi dari aplikasi atau situs yang sama ditumpuk menjadi satu dek, jadi channel Slack yang ramai tidak akan menggeser notifikasi kegagalan build Anda dari layar. Arahkan kursor ke dek untuk mengembangkannya; tidak ada yang baru meluncur masuk di bawah pointer Anda saat Anda sedang membaca. Klik kartu untuk melompat ke asal notifikasi tersebut, klik kanan, klik tengah, atau tekan ✕ untuk menutupnya.

Kartu menawarkan apa yang dibawanya: _Copy code_ untuk kode verifikasi (disimpan di luar [riwayat clipboard](08-unified-clipboard-history.md) dan dihapus setelah satu menit), plus tombol apa pun yang disediakan aplikasi. Tautan dalam teks notifikasi akan terbuka saat diklik.

`Super + ,` menutup notifikasi terbaru, atau membuka tujuan yang ditunjuknya bila tersedia, `Super + Alt + ,` hanya menutup notifikasi terakhir, `Super + Shift + ,` menutup semuanya, dan `Super + Shift + Alt + ,` membuka riwayat. Untuk menggunakannya tanpa mouse, tekan `Super + Ctrl + ,`. Notifikasi terbaru akan dipilih dan tombol-tombolnya diberi nomor: tekan angka untuk menggunakan salah satunya, `Enter` untuk mengklik notifikasi, `↑` dan `↓` untuk berpindah antar-notifikasi, `Delete` untuk menutup satu notifikasi, dan `Esc` untuk mengembalikan keyboard. Mode ini juga lepas sendiri setelah beberapa detik tidak digunakan.

Membisukan notifikasi akan menahannya, kecuali konfirmasi dari Omarchy sendiri, peringatan darurat, dan kode verifikasi, yang baru saja Anda minta. Tampilkan kembali beberapa notifikasi terakhir di layar, tertahan atau tidak, dengan `Super + Shift + Alt + ,`. Riwayat disimpan selama satu hari.

## Pemberitahuan hotkey

### Tanggal & Waktu

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Cuaca

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokasi terdeteksi dari alamat IP Anda, yang biasanya cukup dekat, tetapi tidak selalu. Anda bisa menetapkannya dengan `omarchy weather location --set Malibu`, atau bersikap tepat dengan menambahkan koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Jalankan `omarchy weather location` sendiri untuk melihat di mana ia mengira Anda berada, dan `--clear` untuk kembali ke deteksi otomatis.

Satuan mengikuti negara dari tempat yang ditetapkan bila ada yang tersimpan, dan memilih saran pencarian akan menyimpan negaranya untuk Anda. Dari CLI, berikan kode dua huruf: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` membuat Melbourne tetap dalam °C pada sesi `en_US` bahkan saat wttr.in tidak tersedia. Tanpa negara yang tersimpan, satuan mengikuti negara yang dilaporkan wttr.in, lalu locale sesi.

### Baterai

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
