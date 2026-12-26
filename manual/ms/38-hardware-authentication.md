# Pengesahan Perkakasan

Anda tidak perlu menaip kata laluan anda setiap masa. Omarchy boleh mengesahkan anda dengan sensor cap jari komputer riba anda atau kunci keselamatan FIDO2. Kedua-duanya disediakan dari menu Omarchy (`Super + Space`).

| | Cap jari | Kunci FIDO2 |
| --- | --- | --- |
| Buka kunci dari skrin kunci | Ya | Tidak |
| `sudo` dalam terminal | Ya | Ya |
| Gesaan kebenaran sistem | Ya | Ya |

### Pengesahan cap jari

Jalankan _Setup > Security > Fingerprint_ dalam menu Omarchy. Itu membuka cap jari skrin penuh yang terisi semasa anda menyentuh sensor. Di sebalik itu, Omarchy memasang pakej cap jari, mengumpul cap jari anda, dan mengesahkannya.

Sejak itu, anda boleh menggunakan cap jari anda untuk membuka kunci dari skrin kunci (yang boleh anda cetuskan dengan `Super + Ctrl + L`), memasuki mod sudo, dan membenarkan gesaan sistem.

Beberapa perkara yang perlu diketahui:

- Sebaik sahaja skrin kunci telah mematikan paparan, sensor akan berehat untuk menjimatkan kuasa, jadi bangunkan skrin dengan sebarang kekunci atau pad sentuh sebelum menyentuhnya.
- Apabila penutup komputer riba anda ditutup, gesaan cap jari dilangkau secara automatik, jadi anda terus ke gesaan kata laluan dan bukannya menunggu sensor yang tidak dapat anda capai.
- Jika anda sebaliknya perlu bekerja pada papan kekunci luaran yang tidak mempunyai sensor, tekan `Ctrl + C` apabila `sudo` menggesa cap jari anda.

Buang pengesahan cap jari dengan _Remove > Security > Fingerprint_.

### Pengesahan FIDO2

Jika anda menggunakan peranti FIDO2, sediakan ia dengan _Setup > Security > Security Key_. Ia meliputi `sudo` dan gesaan kebenaran sistem, tetapi bukan membuka kunci komputer anda.

Buang ia dengan _Remove > Security > Security Key_.
