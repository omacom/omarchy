# Togol, Melahu & Penyelamat Skrin

Banyak perkara yang anda ubah dari hari ke hari sebenarnya bukanlah tetapan. Ia mod yang anda hidupkan selama sejam dan matikan semula: lampu malam semasa anda bekerja hingga lewat, jangan ganggu semasa anda membuat pembentangan, kekal berjaga semasa anda menonton sesuatu. Omarchy memanggilnya togol, dan semuanya berfungsi dengan cara yang sama: kekunci pintas, entri menu, dan perintah, semuanya menekan suis yang sama.

Bab ini juga meliputi apa yang berlaku apabila anda beredar: penyelamat skrin, kunci melahu, dan skrin kunci.

### Menu togol

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara terus, atau anda boleh pergi ke sana dari menu Omarchy (`Super + Space`). Suis untuk rupa desktop terletak bersebelahannya, di bawah _Appearance_.

Dari terminal, suis yang sama ialah `omarchy toggle <thing>`. Jalankan `omarchy toggle` dengan sendirinya untuk melihat keseluruhan kumpulan itu.

| Togol | Kekunci pintas | Perintah |
| ------ | ------ | ------- |
| Lampu malam | — | `omarchy toggle nightlight` |
| Senyapkan pemberitahuan | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Kekal berjaga (tiada kunci melahu) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Tangkapan ranap | — | `omarchy toggle crash-capture` |
| Penyelamat skrin | — | `omarchy toggle screensaver` |
| Penyegerakan tema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Bar atas | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop skrin penuh (tiada bar, tiada jurang) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasi, kabur dan bayang | — | `omarchy toggle animations` |
| Pad sentuh | kekunci `Touchpad Toggle` | `omarchy device touchpad` |
| Skrin sentuh | — | `omarchy device touchscreen` |
| Tangguh | — | `omarchy toggle suspend` |
| GPU hibrid | — | `omarchy device gpu hybrid` |

Suis pad sentuh, skrin sentuh, dan GPU hibrid terletak di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) dan bukan di bawah Toggle, kerana ia hanya muncul apabila anda benar-benar mempunyai perkakasan itu. Pad sentuh atau skrin sentuh yang anda matikan akan kekal mati selepas dimulakan semula.

_Appearance_ mengandungi bar atas (di bawah _Menu Bar_) dan animasi, serta beberapa perkara yang bukan perintah `omarchy toggle` tetapi berkelakuan sama: peratusan bateri dalam bar atas, susun atur ruang kerja lalai, dan di bawah _Windows_, jurang tetingkap (`Super + Shift + Backspace`) dan aspek segi empat sama 1-tetingkap (`Super + Ctrl + Backspace`).

Apabila desktop tiada GPU untuk melukis dan terpaksa melukis pada CPU sebaliknya, seperti pada Mac yang GPU-nya belum disokong, dalam kebanyakan mesin maya, atau apabila pemacu grafik gagal dimuatkan, Omarchy mematikan animasi, kabur dan bayang untuk sesi itu dan memberitahu anda sekali melalui pemberitahuan. _Appearance > Animations On_ menghidupkannya semula, dan Omarchy mengingati perkara itu untuk sesi kemudian juga.

Untuk menyemak togol dari skrip, gunakan `omarchy toggle enabled`, yang menjawab dengan kod keluarnya:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Kebanyakan togol ialah fail bendera di bawah `~/.local/state/omarchy/toggles/`. Bendera itu dinamakan untuk keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi kehadirannya bermaksud ciri itu dilumpuhkan.

### Penunjuk dalam bar atas

