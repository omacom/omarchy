# Bar Atas

Jalur di sepanjang bahagian atas skrin anda ialah bar Omarchy. Ia bukan bar status yang dipasang kemudian tetapi sebahagian daripada shell Omarchy, proses Quickshell tunggal yang berjalan lama yang juga melukis menu, pemberitahuan, popup OSD, dan skrin kunci. Sebab itu temanya sepadan dengan sempurna dengan segala-galanya yang lain dan sebab itu panel dibuka serta-merta dan bukannya melancarkan aplikasi baharu.

Ia juga satu-satunya bahagian desktop yang sentiasa berada di skrin, jadi berbaloi untuk mengetahui apa fungsi semua glif kecil itu.

## Apa yang ada padanya secara lalai

Bar ini mempunyai tiga bahagian. Di sebelah kiri terletak logo Omarchy (pelancar menu) dan penunjuk ruang kerja. Di tengah anda mendapat penunjuk status, jam, Elsewhen (jam dunia), cuaca, dan lencana kemas kini Omarchy. Di sebelah kanan: dulang sistem, susun atur papan kekunci (apabila lebih daripada satu susun atur atau kaedah input dikonfigurasi), ejen, bluetooth, audio, rangkaian, paparan, dan kuasa.

Beberapa daripadanya hanya muncul apabila mereka mempunyai sesuatu untuk diberitahu. Susun atur papan kekunci hanya muncul jika anda telah mengkonfigurasi lebih daripada satu susun atur atau kaedah input. Lencana kemas kini hanya muncul apabila ada kemas kini Omarchy yang sedang menunggu. Dua lagi widget terletak di sebelah kanan dan hanya muncul apabila berkenaan: widget kamera semasa kamera web anda sedang digunakan, dengan gamma, kontras, dan ketepuan untuk gambarnya, dan widget Shure MV7+ semasa mikrofon itu dipalamkan.

## Mengklik di sekitar bar

Hampir setiap widget melakukan sesuatu apabila diklik kiri, kanan, dan tengah, dan beberapa widget bertindak balas terhadap skrol. Ini bahagian yang orang terlepas pandang — butang kanan dan tengah ialah tempat banyak benda bagus tersembunyi.

| Widget | Kiri | Kanan | Tengah / skrol |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal baharu | — |
| Ruang Kerja | Fokuskan ruang kerja itu pada monitor ini | — | Skrol: ruang kerja berikutnya/sebelumnya |
| Jam | Popup kalendar | Kitar format label | Tengah: pemilih zon masa |
| Jam dunia | Panel jam dunia | Segar semula | Tengah: segar semula |
| Cuaca | Popup ramalan | Cuaca penuh sebagai pemberitahuan | Tengah: segar semula |
| Audio | Panel audio | Senyap | Tengah: panel · skrol: volum |
| Mikrofon | Senyapkan mikrofon | — | Tengah: panel audio · skrol: volum input |
| Rangkaian | Panel rangkaian | — | — |
| Bluetooth | Panel Bluetooth | Togol radio | — |
| Paparan | Panel paparan | — | Skrol: kecerahan |
| Kuasa | Panel kuasa | Togol peratusan bateri | — |
| Media | Main/jeda | Popup seni kulit | Tengah: berikutnya · skrol: sebelumnya/berikutnya |
| Ejen | Panel ejen | Lancarkan ejen anda | Tengah: segar semula penggunaan |
| Dulang | Hover untuk mendedahkan laci | Klik kanan pada chevron untuk mengurus | — |
| Kemas kini Omarchy | Jalankan kemas kini | — | — |

Tidak semua yang ada dalam jadual itu berada pada bar anda dari awal. Widget media (MPRIS yang sedang dimainkan, dengan trek dan artis yang berskrol) dan widget mikrofon kedua-duanya terbina dalam tetapi dimatikan secara lalai — tambahkannya jika anda mahukannya, seperti yang diterangkan di bawah.

## Panel-panel

Mengklik ikon bar akan membuka panel, iaitu popup sebenar dengan peluncur, senarai, dan navigasi papan kekunci dan bukannya tooltip. Setiap panel juga mempunyai hotkey, jadi anda tidak perlu menyasarkan glif 16 piksel:

| Hotkey | Panel |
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

Panel-panel ini bukan paparan bacaan sahaja. Di sinilah anda benar-benar melakukan sesuatu:

