# Togol, Keadaan Melahu & Penyelamat Skrin

Banyak perkara yang anda ubah dari hari ke hari sebenarnya bukan tetapan. Ia mod yang anda hidupkan selama sejam dan matikan semula: cahaya malam semasa anda bekerja lewat, jangan ganggu semasa anda membuat pembentangan, kekal berjaga semasa anda menonton sesuatu. Omarchy memanggilnya togol, dan semuanya berfungsi dengan cara yang sama — kekunci pintas, entri menu, dan perintah, semuanya menekan suis yang sama.

### Menu togol

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara terus, atau anda boleh pergi ke sana dari menu Omarchy (`Super + Space`). Segala-galanya dalam senarai itu ialah suis yang boleh anda togol tanpa memikirkan di mana keadaannya disimpan. Suis untuk rupa desktop terletak bersebelahannya, di bawah _Appearance_.

Dari terminal, suis yang sama ialah `omarchy toggle <thing>`. Jalankan `omarchy toggle` sendiri untuk melihat keseluruhan kumpulan.

| Togol | Kekunci pintas | Perintah |
| ------ | ------ | ------- |
| Cahaya malam | — | `omarchy toggle nightlight` |
| Senyapkan pemberitahuan | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Kekal berjaga (tiada kunci melahu) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Rakaman ranap | — | `omarchy toggle crash-capture` |
| Penyelamat skrin | — | `omarchy toggle screensaver` |
| Penyegerakan tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar menu | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop skrin penuh (tiada bar, tiada jurang) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, kabur dan bayang | — | `omarchy toggle animations` |
| Pad sentuh | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Skrin sentuh | — | `omarchy device touchscreen` |
| Tangguh | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Suis pad sentuh, skrin sentuh, dan GPU hibrid terletak di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) dan bukannya di bawah Toggle, kerana ia hanya muncul apabila anda benar-benar mempunyai perkakasan tersebut. Suis pad sentuh dan skrin sentuh kekal selepas Hyprland dimuat semula — nama peranti yang dilumpuhkan disimpan ke fail keadaan kecil yang dibaca Hyprland semasa permulaan untuk melumpuhkannya semula.

_Appearance_ menempatkan bar menu dan animasi, serta beberapa perkara yang bukan perintah `omarchy toggle` tetapi berkelakuan sama: peratusan bateri dalam bar, susun atur ruang kerja lalai, dan di bawah _Windows_, jurang tetingkap (`Super + Shift + Backspace`) dan aspek segi empat sama 1 tetingkap (`Super + Ctrl + Backspace`).

Apabila Hyprland tiada GPU untuk membuat paparan dengannya dan membuat paparan pada CPU sebaliknya (llvmpipe), seperti pada Mac yang GPU-nya belum disokong, dalam kebanyakan mesin maya, atau apabila pemacu grafik gagal dimuatkan, Omarchy mematikan animasi, kabur dan bayang untuk sesi itu dan memberitahu anda sekali dengan pemberitahuan. _Appearance > Animations On_ menghidupkannya semula, dan Omarchy mengingati itu untuk sesi kemudian juga.

Kebanyakan ini hanyalah fail bendera di bawah `~/.local/state/omarchy/toggles/`. Jika anda mahu bercabang berdasarkannya dalam skrip, `omarchy-toggle-enabled` memberi anda kod keluar dan bukannya membuat anda mencarinya:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Bendera dinamakan untuk keadaan mati — `screensaver-off`, `suspend-off`, `bar-off` — jadi kehadirannya bermaksud ciri itu dilumpuhkan.

### Penunjuk dalam bar

Apabila sesuatu mod dihidupkan, anda mendapat glif kecil di tengah bar atas bersebelahan jam. Itulah widget penunjuk, dan ia membawa rakaman skrin, peringatan belum selesai, cahaya malam, jangan ganggu, dan kekal berjaga, serta amaran semasa sudo tanpa kata laluan atau log masuk tanpa kata laluan dihidupkan, atau seseorang disambungkan ke sesi jauh.

Penunjuk tidak aktif disembunyikan. Hover tepat di sebelah yang aktif, di tempat yang tidak aktif akan berada, dan ia muncul malap, supaya anda boleh klik satu untuk menghidupkannya tanpa mengetahui kekunci pintasnya. Klik yang aktif mematikannya semula. Jika anda lebih suka melihat kesemuanya sepanjang masa, tetapkan `alwaysShow` kepada `true` pada entri `omarchy.indicators` dalam `~/.config/omarchy/shell.json` — lihat [bar atas](05-the-top-bar.md) untuk cara widget bar dikonfigurasikan.

### Cahaya malam