Apabila sesuatu mod hidup, anda mendapat glif kecil di tengah bar atas bersebelahan jam. Klik glif itu untuk mematikan semula mod itu. Lihat [penunjuk](09-the-top-bar.md#indicators) untuk maksud setiap satu dan cara memastikannya sentiasa kelihatan.

### Lampu malam

Lampu malam menghangatkan skrin kepada 4000K, dan menogolnya semula mengembalikannya kepada 6500K. Tukarkannya dari menu togol (`Super + Ctrl + O`) atau dengan `omarchy toggle nightlight`. Ia dipacu oleh program bernama hyprsunset, yang akan dimulakan oleh togol itu untuk anda jika ia belum berjalan.

Secara lalai, skrin kekal tidak disentuh sehingga anda meminta kehangatan. Jika anda lebih suka ia bertukar mengikut jam, buka _Setup > Config > Hyprsunset_ dan gantikan profil itu dengan profil masa:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian mulakan hyprsunset semasa log masuk dengan menambahkan `o.launch_on_start("hyprsunset")` pada `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan oleh togol itu ditetapkan, jadi _Setup > Config > Hyprsunset_ juga tempat anda pergi jika anda mahu suhu yang berbeza.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan pemberitahuan, dan penunjuk loceng yang dipangkah berada dalam bar atas semasa ia hidup. Tiada apa-apa yang hilang: pemberitahuan yang disenyapkan ditahan, dan `Super + Shift + Alt + ,` memaparkan beberapa yang terakhir semula pada skrin. Lihat [menyenyapkan pemberitahuan](12-notices.md#silencing-notifications) untuk perkara yang masih boleh masuk.

### Melahu

Apabila anda berhenti menggunakan mesin, penyelamat skrin bermula selepas dua setengah minit dan skrin terkunci selepas lima minit. Masa itu ialah blok `idle` peringkat atas dalam `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua-dua nombor itu ialah saat yang dikira dari saat anda mula melahu, bukan dari satu sama lain. Jadi dengan tetapan lalai, skrin kunci mengambil alih pada lima minit, sama ada penyelamat skrin berjalan atau tidak. Simpan fail itu dan shell akan mengambil masa baharu itu dengan serta-merta.

Jika anda menutup penyelamat skrin sebelum tarikh akhir kunci, itu dikira sebagai aktiviti dan kunci yang menunggu akan dibatalkan. Anda tidak akan terkunci hanya kerana mengerling mesin anda.

Untuk menghentikan penguncian semasa melahu sepenuhnya, `Super + Ctrl + I` (atau `omarchy toggle idle`) menghidupkan kekal berjaga, dan penunjuk cawan kopi muncul dalam bar atas. Itulah yang perlu ditekan sebelum pembentangan panjang atau binaan yang anda mahu tonton. Tekannya semula untuk kembali seperti biasa. `omarchy toggle idle status` mencetak keadaan semasa sebagai JSON jika anda memerlukannya dari skrip.

Ini tentang penguncian dan penyelamat skrin, bukan kuasa. Tangguh dan hibernasi mempunyai persediaan sendiri dalam [tidur sistem](37-system-sleep.md).

### Penyelamat skrin

Penyelamat skrin Omarchy ialah seni ASCII yang berjalan melalui kesan teks rawak, satu contoh bagi setiap monitor. Sebarang kekunci, klik, tatal atau pergerakan tetikus akan menutupnya.

Anda boleh memulakannya atas permintaan dari _System > Screensaver_ (`Super + Esc` membuka menu System), yang memaksanya muncul walaupun anda telah mematikan penyelamat skrin melahu. Ia tiada kekunci pintasnya sendiri secara lalai.

`omarchy toggle screensaver` ialah perintah yang mematikan yang melahu itu, jika anda lebih suka pergi terus dari bekerja kepada terkunci.

Logo yang dilukisnya boleh anda ubah, di bawah _Appearance > Branding > Screensaver_. Muat naik png atau svg dan Omarchy menukarkannya kepada ASCII. Lihat [penjenamaan](42-branding.md).

Yang itu dipanggil Terminal Effects, dan ia ialah lalai, tetapi ia bukan satu-satunya. Pilih _Medusa_ di bawah _Appearance > Screensaver_ untuk obor-obor lut sinar berenang ke arah cahaya, dalam warna tema anda. Memilih satu akan memaparkannya dengan serta-merta.

_Install_ di bawah senarai menambah satu dari repositori git (`omarchy screensaver install <url>`), dan _Update_ dan _Remove_ muncul sebaik sahaja anda mempunyai beberapa milik anda sendiri. Atau minta ejen anda membuat satu dari kosong: minta toaster terbang, medan bintang, atau apa sahaja yang anda ingat dengan penuh nostalgia, dan kemahiran omarchy-make-screensaver akan membawanya dari situ. Penyelamat skrin yang dibuat orang lain ialah kod yang berjalan pada mesin anda, seperti [pemalam](46-shell-plugins.md), jadi pasanglah dari orang yang anda percayai. Pada mesin tanpa GPU untuk melukis, seperti kebanyakan mesin maya, Omarchy menunjukkan Terminal Effects walau apa pun yang anda pilih.

### Skrin kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan skrin kunci dari shell Omarchy, mengosongkan paparan, menetapkan semula susun atur papan kekunci anda kepada yang pertama supaya anda tidak menaip kata laluan anda dalam abjad yang salah, dan, jika anda menjalankannya, mengunci 1Password semasa keluar.

Skrin kunci menerima kata laluan, dan ia juga akan menerima cap jari sebaik sahaja anda menyediakannya. Perkara itu, dan cara lain untuk mengesahkan, diliputi dalam [pengesahan perkakasan](38-hardware-authentication.md).

`omarchy lock screen layout` memilih rupanya: `field` untuk medan kata laluan sahaja, `clock` untuk jam besar di atasnya, `corner` untuk jam kecil di penjuru, atau `splash` untuk skrin yang sama yang membuka kunci pemacu anda. `omarchy lock screen blur off` membiarkan kertas dinding tajam, dan `omarchy-shell lock preview` menunjukkan hasilnya tanpa mengunci. Sesetengah tema membawa skrin kunci mereka sendiri, dan skrin anda akan kembali apabila anda bertukar ke tema seterusnya. Jika anda memilih rupa lain di atasnya, `omarchy lock screen layout theme` kembali kepada skrin tema itu.
