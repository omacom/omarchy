# Togol, Melahu & Penyelamat Skrin

Kebanyakan perkara yang anda tukar dari hari ke hari sebenarnya bukan tetapan. Ia mod yang anda hidupkan selama sejam dan kemudian matikan semula: cahaya malam semasa anda bekerja lewat, jangan ganggu semasa anda membuat pembentangan, kekal berjaga semasa anda menonton sesuatu. Omarchy memanggilnya togol, dan semuanya berfungsi dengan cara yang sama: satu kekunci pintas, satu entri menu, dan satu arahan, semuanya menekan suis yang sama.

Bab ini juga merangkumi perkara yang berlaku apabila anda beredar: penyelamat skrin, kunci melahu, dan skrin kunci.

### Menu togol

`Super + Ctrl + O` membuka _Pencetus > Togol_ secara terus, atau anda boleh pergi ke sana daripada menu Omarchy (`Super + Space`). Suis untuk rupa desktop berada bersebelahan dengannya, di bawah _Penampilan_.

Daripada terminal, suis yang sama ialah `omarchy toggle <thing>`. Jalankan `omarchy toggle` dengan sendirinya untuk melihat keseluruhan kumpulan tersebut.

| Togol | Kekunci Pintas | Arahan |
| ------ | ------ | ------- |
| Cahaya malam | — | `omarchy toggle nightlight` |
| Senyapkan pemberitahuan | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Kekal berjaga (tiada kunci melahu) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Tangkap ranap | — | `omarchy toggle crash-capture` |
| Penyelamat skrin | — | `omarchy toggle screensaver` |
| Penyegerakan tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar atas | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop skrin penuh (tiada bar, tiada jurang) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, kabur dan bayang | — | `omarchy toggle animations` |
| Pad sentuh | kekunci `Touchpad Toggle` | `omarchy device touchpad` |
| Skrin sentuh | — | `omarchy device touchscreen` |
| Tangguh | — | `omarchy toggle suspend` |
| GPU Hibrid | — | `omarchy device gpu hybrid` |

Suis pad sentuh, skrin sentuh, dan GPU hibrid berada di bawah _Pencetus > Perkakasan_ (`Super + Ctrl + H`) dan bukan di bawah Togol, kerana suis tersebut hanya muncul apabila anda benar-benar mempunyai perkakasan tersebut. Pad sentuh atau skrin sentuh yang anda matikan akan kekal mati selepas dimulakan semula.

_Penampilan_ mengandungi bar atas (di bawah _Bar Menu_) dan animasi, ditambah beberapa perkara yang bukan arahan `omarchy toggle` tetapi berkelakuan sama: peratusan bateri dalam bar atas, susun atur ruang kerja lalai, dan di bawah _Tetingkap_, jurang tetingkap (`Super + Shift + Backspace`) dan aspek segi empat sama 1 tetingkap (`Super + Ctrl + Backspace`).

Apabila desktop tiada GPU untuk melukis dan terpaksa melukis pada CPU sebaliknya, seperti pada Mac yang GPU-nya belum disokong, dalam kebanyakan mesin maya, atau apabila pemacu grafik gagal dimuatkan, Omarchy mematikan animasi, kabur dan bayang untuk sesi tersebut dan memberitahu anda sekali melalui pemberitahuan. _Penampilan > Animasi Hidup_ menghidupkannya semula, dan Omarchy juga mengingatinya untuk sesi kemudian.

Untuk menyemak togol daripada skrip, gunakan `omarchy toggle enabled`, yang menjawab melalui kod keluarnya:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Kebanyakan togol ialah fail bendera di bawah `~/.local/state/omarchy/toggles/`. Bendera tersebut dinamakan sempena keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi kehadirannya bermakna ciri tersebut dinyahdayakan.

### Penunjuk dalam bar atas

