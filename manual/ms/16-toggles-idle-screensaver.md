# Togol, Melahu & Penyelamat Skrin

Banyak perkara yang anda ubah setiap hari sebenarnya bukan tetapan. Ia mod yang anda hidupkan selama sejam dan matikan semula: cahaya malam semasa anda bekerja lewat, jangan ganggu semasa anda membuat pembentangan, kekal berjaga semasa anda menonton sesuatu. Omarchy memanggilnya togol, dan semuanya berfungsi dengan cara yang sama: kekunci panas, entri menu, dan perintah, semuanya mengenai suis yang sama.

Bab ini juga meliputi perkara yang berlaku apabila anda beredar: penyelamat skrin, kunci melahu, dan skrin kunci.

### Menu togol

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara terus, atau anda boleh pergi ke sana daripada menu Omarchy (`Super + Space`). Suis untuk rupa desktop terletak di sebelahnya, di bawah _Appearance_.

Daripada terminal, suis yang sama ialah `omarchy toggle <thing>`. Jalankan `omarchy toggle` dengan sendirinya untuk melihat keseluruhan kumpulan itu.

| Togol | Kekunci Panas | Perintah |
| ------ | ------ | ------- |
| Cahaya malam | — | `omarchy toggle nightlight` |
| Senyapkan pemberitahuan | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Kekal berjaga (tiada kunci melahu) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Tangkap ranap | — | `omarchy toggle crash-capture` |
| Penyelamat skrin | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) penyegerakan tema | — | `omarchy toggle theme sync` |
| Bar atas | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop skrin penuh (tiada bar, tiada jurang) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, kabur dan bayang | — | `omarchy toggle animations` |
| Pad sentuh | kekunci `Touchpad Toggle` | `omarchy device touchpad` |
| Skrin sentuh | — | `omarchy device touchscreen` |
| Tangguh | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Suis pad sentuh, skrin sentuh, dan GPU hibrid terletak di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) dan bukan di bawah Toggle, kerana ia hanya muncul apabila anda benar-benar mempunyai perkakasan itu. Pad sentuh atau skrin sentuh yang anda matikan akan kekal mati selepas dimulakan semula.

_Appearance_ mengandungi bar atas (di bawah _Menu Bar_) dan animasi, serta beberapa perkara yang bukan perintah `omarchy toggle` tetapi berkelakuan sama: peratusan bateri di bar atas, susun atur ruang kerja lalai, dan di bawah _Windows_, jurang tetingkap (`Super + Shift + Backspace`) dan aspek segi empat sama 1 tetingkap (`Super + Ctrl + Backspace`).

Apabila desktop tiada GPU untuk melukis dan terpaksa melukis pada CPU, seperti pada Mac yang GPU-nya belum disokong, dalam kebanyakan mesin maya, atau apabila pemacu grafik gagal dimuatkan, Omarchy mematikan animasi, kabur dan bayang untuk sesi itu dan memberitahu anda sekali melalui pemberitahuan. _Appearance > Animations On_ menghidupkannya semula, dan Omarchy mengingati itu untuk sesi kemudian juga.

Untuk menyemak togol daripada skrip, gunakan `omarchy toggle enabled`, yang menjawab dengan kod keluarnya:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Kebanyakan togol ialah fail bendera di bawah `~/.local/state/omarchy/toggles/`. Bendera itu dinamakan untuk keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi kehadirannya bermakna ciri itu dilumpuhkan.

### Penunjuk di bar atas

