# Soalan Lazim

Jawapan ringkas kepada soalan-soalan yang ditanya orang pada minggu-minggu pertama mereka, dengan pautan ke bab yang mengandungi cerita penuhnya. Jika ada sesuatu yang rosak dan bukannya tidak diketahui, lihat [Penyelesaian Masalah](50-troubleshooting.md).

## Hari pertama

### Bagaimana saya membuka menu atau memulakan aplikasi?

Tekan `Super + Space`. Itu membuka menu Omarchy, yang juga pelancar aplikasi: mula menaip nama aplikasi dan tekan `Enter`. `Super + Alt + Space` memaparkan setiap aplikasi sebagai grid. Lihat [tingkap dan ruang kerja](08-navigation.md).

### Bagaimana saya menutup tingkap?

`Super + W`. Lihat [tingkap dan ruang kerja](08-navigation.md) untuk mengalih, mengubah saiz, dan selebihnya.

### Bagaimana saya melihat semua kekunci pintas?

`Super + K` memaparkan semua kekunci pintas utama pada skrin. Lihat [kekunci pintas](10-hotkeys.md) untuk rujukan penuh.

### Bagaimana saya memasang aplikasi?

Pilih _Pasang > Pakej_ dalam menu Omarchy dan taip namanya. Jika ia tiada di situ, cuba _Pasang > AUR_. Lihat [memasang dan membuang perisian](17-other-packages.md).

### Bagaimana saya membuang semua perisian tambahan?

Jika anda tidak mahu program seperti Obsidian atau LibreOffice atau mana-mana perisian prapasang yang lain, anda boleh membuangnya dengan sangat mudah:

- **Satu pakej pada satu masa:** jalankan _Buang > Pakej_ untuk melihat setiap pakej yang dipasang. Pilih mana-mana yang anda mahu buang dengan `Tab`, kemudian buang semua yang telah anda pilih dengan `Return`.
- **Aplikasi web:** gunakan _Buang > Aplikasi Web_ untuk membuang mana-mana aplikasi web prapasang yang anda tidak mahu.
- **Semuanya sekali gus:** jalankan _Buang > Prapasang_ untuk menyapu keluar semua tambahan prapasang (aplikasi web, TUIs, dan aplikasi pilihan) sekali gus. Kekunci pintas yang melancarkannya turut hilang bersama-samanya, jadi anda tinggal dengan senarai ikatan kekunci yang bersih untuk diisi dengan ikatan anda sendiri di bawah _Persediaan > Papan Kekunci > Pengikatan Kekunci_.

### Bagaimana saya membatalkan kemas kini yang tidak menjadi?

But semula ke dalam snapshot yang Omarchy ambil sebelum kemas kini itu. Lihat [snapshot sistem](48-system-snapshots.md).

### Bagaimana saya menukar kata laluan saya?