Apabila sesuatu mod hidup, anda mendapat glif kecil di tengah bar atas bersebelahan jam. Klik glif tersebut untuk mematikan semula mod itu. Lihat [penunjuk](09-the-top-bar.md#indicators) untuk mengetahui maksud setiap penunjuk dan cara mengekalkannya sentiasa kelihatan.

### Cahaya malam

Cahaya malam memanaskan skrin kepada 4000K, dan menogolnya sekali lagi mengembalikannya kepada 6500K. Tukarkannya daripada menu togol (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Ia dipacu oleh program bernama hyprsunset, yang akan dimulakan oleh togol untuk anda jika program tersebut belum berjalan.

Secara lalai, skrin kekal tidak disentuh sehingga anda meminta kehangatan. Jika anda lebih suka ia bertukar mengikut jam, buka _Persediaan > Konfig > Hyprsunset_ dan gantikan profil tersebut dengan profil masa:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian mulakan hyprsunset semasa log masuk dengan menambah `o.launch_on_start("hyprsunset")` pada `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan oleh togol adalah tetap, jadi _Persediaan > Konfig > Hyprsunset_ juga tempat anda pergi jika anda mahukan suhu yang berbeza.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan pemberitahuan, dan penunjuk loceng berpangkah berada dalam bar atas semasa ia hidup. Tiada apa-apa yang hilang: pemberitahuan yang disenyapkan ditahan, dan `Super + Shift + Alt + ,` meletakkan semula beberapa pemberitahuan terakhir pada skrin. Lihat [menyekat pemberitahuan](12-notices.md#silencing-notifications) untuk mengetahui perkara yang masih dapat masuk.

### Melahu

Apabila anda berhenti menggunakan mesin tersebut, penyelamat skrin bermula selepas dua setengah minit dan skrin terkunci selepas lima minit. Masa tersebut ialah blok `idle` peringkat atas dalam `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua-dua nombor ialah saat yang dikira dari saat anda menjadi melahu, bukan antara satu sama lain. Jadi dengan tetapan lalai, skrin kunci mengambil alih pada lima minit, sama ada penyelamat skrin berjalan atau tidak. Simpan fail tersebut dan shell akan mengambil masa baharu tersebut serta-merta.

Jika anda menutup penyelamat skrin sebelum tarikh akhir kunci, itu dikira sebagai aktiviti dan kunci yang tertunda dibatalkan. Anda tidak dikunci keluar hanya kerana menjenguk mesin anda.

Untuk menghentikan penguncian semasa melahu sepenuhnya, `Super + Ctrl + I` (atau `omarchy toggle idle`) menghidupkan kekal berjaga, dan penunjuk cawan kopi muncul dalam bar atas. Itulah yang perlu ditekan sebelum pembentangan panjang atau binaan yang anda mahu tonton. Tekannya sekali lagi untuk kembali seperti biasa. `omarchy toggle idle status` mencetak keadaan semasa sebagai JSON jika anda memerlukannya daripada skrip.

Ini tentang penguncian dan penyelamat skrin, bukan kuasa. Penangguhan dan hibernasi mempunyai persediaan sendiri dalam [tidur sistem](37-system-sleep.md).

### Penyelamat skrin

Penyelamat skrin Omarchy ialah seni ASCII yang berjalan melalui kesan teks rawak, satu contoh bagi setiap monitor. Sebarang kekunci, klik, tatal atau pergerakan tetikus akan menutupnya.

Anda boleh memulakannya atas permintaan daripada _Sistem > Penyelamat Skrin_ (`Super + Esc` membuka menu Sistem), yang memaksanya muncul walaupun anda telah mematikan penyelamat skrin melahu. Ia tiada kekunci pintas sendiri secara lalai.

`omarchy toggle screensaver` ialah arahan yang mematikan penyelamat skrin melahu, jika anda lebih suka terus daripada bekerja kepada terkunci.

Logo yang dilukisnya boleh anda tukar, di bawah _Penampilan > Penjenamaan > Penyelamat Skrin_. Muat naik png atau svg dan Omarchy akan menukarkannya kepada ASCII. Lihat [penjenamaan](42-branding.md).

Penyelamat skrin tersebut dipanggil Terminal Effects, dan ia adalah yang lalai, tetapi ia bukan satu-satunya. Pilih _Medusa_ di bawah _Penampilan > Penyelamat Skrin_ untuk obor-obor lutsinar yang berenang ke arah cahaya, dalam warna tema anda. Memilih satu akan menunjukkannya serta-merta.

_Pasang_ di bawah senarai menambah satu penyelamat skrin daripada repositori git (`omarchy screensaver install <url>`), dan _Kemas Kini_ serta _Buang_ muncul sebaik sahaja anda mempunyai penyelamat skrin anda sendiri. Atau minta ejen anda membuat satu dari awal: minta pembakar roti terbang, medan bintang, atau apa sahaja yang anda kenang dengan gembira, dan kemahiran omarchy-make-screensaver akan melakukannya dari situ. Penyelamat skrin yang dibuat oleh orang lain ialah kod yang berjalan pada mesin anda, seperti [pemalam](46-shell-plugins.md), jadi pasang daripada orang yang anda percayai. Pada mesin tanpa GPU untuk melukis, seperti kebanyakan mesin maya, Omarchy menunjukkan Terminal Effects tidak kira apa yang anda pilih.

### Skrin kunci

`Super + Ctrl + L` mengunci mesin tersebut. Itu menjalankan skrin kunci daripada shell Omarchy, mengosongkan paparan, menetapkan semula susun atur papan kekunci anda kepada yang pertama supaya anda tidak menaip kata laluan anda dalam abjad yang salah, dan, jika anda menjalankannya, mengunci 1Password ketika keluar.

Skrin kunci menerima kata laluan, dan ia juga akan menerima cap jari sebaik sahaja anda menyediakannya. Perkara itu, dan cara lain untuk mengesahkan, diliputi dalam [pengesahan perkakasan](38-hardware-authentication.md).
