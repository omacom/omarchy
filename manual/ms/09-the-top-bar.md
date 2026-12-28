# Bar Atas

Jalur di sepanjang bahagian atas skrin anda ialah bar atas. Ia menunjukkan ruang kerja anda, jam, dan keadaan bunyi, rangkaian, bateri dan selebihnya, dan setiap ikon padanya membuka panel tempat anda mengubah perkara itu. Ia satu-satunya bahagian desktop yang sentiasa berada pada skrin, jadi berbaloi untuk mengetahui fungsi semua glif kecil itu.

Bar atas ialah sebahagian daripada shell Omarchy, program tunggal yang turut melukis menu, pemberitahuan, pop timbul kelantangan dan kecerahan, serta skrin kunci. Sebab itulah ia bertema dengan sempurna bersama semua yang lain dan sebab itulah panel dibuka serta-merta dan bukannya memulakan aplikasi baharu.

## Apa yang ada padanya secara lalai

Bar atas mempunyai tiga bahagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan penunjuk ruang kerja.
- **Tengah:** [penunjuk](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana kemas kini Omarchy.
- **Kanan:** dulang sistem (ikon daripada aplikasi yang berjalan), susun atur papan kekunci, agents, bluetooth, audio, rangkaian, paparan, dan kuasa.

![Bahagian kiri bar atas: logo Omarchy dan nombor ruang kerja](images/top-bar-left.webp)
![Bahagian tengah bar atas: penunjuk status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bahagian kanan bar atas: tray, kemudian agents, bluetooth, audio, paparan, rangkaian, dan kuasa](images/top-bar-right.webp)

Beberapa daripadanya hanya muncul apabila ia mempunyai sesuatu untuk diberitahu:

- Susun atur papan kekunci hanya muncul jika anda telah mengkonfigurasi lebih daripada satu susun atur atau kaedah input.
- Lencana kemas kini hanya muncul apabila terdapat kemas kini Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan semasa kamera web anda sedang digunakan, dengan gamma, kontras, dan ketepuan untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan semasa mikrofon itu dipasang.

## Mengklik di sekeliling

Hampir setiap widget melakukan sesuatu pada klik kiri, kanan, dan tengah, dan beberapa widget bertindak balas terhadap skrol. Inilah bahagian yang orang terlepas pandang: butang kanan dan tengah ialah tempat tersembunyinya banyak perkara yang bagus.

| Widget | Kiri | Kanan | Tengah / skrol |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baharu | — |
| Ruang kerja | Fokuskan ruang kerja itu pada monitor ini | — | Skrol: ruang kerja seterusnya/sebelumnya |
| Jam | Pop timbul kalendar | Kitar format label | Tengah: pemilih zon waktu |
| Jam dunia | Panel jam dunia | Segar semula | Tengah: segar semula |
| Cuaca | Pop timbul ramalan | Cuaca penuh sebagai pemberitahuan | Tengah: segar semula |
| Audio | Panel audio | Senyap | Tengah: panel · skrol: kelantangan |
| Mikrofon | Senyapkan mikrofon | — | Tengah: panel audio · skrol: kelantangan input |
| Rangkaian | Panel rangkaian | — | — |
| Bluetooth | Panel Bluetooth | Togol radio | — |
| Paparan | Panel paparan | — | Skrol: kecerahan |
| Kuasa | Panel kuasa | Togol peratusan bateri | — |
| Media | Main/jeda | Pop timbul seni kulit | Tengah: seterusnya · skrol: sebelumnya/seterusnya |
| Agents | Panel Agents | Lancarkan agent anda | Tengah: segar semula penggunaan |
| Tray | Hover untuk mendedahkan laci | Klik kanan pada chevron untuk mengurus | — |
| Kemas kini Omarchy | Jalankan kemas kini | — | — |

Tidak semua dalam jadual itu ada pada bar atas anda dari awal. Widget media (apa yang sedang dimainkan sekarang, dengan trek dan artis yang menatal) dan widget mikrofon kedua-duanya terbina dalam tetapi dimatikan secara lalai. Tambahkannya jika anda mahukannya, seperti yang diterangkan di bawah [menyusun semula bar](#rearranging-the-bar).

## Panel

Mengklik ikon pada bar atas membuka panel, iaitu pop timbul sebenar dengan peluncur, senarai, dan navigasi papan kekunci dan bukannya tooltip. Setiap panel juga mempunyai hotkey, jadi anda tidak perlu menyasarkan glif 16 piksel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rangkaian |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Paparan |
| `Super + Ctrl + P` | Kuasa |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Jam dunia |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Togol panel ke-n dalam bahagian kanan |

Bluetooth, Audio, Display, dan Power juga terdapat dalam menu Omarchy di bawah _Setup > Hardware_, dan Wi-Fi di bawah _Setup > Network_, masing-masing selagi ikonnya berada pada bar.

Panel ini bukan sekadar paparan bacaan. Di sinilah anda benar-benar melakukan perkara itu:

- **Audio** mempunyai peluncur kelantangan utama, pemilih peranti output, dan pengadun per aplikasi, jadi anda boleh memperlahankan satu tab pelayar itu tanpa menyentuh semua yang lain.
- **Rangkaian** mengimbas Wi-Fi, menunjukkan kekuatan isyarat, menyambung, dan membolehkan anda memilih penyedia DNS.
- **Bluetooth** menyenaraikan peranti anda dengan sambung/putuskan dan paras bateri. Memasangkan peranti baharu diterangkan di bawah [bunyi dan Bluetooth](#sound-and-bluetooth).
- **Kuasa** menunjukkan cas, saiz, dan kesihatan bateri anda, dan berapa banyak bateri yang digunakan oleh tidur terakhir. Ia mencartakan paras bateri 24 jam terakhir dan masa menggunakan kuasa (hover sejam untuk melihat apa yang digunakannya) di samping masa skrin hidup anda. Ia juga mengehadkan pengecasan untuk menjaga bateri (dengan tambah nilai sekali sahaja kepada 100% untuk ketika anda melancong), dan menukar profil kuasa (ia mengingati pilihan berasingan untuk bateri dan AC).
- **Paparan** menunjukkan satu paparan pada satu masa, dengan kecerahan, saiz teks, skala, resolusi, dan kadar segar semulanya. Dengan lebih daripada satu skrin, peta di bawah menunjukkan kesemuanya pada saiz relatifnya: seret satu di sebelah yang lain untuk menyusunnya, klik kanan satu untuk memutarkannya, atau tukar keseluruhan persediaan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk maklumat lanjut.
- **Jam** membuka grid bulan dengan nombor minggu ISO dan langkah bulan.
- **Jam dunia** menyimpan satu baris bagi setiap bandar, dengan cuacanya dan bagaimana perjalanan harinya. Carian menemui pekan serta zon waktu, jadi Fort Lauderdale ialah Fort Lauderdale dan bukan New York. Jika baris di bahagian atas menamakan bandar yang salah, klik baris itu dan nyatakan di mana anda berada. Pilih tempat pada zon waktu lain dan jam sistem turut berpindah ke sana, yang berguna ketika anda melancong. Hover bandar dan klik butang orang untuk menyatakan siapa yang tinggal di sana: nama biasa, atau pemegang GitHub `@` untuk membawa wajah mereka bersama.

Setiap panel menerima papan kekunci serta tetikus: anak panah bergerak, `Return` mengaktifkan, `Tab` melangkah ke panel bersebelahan, dan `Esc` menutup.

`Super + Ctrl + 1-9` mengira panel dari kiri ke kanan dalam bahagian kanan, melangkau tray kerana ia tidak mempunyai panelnya sendiri. Jadi nombor itu sepadan dengan ikon yang anda akan halakan.

### Tailscale dan Dropbox

Dua lagi widget muncul pada bar atas hanya setelah anda memasang perkhidmatan yang sepadan daripada _Install > Service_, dan kedua-duanya melakukan lebih daripada melaporkan status. Lihat [aplikasi & perkhidmatan komersial](22-commercial-apps-services.md) untuk perkhidmatan itu sendiri.

Panel **Tailscale** menyambung dan memutuskan tailnet anda (rangkaian peribadi yang Tailscale hasilkan daripada mesin anda), bertukar antara akaun, dan memilih nod keluar, iaitu mesin yang trafik internet anda keluar melaluinya (mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu).

Ia juga melayari mesin anda. Dengan satu mesin dipilih, `s` menghantar fail kepadanya melalui Taildrop, pemindahan fail Tailscale, yang merupakan cara terpantas untuk memindahkan fail ke telefon atau komputer riba lain anda. `c` menyalin IP mesin itu, `n` namanya, dan `d` nama DNS penuhnya. Terdapat juga butang hantar pada setiap baris mesin, jika anda lebih suka mengklik. Perkara yang sama daripada terminal ialah `omarchy tailscale send <machine> [file...]`. Lihat [rangkaian](36-networking.md) untuk maklumat lanjut.

Panel **Dropbox** mengendalikan log masuk, menunjukkan berapa banyak storan yang telah anda gunakan, dan menyenaraikan fail yang baru disegerakkan.

Mengalih keluar salah satu perkhidmatan akan mengeluarkan widgetnya semula daripada bar atas.

## Bunyi dan Bluetooth

Dua panel merangkumi semua tentang apa yang anda dengar dan apa yang mendengar anda: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Kedua-duanya juga dibuka daripada ikonnya dalam bar atas.

### Menyambungkan fon kepala, pembesar suara, tetikus, dan papan kekunci Bluetooth

1. Letakkan peranti dalam mod berpasangan. Itu biasanya tekan lama pada butang kuasa atau Bluetoothnya sehingga lampu berkelip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Ia mengimbas sebaik sahaja dibuka. Jika Bluetooth dimatikan, hidupkannya dalam panel terlebih dahulu.
3. Cari peranti di bawah _AVAILABLE_ dan tekan _Pair_.

Itu sahaja. Peranti bergerak naik ke _CONNECTED_, dan selepas itu ia menyambung semula dengan sendiri apabila dihidupkan berdekatan. Ia kekal dalam panel di bawah _PAIRED_ semasa ia tiada, tempat anda boleh _Connect_ peranti itu secara manual, _Disconnect_ peranti itu, atau _Forget_ peranti itu untuk bermula semula.

Jika bunyi terus keluar daripada komputer riba selepas fon kepala disambungkan, pilih fon kepala sebagai output dalam panel Audio.

### Memilih dari mana bunyi keluar dan masuk

Panel Audio mempunyai tiga bahagian:

- _OUTPUT_ mempunyai kelantangan, dan setiap tempat bunyi boleh pergi: pembesar suara komputer riba, fon kepala, monitor melalui HDMI, pembesar suara Bluetooth. Klik satu untuk menghantar semuanya ke sana, termasuk apa yang sedang dimainkan. AirPods dengan pembatalan hingar juga menunjukkan bateri dan tiga mod mendengarnya di sini: _Noiseless_ menyekat dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan perkara yang sama untuk mikrofon.
- _SOURCES_ menyenaraikan setiap aplikasi yang sedang mengeluarkan bunyi sekarang dengan kelantangannya sendiri, jadi anda boleh memperlahankan satu tab pelayar atau permainan tanpa menyentuh yang lain. Ia hanya muncul semasa sesuatu sedang dimainkan.

Pada papan kekunci, kekunci kelantangan dan senyap melakukan apa yang anda jangkakan, dan `Alt` dengan kelantangan naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output seterusnya, yang merupakan cara pantas untuk bertukar antara pembesar suara dan fon kepala. Kekunci senyap mikrofon menyenyapkan mikrofon.

### Daripada terminal

| Perintah | Fungsi |
| --- | --- |
| `omarchy bluetooth status` | Sama ada Bluetooth hidup, dan apa yang disambungkan |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingati merentasi but semula |
| `omarchy bluetooth scan` | Cari peranti berdekatan |
| `omarchy bluetooth pair "AirPods Pro"` | Pasangkan, percayai, dan sambungkan peranti, mengikut nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti butang panel |
| `omarchy audio output switch` | Lompat ke output seterusnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Kelantangan, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Senyapkan atau nyahsenyapkan mikrofon |

Jika bunyi atau Bluetooth berhenti berfungsi sama sekali, lihat [penyelesaian masalah](50-troubleshooting.md).

## Penunjuk

Gugusan kecil di tengah ialah widget penunjuk. Ini ialah glif status untuk mod yang telah anda hidupkan: jangan ganggu, lampu malam, [peringatan](13-reminders.md) yang beratur, rakaman skrin aktif, dan kekal berjaga, serta amaran merah semasa sudo tanpa kata laluan atau [log masuk tanpa kata laluan](49-security.md#passwordless-login) hidup. Ia menyala apabila mod aktif dan sebaliknya tidak mengganggu. Hover betul-betul di sebelahnya, tempat yang tidak aktif akan berada, dan yang tidak aktif itu muncul malap, jadi anda boleh mengklik satu untuk menghidupkannya tanpa mengetahui hotkeynya. Mengklik yang aktif akan mematikannya semula. Satu lagi hanya status: sesi jauh menyala merah semasa seseorang disambungkan ke mesin ini melalui gliff. Mod itu sendiri diterangkan dalam [togol](16-toggles-idle-screensaver.md).

Semasa [Omarchy Dictation](15-text-extraction-dictation.md) sedang mendengar, mikrofon muncul dalam bar. Klik mikrofon itu untuk menghentikan rakaman dan menampal teks.

Jika anda lebih suka ia sentiasa kelihatan, tetapkan `alwaysShow` kepada `true` pada entri `omarchy.indicators` dalam [fail konfigurasi](#the-config-file). Dan jika anda hanya mengambil berat tentang sebahagiannya, senaraikan yang anda mahu dalam `items`: `["Dnd", "Reminder", "NightLight"]`. Anda boleh mempunyai lebih daripada satu widget penunjuk, jadi bahagian yang berbeza boleh menunjukkan subset yang berbeza.

## Menyusun semula bar

Anda tidak perlu membuka fail konfigurasi untuk mengalihkan sesuatu. Anda melakukannya dengan tetikus:

- **Alihkan bar.** Pegang tompok kosong bar di sekitar tengah dan seret ke arah tepi skrin lain, dan bar berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan diri (bar menegak kembali kepada bentuk ikon sahaja yang padat). Klik dan tahan memulakan seretan yang sama.
- **Tukar latar belakangnya.** Klik kiri dua kali pada ruang kosong yang sama untuk mengitar latar belakang bar daripada jernih kepada berkaca kepada legap.
- **Alihkan widget.** Seret mana-mana widget untuk menyusunnya semula atau campakkannya ke dalam bahagian lain. Widget lain menggelongsor berjauhan untuk memberi ruang di tempat ia akan mendarat.

Bahagian tengah bar ialah kotak: apa sahaja di dalamnya kekal di tengah sebagai satu kumpulan, dan widget di kedua-dua belahnya tergantung pada tepinya. Semasa anda menyeret widget, kotak itu muncul sebagai garis luar, atau garisan merentasi bar apabila ia kosong, dan anda boleh menjatuhkan ke dalamnya atau di sebelahnya. Apabila jatuhan akan mendarat dalam kotak, kotak itu membesar untuk mengambil widget itu masuk.

Widget yang anda mahu ada tetapi tidak selalu kelihatan boleh masuk ke dalam laci tray: seret widget itu ke atas tray, dan laci dibuka untuk mengambilnya. Ia berada di sana selepas ikon aplikasi, muncul setiap kali laci muncul, dan mengekalkan lacinya terbuka semasa panelnya dibuka. Seret widget itu kembali keluar ke bar untuk meletakkannya semula.

Jika anda lebih suka memilih daripada menu, _Appearance > Menu Bar_ mempunyai kedudukan, dan _Background_ memilih cara bar dilukis: _Opaque_, _Glassy_ (lut sinar, dengan apa di belakangnya dikaburkan), atau _Clear_.

Perkara yang sama mempunyai perintah, iaitu apa yang anda mahu untuk persediaan [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambah atau mengalih keluar widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang diketahui oleh shell bersama idnya, dan kemudian:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Taskbar atau bar menu

Tiga lagi widget terbina dalam dan dimatikan secara lalai, untuk bar yang berfungsi seperti bar pada komputer asal anda. Ia muncul pada bar di sepanjang atas atau bawah.

| Widget | Fungsinya | Cara menghidupkannya |
| --- | --- | --- |
| Senarai tetingkap | Tetingkap ruang kerja mengikut ikon dan tajuk. Klik satu untuk memfokuskannya, atau untuk meminimumkan tetingkap semasa anda; klik tengah menutupnya | `omarchy plugin enable omarchy.window-list` |
| Bar menu | Menu untuk aplikasi semasa anda dan tetingkapnya, dan satu untuk sistem apabila menu Omarchy tiada pada bar | `omarchy plugin enable omarchy.menu-bar` |
| Tajuk skrin | Versi Omarchy dan memori yang bebas | `omarchy plugin enable omarchy.screen-title` |

Senarai tetingkap dan bar menu juga membawa kembali tetingkap yang diminimumkan. Tanpa kedua-duanya, dock yang dimatikan akan keluar semasa tetingkap diminimumkan.

Menu Omarchy boleh membawa perkataan di sebelah logonya, seperti Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Menyembunyikan bar

`Super + Shift + Space` menogol bar mati dan hidup semula. Panel dan hotkey terus berfungsi, anda hanya mendapat kembali piksel itu. Ia juga terdapat dalam menu di bawah _Appearance > Menu Bar > Hide_.

## Fail konfigurasi

Semua itu disimpan dalam `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Berikut versi yang dipendekkan:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Setiap widget ialah satu entri dalam salah satu daripada lima tatasusunan susun atur, dan tetapannya berada sebaris pada entri itu. Tiada fail tetapan berasingan dan tiada sub-objek `config`. `format`, `formatAlt` (apa yang klik kanan kitar kepadanya), dan `verticalFormat` jam semuanya berada betul-betul di sana pada `{ "id": "omarchy.clock" }`.

`center` ialah kotak di tengah bar: semua di dalamnya dipusatkan pada skrin sebagai satu kumpulan. `centerBegin` dan `centerEnd` tergantung pada kedua-dua belah kotak, iaitu cara jam kekal betul-betul di tengah walaupun cuaca dan lencana kemas kini datang dan pergi. Letakkan lebih daripada satu widget dalam `center` dan ia dipusatkan bersama; biarkan kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bar.

Satu peraturan yang berbaloi dihayati: **sebaik sahaja anda mempunyai `shell.json` anda sendiri, fail itulah yang dikira**. Sehingga anda menyesuaikan apa-apa, shell membaca fail lalai Omarchy. Sebaik sahaja anda menyeret widget, menjalankan `omarchy bar`, atau mengedit fail itu sendiri, anda memilikinya. Omarchy tidak menggabungkan laluannya ke dalam fail anda, jadi widget lalai baharu dalam keluaran Omarchy akan datang tidak akan muncul pada bar anda secara automatik. `omarchy bar defaults` meletakkan semula susun atur yang dihantar setiap kali anda mahukan permulaan yang bersih.

Fail yang sama juga menyimpan pemasaan melahu anda pada peringkat atas, di luar kunci `bar`. Lihat [melahu](16-toggles-idle-screensaver.md#idle).
