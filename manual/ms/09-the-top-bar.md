# Bar Atas

Jalur di sepanjang bahagian atas skrin anda ialah bar atas. Ia menunjukkan workspace anda, jam, dan keadaan bunyi, rangkaian, bateri dan lain-lain, dan setiap ikon padanya membuka panel tempat anda mengubah perkara tersebut. Ia satu-satunya bahagian desktop yang sentiasa berada di skrin, jadi ada baiknya anda tahu apa yang dilakukan oleh semua glif kecil itu.

Bar atas ialah sebahagian daripada shell Omarchy, program tunggal yang turut melukis menu, pemberitahuan, popup kelantangan dan kecerahan, serta skrin kunci. Sebab itulah temanya sepadan sempurna dengan segala-galanya dan panel dibuka serta-merta dan bukannya memulakan aplikasi baharu.

## Apa yang ada padanya secara lalai

Bar atas mempunyai tiga bahagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan penunjuk workspace.
- **Tengah:** [penunjuk](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana kemas kini Omarchy.
- **Kanan:** dulang sistem (ikon daripada aplikasi yang sedang berjalan), susun atur papan kekunci, ejen, bluetooth, audio, rangkaian, paparan, dan kuasa.

![Bahagian kiri bar atas: logo Omarchy dan nombor workspace](images/top-bar-left.webp)
![Bahagian tengah bar atas: penunjuk status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bahagian kanan bar atas: dulang, kemudian ejen, bluetooth, audio, paparan, rangkaian, dan kuasa](images/top-bar-right.webp)

Sebilangan daripadanya hanya muncul apabila ada sesuatu yang hendak disampaikan:

- Susun atur papan kekunci hanya muncul jika anda mengkonfigurasi lebih daripada satu susun atur atau kaedah input.
- Lencana kemas kini hanya muncul apabila ada kemas kini Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan semasa kamera web anda sedang digunakan, dengan gamma, contrast, dan saturation untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan semasa mikrofon itu dipasang.

## Klik sana sini

Hampir setiap widget melakukan sesuatu apabila diklik kiri, kanan, dan tengah, dan beberapa widget bertindak balas terhadap skrol. Inilah bahagian yang orang terlepas pandang: butang kanan dan tengah ialah tempat tersembunyinya banyak perkara yang bagus.

| Widget | Kiri | Kanan | Tengah / skrol |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baharu | — |
| Workspaces | Fokus workspace itu pada monitor ini | — | Skrol: workspace seterusnya/sebelumnya |
| Clock | Popup kalendar | Kitar format label | Tengah: pemilih zon masa |
| World clock | Panel jam dunia | Segar semula | Tengah: segar semula |
| Weather | Popup ramalan | Cuaca penuh sebagai pemberitahuan | Tengah: segar semula |
| Audio | Panel audio | Senyap | Tengah: panel · skrol: kelantangan |
| Microphone | Senyapkan mic | — | Tengah: panel audio · skrol: kelantangan input |
| Network | Panel rangkaian | — | — |
| Bluetooth | Panel Bluetooth | Togol radio | — |
| Display | Panel paparan | — | Skrol: kecerahan |
| Power | Panel kuasa | Togol peratusan bateri | — |
| Media | Main/jeda | Popup seni kulit | Tengah: seterusnya · skrol: sebelum/seterusnya |
| Agents | Panel ejen | Lancarkan ejen anda | Tengah: segar semula penggunaan |
| Tray | Layang untuk mendedahkan laci | Klik kanan pada chevron untuk mengurus | — |
| Omarchy update | Jalankan kemas kini | — | — |

Bukan semua dalam jadual itu ada pada bar atas anda secara tersedia. Widget media (apa yang sedang dimainkan sekarang, dengan trek dan artis yang menatal) dan widget mikrofon kedua-duanya terbina dalam tetapi dimatikan secara lalai. Tambahnya jika anda mahukannya, seperti yang diterangkan di bawah [menyusun semula bar](#rearranging-the-bar).

## Panel-panel

Mengklik ikon pada bar atas membuka panel, iaitu popup sebenar dengan pelungsur, senarai, dan navigasi papan kekunci dan bukannya petua alat. Setiap panel juga mempunyai hotkey, jadi anda tidak perlu menyasarkan glif 16 piksel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Togol panel ke-n dalam bahagian kanan |

Panel-panel bukan paparan bacaan sahaja. Di situlah anda benar-benar melakukan perkara itu:

- **Audio** mempunyai pelungsur kelantangan utama, pemilih peranti output, dan mixer bagi setiap aplikasi, jadi anda boleh memperlahankan tab pelayar yang satu itu tanpa menyentuh segala yang lain.
- **Network** mengimbas Wi-Fi, menunjukkan kekuatan isyarat, menyambung, dan membolehkan anda memilih penyedia DNS.
- **Bluetooth** menyenaraikan peranti anda dengan sambung/putus dan paras bateri. Memasangkan peranti baharu diterangkan di bawah [bunyi dan Bluetooth](#sound-and-bluetooth).
- **Power** menunjukkan cas, saiz, dan kesihatan bateri anda, serta berapa banyak bateri digunakan oleh tidur terakhir. Ia mencarta paras bateri 24 jam terakhir dan masa pada kuasa (layangkan tetikus pada satu jam untuk melihat apa yang digunakannya) berserta masa skrin hidup anda. Ia juga mengehadkan pengecasan untuk memelihara bateri (dengan tambah nilai sekali sahaja hingga 100% untuk masa anda mengembara), dan menukar profil kuasa (ia mengingati pilihan berasingan untuk bateri dan AC).
- **Display** menunjukkan satu paparan pada satu masa, dengan kecerahan, saiz teks, scale, resolution, dan refresh rate paparan itu. Dengan lebih daripada satu skrin, peta di bawah menunjukkan semuanya pada saiz relatif masing-masing: seret satu di sebelah yang lain untuk menyusunnya, klik kanan satu untuk memutarkannya, atau tukar seluruh persediaan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk maklumat lanjut.
- **Clock** membuka grid bulan dengan nombor minggu ISO dan langkah bulan.
- **World clock** menyimpan satu baris bagi setiap bandar, dengan cuacanya dan bagaimana perjalanan hari di sana. Carian mencari bandar kecil serta zon masa, jadi Fort Lauderdale ialah Fort Lauderdale dan bukannya New York. Jika baris di bahagian atas menamakan bandar yang salah, klik baris itu dan beritahu tempat anda berada. Pilih tempat pada zon masa lain dan jam sistem juga berpindah ke sana, yang amat berguna apabila anda mengembara. Layangkan tetikus pada bandar dan klik butang orang untuk memberitahu siapa yang tinggal di sana: nama biasa, atau pemegang GitHub `@` untuk membawa wajah mereka bersama.

Setiap panel menerima papan kekunci selain tetikus: anak panah bergerak, `Return` mengaktifkan, `Tab` melangkah ke panel bersebelahan, dan `Esc` menutup.

`Super + Ctrl + 1-9` mengira panel dari kiri ke kanan dalam bahagian kanan, melangkau dulang kerana ia tiada panel sendiri. Jadi nombor itu sepadan dengan ikon yang anda akan tudingkan.

### Tailscale dan Dropbox

Dua lagi widget muncul pada bar atas hanya selepas anda memasang perkhidmatan yang sepadan daripada _Install > Service_, dan kedua-duanya melakukan lebih daripada sekadar melaporkan status. Lihat [aplikasi & perkhidmatan komersial](22-commercial-apps-services.md) untuk perkhidmatan itu sendiri.

Panel **Tailscale** menyambung dan memutuskan tailnet anda (rangkaian peribadi yang dibuat oleh Tailscale daripada mesin anda), bertukar antara akaun, dan memilih exit node, iaitu mesin tempat trafik internet anda keluar (mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu).

Ia juga melayari mesin anda. Dengan satu mesin dipilih, `s` menghantar fail kepadanya melalui Taildrop, pemindahan fail Tailscale, yang merupakan cara terpantas untuk memindahkan fail ke telefon atau komputer riba lain anda. `c` menyalin IP mesin, `n` namanya, dan `d` nama DNS penuhnya. Ada juga butang hantar pada setiap baris mesin, jika anda lebih suka mengklik. Perkara yang sama dari terminal ialah `omarchy tailscale send <machine> [file...]`. Lihat [rangkaian](36-networking.md) untuk maklumat lanjut.

Panel **Dropbox** mengendalikan log masuk, menunjukkan berapa banyak storan yang telah anda gunakan, dan menyenaraikan fail yang baru diselaraskan.

Mengalih keluar salah satu perkhidmatan akan mengeluarkan widgetnya semula daripada bar atas.

## Bunyi dan Bluetooth

Dua panel merangkumi segala-galanya tentang apa yang anda dengar dan apa yang mendengar anda: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Kedua-duanya juga dibuka daripada ikon masing-masing dalam bar atas.

### Menyambung fon kepala, pembesar suara, tetikus, dan papan kekunci Bluetooth

1. Letakkan peranti dalam mod berpasangan. Biasanya dengan menekan lama butang kuasa atau Bluetooth peranti itu sehingga lampu berkelip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Ia mengimbas sebaik sahaja dibuka. Jika Bluetooth dimatikan, hidupkannya dalam panel dahulu.
3. Cari peranti di bawah _AVAILABLE_ dan tekan _Pair_.

Itu sahaja. Peranti itu naik ke _CONNECTED_, dan mulai saat itu ia menyambung semula dengan sendiri apabila dihidupkan berdekatan. Ia kekal dalam panel di bawah _PAIRED_ semasa ia jauh, tempat anda boleh _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk bermula semula.

Jika bunyi terus keluar dari komputer riba selepas fon kepala disambungkan, pilih fon kepala sebagai output dalam panel Audio.

### Memilih tempat bunyi keluar dan masuk

Panel Audio mempunyai tiga bahagian:

- _OUTPUT_ mempunyai kelantangan, dan setiap tempat bunyi boleh pergi: pembesar suara komputer riba, fon kepala, monitor melalui HDMI, pembesar suara Bluetooth. Klik satu untuk menghantar semuanya ke situ, termasuk apa yang sudah dimainkan.
- _INPUT_ melakukan perkara yang sama untuk mikrofon.
- _SOURCES_ menyenaraikan setiap aplikasi yang sedang mengeluarkan bunyi sekarang dengan kelantangan sendiri, jadi anda boleh memperlahankan satu tab pelayar atau permainan tanpa menyentuh yang lain. Ia hanya muncul semasa ada sesuatu yang dimainkan.

Pada papan kekunci, kekunci kelantangan dan senyap melakukan apa yang anda jangkakan, dan `Alt` dengan kelantangan naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output seterusnya, yang merupakan cara pantas untuk bertukar antara pembesar suara dan fon kepala. Kekunci senyap mikrofon menyenyapkan mic.

### Dari terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Sama ada Bluetooth dihidupkan, dan apa yang disambungkan |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, diingati merentasi but semula |
| `omarchy bluetooth scan` | Cari peranti berdekatan |
| `omarchy bluetooth pair "AirPods Pro"` | Pasangkan, percayai, dan sambung peranti, mengikut nama atau alamat |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sama seperti butang pada panel |
| `omarchy audio output switch` | Lompat ke output seterusnya |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Kelantangan, atau `+1` dan `-1` untuk langkah halus |
| `omarchy audio input mute` | Senyapkan atau nyahsenyapkan mikrofon |

Jika bunyi atau Bluetooth berhenti berfungsi sama sekali, lihat [penyelesaian masalah](50-troubleshooting.md).

## Penunjuk

Kelompok kecil di tengah ialah widget penunjuk. Ini glif status untuk mod yang telah anda hidupkan: jangan ganggu, lampu malam, [peringatan](13-reminders.md) yang beratur, rakaman skrin yang aktif, dan kekal berjaga, serta amaran merah semasa sudo tanpa kata laluan atau [log masuk tanpa kata laluan](49-security.md#passwordless-login) dihidupkan. Ia menyala apabila mod itu aktif dan sebaliknya tidak mengganggu. Layangkan tetikus di sebelahnya, tempat penunjuk tidak aktif akan berada, dan penunjuk itu pudar masuk dalam keadaan malap, jadi anda boleh mengklik satu untuk menghidupkannya tanpa mengetahui hotkey-nya. Mengklik penunjuk yang aktif mematikannya semula. Satu lagi berstatus sahaja: sesi jauh menyala merah semasa seseorang disambungkan ke mesin ini melalui gliff. Mod itu sendiri diterangkan dalam [togol](16-toggles-idle-screensaver.md).

Jika anda lebih suka penunjuk itu sentiasa kelihatan, tetapkan `alwaysShow` kepada `true` pada entri `omarchy.indicators` dalam [fail konfigurasi](#the-config-file). Dan jika anda hanya mengambil berat tentang sebilangannya, senaraikan yang anda mahu dalam `items`: `["Dnd", "Reminder", "NightLight"]`. Anda boleh mempunyai lebih daripada satu widget penunjuk, jadi bahagian yang berbeza boleh menunjukkan subset yang berbeza.

## Menyusun semula bar

Anda tidak perlu membuka fail konfigurasi untuk memindahkan sesuatu. Anda melakukannya dengan tetikus:

- **Pindahkan bar.** Pegang tompok kosong bar di sekitar tengah dan seretnya ke arah tepi skrin lain, dan bar itu berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan diri (bar menegak kembali kepada bentuk ikon sahaja yang padat). Klik dan tahan memulakan seretan yang sama.
- **Tukar latar belakangnya.** Klik kiri dua kali ruang kosong yang sama itu untuk mengitar latar belakang bar daripada jernih kepada berkaca kepada legap.
- **Pindahkan widget.** Seret mana-mana widget untuk menyusunnya semula atau lemparkannya ke bahagian lain. Widget lain akan menganjak untuk memberi ruang di tempat ia akan diletakkan.

Bahagian tengah bar ialah sebuah kotak: apa sahaja di dalamnya kekal di tengah sebagai satu kumpulan, dan widget di kedua-dua belahnya tergantung daripada tepinya. Semasa anda menyeret widget, kotak itu dipaparkan sebagai garis luar, atau garisan merentasi bar apabila ia kosong, dan anda boleh menjatuhkannya ke dalam atau di sebelahnya. Apabila jatuhan akan mendarat dalam kotak, kotak itu membesar untuk mengambil widget itu.

Widget yang anda mahu ada berdekatan tetapi tidak sentiasa kelihatan boleh masuk ke dalam laci dulang: seretnya ke atas dulang, dan laci terbuka untuk mengambilnya. Ia duduk di sana selepas ikon aplikasi, muncul setiap kali laci muncul, dan memastikan lacinya terbuka semasa panelnya dibuka. Seretnya semula keluar ke atas bar untuk meletakkannya semula.

Jika anda lebih suka memilih daripada menu, _Appearance > Menu Bar_ mempunyai kedudukan, dan _Bar Background_ memilih cara bar dilukis: _Opaque Bar_, _Glassy Bar_ (telus, dengan apa yang di belakangnya dikaburkan), atau _Clear Bar_.

Perkara yang sama mempunyai perintah, yang memang anda mahu untuk persediaan [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambah atau mengalih keluar widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang diketahui oleh shell berserta id-nya, dan kemudian:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Menyembunyikan bar

`Super + Shift + Space` menogol bar dimatikan dan dihidupkan semula. Panel dan hotkey terus berfungsi, anda hanya mendapat semula pikselnya. Ia juga ada dalam menu di bawah _Appearance > Menu Bar > Hide Bar_.

## Fail konfigurasi

Semuanya disimpan dalam `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Berikut ialah versi ringkasnya:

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

Setiap widget ialah satu entri dalam satu daripada lima tatasusunan layout, dan tetapannya duduk sebaris pada entri itu. Tiada fail tetapan berasingan dan tiada sub-objek `config`. `format`, `formatAlt` (apa yang ditukar oleh klik kanan), dan `verticalFormat` jam semuanya berada tepat di situ pada `{ "id": "omarchy.clock" }`.

`center` ialah kotak di tengah bar: segala-galanya di dalamnya ditengahkan pada skrin sebagai satu kumpulan. `centerBegin` dan `centerEnd` tergantung daripada kedua-dua belah kotak, begitulah jam kekal betul-betul di tengah walaupun cuaca dan lencana kemas kini datang dan pergi. Letak lebih daripada satu widget dalam `center` dan widget itu ditengahkan bersama-sama; biarkannya kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bar.

Satu peraturan yang wajar anda serapkan: **sebaik sahaja anda mempunyai `shell.json` anda sendiri, fail itulah yang dikira**. Sehingga anda menyesuaikan apa-apa, shell membaca fail lalai Omarchy. Sebaik sahaja anda menyeret widget, menjalankan `omarchy bar`, atau menyunting fail itu sendiri, fail itu milik anda. Omarchy tidak menggabungkan lalainya ke dalam fail anda, jadi widget lalai baharu dalam keluaran Omarchy akan datang tidak akan muncul pada bar anda secara automatik. `omarchy bar defaults` meletakkan layout asal semula bila-bila anda mahukan permulaan yang bersih.

Fail yang sama juga menyimpan pemasaan melahu anda pada peringkat atas, di luar kunci `bar`. Lihat [idle](16-toggles-idle-screensaver.md#idle).
