# Bar Atas

Jalur di sepanjang bahagian atas skrin anda ialah bar Omarchy. Ia bukan bar status yang dipasang kemudian tetapi sebahagian daripada shell Omarchy, proses Quickshell tunggal yang berjalan lama yang turut melukis menu, pemberitahuan, popup OSD, dan skrin kunci. Sebab itulah ia bertema sempurna dengan segala-galanya dan sebab panel dibuka serta-merta dan bukannya melancarkan aplikasi baharu.

Ia juga satu-satunya bahagian desktop yang sentiasa berada pada skrin, jadi berbaloi untuk mengetahui apa yang dilakukan oleh semua glif kecil itu.

## Apa yang ada padanya secara lalai

Bar ini mempunyai tiga bahagian. Di sebelah kiri terletak logo Omarchy (pelancar menu) dan penunjuk ruang kerja. Di tengah anda mendapat penunjuk status, jam, Elsewhen (jam dunia), cuaca, dan lencana kemas kini Omarchy. Di sebelah kanan: dulang sistem, susun atur papan kekunci (apabila lebih daripada satu susun atur atau kaedah input dikonfigurasikan), ejen, bluetooth, rangkaian, audio, paparan, dan kuasa.

Beberapa daripadanya hanya muncul apabila mereka mempunyai sesuatu untuk diberitahu. Susun atur papan kekunci hanya muncul jika anda telah mengkonfigurasikan lebih daripada satu susun atur atau kaedah input. Lencana kemas kini hanya muncul apabila ada kemas kini Omarchy yang menunggu.

## Mengklik di sekeliling

Hampir setiap widget melakukan sesuatu pada klik kiri, kanan, dan tengah, dan beberapa daripadanya bertindak balas terhadap skrol. Ini bahagian yang orang terlepas pandang — butang kanan dan tengah ialah tempat banyak benda bagus tersembunyi.

| Widget | Kiri | Kanan | Tengah / skrol |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baharu | — |
| Ruang kerja | Fokus ruang kerja itu pada monitor ini | — | Skrol: ruang kerja berikutnya/sebelumnya |
| Jam | Popup kalendar | Kitar format label | Tengah: pemilih zon waktu |
| Jam dunia | Panel jam dunia | Segar semula | Tengah: segar semula |
| Cuaca | Popup ramalan | Cuaca penuh sebagai pemberitahuan | Tengah: segar semula |
| Audio | Panel audio | Bisukan | Tengah: panel · skrol: kelantangan |
| Mikrofon | Bisukan mikrofon | — | Tengah: panel audio · skrol: kelantangan input |
| Rangkaian | Panel rangkaian | — | — |
| Bluetooth | Panel Bluetooth | Togol radio | — |
| Paparan | Panel paparan | — | Skrol: kecerahan |
| Kuasa | Panel kuasa | Togol peratusan bateri | — |
| Media | Main/jeda | Popup kulit album | Tengah: berikutnya · skrol: sebelumnya/berikutnya |
| Ejen | Panel ejen | Lancarkan ejen anda | Tengah: segar semula penggunaan |
| Dulang | Layang untuk dedahkan laci | Klik kanan pada chevron untuk mengurus | — |
| Kemas kini Omarchy | Jalankan kemas kini | — | — |

Tidak semua yang ada dalam jadual itu berada pada bar anda sejak awal. Widget media (MPRIS yang sedang dimainkan, dengan trek dan artis yang menatal) dan widget mikrofon kedua-duanya terbina dalam tetapi dimatikan secara lalai — tambahkannya jika anda mahukannya, seperti yang diterangkan di bawah.

## Panel-panel

Mengklik ikon bar membuka panel, iaitu popup yang sebenar dengan peluncur, senarai, dan navigasi papan kekunci dan bukannya tooltip. Setiap satu juga mempunyai kekunci pintas, jadi anda tidak perlu menyasarkan glif 16 piksel:

| Kekunci pintas | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rangkaian |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Paparan |
| `Super + Ctrl + P` | Kuasa |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Jam dunia |
| `Super + Ctrl + X` | Ejen |
| `Super + Ctrl + 1-9` | Togol panel ke-n dalam bahagian kanan |

Panel-panel ini bukan sekadar paparan bacaan. Di situlah anda benar-benar melakukan sesuatu:

