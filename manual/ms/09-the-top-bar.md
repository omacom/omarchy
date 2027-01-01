# Bar Atas

Jalur di sepanjang bahagian atas skrin anda ialah bar atas. Ia menunjukkan ruang kerja anda, jam, dan keadaan bunyi, rangkaian, bateri dan selebihnya, dan setiap ikon padanya membuka panel tempat anda menukar perkara-perkara itu. Ia satu-satunya bahagian desktop yang sentiasa berada pada skrin, jadi berbaloi untuk tahu apa yang dilakukan oleh semua glif kecil itu.

Bar atas ialah sebahagian daripada shell Omarchy, program tunggal yang turut melukis menu, pemberitahuan, popup kelantangan dan kecerahan, serta skrin kunci. Sebab itulah ia bertema sempurna dengan semua yang lain dan sebabnya panel terbuka serta-merta dan bukannya memulakan aplikasi baharu.

## Apa yang ada padanya secara lalai

Bar atas mempunyai tiga bahagian:

- **Kiri:** logo Omarchy (yang membuka menu Omarchy) dan penunjuk ruang kerja.
- **Tengah:** [penunjuk](#indicators) status, jam, Elsewhen (jam dunia), cuaca, dan lencana kemas kini Omarchy.
- **Kanan:** dulang sistem (ikon daripada aplikasi yang sedang berjalan), susun atur papan kekunci, agen, bluetooth, audio, rangkaian, paparan, dan kuasa. Apabila beberapa orang [berkongsi komputer](49-security.md#sharing-a-computer), ada ikon untuk bertukar antara mereka di hujungnya.

![Bahagian kiri bar atas: logo Omarchy dan nombor ruang kerja](images/top-bar-left.webp)
![Bahagian tengah bar atas: penunjuk status, jam, jam dunia, dan cuaca](images/top-bar-center.webp)

![Bahagian kanan bar atas: dulang, kemudian agen, bluetooth, audio, paparan, rangkaian, dan kuasa](images/top-bar-right.webp)

Beberapa daripadanya hanya muncul apabila mereka mempunyai sesuatu untuk disampaikan:

- Susun atur papan kekunci hanya muncul jika anda telah mengkonfigurasikan lebih daripada satu susun atur atau kaedah input.
- Lencana kemas kini hanya muncul apabila ada kemas kini Omarchy yang menunggu.
- Widget kamera muncul di sebelah kanan semasa kamera web anda sedang digunakan, dengan gamma, kontras, dan ketepuan untuk gambarnya.
- Widget Shure MV7+ muncul di sebelah kanan semasa mikrofon itu dipalamkan.

## Klik sana sini

Hampir setiap widget melakukan sesuatu pada klik kiri, kanan, dan tengah, dan beberapa daripadanya bertindak balas terhadap skrol. Inilah bahagian yang orang terlepas pandang: butang kanan dan tengah ialah tempat banyak perkara baik tersembunyi.

| Widget | Kiri | Kanan | Tengah / skrol |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baharu | — |
| Ruang kerja | Fokus ruang kerja itu pada monitor ini | — | Skrol: ruang kerja seterusnya/sebelumnya |
| Jam | Popup kalendar | Kitar format label | Tengah: pemilih zon waktu |
| Jam dunia | Panel jam dunia | Segar semula | Tengah: segar semula |
| Cuaca | Popup ramalan | Cuaca penuh sebagai pemberitahuan | Tengah: segar semula |
| Audio | Panel audio | Senyap | Tengah: panel · skrol: kelantangan |
| Mikrofon | Senyapkan mikrofon | — | Tengah: panel audio · skrol: kelantangan input |
| Rangkaian | Panel rangkaian | — | — |
| Bluetooth | Panel Bluetooth | Togol radio | — |
| Paparan | Panel paparan | — | Skrol: kecerahan |
| Kuasa | Panel kuasa | Togol peratusan bateri | — |
| Media | Main/jeda | Popup seni kulit | Tengah: seterusnya · skrol: sebelumnya/seterusnya |
| Agen | Panel Agen | Lancarkan agen anda | Tengah: segar semula penggunaan |
| Dulang | Letakkan kursor untuk mendedahkan laci | Klik kanan pada chevron untuk mengurus | — |
| Kemas kini Omarchy | Jalankan kemas kini | — | — |

Tidak semua dalam jadual itu ada pada bar atas anda sejak dari mula. Widget media (apa yang sedang dimainkan sekarang, dengan trek dan artis yang menatal) dan widget mikrofon kedua-duanya terbina dalam tetapi dimatikan secara lalai. Tambahkannya jika anda mahukannya, seperti yang diterangkan di bawah [menyusun semula bar](#rearranging-the-bar).

## Panel-panel

Mengklik ikon pada bar atas membuka panel, iaitu popup yang sebenar dengan peluncur, senarai, dan navigasi papan kekunci dan bukannya tooltip. Setiap satu juga mempunyai hotkey, jadi anda tidak perlu menyasar glif 16 piksel:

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
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Audio, Display, dan Power juga ada dalam menu Omarchy di bawah _Persediaan > Perkakasan_, dan Wi-Fi di bawah _Persediaan > Rangkaian_, masing-masing selagi ikonnya ada pada bar.

Panel-panel itu bukanlah paparan bacaan semata-mata. Di situlah anda benar-benar melakukan perkara itu:

- **Audio** mempunyai peluncur kelantangan utama, pemilih peranti output, dan pengadun bagi setiap aplikasi, jadi anda boleh memperlahankan tab pelayar yang satu itu tanpa menyentuh semua yang lain.
- **Network** mengimbas Wi-Fi, menunjukkan kekuatan isyarat, menyambung, dan membolehkan anda memilih penyedia DNS.
- **Bluetooth** menyenaraikan peranti anda dengan sambung/putuskan dan paras bateri. Memasangkan peranti baharu diterangkan di bawah [bunyi dan Bluetooth](#sound-and-bluetooth).
- **Power** menunjukkan cas, saiz, dan kesihatan bateri anda, dan berapa banyak bateri digunakan oleh tidur terakhir. Ia mencartakan 24 jam terakhir paras bateri dan masa menggunakan kuasa (letakkan kursor pada satu jam untuk melihat apa yang digunakannya) di samping masa skrin hidup anda. Ia juga mengehadkan pengecasan untuk menjaga bateri (dengan tambah nilai sekali sahaja hingga 100% untuk apabila anda mengembara), dan menukar profil kuasa (ia mengingati pilihan berasingan untuk bateri dan AC).
- **Display** menunjukkan satu paparan pada satu masa, dengan kecerahan, saiz teks, skala, resolusi, dan kadar segar semulanya. Dengan lebih daripada satu skrin, peta di bawah menunjukkan kesemuanya pada saiz relatifnya: seret satu di sebelah yang lain untuk menyusunnya, klik kanan satu untuk memutarkannya, atau tukar keseluruhan persediaan antara Extend dan Mirror. Lihat [monitor](34-monitors.md) untuk maklumat lanjut.
- **Clock** membuka grid bulan dengan nombor minggu ISO dan langkah bulan.
- **World clock** mengekalkan satu baris bagi setiap bandar, dengan cuacanya dan bagaimana perjalanan harinya. Carian menemui pekan dan juga zon waktu, jadi Fort Lauderdale ialah Fort Lauderdale dan bukan New York. Jika baris di bahagian atas menamakan bandar yang salah, kliknya dan beritahu di mana anda berada. Pilih tempat pada zon waktu lain dan jam sistem turut berpindah ke sana, yang berguna apabila anda mengembara. Letakkan kursor pada satu bandar dan klik butang orang untuk memberitahu siapa yang tinggal di sana: nama biasa, atau pemegang GitHub `@` untuk membawa wajah mereka bersama.

Setiap panel menerima papan kekunci serta tetikus: anak panah bergerak, `Return` mengaktifkan, `Tab` melangkah ke panel bersebelahan, dan `Esc` menutup.

`Super + Ctrl + 1-9` mengira panel dari kiri ke kanan dalam bahagian kanan, melangkau dulang kerana ia tidak mempunyai panelnya sendiri. Jadi nombor itu sepadan dengan ikon yang akan anda tuju.

### Tailscale dan Dropbox

Dua lagi widget muncul pada bar atas hanya apabila anda memasang perkhidmatan yang sepadan daripada _Pasang > Perkhidmatan_, dan kedua-duanya melakukan lebih daripada melaporkan status. Lihat [aplikasi & perkhidmatan komersial](22-commercial-apps-services.md) untuk perkhidmatan itu sendiri.

Panel **Tailscale** menyambung dan memutuskan tailnet anda (rangkaian peribadi yang Tailscale buat daripada mesin anda), bertukar antara akaun, dan memilih nod keluar, iaitu mesin yang dilalui trafik internet anda untuk keluar (mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu).

Ia juga melayari mesin anda. Dengan satu daripadanya dipilih, `s` menghantar fail kepadanya melalui Taildrop, pemindahan fail Tailscale, yang merupakan cara terpantas untuk memindahkan fail ke telefon atau komputer riba lain anda. `c` menyalin IP mesin itu, `n` namanya, dan `d` nama DNS penuhnya. Ada juga butang hantar pada setiap baris mesin, jika anda lebih suka mengklik. Perkara yang sama daripada terminal ialah `omarchy tailscale send <machine> [file...]`. Lihat [rangkaian](36-networking.md) untuk maklumat lanjut.

Panel **Dropbox** mengendalikan log masuk, menunjukkan berapa banyak storan yang telah anda gunakan, dan menyenaraikan fail yang baru disegerakkan.

Mengalih keluar mana-mana perkhidmatan akan mengeluarkan widgetnya semula daripada bar atas.

## Bunyi dan Bluetooth

Dua panel merangkumi semua tentang apa yang anda dengar dan apa yang mendengar anda: Audio pada `Super + Ctrl + A` dan Bluetooth pada `Super + Ctrl + B`. Kedua-duanya juga terbuka daripada ikonnya dalam bar atas.

### Menyambungkan fon kepala, pembesar suara, tetikus, dan papan kekunci Bluetooth

1. Letakkan peranti dalam mod berpasangan. Itu biasanya tekan lama pada butang kuasa atau Bluetoothnya sehingga lampu berkelip.
2. Buka panel Bluetooth dengan `Super + Ctrl + B`. Ia mengimbas sebaik sahaja dibuka. Jika Bluetooth dimatikan, hidupkannya dalam panel terlebih dahulu.
3. Cari peranti di bawah _AVAILABLE_ dan tekan _Pair_.

Itu sahaja. Peranti itu bergerak naik ke _CONNECTED_, dan mulai dari itu ia menyambung semula dengan sendiri apabila ia dihidupkan berdekatan. Ia kekal dalam panel di bawah _PAIRED_ semasa ia tiada, tempat anda boleh _Connect_ secara manual, _Disconnect_, atau _Forget_ untuk bermula semula.

Jika bunyi terus keluar daripada komputer riba selepas fon kepala disambungkan, pilihnya sebagai output dalam panel Audio.

### Memilih dari mana bunyi keluar dan masuk

Panel Audio mempunyai tiga bahagian:

- _OUTPUT_ mempunyai kelantangan, dan setiap tempat bunyi boleh pergi: pembesar suara komputer riba, fon kepala, monitor melalui HDMI, pembesar suara Bluetooth. Klik satu untuk menghantar semuanya ke sana, termasuk apa yang sedang dimainkan. AirPods dengan pembatalan hingar juga menunjukkan bateri dan tiga mod pendengarannya di sini: _Noiseless_ menyekat dunia luar, _Adaptive_ menyesuaikan diri dengannya, dan _Transparent_ membiarkannya masuk.
- _INPUT_ melakukan perkara yang sama untuk mikrofon.
- _SOURCES_ menyenaraikan setiap aplikasi yang sedang mengeluarkan bunyi sekarang dengan kelantangannya sendiri, jadi anda boleh memperlahankan satu tab pelayar atau permainan tanpa menyentuh yang lain. Ia hanya muncul semasa ada sesuatu sedang dimainkan.

Pada papan kekunci, kekunci kelantangan dan senyap melakukan apa yang anda jangkakan, dan `Alt` dengan kelantangan naik atau turun bergerak dalam langkah yang lebih halus. `Shift + Mute` melompat ke output seterusnya, yang merupakan cara pantas untuk bertukar antara pembesar suara dan fon kepala. Kekunci senyap mikrofon menyenyapkan mikrofon itu.

### Daripada terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Whether Bluetooth is on, and what's connected |
| `omarchy bluetooth on`, `off`, `toggle` | The Bluetooth radio, remembered across reboots |
| `omarchy bluetooth scan` | Look for nearby devices |
| `omarchy bluetooth pair "AirPods Pro"` | Pair, trust, and connect a device, by name or address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | The same as the panel's buttons |
| `omarchy audio output switch` | Jump to the next output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, or `+1` and `-1` for fine steps |
| `omarchy audio input mute` | Mute or unmute the microphone |

Jika bunyi atau Bluetooth berhenti berfungsi sama sekali, lihat [penyelesaian masalah](50-troubleshooting.md).

## Penunjuk

Kelompok kecil di tengah ialah widget penunjuk. Ini ialah glif status untuk mod yang telah anda hidupkan: jangan ganggu, lampu malam, [peringatan](13-reminders.md) yang beratur, rakaman skrin yang aktif, dan kekal berjaga, serta amaran, berwarna merah dalam kebanyakan tema, semasa sudo tanpa kata laluan atau [log masuk tanpa kata laluan](49-security.md#passwordless-login) dihidupkan. Ia menyala apabila mod itu aktif dan sebaliknya tidak mengganggu. Letakkan kursor betul-betul di sebelahnya, tempat yang tidak aktif akan berada, dan yang itu akan muncul pudar dengan malap, jadi anda boleh mengklik satu untuk menghidupkannya tanpa mengetahui hotkeynya. Mengklik yang aktif akan mematikannya semula. Satu lagi hanya status: sesi jauh menyala merah semasa seseorang disambungkan ke mesin ini melalui gliff. Mod itu sendiri diterangkan dalam [togol](16-toggles-idle-screensaver.md).

Semasa [Omarchy Dictation](15-text-extraction-dictation.md) sedang mendengar, mikrofon muncul dalam bar. Kliknya untuk menghentikan rakaman dan menampal teks.

Jika anda lebih suka ia sentiasa kelihatan, tetapkan `alwaysShow` kepada `true` pada entri `omarchy.indicators` dalam [fail konfigurasi](#the-config-file). Dan jika anda hanya mengambil berat tentang sebahagian daripadanya, senaraikan yang anda mahu dalam `items`: `["Dnd", "Reminder", "NightLight"]`. Anda boleh mempunyai lebih daripada satu widget penunjuk, jadi bahagian berbeza boleh menunjukkan subset yang berbeza.

## Menyusun semula bar

Anda tidak perlu membuka fail konfigurasi untuk mengalihkan sesuatu. Anda melakukannya dengan tetikus:

- **Alihkan bar.** Ambil kawasan kosong bar di sekitar tengah dan seretnya ke arah tepi skrin lain, dan bar itu berpindah ke sana. Kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan diri (bar menegak kembali kepada bentuk ikon sahaja yang padat). Klik dan tahan memulakan seretan yang sama.
- **Tukar latar belakangnya.** Klik kiri dua kali pada ruang kosong yang sama itu untuk mengitar latar belakang bar daripada jernih kepada berkaca kepada legap.
- **Alihkan widget.** Seret mana-mana widget untuk menyusunnya semula atau campakkannya ke bahagian lain. Widget lain akan menggelongsor membuka ruang untuk memberi tempat di mana ia akan mendarat.

Bahagian tengah bar ialah sebuah kotak: apa sahaja di dalamnya kekal berpusat sebagai satu kumpulan, dan widget di kedua-dua sisinya bergantung pada tepinya. Semasa anda menyeret widget, kotak itu muncul sebagai garis luar, atau garisan merentasi bar apabila ia kosong, dan anda boleh menjatuhkan ke dalamnya atau di sebelahnya. Apabila jatuhan akan mendarat dalam kotak, kotak itu membesar untuk menerima widget itu masuk.

Widget yang anda mahu ada di sekeliling tetapi tidak sentiasa dalam pandangan boleh masuk ke laci dulang: seretnya ke atas dulang, dan laci terbuka untuk menerimanya. Ia duduk di sana selepas ikon aplikasi, muncul setiap kali laci muncul, dan memastikan lacinya terbuka semasa panelnya terbuka. Seretnya kembali keluar ke bar untuk meletakkannya semula.

Jika anda lebih suka memilih daripada menu, _Penampilan > Bar Menu_ mempunyai kedudukan, dan _Latar Belakang_ memilih cara bar dilukis: _Legap_, _Berkaca_ (lut cahaya, dengan apa yang di belakangnya dikaburkan), atau _Jernih_.

Perkara yang sama mempunyai perintah, yang merupakan apa yang anda mahu untuk persediaan [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambah atau mengalih keluar widget sepenuhnya, gunakan perintah plugin. `omarchy plugin list` mencetak setiap widget yang shell tahu dengan idnya, dan kemudian:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Bar tugas atau bar menu

Tiga lagi widget terbina dalam dan dimatikan secara lalai, untuk bar yang berfungsi seperti bar pada komputer asal anda. Ia muncul pada bar di sepanjang atas atau bawah.

| Widget | Apa itu | Hidupkannya |
| --- | --- | --- |
| Window list | The workspace's windows by icon and title. Click one to focus it, or to minimize the one you're in; middle-click closes it | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menus for the app you're in and its windows, and one for the system when the Omarchy menu isn't on the bar | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | The Omarchy version and the memory that's free | `omarchy plugin enable omarchy.screen-title` |

Senarai tetingkap dan bar menu juga membawa kembali tetingkap yang diminimumkan. Tanpa kedua-duanya, dok yang dimatikan akan keluar semasa tetingkap diminimumkan.

Menu Omarchy boleh membawa perkataan di sebelah logonya, seperti Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu itu terbuka di tengah skrin. Untuk membukanya bersebelahan dengan butangnya, seperti menu mula lakukan:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Menyembunyikan bar

`Super + Shift + Space` menogol bar mati dan hidup semula. Panel dan hotkey terus berfungsi, anda hanya mendapat kembali piksel itu. Ia juga ada dalam menu di bawah _Penampilan > Bar Menu > Sembunyikan_.

## Fail konfigurasi

Semuanya disimpan dalam `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Ini versi yang dipangkas:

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

Setiap widget ialah satu entri dalam satu daripada lima tatasusunan susun atur, dan tetapannya terletak sebaris pada entri itu. Tiada fail tetapan berasingan dan tiada sub-objek `config`. `format`, `formatAlt` (apa yang klik kanan kitarkan kepadanya), dan `verticalFormat` jam semuanya berada betul-betul di sana pada `{ "id": "omarchy.clock" }`.

`center` ialah kotak di tengah bar: semua di dalamnya berpusat pada skrin sebagai satu kumpulan. `centerBegin` dan `centerEnd` bergantung pada kedua-dua sisi kotak, yang merupakan cara jam kekal betul-betul di tengah walaupun cuaca dan lencana kemas kini datang dan pergi. Letakkan lebih daripada satu widget dalam `center` dan ia berpusat bersama; biarkannya kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bar.

Satu peraturan yang berbaloi dihayati: **sebaik sahaja anda mempunyai `shell.json` anda sendiri, itulah yang dikira**. Sehingga anda menyesuaikan apa-apa, shell membaca fail lalai Omarchy. Sebaik sahaja anda menyeret widget, menjalankan `omarchy bar`, atau mengedit fail itu sendiri, anda memilikinya. Omarchy tidak menggabungkan lalainya ke dalam fail anda, jadi widget lalai baharu dalam keluaran Omarchy akan datang tidak akan muncul pada bar anda secara automatik. `omarchy bar defaults` meletakkan semula susun atur yang dihantar setiap kali anda mahukan permulaan yang bersih.

Fail yang sama juga menyimpan masa melahu anda pada aras atas, di luar kunci `bar`. Lihat [melahu](16-toggles-idle-screensaver.md#idle).