Cahaya malam menghangatkan skrin kepada 4000K, dan menogolnya semula mengembalikannya kepada 6500K. Togolnya dari menu togol (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Ia dipacu oleh hyprsunset, yang dimulakan oleh togol untuk anda jika ia belum berjalan.

Secara lalai hyprsunset tidak melakukan apa-apa langsung pada skrin anda. `~/.config/hypr/hyprsunset.conf` disertakan dengan profil identiti tepat supaya paparan kekal tidak disentuh sehingga anda meminta kehangatan. Jika anda lebih suka ia bertukar mengikut jam, gantikan itu dengan profil masa:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian mulakan hyprsunset semasa log masuk dengan menambah `o.launch_on_start("hyprsunset")` ke `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan oleh togol adalah tetap, jadi fail konfigurasi ialah tempat anda pergi jika anda mahu suhu yang berbeza.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan pemberitahuan. Tiada toast muncul semasa ia dihidupkan, dan penunjuk loceng dipalang berada dalam bar untuk mengingatkan anda mengapa desktop menjadi senyap.

Tiada apa yang hilang, walau bagaimanapun. Pemberitahuan yang disenyapkan ditahan: letakkan beberapa yang terakhir kembali pada skrin dengan `Super + Shift + Alt + ,`. Lihat [notis](10-notices.md) untuk selebihnya.

Tiga jenis mesej masih dapat melepasi: toast pengesahan Omarchy sendiri untuk sesuatu yang baru anda lakukan ("Theme changed", "Screenshot saved"), amaran kritikal yang dihantar dari baris perintah, dan kod pengesahan. Aplikasi chat yang menandakan semuanya kritikal untuk memaksa lalu di hadapan anda tidak layak.

### Keadaan melahu

Shell Omarchy memiliki tingkah laku melahu, dan pemasaan ialah blok `idle` peringkat atas dalam `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua-dua nombor ialah saat yang dikira dari saat anda menjadi melahu — bukan antara satu sama lain. Jadi dengan lalai, penyelamat skrin muncul selepas dua minit setengah dan skrin kunci mengambil alih pada lima minit, sama ada penyelamat skrin berjalan atau tidak. Simpan fail dan shell mengambil pemasaan baharu dengan serta-merta.

Jika anda mengetepikan penyelamat skrin sebelum tarikh akhir kunci, itu dikira sebagai aktiviti dan kunci yang belum selesai dibatalkan. Anda tidak dikunci keluar kerana mengerling mesin anda.

Untuk menghentikan penguncian semasa melahu sepenuhnya, `Super + Ctrl + I` — atau `omarchy toggle idle` — menghidupkan kekal berjaga, dan penunjuk cawan kopi muncul dalam bar. Itulah yang perlu ditekan sebelum pembentangan panjang atau binaan yang anda mahu tonton. Tekannya lagi untuk kembali kepada normal. `omarchy toggle idle status` mencetak keadaan semasa sebagai JSON jika anda memerlukannya dari skrip.

Ini tentang penguncian dan penyelamat skrin, bukan kuasa. Tangguh dan hibernasi mempunyai persediaan sendiri dalam [tidur sistem](36-system-sleep.md).

### Penyelamat skrin

Penyelamat skrin Omarchy ialah seni ASCII yang berjalan melalui kesan teks rawak, satu instance bagi setiap monitor. Sebarang kekunci atau pergerakan tetikus keluar daripadanya.

Anda boleh memulakannya atas permintaan dari _System > Screensaver_ (`Super + Esc`), yang memaksanya muncul walaupun anda telah mematikan penyelamat skrin melahu. Tiada kekunci pintas diikat padanya secara lalai.

`omarchy toggle screensaver` ialah yang mematikan yang melahu, jika anda lebih suka pergi terus dari bekerja kepada dikunci. Sebarang kekunci, klik, skrol atau pergerakan tetikus menutupnya.

Logo yang dilukisnya ialah milik anda untuk diubah, di bawah _Appearance > Branding > Screensaver_. Muat naik png atau svg dan Omarchy menukarnya kepada ASCII. Lihat [penjenamaan](41-branding.md).

### Skrin kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan skrin kunci dari shell Omarchy, mengosongkan paparan, menetapkan semula susun atur papan kekunci anda kepada yang pertama supaya anda tidak menaip kata laluan anda dalam abjad yang salah, dan — jika anda menjalankannya — mengunci 1Password dalam perjalanan keluar.

Skrin kunci menerima kata laluan, dan ia juga akan menerima cap jari setelah anda menyediakannya. Itu, dan cara lain untuk mengesahkan, diliputi dalam [pengesahan perkakasan](37-hardware-authentication.md).
