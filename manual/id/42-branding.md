# Branding

Screensaver dan layar About sama-sama menampilkan logo Omarchy, yang digambar dengan karakter teks. Kamu bisa menggantinya dengan logo perusahaanmu, karya senimu sendiri, atau beberapa kata. Keduanya diubah lewat _Appearance > Branding_ di menu Omarchy (`Super + Space`).

### Screensaver

Ganti logo screensaver lewat _Appearance > Branding > Screensaver_. Ini logo ASCII, jadi kamu bisa mengedit teksnya langsung, tapi kamu juga bisa memberinya gambar png atau svg, dan Omarchy akan mengonversinya menjadi ASCII. Hasilnya cukup keren.

![Screensaver yang menganimasikan logo Omarchy dalam karakter teks](images/branding-screensaver.webp)

Ada tiga entri di menu itu:

- **Edit Text** membuka `~/.config/omarchy/branding/screensaver.txt` di editormu. Ketik atau tempel apa pun yang kamu mau: seni ASCII, namamu, kata kasar. Simpan dan keluar, dan screensaver langsung menyala supaya kamu bisa melihatnya.
- **Set From Image** membuka pemilih file untuk png atau svg, mengonversinya menjadi ASCII, dan menunjukkan hasilnya kepadamu. Logo dengan siluet yang jelas bekerja jauh lebih baik daripada foto.
- **Restore Default** mengembalikan logo Omarchy.

### Layar About

Tiga opsi yang sama ada di bawah _Appearance > Branding > About_ untuk layar _About_ yang kamu dapatkan dari menu Omarchy, dan cara kerjanya identik. Filenya adalah `~/.config/omarchy/branding/about.txt`, dan jendela About muncul setelah setiap perubahan. Karya About dikonversi ke ukuran yang lebih kecil daripada milik screensaver, karena harus muat di dalam jendela, bukan memenuhi layarmu.

Selama jendela terbuka, seberkas cahaya putih terang menyapu karya tersebut setiap beberapa detik. Karyamu sendiri juga mendapatkannya, asalkan setiap karakter di dalamnya selebar satu kolom, seperti yang selalu dihasilkan _Set From Image_. Karya yang dibuat dari emoji atau karakter lebar ganda tetap diam, begitu juga layarnya jika kamu menyimpan config fastfetch milikmu sendiri. Itu disengaja, bukan bug.

![Layar About dengan logo Omarchy di samping detail perangkat keras dan perangkat lunak](images/branding-about.webp)

### Mengonversi gambar sendiri

Kedua opsi _Set From Image_ itu hanya memanggil `omarchy transcode ascii`, yang bisa kamu jalankan langsung jika kamu ingin mengontrol konversinya:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Opsi ini menerima `--width` dan `--height` dalam kolom dan baris terminal, `--mode` berupa `braille` (default, dan jauh lebih halus) atau `block`, persentase `--threshold` untuk menentukan piksel mana yang dihitung sebagai bagian dari logo, dan `--invert` untuk saat logomu terang di atas latar belakang gelap. Jika hasil konversi menjadi gumpalan, threshold biasanya adalah kenop yang perlu diputar.

### Kata-kata sebagai pengganti logo

`omarchy ascii` menggambar teks dalam Delta Corps Priest 1, font FIGlet yang dipakai untuk menggambar wordmark Omarchy itu sendiri, jadi screensaver bisa mengatakan sesuatu, bukan menampilkan gambar:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Perintah ini menerima teks sebagai argumen, atau membacanya dari pipe jika tidak diberi argumen apa pun. Font tersebut hanya memiliki huruf dan spasi, tanpa angka atau tanda baca, jadi apa pun selain itu akan ditinggalkan, dan perintah ini memberitahumu karakter mana yang dibuang.
