# Soalan Lazim

Jawapan ringkas untuk soalan-soalan yang ditanya orang pada minggu-minggu pertama mereka, dengan pautan ke bab yang mengandungi penerangan penuh. Jika ada sesuatu yang rosak, bukan sekadar tidak diketahui, lihat [Penyelesaian masalah](50-troubleshooting.md).

## Hari pertama

### Bagaimana cara saya membuka menu atau memulakan aplikasi?

Tekan `Super + Space`. Itu membuka menu Omarchy, yang juga pelancar aplikasi: mula menaip nama aplikasi dan tekan `Enter`. `Super + Alt + Space` menunjukkan setiap aplikasi sebagai grid. Lihat [tingkap dan ruang kerja](08-navigation.md).

### Bagaimana cara saya menutup tingkap?

`Super + W`. Lihat [tingkap dan ruang kerja](08-navigation.md) untuk mengalih, mengubah saiz, dan selebihnya.

### Bagaimana cara saya melihat semua kekunci pintas?

`Super + K` menunjukkan semua kekunci pintas utama pada skrin. Lihat [kekunci pintas](10-hotkeys.md) untuk rujukan penuh.

### Bagaimana cara saya memasang aplikasi?

Pilih _Install > Package_ dalam menu Omarchy dan taip namanya. Jika ia tiada di situ, cuba _Install > AUR_. Lihat [memasang dan membuang perisian](17-other-packages.md).

### Bagaimana cara saya menyingkirkan semua perisian tambahan?

Jika anda tidak mahu program seperti Obsidian atau LibreOffice atau mana-mana perisian prapasang yang lain, anda boleh membuangnya dengan sangat mudah:

- **Satu pakej pada satu masa:** jalankan _Remove > Package_ untuk melihat setiap pakej yang dipasang. Pilih mana-mana yang anda mahu buang dengan `Tab`, kemudian buang semua yang telah anda pilih dengan `Return`.
- **Aplikasi web:** gunakan _Remove > Web App_ untuk membuang mana-mana aplikasi web prapasang yang anda tidak mahu.
- **Semua sekali gus:** jalankan _Remove > Preinstalls_ untuk menyapu keluar semua tambahan prapasang (aplikasi web, TUI, dan aplikasi pilihan) sekali gus. Kekunci pintas yang melancarkannya turut hilang bersamanya, jadi anda ditinggalkan dengan senarai ikatan yang bersih untuk diisi dengan ikatan anda sendiri di bawah _Setup > Keyboard > Keybindings_.

### Bagaimana cara saya membatalkan kemas kini yang silap?

But semula ke dalam snapshot yang Omarchy ambil sebelum kemas kini. Lihat [snapshot sistem](48-system-snapshots.md).

### Bagaimana cara saya menukar kata laluan saya?

