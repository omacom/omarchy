# Soalan Lazim

Jawapan ringkas kepada soalan yang orang tanya dalam beberapa minggu pertama mereka, dengan pautan kepada bab yang mengandungi cerita penuhnya. Jika sesuatu telah rosak dan bukannya tidak diketahui, lihat [Penyelesaian masalah](50-troubleshooting.md).

## Hari pertama

### Bagaimanakah cara saya membuka menu atau memulakan aplikasi?

Tekan `Super + Space`. Itu membuka menu Omarchy, yang juga merupakan pelancar aplikasi: mula taip nama aplikasi dan tekan `Enter`. `Super + Alt + Space` menunjukkan setiap aplikasi sebagai grid. Lihat [tingkap dan ruang kerja](08-navigation.md).

### Bagaimanakah cara saya menutup tetingkap?

`Super + W`. Lihat [tingkap dan ruang kerja](08-navigation.md) untuk cara mengalih, mengubah saiz, dan selebihnya.

### Bagaimanakah cara saya melihat semua kekunci pintas?

`Super + K` menunjukkan semua kekunci pintas utama pada skrin. Lihat [kekunci pintas](10-hotkeys.md) untuk rujukan penuh.

### Bagaimanakah cara saya memasang aplikasi?

Pilih _Pasang > Pakej_ dalam menu Omarchy dan taip namanya. Jika ia tiada di sana, cuba _Pasang > AUR_. Lihat [memasang dan membuang perisian](17-other-packages.md).

### Bagaimanakah cara saya menyingkirkan semua perisian tambahan?

Jika anda tidak mahu program seperti Obsidian atau LibreOffice atau mana-mana bahan prapasang yang lain, anda boleh membuangnya dengan sangat mudah:

- **Satu pakej pada satu masa:** jalankan _Buang > Pakej_ untuk melihat setiap pakej yang dipasang. Pilih mana-mana yang anda mahu buang dengan `Tab`, kemudian buang semua yang telah anda pilih dengan `Return`.
- **Aplikasi web:** gunakan _Buang > Aplikasi Web_ untuk membuang mana-mana aplikasi web prapasang yang anda tidak mahu.
- **Semuanya sekali gus:** jalankan _Buang > Prapasang_ untuk menyapu keluar semua tambahan prapasang (aplikasi web, TUI, dan aplikasi pilihan) dalam sekali jalan. Kekunci pintas yang melancarkannya akan hilang bersamanya, jadi anda tinggal dengan senarai ikatan kekunci yang bersih untuk diisi dengan ikatan anda sendiri di bawah _Tetapan > Papan Kekunci > Ikatan Kekunci_.

### Bagaimanakah cara saya membatalkan kemas kini yang telah menjadi tidak betul?

But semula ke dalam syot kilat yang Omarchy ambil sebelum kemas kini. Lihat [syot kilat sistem](48-system-snapshots.md).

### Bagaimanakah cara saya menukar kata laluan saya?

