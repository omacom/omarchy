# Aplikasi Desktop

Ini ialah aplikasi grafik yang disertakan dengan Omarchy, untuk perkara yang anda lebih suka tidak buat dalam terminal. Kebanyakan bermula dari menu Omarchy (`Super + Space`, kemudian taip nama), dan yang anda akan guna setiap hari ada kekunci pintasnya sendiri. Pelayar ada [babnya sendiri](18-browsers.md), begitu juga [aplikasi web](19-web-apps.md) dan [aplikasi terminal](29-tuis.md).

## Fail dan cakera

### Files

Files (Folio) ialah pengurus fail grafik. `Super + Shift + F` membukanya, dan `Super + Shift + Alt + F` membukanya dalam direktori tempat terminal anda berada, yang menjimatkan banyak klik. `Ctrl + L` membolehkan anda menaip laluan, dan menekan `Space` pada mana-mana fail mempratontonnya pada saiz penuh tanpa membukanya.

![Files menunjukkan folder Pictures dalam lajur dengan pratonton dan butiran imej yang dipilih](images/guis-folio.webp)

Cucuk batang USB atau kad SD dan ia akan dilekapkan secara automatik, jadi ia terus muncul dalam bar sisi. Untuk apa-apa yang lebih rumit — memformat pemacu, memeriksa kesihatan SMART, mencipta partition — lancarkan _Disks_ dari menu Omarchy (`Super + Space`). SMART ialah laporan kesihatan pemacu itu sendiri.

Pemacu yang disulitkan akan meminta kata laluannya apabila dicucuk. Untuk membuatkannya terbuka sendiri:

1. Tambahkan keyfile padanya dengan `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Cari UUID partition yang disulitkan dengan `lsblk -dno UUID /dev/sdX1`.
3. Letakkan keyfile di `~/.config/omarchy/drive-keys/<UUID>`, boleh dibaca oleh anda sahaja (`chmod 600`).

Jika keyfile itu tiada atau ditolak, anda akan diminta kata laluan seperti biasa.

Klik dua kali mengikut lalai yang masuk akal: gambar, video, dan muzik dibuka dalam Omaview, PDF dalam Document Viewer, Markdown dalam Omawrite, dan teks biasa dalam editor anda, Plain melainkan anda memilih yang lain di bawah _Setup > Defaults > Editor_.

#### Komputer lain, perkongsian rangkaian, dan telefon

Mesin pada rangkaian [Tailscale](36-networking.md#tailscale) anda muncul sendiri dalam bar sisi Files, dan dibuka melalui SFTP. Itulah cara paling mudah untuk mencapai komputer anda sendiri.

Perkongsian Windows atau NAS memerlukan satu perintah dalam terminal dahulu. Omarchy disertakan dengan apa yang diperlukan untuk melekapkannya, tetapi Files tiada butang untuk itu:

```
gio mount smb://nas.local/photos
```

Ia meminta nama pengguna dan kata laluan jika perkongsian itu memerlukannya. Perkongsian itu kemudian muncul sebagai folder di bawah `/run/user/$UID/gvfs/`, yang boleh anda buka dalam Files dengan menekan `Ctrl + L` dan menaip laluan itu, dan pin dengan `Ctrl + P` supaya ia hanya satu klik pada kali seterusnya. NFS berfungsi dengan cara yang sama dengan `nfs://server/path`. `gio mount -u smb://nas.local/photos` memutuskan sambungannya.

Telefon Android berfungsi dengan cara yang sama melalui kabel USB. Tetapkan telefon kepada _File transfer_ apabila ia bertanya untuk apa kabel itu, kemudian jalankan `gio mount -li` untuk melihat alamatnya (ia bermula dengan `mtp://`), lekapkan alamat itu dengan `gio mount`, dan storannya muncul dalam folder yang sama.

