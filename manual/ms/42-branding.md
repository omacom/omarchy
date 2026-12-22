# Penjenamaan

Pelindung skrin dan skrin Perihal kedua-duanya menunjukkan logo Omarchy, dilukis menggunakan aksara teks. Anda boleh menggantikannya dengan logo syarikat anda, karya seni anda sendiri, atau beberapa perkataan. Kedua-duanya diubah di bawah _Penampilan > Penjenamaan_ dalam menu Omarchy (`Super + Space`).

### Pelindung skrin

Tukar logo pelindung skrin di bawah _Penampilan > Penjenamaan > Pelindung Skrin_. Ia ialah logo ASCII, jadi anda boleh menyunting teks secara langsung, tetapi anda juga boleh memberikannya imej png atau svg, dan Omarchy akan menukarnya kepada ASCII. Kelihatan agak menarik.

![Pelindung skrin menganimasikan logo Omarchy dalam aksara teks](images/branding-screensaver.webp)

Terdapat tiga entri dalam menu tersebut:

- **Sunting Teks** membuka `~/.config/omarchy/branding/screensaver.txt` dalam editor anda. Taip atau tampal apa sahaja yang anda suka: seni ASCII, nama anda, perkataan kesat. Simpan dan keluar, dan pelindung skrin akan dimulakan serta-merta supaya anda dapat melihatnya.
- **Tetapkan Daripada Imej** membuka pemilih fail untuk png atau svg, menukarnya kepada ASCII, dan menunjukkan hasilnya kepada anda. Logo dengan siluet yang jelas berfungsi jauh lebih baik daripada foto.
- **Pulihkan Lalai** meletakkan semula logo Omarchy.

### Skrin Perihal

Tiga pilihan yang sama terdapat di bawah _Penampilan > Penjenamaan > Perihal_ untuk skrin _Perihal_ yang anda dapat daripada menu Omarchy, dan ia berfungsi dengan cara yang sama. Failnya ialah `~/.config/omarchy/branding/about.txt`, dan tetingkap Perihal akan muncul selepas setiap perubahan. Seni Perihal ditukar kepada saiz yang lebih kecil daripada pelindung skrin, kerana ia perlu muat dalam tetingkap dan bukannya memenuhi paparan anda.

Semasa tetingkap terbuka, jalur cahaya putih terang menyapu merentasi seni setiap beberapa saat. Seni anda sendiri juga mendapat kesan yang sama, selagi setiap aksara di dalamnya selebar satu lajur, seperti mana-mana hasil _Tetapkan Daripada Imej_. Seni yang dibina daripada emoji atau aksara lebar dua kali kekal pegun, begitu juga skrin jika anda mengekalkan config fastfetch anda sendiri. Itu memang disengajakan, bukan pepijat.

![Skrin Perihal dengan logo Omarchy di sebelah butiran perkakasan dan perisian](images/branding-about.webp)

### Menukar imej sendiri

Kedua-dua pilihan _Tetapkan Daripada Imej_ hanya memanggil `omarchy transcode ascii`, yang boleh anda jalankan secara langsung jika anda mahu mengawal penukaran:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Ia menerima `--width` dan `--height` dalam lajur dan baris terminal, `--mode` sama ada `braille` (lalai, dan jauh lebih halus) atau `block`, peratusan `--threshold` untuk menentukan piksel mana yang dikira sebagai sebahagian logo, dan `--invert` untuk apabila logo anda terang pada latar belakang gelap. Jika hasil penukaran keluar seperti tompok, threshold biasanya tombol yang perlu dilaras.

### Perkataan sebagai ganti logo

`omarchy ascii` melukis teks dalam Delta Corps Priest 1, fon FIGlet yang digunakan untuk melukis tanda kata Omarchy itu sendiri, jadi pelindung skrin boleh menyampaikan sesuatu dan bukannya menunjukkan gambar:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Ia menerima teks sebagai hujah, atau membacanya daripada paip apabila tiada diberi. Fon tersebut hanya mempunyai huruf dan ruang, tiada digit atau tanda baca, jadi apa-apa selain itu akan ditinggalkan, dan perintah akan memberitahu anda aksara mana yang digugurkan.
