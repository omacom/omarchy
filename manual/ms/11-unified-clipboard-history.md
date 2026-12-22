# Papan Keratan

Omarchy memberikan anda satu set kekunci pintas papan keratan yang berfungsi (hampir) di semua tempat, termasuk terminal, ditambah dengan sejarah papan keratan yang menyimpan kedua-dua teks dan imej.

| Kekunci Pintas | Fungsi |
| ------- | ----------- |
| `Super + A` | Pilih semua |
| `Super + C` | Salin |
| `Super + X` | Potong |
| `Super + V` | Tampal |
| `Super + Ctrl + V` | Sejarah papan keratan |

Biasanya di Linux, anda perlu menggunakan `Ctrl + Shift + C/V` untuk menyalin dan menampal di terminal dan `Ctrl + C/V` untuk melakukannya di semua tempat lain. Itu sukar untuk dibiasakan bagi sesiapa yang tidak dilahirkan dan dibesarkan dengan Linux! Begitu juga dengan pertukaran daripada Super kepada Ctrl, jika anda datang daripada Mac. Kekunci pintas yang disatukan ini menangani kedua-dua masalah tersebut.

Gunakan `Super + A`, kemudian `Super + C` untuk menyalin semua dalam medan teks yang difokuskan atau aplikasi lain yang menyokong `Ctrl + A`. Di terminal, `Ctrl + A` bergerak ke permulaan baris arahan dan bukannya memilih teksnya.

_Perlu diingat bahawa kebanyakan [ejen pengekodan](32-ai.md) akan menggunakan `Ctrl + V` untuk menampal imej, tetapi `Super + V` untuk menampal teks._

### Sejarah papan keratan

`Super + Ctrl + V` membuka sejarah papan keratan, yang disediakan oleh shell Omarchy dan berfungsi untuk kedua-dua teks dan imej.

| Kekunci | Fungsi |
| --- | --- |
| `Return` | Tampal entri terus ke dalam aplikasi yang anda gunakan sebelum ini |
| `Shift + Return` | Hanya salin ke papan keratan |
| `Alt + Return` | Bukakannya |
| `Delete` | Alih keluar daripada sejarah |
| `Shift + Delete` | Kosongkan keseluruhan sejarah |

![Sejarah papan keratan menyenaraikan salinan terkini dengan pratonton bagi yang dipilih](images/clipboard-history.webp)

Anda juga boleh mencari dalam sejarah hanya dengan mula menaip:

![Sejarah papan keratan dikecilkan kepada satu entri dengan menaip "reminder"](images/clipboard-history-search.webp)
