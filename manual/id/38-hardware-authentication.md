# Autentikasi Perangkat Keras

Kamu tidak harus mengetik kata sandi setiap saat. Omarchy bisa mengautentikasi kamu dengan sensor sidik jari laptop atau kunci keamanan FIDO2. Keduanya diatur dari menu Omarchy (`Super + Space`).

| | Sidik jari | Kunci FIDO2 |
| --- | --- | --- |
| Buka kunci dari layar kunci | Ya | Tidak |
| `sudo` di terminal | Ya | Ya |
| Prompt otorisasi sistem | Ya | Ya |

### Autentikasi sidik jari

Jalankan _Setup > Security > Fingerprint_ di menu Omarchy. Itu akan membuka sidik jari layar penuh yang terisi saat kamu menyentuh sensor. Di baliknya, Omarchy memasang paket sidik jari, merekam sidik jarimu, dan memverifikasinya.

Mulai saat itu, kamu bisa menggunakan sidik jari untuk membuka kunci dari layar kunci (yang bisa kamu picu dengan `Super + Ctrl + L`), masuk ke mode sudo, dan mengotorisasi prompt sistem.

Beberapa hal yang perlu diketahui:

- Setelah layar kunci mematikan layar, sensor akan beristirahat untuk menghemat daya, jadi bangunkan layar dengan tombol apa pun atau touchpad sebelum menyentuhnya.
- Saat penutup laptop ditutup, prompt sidik jari akan dilewati secara otomatis, jadi kamu langsung masuk ke prompt kata sandi alih-alih menunggu sensor yang tidak bisa kamu jangkau.
- Jika kamu perlu bekerja dengan keyboard eksternal yang tidak memiliki sensor, tekan `Ctrl + C` saat `sudo` meminta sidik jarimu.

Hapus autentikasi sidik jari dengan _Remove > Security > Fingerprint_.

### Autentikasi FIDO2

Jika kamu menggunakan perangkat FIDO2, atur dengan _Setup > Security > Security Key_. Ini mencakup `sudo` dan prompt otorisasi sistem, tetapi tidak untuk membuka kunci komputer.

Hapus dengan _Remove > Security > Security Key_.