- **Audio** mempunyai peluncur kelantangan utama, pemilih peranti output, dan pengadun per aplikasi, jadi anda boleh memperlahankan satu tab pelayar itu tanpa menyentuh yang lain.
- **Network** mengimbas Wi-Fi, menunjukkan kekuatan isyarat, menyambung, dan membenarkan anda memilih penyedia DNS.
- **Bluetooth** menyenaraikan peranti anda dengan sambung/putus dan paras bateri.
- **Power** menunjukkan statistik bateri, mencarta paras bateri dan masa menggunakan kuasa dalam 24 jam terakhir (layang pada satu jam untuk melihat apa yang digunakannya) bersama-sama masa skrin menyala anda, mengehadkan pengecasan untuk memelihara bateri, menukar profil kuasa (ia mengingati pilihan berasingan untuk bateri dan AC), dan mencetak sedikit maklumat sistem.
- **Display** membawa peluncur kecerahan, saiz teks, prates lalai penskalaan monitor, dan — apabila anda mempunyai lebih daripada satu skrin — kawalan per monitor. Lihat [monitor](33-monitors.md) untuk cerita yang lebih mendalam.
- **Clock** membuka grid bulan dengan nombor minggu ISO dan langkah bulan.
- **World clock** mengekalkan satu baris bagi setiap bandar, dengan cuacanya dan bagaimana perjalanan harinya. Carian menemui pekan serta zon waktu, jadi Fort Lauderdale ialah Fort Lauderdale dan bukan New York. Jika baris di bahagian atas menamakan bandar yang salah, klik padanya dan beritahu di mana anda berada; pilih tempat di zon waktu lain dan jam sistem turut berpindah ke sana, yang berguna apabila anda melancong. Layang pada sebuah bandar dan klik butang orang untuk memberitahu siapa yang tinggal di sana — nama biasa, atau pemegang GitHub `@` untuk membawa wajah mereka bersama.

Setiap panel menerima papan kekunci serta tetikus: anak panah bergerak, Return mengaktifkan, Tab melangkah ke panel berjiran, dan Escape menutup.

`Super + Ctrl + 1-9` mengira panel dari kiri ke kanan dalam bahagian kanan, melangkau dulang kerana ia tidak mempunyai panelnya sendiri. Jadi nombor itu sepadan dengan ikon yang akan anda tuju.

### Tailscale dan Dropbox

Dua lagi widget muncul pada bar hanya sebaik sahaja anda memasang perkhidmatan yang sepadan daripada **Install → Service**, dan kedua-duanya berbaloi untuk diketahui kerana ia melakukan lebih daripada melaporkan status.