- **Audio** mempunyai peluncur volum utama, pemilih peranti output, dan pengadun mengikut aplikasi, jadi anda boleh memperlahankan tab pelayar yang satu itu tanpa menyentuh semua yang lain.
- **Rangkaian** mengimbas Wi-Fi, menunjukkan kekuatan isyarat, menyambung, dan membolehkan anda memilih penyedia DNS.
- **Bluetooth** menyenaraikan peranti anda dengan sambung/putus sambungan dan tahap bateri.
- **Kuasa** menunjukkan cas, saiz, dan kesihatan bateri anda, mencartakan tahap bateri dan masa menggunakan kuasa bagi 24 jam terakhir (hover sesuatu jam untuk melihat apa yang digunakannya) di samping masa skrin hidup anda, menunjukkan berapa banyak bateri yang digunakan oleh tidur terakhir, mengehadkan pengecasan untuk memelihara bateri (dengan tambah nilai sekali sahaja hingga 100% untuk ketika anda melancong), dan menukar profil kuasa (ia mengingati pilihan berasingan untuk bateri dan AC).
- **Paparan** menunjukkan satu paparan pada satu masa, dengan kecerahan, saiz teks, skala, resolusi, dan kadar segar semulanya. Dengan lebih daripada satu skrin, peta di bawah menunjukkan kesemuanya pada saiz relatif mereka: seret satu di sebelah yang lain untuk menyusunnya, klik kanan satu untuk memutarkannya, atau tukar keseluruhan persediaan antara Extend dan Mirror. Lihat [monitor](33-monitors.md) untuk kisah yang lebih mendalam.
- **Jam** membuka grid bulan dengan nombor minggu ISO dan langkah bulan.
- **Jam dunia** mengekalkan satu baris bagi setiap bandar, dengan cuacanya dan bagaimana perjalanan harinya. Carian mencari pekan dan juga zon masa, jadi Fort Lauderdale ialah Fort Lauderdale dan bukan New York. Jika baris di bahagian atas menamakan bandar yang salah, klik baris itu dan beritahu di mana anda berada; pilih tempat pada zon masa lain dan jam sistem juga bergerak ke sana, yang berguna apabila anda melancong. Hover sesuatu bandar dan klik butang orang untuk memberitahu siapa yang tinggal di sana — nama biasa, atau pemegang GitHub `@` untuk membawa wajah mereka bersama.

Setiap panel menerima papan kekunci dan juga tetikus: anak panah bergerak, Return mengaktifkan, Tab melangkah ke panel berjiran, dan Escape menutup.

`Super + Ctrl + 1-9` mengira panel dari kiri ke kanan dalam bahagian kanan, melangkau dulang kerana ia tidak mempunyai panelnya sendiri. Jadi nombor itu sepadan dengan ikon yang anda akan tuding.

### Tailscale dan Dropbox

Dua lagi widget muncul pada bar hanya apabila anda memasang perkhidmatan yang sepadan daripada **Pasang → Perkhidmatan**, dan kedua-duanya berbaloi diketahui kerana mereka melakukan lebih daripada sekadar melaporkan status.

