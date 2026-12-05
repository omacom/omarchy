# Autentikasi Perangkat Keras

Anda tidak harus mengetikkan kata sandi setiap saat. Omarchy dapat mengautentikasi Anda dengan sensor sidik jari laptop Anda atau kunci keamanan FIDO2. Keduanya diatur dari menu Omarchy (`Super + Space`).

| | Sidik Jari | Kunci FIDO2 |
| --- | --- | --- |
| Buka kunci dari layar kunci | Ya | Tidak |
| `sudo` di terminal | Ya | Ya |
| Prompt otorisasi sistem | Ya | Ya |

### Autentikasi sidik jari

Jalankan _Setup > Security > Fingerprint_ di menu Omarchy. Itu akan membuka sidik jari layar penuh yang terisi saat Anda menyentuh sensor. Di balik layar, Omarchy menginstal paket sidik jari, mengumpulkan sidik jari Anda, dan memverifikasinya.

Sejak saat itu, Anda dapat menggunakan sidik jari untuk membuka kunci dari layar kunci (yang dapat Anda picu dengan `Super + Ctrl + L`), masuk ke mode sudo, dan mengotorisasi prompt sistem.

Beberapa hal yang perlu diketahui:

- Setelah layar kunci mematikan tampilan, sensor akan beristirahat untuk menghemat daya, jadi bangunkan layar dengan tombol apa pun atau touchpad sebelum menyentuhnya.
- Saat penutup laptop Anda tertutup, prompt sidik jari akan dilewati secara otomatis, jadi Anda langsung menuju prompt kata sandi alih-alih menunggu sensor yang tidak dapat Anda jangkau.
- Jika Anda perlu bekerja dengan keyboard eksternal yang tidak memiliki sensor, tekan `Ctrl + C` saat `sudo` meminta sidik jari Anda.

Hapus autentikasi sidik jari dengan _Remove > Security > Fingerprint_.

### Autentikasi FIDO2

Jika Anda menggunakan perangkat FIDO2, atur dengan _Setup > Security > Fido2_. Ini mencakup `sudo` dan prompt otorisasi sistem, tetapi tidak untuk membuka kunci komputer Anda.

Hapus dengan _Remove > Security > Fido2_.
