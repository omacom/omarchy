# Pengesahan Perkakasan

Anda tidak perlu menaip kata laluan anda setiap kali. Omarchy boleh mengesahkan anda dengan sensor cap jari komputer riba anda atau kunci keselamatan FIDO2. Kedua-duanya disediakan dari menu Omarchy (`Super + Space`).

| | Cap jari | Kunci FIDO2 |
| --- | --- | --- |
| Buka kunci dari skrin kunci | Ya | Tidak |
| `sudo` dalam terminal | Ya | Ya |
| Permintaan kebenaran sistem | Ya | Ya |

### Pengesahan cap jari

Jalankan _Setup > Security > Fingerprint_ dalam menu Omarchy. Itu membuka cap jari skrin penuh yang terisi apabila anda menyentuh sensor. Di sebaliknya, Omarchy memasang pakej cap jari, mengumpul cap jari anda, dan mengesahkannya.

Sejak itu, anda boleh menggunakan cap jari anda untuk membuka kunci dari skrin kunci (yang boleh anda cetuskan dengan `Super + Ctrl + L`), memasuki mod sudo, dan membenarkan permintaan sistem.

Beberapa perkara yang perlu diketahui:

- Setelah skrin kunci mematikan paparan, sensor berehat untuk menjimatkan kuasa, jadi bangunkan skrin dengan sebarang kekunci atau pad sentuh sebelum menyentuhnya.
- Apabila penutup komputer riba anda ditutup, permintaan cap jari dilangkau secara automatik, jadi anda terus ke permintaan kata laluan dan bukannya menunggu sensor yang tidak dapat anda capai.
- Jika anda perlu bekerja menggunakan papan kekunci luaran yang tidak mempunyai sensor, tekan `Ctrl + C` apabila `sudo` meminta cap jari anda.

Alih keluar pengesahan cap jari dengan _Remove > Security > Fingerprint_.

### Pengesahan FIDO2

Jika anda menggunakan peranti FIDO2, sediakannya dengan _Setup > Security > Fido2_. Ia meliputi `sudo` dan permintaan kebenaran sistem, tetapi bukan untuk membuka kunci komputer anda.

Alih keluarnya dengan _Remove > Security > Fido2_.