iPhone tidak disokong melalui kabel. Gunakan [LocalSend](#localsend) sebaliknya, yang berfungsi dengan mana-mana telefon pada Wi-Fi yang sama dan tidak memerlukan kabel langsung.

#### Membuka fail dalam aplikasi lain

Untuk membuka satu fail dalam sesuatu selain lalai, klik kanan padanya dalam Files (atau tekan `Alt + Enter`) dan pilih untuk membukanya dengan aplikasi lain.

Pelayar, terminal, dan editor anda dipilih di bawah _Setup > Defaults_ dalam menu Omarchy, dan setiap aplikasi mengikut pilihan itu.

Untuk sebarang jenis fail lain, anda menukar lalai dari terminal. Katakan anda mahu PDF dibuka dalam Chrome dan bukannya Document Viewer:

1. Tanya jenis failnya: `xdg-mime query filetype ~/Documents/report.pdf` menjawab `application/pdf`.
2. Cari nama aplikasi: `ls /usr/share/applications ~/.local/share/applications` menyenaraikan setiap aplikasi sebagai fail `.desktop`, dan Chrome ialah `google-chrome.desktop`.
3. Gabungkan kedua-duanya: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` menunjukkan apa yang ditetapkan sekarang.

### Disktree

Apabila pemacu menjadi penuh dan anda tidak tahu apa yang memakannya, lancarkan [Disktree](https://github.com/tobi/disktree) dari menu Omarchy (`Super + Space`). Ia menunjukkan treemap grafik bagi direktori rumah anda. Blok yang lebih besar mengambil lebih banyak ruang; masuk ke direktori dengan papan kekunci atau tetikus, tandakan apa yang patut dibuang, dan semak pilihan anda sebelum mengalih keluar apa-apa. Jalankan `disktree --disk` untuk mengimbas keseluruhan cakera.

## Penulisan dan pejabat

### Plain

[Plain](https://github.com/omacom/plain) ialah editor teks Omarchy sendiri yang amat ringkas untuk fail konfigurasi, dengan kekunci biasa seperti `Ctrl + S`, `Ctrl + Z`, dan `Ctrl + F`. Ia ialah editor lalai pada pemasangan baharu, jadi ialah yang membuka fail konfigurasi dan teks melainkan anda memilih yang lain di bawah _Setup > Defaults > Editor_.

![Plain menyunting fail konfigurasi Lua dengan senarai fail dalam bar sisi](images/guis-plain.webp)

Anda memulakan Plain dengan `Super + Shift + N`, atau sebagai _Text Editor_ melalui menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ialah aplikasi penulisan Markdown Omarchy sendiri yang amat ringkas. Tiada vault, tiada plugin, hanya anda dan kata-kata.

Anda memulakan Omawrite dengan `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ialah aplikasi pengambilan nota percuma dan sangat boleh diperluas yang menggunakan fail Markdown ringkas untuk storan.

Obsidian percuma untuk semua tujuan, termasuk kegunaan peribadi, komersial, dan bukan keuntungan. Ia juga menawarkan [tambahan komersial untuk penyegerakan](https://obsidian.md/sync) dengan aplikasi mudah alih pada iOS dan Android (lihat [harga](https://obsidian.md/pricing)).

Anda memulakan Obsidian dengan `Super + Shift + O`. Untuk membuatnya mengikut tema Omarchy anda, pilih tema Omarchy melalui _Appearance > Themes_ di dalam aplikasi.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ialah pakej pejabat lengkap dengan pemproses kata, hamparan, persembahan, aplikasi lukisan, dan banyak lagi. Ia serasi dengan fail daripada Microsoft Office, jadi ini cara yang hebat untuk dapat membuka dokumen Word tersebut.

Anda memulakan LibreOffice melalui menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ialah aplikasi persembahan Omarchy sendiri. Dek anda ialah satu fail Markdown dengan imej dan videonya di sebelahnya: tulis setiap slaid di bawah pratonton langsung, seret slaid mengikut susunan, kemudian bentangkan secara skrin penuh atau eksport ke PDF dan PowerPoint. Ia malah mengambil tema Omarchy anda.

![Hype menyunting slaid, dengan lakaran kecil slaid di sebelah kiri dan Markdown slaid di bawah pratonton](images/guis-hype.webp)

Anda memulakan Hype melalui menu Omarchy (`Super + Space`). Tekan `?` di dalamnya untuk melihat setiap kekunci pintas.

### Signed

[Signed](https://github.com/omacom/signed) ialah cara Omarchy sendiri untuk menandatangani PDF dan mengisinya. Letakkan tandatangan anda yang disimpan, teks, dan tarikh hari ini di mana-mana pada halaman, kemudian simpan salinan yang ditandatangani di sebelah yang asal. Lihat [Mengisi PDF](21-filling-out-pdfs.md) untuk caranya.

![Signed dengan perjanjian sewa yang diisi dengan tarikh dan tandatangan](images/guis-signed.webp)

Anda memulakan Signed melalui menu Omarchy (`Super + Space`), atau buka PDF dengannya dari pengurus fail.

## Gambar, video dan muzik

### Omaview

[Omaview](https://github.com/omacom/omaview) ialah penunjuk gambar dan pemain media Omarchy sendiri: satu tetingkap untuk foto, video, dan muzik anda. Buka foto dan kekunci anak panah melangkah melalui foldernya yang lain, `N` dan `P` melakukannya untuk apa-apa sahaja, dan `Ctrl + M` menunjukkan keseluruhan folder sebagai grid. Ia juga menunjukkan foto HEIC, AVIF, dan JPEG XL, dan menyambung semula dari tempat anda berhenti dalam apa-apa yang panjang.

![Omaview menunjukkan folder gambar sebagai grid lakaran kecil](images/guis-omaview.webp)

Tekan `F` untuk skrin penuh, `E` untuk menyunting gambar dalam Omasnap atau memangkas video dalam Omacut, `Ctrl + P` untuk mencetak gambar, dan `Delete` untuk mengalihkan fail ke Trash (`Ctrl + Z` membawanya kembali). Tekan `?` di dalamnya untuk melihat setiap kekunci pintas.

Anda memulakan Omaview sebagai _Media Viewer_ melalui menu Omarchy (`Super + Space`), atau hanya klik dua kali gambar, video, atau lagu dalam pengurus fail.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ialah pemangkas video Omarchy sendiri. Apabila anda hanya perlu memotong permulaan dan penghujung klip, ia jauh lebih baik daripada melancarkan editor video penuh.

Anda memulakan Omacut melalui menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ialah perakam webcam Omarchy sendiri. Pilih kamera dan mikrofon anda sekali, kemudian tekan `Space` untuk merakam, dan sekali lagi untuk menjeda dan menyambung semula rakaman yang sama. Ia sentiasa merakam pada resolusi tertinggi kamera anda, dengan meter mikrofon langsung supaya anda boleh memeriksa tahap anda sebelum bermula.

Hentikan rakaman dan ia terus dibuka dalam editor terbina dalam. Klik dua kali klip untuk membahagikannya, seret pemegang untuk memangkas setiap bahagian, dan buang bahagian yang anda tidak mahu. Kemudian simpan sebagai MP4. Rakaman asal anda disimpan sehingga anda membuangnya, jadi anda sentiasa boleh kembali dan memotongnya secara berbeza.

Anda memulakan Monologue melalui menu Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) ialah alat penyuntingan imej asas yang hebat untuk memangkas, mengubah saiz, dan manipulasi asas lain. Jangan mengharapkan alternatif Photoshop. Tetapi ia masih ada Magic Wand dan lapisan!

Anda memulakan Pinta melalui menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) membuat gambar, klip video, dan lagu pada mesin anda sendiri dengan [model tempatan](32-ai.md#local-models) Omarchy. Huraikan gambar dan lihat ia muncul, kemudian ubahnya dengan menyatakan apa yang patut berubah.

![Fantasi menunjukkan imej yang dijana dengan hasil terdahulu di bahagian tepi](images/guis-fantasi.webp)

Anda memulakan Fantasi melalui menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) memainkan muzik tanpa henti dalam genre yang anda pilih, dibuat pada mesin anda sendiri oleh model muzik tempatan.

![Flowtunes memainkan lagu lo-fi dengan bentuk gelombang dan kawalan main balik](images/guis-flowtunes.webp)

Anda memulakan Flowtunes melalui menu Omarchy (`Super + Space`).

## Perkongsian dan pemesejan

### LocalSend

[LocalSend](https://localsend.org/) membolehkan anda menghantar fail ke peranti lain pada rangkaian yang sama yang menjalankan aplikasi itu, seperti AirDrop Apple. Ia merentas platform, jadi anda boleh menghantar fail ke dan dari Windows, macOS, Android, iOS, dan tentu sekali Linux.

Anda boleh membuka menu Share pada `Super + Ctrl + S` atau di bawah _Trigger > Share_ dalam menu Omarchy. Ia memberi anda empat pilihan:

- **Clipboard** menghantar apa sahaja yang anda telah salin sebagai fail teks. Hebat untuk memasukkan pautan atau coretan ke telefon anda tanpa menghantar e-mel kepada diri sendiri.
- **File** membuka pemilih fail di mana anda boleh memilih beberapa sekali gus.
- **Folder** menghantar keseluruhan direktori.
- **Receive** membuka LocalSend sebenar supaya peranti lain boleh menghantar sesuatu kepada anda.

Perkara yang sama berfungsi dari terminal dengan `omarchy share clipboard`, `omarchy share file [path]`, dan `omarchy share folder [path]`. Tinggalkan laluan dan anda mendapat pemilih.

Anda juga boleh menghantar terus dari pengurus fail: klik kanan mana-mana pilihan dalam Files dan kongsi dengan LocalSend.

Firewall Omarchy ditutup secara lalai kecuali untuk port LocalSend, jadi ini berfungsi terus pada pemasangan baharu. Lihat [keselamatan](49-security.md).

### Signal

[Signal](https://signal.org/) ialah perintis pemesejan yang disulitkan hujung ke hujung, dan pilihan komunikasi yang hebat untuk sesiapa yang lebih suka tidak melalui salah satu konglomerat teknologi besar.

Anda memulakan Signal dengan `Super + Shift + G`. Ia bukan sebahagian daripada pemasangan asas, jadi kali pertama anda menekan itu, Omarchy akan menawarkan untuk memasangnya untuk anda (ia juga berada di bawah _Install > Service_ dalam menu Omarchy).

## Utiliti dan permainan

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ialah kalkulator Omarchy sendiri, yang dibuka dalam tetingkap terapung.

Anda memulakan Omacalc dengan `Super + Shift + Q` (atau kekunci kalkulator, jika papan kekunci anda mempunyainya).

### Aether

[Aether](https://github.com/bjarneo/aether) ialah aplikasi tema yang boleh mengekstrak warna daripada imej latar belakang dan mengubahnya menjadi tema yang lengkap dan padu. Ia ialah cara paling mudah untuk [membuat tema anda sendiri](43-making-your-own-theme.md).

Anda memulakan Aether melalui menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, dalam menu Omarchy (`Super + Space`), ialah tempat permainan kecil Omarchy berada. Setiap satu ialah satu halaman web yang mengikut tema anda:

![Pelancar Game Vibes dengan Cards dipilih dan lebih banyak permainan di sebelah kanan](images/guis-game-vibes.webp)

- **Checkmate** ialah permainan catur 3D menentang rakan atau lawan terbina dalam.
- **Cards** ialah solitaire Klondike.
- **Death Wish** ialah platformer tepat piksel dengan sepuluh bilik penuh pancang dan gergaji.
- **Neon Swarm** ialah penembak arked.

Game Vibes dibuka secara skrin penuh: `Super + F` menjadikannya tetingkap, dan `Super + W` menutupnya.

| Kekunci | Fungsi |
| --- | --- |
| Anak panah dan `Return` | Pilih permainan |
| `Esc` dari skrin tajuk permainan, atau `Q` semasa ia dijeda | Kembali ke senarai |
| `N` dalam senarai | Mulakan permainan baharu dengan [agent](32-ai.md) anda |
| `V` pada permainan | Bukanya dengan sembang agent di sebelahnya dan terus mengerjakannya secara langsung |

Permainan yang anda buat dengan agent juga muncul di sini: pilih _Make something cool > Game_ dalam panel agents dan huraikan satu, atau namakan permainan yang sudah ada dalam Game Vibes untuk terus mengerjakannya. Agent menyalinnya ke dalam `~/Games/vibes`, di mana ia milik anda untuk diubah, dan membukanya apabila selesai. Anda boleh membuat salinan itu sendiri dengan `omarchy games vibes copy <game>`.

Permainan yang dikongsi orang lain dipasang seperti tema: pilih _Install > Gaming > Game Vibes_ dan tampal alamat gitnya, atau jalankan `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ mengeluarkannya semula, dan _Update > Game Vibes Games_ mengambil versi baharu. Permainan menggunakan salinan three.js yang disertakan dengan Omarchy, jadi ia boleh dimainkan tanpa sambungan.