_Kemas Kini > Kata Laluan_ dalam menu Omarchy menukar kata laluan log masuk anda dan kata laluan cakera bersama-sama. Lihat [keselamatan](49-security.md#changing-your-passwords).

### Bagaimanakah cara saya menjalankan Omarchy di sebelah Windows?

Lihat [dwi but dengan Windows](04-dual-boot-install.md). Untuk menjalankan Windows di dalam Omarchy pula, lihat [Windows VM](24-windows-vm.md).

## Papan kekunci, jam, dan rantau

### Bagaimanakah cara saya bertukar antara susun atur papan kekunci?

Pilih susun atur yang anda mahu di bawah _Tetapan > Papan Kekunci > Susun Atur_ dalam menu Omarchy, kemudian tekan `Super + I` untuk berkitar melaluinya, dan `Super + Shift + I` untuk pergi ke belakang. Bar atas menunjukkan susun atur semasa anda sebaik sahaja anda mempunyai lebih daripada satu, dan anda juga boleh mengkliknya untuk bertukar. Lihat [Papan Kekunci, Tetikus, Pad Jejak](35-keyboard-mouse-trackpad.md).

### Bagaimanakah cara saya menukar format jam kepada 12 jam?

Klik kanan jam di bar atas untuk berkitar melalui format biasa, termasuk format 12 jam. Anda juga boleh menetapkan format secara langsung:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ini akan memaparkan Ahad 10:55 AM.

### Bagaimanakah cara saya menukar zon masa saya?

Jalankan _Tetapan > Rantau > Zon Masa_ dalam menu Omarchy dan pilih daripada senarai. Jika zon masa betul tetapi jam itu sendiri telah tersasar, _Kemas Kini > Masa_ memulakan semula penyegerakan masa untuk anda.

## Rangkaian dan cakera

### Bagaimanakah cara saya menukar DNS saya, berkongsi Wi-Fi saya, atau menyemak kelajuan sambungan saya?

DNS berada di bawah _Tetapan > Rangkaian > DNS_, _Tetapan > Rangkaian > Kod QR_ menunjukkan kod yang boleh diimbas oleh telefon untuk menyertai Wi-Fi anda, dan _Pencetus > Ujian Kelajuan > Rangkaian_ mengukur sambungan anda. Lihat [rangkaian](36-networking.md).

### Bagaimanakah cara saya menyemak berapa laju cakera saya?

_Pencetus > Ujian Kelajuan > Cakera_ mengukur kelajuan baca dan tulis langsung pada pemacu anda, atau `omarchy disk speedtest` daripada terminal.

## Pencetak dan paparan

### Bagaimanakah cara saya menambah pencetak?

Pencetakan telah disediakan dan berjalan terus dari kotak, tetapi pencetak pada rangkaian tidak muncul dengan sendiri, jadi anda menambah setiap satu sendiri:

1. Buka _Tetapan Cetak_ daripada grid aplikasi (`Super + Alt + Space`).
2. Pilih _Tambah_, dan berikannya sedikit masa untuk mencari. Pencetak yang dipasang melalui USB, dan kebanyakan pencetak rangkaian, akan ditemui untuk anda.
3. Jika pencetak anda tiada dalam senarai, pilih _Pencetak Rangkaian > Internet Printing Protocol (ipp)_ dan masukkan alamatnya. Paparan pencetak itu sendiri atau halaman webnya akan memberitahu anda apa alamat itu, biasanya sesuatu seperti `192.168.1.50` dengan giliran `ipp/print`.
4. Pilih _Seterusnya_ dan pilih pemacu. Pencetak moden berfungsi paling baik pada profil tanpa pemacu _IPP Everywhere_, dan pencetak yang lebih lama mahu pemacu modelnya sendiri.

Klik kanan pencetak dan pilih _Tetapkan sebagai Lalai_ untuk memilih yang mana aplikasi anda capai dahulu, dan _Sifat_ untuk menetapkan saiz kertas, dupleks dan kualiti.

Mencetak ke fail PDF berfungsi tanpa sebarang pencetak langsung.

### Bagaimanakah cara saya mendapatkan pembesar suara + kamera web berfungsi pada Apple Studio Display saya?

Anda mungkin menyangka semuanya sepatutnya berfungsi hanya dengan memasang USB-C, tetapi malangnya bukan begitu. Penyelesaian yang saya temui supaya ia berfungsi dengan boleh dipercayai ialah menggunakan [kabel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Kemudian pembesar suara dan kamera web berfungsi dengan sempurna.

Kawalan kecerahan untuk paparan Apple (kedua-dua Studio dan XDR) terbina dalam, pada kekunci kecerahan papan kekunci biasa. Lihat [monitor](34-monitors.md#apple-displays).

## Fail

### Bagaimanakah cara saya menukar tempat tangkapan skrin atau rakaman skrin disimpan?

Tangkapan skrin yang disimpan pergi ke `~/Pictures/Screenshots` secara lalai. Untuk menggunakan direktori lain, tambah ini kepada fail di bawah `~/.config/uwsm/env.d/` (seperti `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Anda boleh melakukan perkara yang sama untuk rakaman skrin menggunakan `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat tangkapan skrin, mencipta direktori tangkapan skrinnya secara automatik. Cipta direktori rakaman skrin sendiri, kemudian mulakan semula Omarchy untuk mana-mana perubahan berkuat kuasa.