Panel **Tailscale** menyambung dan memutuskan tailnet, bertukar antara akaun, dan memilih nod keluar (mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu). Ia juga melayari mesin anda — dan dengan satu mesin dipilih, `s` menghantar fail kepadanya melalui Taildrop, iaitu cara terpantas untuk memindahkan fail ke telefon atau komputer riba lain anda. `c` menyalin IP mesin itu, `n` namanya, dan `d` nama DNS penuhnya. Terdapat juga butang hantar pada setiap baris mesin, jika anda lebih suka mengklik. Perkara yang sama daripada terminal ialah `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** mengendalikan log masuk, menunjukkan berapa banyak storan yang telah anda gunakan, dan menyenaraikan fail yang baru disegerakkan.

Mengalih keluar mana-mana perkhidmatan akan mengeluarkan widgetnya semula daripada bar.

## Penunjuk

Kelompok kecil di tengah ialah widget penunjuk. Ini ialah glif status untuk mod yang telah anda hidupkan: jangan ganggu, cahaya malam, [peringatan](09-reminders.md) yang beratur, rakaman skrin yang aktif, dan kekal berjaga, serta amaran merah semasa sudo tanpa kata laluan atau [log masuk tanpa kata laluan](48-security.md#passwordless-login) dihidupkan. Mereka menyala apabila mod itu aktif dan sebaliknya tidak mengganggu — hover betul-betul di sebelah mereka, di tempat yang tidak aktif itu akan berada, untuk mengintip mereka. Mengklik penunjuk menogol mod itu. Satu lagi ialah status sahaja: sesi jauh menyala merah semasa seseorang disambungkan ke mesin ini melalui gliff.

Jika anda lebih suka mereka sentiasa kelihatan, tetapkan `alwaysShow` kepada `true` pada widget itu. Dan jika anda hanya mengambil berat tentang sebahagian daripadanya, senaraikan yang anda mahu dalam `items`: `["Dnd", "Reminder", "NightLight"]`. Anda boleh mempunyai lebih daripada satu widget penunjuk, jadi bahagian yang berbeza boleh menunjukkan subset yang berbeza.

## Menyusun semula bar

Bar ini mengkonfigurasi dirinya sendiri. Anda tidak perlu membuka fail konfigurasi untuk mengalihkan benda.

Pegang tompok kosong bar di sekitar tengah dan seretnya ke arah tepi skrin lain, dan bar bergerak ke sana — kiri, kanan, atas, atau bawah semuanya berfungsi, dan setiap widget menyesuaikan diri (bar menegak kembali kepada bentuk padat ikon sahaja). Klik dan tahan memulakan seretan yang sama. Klik kiri dua kali pada ruang kosong yang sama itu untuk mengitar latar belakang bar daripada jernih kepada berkaca kepada legap. Dan seret mana-mana widget untuk menyusunnya semula atau mencampakkannya ke bahagian lain; widget lain akan menggelongsor renggang untuk memberi ruang di tempat ia akan mendarat.

Bahagian tengah bar ialah kotak: apa sahaja yang ada di dalamnya kekal berpusat sebagai satu kumpulan, dan widget di kedua-dua sisinya tergantung pada tepinya. Semasa anda menyeret widget, kotak itu ditunjukkan sebagai garis luar, atau garisan merentasi bar apabila ia kosong, dan anda boleh menjatuhkan ke dalamnya atau di sebelahnya. Apabila jatuhan akan mendarat dalam kotak, kotak itu membesar untuk menerima widget itu.

Widget yang anda mahu ada di sekitar tetapi tidak sentiasa dalam pandangan boleh masuk ke laci dulang: seretnya ke atas dulang, dan laci terbuka untuk menerimanya. Ia duduk di sana selepas ikon aplikasi, muncul setiap kali laci muncul, dan memastikan lacinya terbuka semasa panelnya dibuka. Seretnya semula keluar ke atas bar untuk meletakkannya kembali.

Jika anda lebih suka memilih daripada menu, **Penampilan → Bar Menu** mempunyai kedudukan, dan **Latar Belakang Bar** memilih cara bar dilukis: **Bar Legap**, **Bar Berkaca** (lut sinar, dengan apa yang ada di belakangnya dikaburkan), atau **Bar Jernih**.

Perkara yang sama mempunyai perintah, iaitu apa yang anda mahu untuk persediaan [dotfiles](31-dotfiles.md):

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

## Menyembunyikan bar

`Super + Shift + Space` menogol bar dimatikan dan dihidupkan semula tanpa membunuh shell — panel dan hotkey terus berfungsi, anda hanya mendapat semula piksel itu. Ia juga ada dalam menu di bawah **Penampilan → Bar Menu → Sembunyikan Bar**.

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

Setiap widget ialah satu entri dalam salah satu daripada lima tatasusunan susun atur, dan tetapannya terletak sebaris pada entri itu — tiada fail tetapan berasingan dan tiada sub-objek `config`. `format`, `formatAlt` (apa yang dikitar oleh klik kanan), dan `verticalFormat` jam semuanya terletak betul-betul di sana pada `{ "id": "omarchy.clock" }`.

`center` ialah kotak di tengah bar: semua yang ada di dalamnya dipusatkan pada skrin sebagai satu kumpulan. `centerBegin` dan `centerEnd` tergantung pada kedua-dua sisi kotak, iaitu cara jam kekal betul-betul di tengah walaupun cuaca dan lencana kemas kini datang dan pergi. Letakkan lebih daripada satu widget dalam `center` dan mereka dipusatkan bersama; biarkannya kosong dan `centerBegin` dan `centerEnd` bertemu di tengah bar.

Satu peraturan yang berbaloi dihayati: **sebaik sahaja anda mempunyai `shell.json` anda sendiri, ia adalah kanonik**. Sehingga anda menyesuaikan apa-apa, shell membaca fail lalai Omarchy. Sebaik sahaja anda menyeret widget, menjalankan `omarchy bar`, atau mengedit fail itu sendiri, anda memilikinya — tiada gabungan mendalam, jadi widget lalai baharu dalam keluaran Omarchy akan datang tidak akan muncul pada bar anda secara automatik. `omarchy bar defaults` meletakkan semula susun atur yang disertakan setiap kali anda mahukan permulaan yang bersih.

Fail yang sama juga menyimpan pemasaan melahu anda pada aras atas, di luar kunci `bar`: `idle.screensaver` dan `idle.lock`, kedua-duanya dalam saat sejak anda melahu. Jadi penyelamat skrin lalai bermula pada 150 saat dan kunci pada 300.