_Update > Password_ dalam menu Omarchy menukar kata laluan log masuk anda dan kata laluan cakera bersama-sama. Lihat [keselamatan](49-security.md#changing-your-passwords).

### Bagaimana cara saya menjalankan Omarchy di sebelah Windows?

Lihat [but dwi dengan Windows](04-dual-boot-install.md). Untuk menjalankan Windows di dalam Omarchy pula, lihat [Windows VM](24-windows-vm.md).

## Papan kekunci, jam, dan wilayah

### Bagaimana cara saya bertukar antara susun atur papan kekunci?

Pilih susun atur yang anda mahu di bawah _Setup > Keyboard > Keyboard Inputs_ dalam menu Omarchy, kemudian tekan `Super + I` untuk berkitar melaluinya, dan `Super + Shift + I` untuk undur. Bar atas menunjukkan susun atur semasa anda sebaik sahaja anda mempunyai lebih daripada satu, dan anda juga boleh mengkliknya untuk bertukar. Lihat [Papan Kekunci, Tetikus, Pad Jejak](35-keyboard-mouse-trackpad.md).

### Bagaimana cara saya menukar format jam kepada 12 jam?

Klik kanan jam di bar atas untuk berkitar melalui format-format biasa, termasuk format 12 jam. Anda juga boleh menetapkan format secara langsung:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ini akan memaparkan Ahad 10:55 AM.

### Bagaimana cara saya menukar zon waktu saya?

Jalankan _Setup > Region > Timezone_ dalam menu Omarchy dan pilih daripada senarai. Jika zon waktu betul tetapi jam itu sendiri telah lari, _Update > Time_ memulakan semula penyegerakan masa untuk anda.

## Rangkaian dan cakera

### Bagaimana cara saya menukar DNS saya, berkongsi Wi-Fi saya, atau menyemak kelajuan sambungan saya?

DNS berada di bawah _Setup > Network > DNS_, _Setup > Network > QR Code_ menunjukkan kod yang boleh diimbas telefon untuk menyertai Wi-Fi anda, dan _Trigger > Speed Test > Network Speed Test_ mengukur sambungan anda. Lihat [rangkaian](36-networking.md).

### Bagaimana cara saya menyemak berapa laju cakera saya?

_Trigger > Speed Test > Disk Speed Test_ mengukur kelajuan baca dan tulis langsung pada pemacu anda, atau `omarchy disk speedtest` dari terminal.

## Pencetak dan paparan

### Bagaimana cara saya menambah pencetak?

Percetakan telah disediakan dan berjalan terus dari kotak, tetapi pencetak pada rangkaian tidak muncul sendiri, jadi anda tambah setiap satu sendiri:

1. Buka _Print Settings_ daripada grid aplikasi (`Super + Alt + Space`).
2. Pilih _Add_, dan beri ia seketika untuk mencari. Pencetak yang dicucuk melalui USB, dan kebanyakan pencetak rangkaian, akan ditemui untuk anda.
3. Jika pencetak anda tiada dalam senarai, pilih _Network Printer > Internet Printing Protocol (ipp)_ dan masukkan alamatnya. Paparan pencetak itu sendiri atau halaman webnya akan memberitahu anda apakah alamat itu, biasanya sesuatu seperti `192.168.1.50` dengan baris gilir `ipp/print`.
4. Pilih _Forward_ dan pilih pemacu. Pencetak moden berfungsi paling baik pada profil tanpa pemacu _IPP Everywhere_, dan pencetak lama mahukan pemacu modelnya sendiri.

Klik kanan pencetak dan pilih _Set as Default_ untuk memilih yang mana satu aplikasi anda capai dahulu, dan _Properties_ untuk menetapkan saiz kertas, dupleks dan kualiti.

Mencetak ke fail PDF berfungsi tanpa sebarang pencetak langsung.

### Bagaimana cara saya menjadikan pembesar suara + kamera web berfungsi pada Apple Studio Display saya?

Anda mungkin sangka semuanya patut berfungsi hanya dengan mencucuk USB-C, tetapi malangnya bukan begitu. Penyelesaian yang saya jumpa untuk menjadikannya berfungsi dengan pasti ialah menggunakan [kabel WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Lepas itu pembesar suara dan kamera web berfungsi dengan sempurna.

Kawalan kecerahan untuk paparan Apple (kedua-dua Studio dan XDR) terbina dalam, pada kekunci kecerahan papan kekunci biasa. Lihat [monitor](34-monitors.md#apple-displays).

## Fail

### Bagaimana cara saya menukar tempat tangkapan skrin atau rakaman skrin disimpan?

Tangkapan skrin yang disimpan pergi ke `~/Pictures/Screenshots` secara lalai. Untuk menggunakan direktori lain, tambah ini pada fail di bawah `~/.config/uwsm/env.d/` (seperti `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Anda boleh buat perkara yang sama untuk rakaman skrin menggunakan `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat tangkapan skrin, mencipta direktori tangkapan skrinnya secara automatik. Cipta sendiri direktori rakaman skrin, kemudian mulakan semula Omarchy supaya mana-mana perubahan berkuat kuasa.