Apabila sesuatu mod hidup, anda mendapat glif kecil di tengah bar atas di sebelah jam. Klik glif itu untuk mematikan mod semula. Lihat [penunjuk](09-the-top-bar.md#indicators) untuk maksud setiap satu dan cara mengekalkannya sentiasa kelihatan.

### Cahaya malam

Cahaya malam menghangatkan skrin kepada 4000K, dan menogolnya sekali lagi mengembalikannya kepada 6500K. Hidupkannya daripada menu togol (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Ia dipacu oleh program bernama hyprsunset, yang togol itu akan mulakan untuk anda jika ia belum berjalan.

Secara lalai, skrin kekal tidak disentuh sehingga anda meminta kehangatan. Jika anda lebih suka ia bertukar mengikut jam, buka _Setup > Config > Hyprsunset_ dan gantikan profil itu dengan profil masa:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian mulakan hyprsunset semasa log masuk dengan menambahkan `o.launch_on_start("hyprsunset")` pada `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan oleh togol itu adalah tetap, jadi _Setup > Config > Hyprsunset_ juga tempat anda pergi jika anda mahukan suhu yang berbeza.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan pemberitahuan, dan penunjuk loceng yang dipangkah terletak di bar atas semasa ia hidup. Tiada apa yang hilang: pemberitahuan yang disenyapkan ditahan, dan `Super + Shift + Alt + ,` meletakkan beberapa yang terakhir kembali pada skrin. Lihat [menyenyapkan pemberitahuan](12-notices.md#silencing-notifications) untuk perkara yang masih dapat menembusinya.

### Melahu

Apabila anda berhenti menggunakan mesin, penyelamat skrin bermula selepas dua setengah minit dan skrin dikunci selepas lima minit. Masa itu ialah blok `idle` peringkat atas dalam `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua-dua nombor itu ialah saat yang dikira dari saat anda menjadi melahu, bukan antara satu sama lain. Jadi dengan lalai, skrin kunci mengambil alih pada lima minit, sama ada penyelamat skrin berjalan atau tidak. Simpan fail itu dan shell akan mengambil masa baharu itu serta-merta.

Jika anda menutup penyelamat skrin sebelum tempoh akhir kunci, itu dikira sebagai aktiviti dan kunci yang menunggu dibatalkan. Anda tidak dikunci keluar hanya kerana menjenguk mesin anda.

Untuk berhenti mengunci semasa melahu sepenuhnya, `Super + Ctrl + I` (atau `omarchy toggle idle`) menghidupkan kekal berjaga, dan penunjuk cawan kopi muncul di bar atas. Itulah yang perlu ditekan sebelum pembentangan panjang atau binaan yang anda mahu tonton. Tekan sekali lagi untuk kembali seperti biasa. `omarchy toggle idle status` mencetak keadaan semasa sebagai JSON jika anda memerlukannya daripada skrip.

Ini tentang penguncian dan penyelamat skrin, bukan kuasa. Tangguh dan hibernasi mempunyai persediaan tersendiri dalam [tidur sistem](37-system-sleep.md).

### Penyelamat skrin

Penyelamat skrin Omarchy ialah seni ASCII yang berjalan melalui kesan teks rawak, satu contoh bagi setiap monitor. Sebarang kekunci, klik, tatal atau gerakan tetikus menutupnya.

Anda boleh memulakannya atas permintaan daripada _System > Screensaver_ (`Super + Esc` membuka menu System), yang memaksanya muncul walaupun anda telah mematikan penyelamat skrin melahu. Ia tiada kekunci panas tersendiri secara lalai.

`omarchy toggle screensaver` ialah yang mematikan yang melahu itu, jika anda lebih suka pergi terus daripada bekerja kepada dikunci.

Logo yang dilukisnya boleh anda ubah, di bawah _Appearance > Branding > Screensaver_. Muat naik png atau svg dan Omarchy menukarnya kepada ASCII. Lihat [penjenamaan](42-branding.md).

### Skrin kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan skrin kunci daripada shell Omarchy, mengosongkan paparan, menetapkan semula susun atur papan kekunci anda kepada yang pertama supaya anda tidak menaip kata laluan dalam abjad yang salah, dan, jika anda menjalankannya, mengunci 1Password semasa keluar.

Skrin kunci menerima kata laluan, dan ia juga akan menerima cap jari sebaik sahaja anda menyediakannya. Itu, dan cara lain untuk mengesahkan, diliputi dalam [pengesahan perkakasan](38-hardware-authentication.md).