_Kemas Kini > Kata Laluan_ dalam menu Omarchy menukar kata laluan log masuk dan kata laluan cakera anda sekali gus. Lihat [keselamatan](49-security.md#changing-your-passwords).

### Bagaimana saya menjalankan Omarchy di sebelah Windows?

Lihat [but dwi bersama Windows](04-dual-boot-install.md). Untuk menjalankan Windows di dalam Omarchy pula, lihat [Windows VM](24-windows-vm.md).

## Papan kekunci, jam, dan rantau

### Bagaimana saya bertukar antara susun atur papan kekunci?

Pilih susun atur yang anda mahu di bawah _Persediaan > Papan Kekunci > Susun Atur_ dalam menu Omarchy, kemudian tekan `Super + I` untuk berkitar melaluinya, dan `Super + Shift + I` untuk kembali. Bar atas memaparkan susun atur semasa anda sebaik sahaja anda mempunyai lebih daripada satu, dan anda juga boleh mengkliknya untuk bertukar. Lihat [Papan Kekunci, Tetikus, Pad Jejak](35-keyboard-mouse-trackpad.md).

### Bagaimana saya menukar format jam kepada 12 jam?

Klik kanan jam di bar atas untuk berkitar melalui format-format biasa, termasuk format 12 jam. Anda juga boleh menetapkan format itu secara terus:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ini akan memaparkan Ahad 10:55 AM.

### Bagaimana saya menukar zon masa saya?

Jalankan _Persediaan > Rantau > Zon Masa_ dalam menu Omarchy dan pilih daripada senarai. Apabila anda melancong, Omarchy menyedari bahawa masa tempatan berbeza dan menawarkan untuk bertukar. Jika zon masa betul tetapi jam itu sendiri telah lari, _Kemas Kini > Masa_ memulakan semula penyegerakan masa untuk anda.

## Rangkaian dan cakera

### Bagaimana saya menukar DNS saya, berkongsi Wi-Fi saya, atau memeriksa kelajuan sambungan saya?

DNS berada di bawah _Persediaan > Rangkaian > DNS_, _Persediaan > Rangkaian > Kod QR_ memaparkan kod yang boleh diimbas oleh telefon untuk menyertai Wi-Fi anda, dan _Pencetus > Ujian Kelajuan > Rangkaian_ mengukur sambungan anda. Lihat [rangkaian](36-networking.md).

### Bagaimana saya memeriksa kelajuan cakera saya?

_Pencetus > Ujian Kelajuan > Cakera_ mengukur kelajuan baca dan tulis langsung pada pemacu anda, atau `omarchy disk speedtest` daripada terminal.

## Pencetak dan paparan

### Bagaimana saya menambah pencetak?

Percetakan telah disediakan dan berjalan terus dari kotak, tetapi pencetak pada rangkaian tidak muncul dengan sendiri, jadi anda menambah setiap satunya sendiri:

1. Buka _Tetapan Cetakan_ daripada grid aplikasi (`Super + Alt + Space`).
2. Pilih _Tambah_, dan berikannya seketika untuk mencari. Pencetak yang dipasang melalui USB, dan kebanyakan pencetak rangkaian, akan ditemui untuk anda.
3. Jika pencetak anda tiada dalam senarai, pilih _Pencetak Rangkaian > Internet Printing Protocol (ipp)_ dan masukkan alamatnya. Paparan pencetak itu sendiri atau halaman webnya akan memberitahu anda apa alamat itu, biasanya sesuatu seperti `192.168.1.50` dengan giliran `ipp/print`.
4. Pilih _Ke Hadapan_ dan pilih pemacu. Pencetak moden berfungsi paling baik pada profil tanpa pemacu _IPP Everywhere_, dan pencetak yang lebih lama mahukan pemacu modelnya sendiri.

Klik kanan pencetak dan pilih _Tetapkan sebagai Lalai_ untuk memilih pencetak mana yang aplikasi anda capai dahulu, dan _Sifat_ untuk menetapkan saiz kertas, dupleks dan kualiti.

Mencetak ke fail PDF berfungsi tanpa sebarang pencetak langsung.

### Bagaimana saya memastikan pembesar suara + kamera web berfungsi pada Apple Studio Display saya?

Anda mungkin menyangka semuanya sepatutnya berfungsi hanya dengan memasang USB-C, tetapi malangnya itu tidak berlaku. Penyelesaian yang saya temui untuk memastikan ia berfungsi dengan boleh dipercayai ialah menggunakan [kabel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Selepas itu pembesar suara dan kamera web berfungsi dengan sempurna sekali.

Kawalan kecerahan untuk paparan Apple (kedua-dua Studio dan XDR) terbina dalam, pada kekunci kecerahan papan kekunci biasa. Lihat [monitor](34-monitors.md#apple-displays).

## Fail

### Bagaimana saya menukar tempat tangkapan skrin atau rakaman skrin disimpan?

Tangkapan skrin yang disimpan pergi ke `~/Pictures/Screenshots` secara lalai. Untuk menggunakan direktori lain, tambahkan ini pada fail di bawah `~/.config/uwsm/env.d/` (seperti `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Anda boleh melakukan perkara yang sama untuk rakaman skrin menggunakan `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat tangkapan skrin itu, mencipta direktori tangkapan skrinnya secara automatik. Cipta direktori rakaman skrin itu sendiri, kemudian mulakan semula Omarchy supaya mana-mana perubahan itu berkuat kuasa.