Panel **Tailscale** menyambung dan memutuskan tailnet, bertukar antara akaun, dan memilih nod keluar (mesin anda sendiri dan rantau Mullvad kedua-duanya muncul dalam senarai itu). Ia juga melayari mesin anda — dan dengan satu mesin dipilih, `s` menghantar fail kepadanya melalui Taildrop, iaitu cara terpantas untuk memindahkan fail ke telefon atau laptop lain anda. `c` menyalin IP mesin itu, `n` namanya, dan `d` nama DNS penuhnya. Terdapat juga butang hantar pada setiap baris mesin, jika anda lebih suka mengklik. Perkara yang sama daripada terminal ialah `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** mengendalikan log masuk, menunjukkan berapa banyak storan yang telah anda gunakan, dan menyenaraikan fail yang baru disegerakkan.

Mengalih keluar mana-mana perkhidmatan membawa widgetnya kembali keluar dari bar.

## Penunjuk

Kelompok kecil di tengah ialah widget penunjuk. Ini ialah glif status untuk mod yang telah anda hidupkan: jangan ganggu, lampu malam, [reminder](09-reminders.md) yang beratur, rakaman skrin yang aktif, dan kekal terjaga, ditambah amaran semasa sudo tanpa kata laluan dihidupkan atau seseorang disambungkan ke sesi jauh. Ia menyala apabila mod aktif dan sebaliknya tidak mengganggu — layang betul-betul di sebelahnya, di tempat yang tidak aktif itu akan berada, untuk mengintipnya. Mengklik penunjuk menogol mod itu. Satu lagi hanya status: sesi jauh menyala merah semasa seseorang disambungkan ke mesin ini melalui gliff.

Jika anda lebih suka ia sentiasa kelihatan, tetapkan `alwaysShow` kepada `true` pada widget itu. Dan jika anda hanya mengambil berat tentang sebahagian daripadanya, senaraikan yang anda mahu dalam `items`: `["Dnd", "Reminder", "NightLight"]`. Anda boleh mempunyai lebih daripada satu widget penunjuk, jadi bahagian yang berbeza boleh menunjukkan subset yang berbeza.

## Menyusun semula bar

Bar ini mengkonfigurasi dirinya sendiri. Anda tidak perlu membuka fail konfigurasi untuk memindahkan sesuatu.

Pegang tompok kosong pada bar di sekitar tengah dan seret ke arah tepi skrin lain, dan bar berpindah ke sana — kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan diri (bar menegak kembali kepada bentuk padat ikon sahaja). Klik-dan-tahan memulakan seretan yang sama. Klik kiri dua kali pada ruang kosong yang sama itu untuk mengitar latar belakang bar daripada jernih kepada berkaca kepada legap. Dan seret mana-mana widget untuk menyusun semulanya atau mencampakkannya ke bahagian lain; widget lain menggelongsor berjauhan untuk memberi ruang di tempat ia akan mendarat.

Bahagian tengah bar ialah sebuah kotak: apa sahaja di dalamnya kekal berpusat sebagai satu kumpulan, dan widget di kedua-dua belahnya tergantung dari tepinya. Semasa anda menyeret widget, kotak itu muncul sebagai garis luar, atau garisan merentasi bar apabila ia kosong, dan anda boleh menjatuhkannya ke dalamnya atau di sebelahnya. Apabila jatuhan akan mendarat dalam kotak, kotak itu membesar untuk menerima widget tersebut.

Widget yang anda mahu ada berdekatan tetapi tidak sentiasa kelihatan boleh masuk ke dalam laci dulang: seret ia ke dulang, dan laci terbuka untuk menerimanya. Ia duduk di sana selepas ikon aplikasi, muncul setiap kali laci muncul, dan memastikan lacinya terbuka semasa panelnya dibuka. Seret ia kembali keluar ke bar untuk meletakkannya semula.

Jika anda lebih suka memilih daripada menu, **Appearance → Menu Bar** mempunyai kedudukan, dan **Bar Background** memilih cara bar dilukis: **Opaque Bar**, **Glassy Bar** (lutsinar, dengan apa yang ada di belakangnya dikaburkan), atau **Clear Bar**.

Perkara yang sama mempunyai arahan, iaitu apa yang anda mahu untuk persediaan [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Untuk menambah atau mengalih keluar widget sepenuhnya, gunakan arahan plugin. `omarchy plugin list` mencetak setiap widget yang diketahui oleh shell bersama idnya, dan kemudian:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Menyembunyikan bar

`Super + Shift + Space` menogol bar mati dan hidup semula tanpa membunuh shell — panel dan kekunci pintas terus berfungsi, anda hanya mendapatkan kembali piksel tersebut. Ia juga ada dalam menu di bawah **Appearance → Menu Bar → Hide Bar**.

## Fail konfigurasi

Semuanya disimpan dalam `~/.config/omarchy/shell.json`, di bawah kunci `bar`. Berikut ialah versi yang dipangkas:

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

Setiap widget ialah satu entri dalam salah satu daripada lima tatasusunan susun atur, dan tetapannya duduk sebaris pada entri itu — tiada fail tetapan berasingan dan tiada sub-objek `config`. `format`, `formatAlt` (apa yang dikitar oleh klik kanan), dan `verticalFormat` jam semuanya berada betul-betul di sana pada `{ "id": "omarchy.clock" }`.

`center` ialah kotak di tengah bar: segala-galanya di dalamnya berpusat pada skrin sebagai satu kumpulan. `centerBegin` dan `centerEnd` tergantung di kedua-dua belah kotak, iaitu cara jam kekal betul-betul di tengah walaupun cuaca dan lencana kemas kini datang dan pergi. Letakkan lebih daripada satu widget dalam `center` dan mereka berpusat bersama; biarkan ia kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bar.

Satu peraturan yang berbaloi untuk dihayati: **sebaik sahaja anda mempunyai `shell.json` anda sendiri, ia adalah kanonik**. Sehingga anda menyesuaikan apa-apa, shell membaca fail lalai Omarchy. Sebaik sahaja anda menyeret widget, menjalankan `omarchy bar`, atau mengedit fail itu sendiri, anda memilikinya — tiada cantuman mendalam, jadi widget lalai baharu dalam keluaran Omarchy akan datang tidak akan muncul pada bar anda secara automatik. `omarchy bar defaults` meletakkan semula susun atur yang dihantar setiap kali anda mahukan permulaan yang bersih.

Fail yang sama juga menyimpan pemasaan melahu anda pada peringkat atas, di luar kunci `bar`: `idle.screensaver` dan `idle.lock`, kedua-duanya dalam saat sejak anda melahu. Jadi penyelamat skrin lalai bermula pada 150 saat dan kunci pada 300.
