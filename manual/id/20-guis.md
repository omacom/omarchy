# Aplikasi Desktop

Ini adalah aplikasi grafis yang disertakan dengan Omarchy, untuk hal-hal yang lebih ingin Anda lakukan di luar terminal. Sebagian besar dimulai dari menu Omarchy (`Super + Space`, lalu ketik namanya), dan aplikasi yang akan Anda gunakan setiap hari memiliki pintasannya sendiri. Browser memiliki [bab tersendiri](18-browsers.md), begitu juga [aplikasi web](19-web-apps.md) dan [aplikasi terminal](29-tuis.md).

## Berkas dan disk

### Files

Files (Folio) adalah pengelola berkas grafis. `Super + Shift + F` membukanya, dan `Super + Shift + Alt + F` membukanya di direktori tempat terminal Anda berada saat ini, yang menghemat banyak klik. `Ctrl + L` memungkinkan Anda mengetik jalur, dan menekan `Space` pada berkas apa pun akan mempratinjaunya dalam ukuran penuh tanpa membukanya.

![Files menampilkan folder Pictures dalam kolom dengan pratinjau dan detail gambar yang dipilih](images/guis-folio.webp)

Colokkan stik USB atau kartu SD dan perangkat itu akan terpasang secara otomatis, jadi langsung muncul di bilah sisi. Untuk hal yang lebih rumit — memformat drive, memeriksa kesehatan SMART, membuat partisi — jalankan _Disks_ dari menu Omarchy (`Super + Space`). SMART adalah laporan kesehatan dari drive itu sendiri.

Drive terenkripsi meminta kata sandinya saat dicolokkan. Agar drive bisa terbuka sendiri:

1. Tambahkan keyfile ke drive itu dengan `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Temukan UUID dari partisi terenkripsi dengan `lsblk -dno UUID /dev/sdX1`.
3. Letakkan keyfile di `~/.config/omarchy/drive-keys/<UUID>`, hanya bisa dibaca oleh Anda (`chmod 600`).

Jika keyfile itu hilang atau ditolak, Anda akan diminta memasukkan kata sandi seperti biasa.

Klik dua kali mengikuti pengaturan bawaan yang masuk akal: gambar, video, dan musik terbuka di Omaview, PDF di Document Viewer, Markdown di Omawrite, dan teks biasa di editor Anda, Plain kecuali Anda memilih yang lain di _Setup > Defaults > Editor_.

#### Komputer lain, berbagi jaringan, dan ponsel

Mesin di jaringan [Tailscale](36-networking.md#tailscale) Anda muncul sendiri di bilah sisi Files, dan terbuka melalui SFTP. Itu cara termudah untuk menjangkau komputer Anda sendiri.

Berbagi Windows atau NAS perlu satu perintah di terminal terlebih dahulu. Omarchy menyertakan apa yang dibutuhkan untuk memasangnya, tetapi Files tidak memiliki tombol untuk itu:

```
gio mount smb://nas.local/photos
```

Perintah itu meminta nama pengguna dan kata sandi jika berbagi tersebut menginginkannya. Berbagi itu kemudian muncul sebagai folder di `/run/user/$UID/gvfs/`, yang dapat Anda buka di Files dengan menekan `Ctrl + L` dan mengetik jalur tersebut, dan sematkan dengan `Ctrl + P` agar cukup satu klik lain kali. NFS bekerja dengan cara yang sama dengan `nfs://server/path`. `gio mount -u smb://nas.local/photos` memutus sambungannya.

Ponsel Android bekerja dengan cara yang sama melalui kabel USB. Atur ponsel ke _File transfer_ saat ponsel menanyakan untuk apa kabel tersebut, lalu jalankan `gio mount -li` untuk melihat alamatnya (diawali dengan `mtp://`), pasang alamat itu dengan `gio mount`, dan penyimpanannya muncul di folder yang sama.

iPhone tidak didukung melalui kabel. Gunakan [LocalSend](#localsend) sebagai gantinya, yang bekerja dengan ponsel apa pun di Wi-Fi yang sama dan sama sekali tidak memerlukan kabel.

#### Membuka berkas di aplikasi yang berbeda

Untuk membuka satu berkas di aplikasi selain aplikasi bawaan, klik kanan berkas itu di Files (atau tekan `Alt + Enter`) dan pilih untuk membukanya dengan aplikasi lain.

Browser, terminal, dan editor Anda dipilih di _Setup > Defaults_ di menu Omarchy, dan setiap aplikasi mengikuti pilihan tersebut.

Untuk jenis berkas lain apa pun, Anda mengubah aplikasi bawaannya dari terminal. Misalnya Anda ingin PDF terbuka di Chrome, bukan di Document Viewer:

1. Tanyakan jenis berkasnya: `xdg-mime query filetype ~/Documents/report.pdf` menjawab `application/pdf`.
2. Temukan nama aplikasinya: `ls /usr/share/applications ~/.local/share/applications` mencantumkan setiap aplikasi sebagai berkas `.desktop`, dan berkas milik Chrome adalah `google-chrome.desktop`.
3. Gabungkan keduanya: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` menunjukkan apa yang diatur saat ini.

### Disktree

Saat drive penuh dan Anda tidak tahu apa yang menghabiskannya, jalankan [Disktree](https://github.com/tobi/disktree) dari menu Omarchy (`Super + Space`). Aplikasi ini menunjukkan treemap grafis dari direktori home Anda. Blok yang lebih besar memakan lebih banyak ruang; telusuri direktori dengan keyboard atau mouse, tandai apa yang harus dihapus, dan tinjau pilihan Anda sebelum menghapus apa pun. Jalankan `disktree --disk` untuk memindai seluruh disk.

## Menulis dan perkantoran

### Plain

[Plain](https://github.com/omacom/plain) adalah editor teks Omarchy sendiri yang sangat sederhana untuk berkas konfigurasi, dengan tombol biasa seperti `Ctrl + S`, `Ctrl + Z`, dan `Ctrl + F`. Ini adalah editor bawaan pada instalasi baru, jadi inilah yang membuka berkas konfigurasi dan teks kecuali Anda memilih yang lain di _Setup > Defaults > Editor_.

![Plain mengedit berkas konfigurasi Lua dengan daftar berkas di bilah sisi](images/guis-plain.webp)

Anda memulai Plain dengan `Super + Shift + N`, atau sebagai _Text Editor_ melalui menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) adalah aplikasi penulisan Markdown Omarchy sendiri yang sangat sederhana. Tanpa vault, tanpa plugin, hanya Anda dan kata-kata Anda.

Anda memulai Omawrite dengan `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) adalah aplikasi pencatatan gratis dan sangat dapat diperluas yang menggunakan berkas Markdown sederhana untuk penyimpanan.

Obsidian gratis untuk semua keperluan, termasuk penggunaan pribadi, komersial, dan nirlaba. Aplikasi ini juga menawarkan [add-on komersial untuk sinkronisasi](https://obsidian.md/sync) dengan aplikasi seluler di iOS dan Android (lihat [harga](https://obsidian.md/pricing)).

Anda memulai Obsidian dengan `Super + Shift + O`. Agar aplikasi mengikuti tema Omarchy Anda, pilih tema Omarchy melalui _Appearance > Themes_ di dalam aplikasi.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) adalah paket perkantoran lengkap dengan pengolah kata, spreadsheet, presentasi, aplikasi menggambar, dan banyak lagi. Aplikasi ini kompatibel dengan berkas dari Microsoft Office, jadi ini adalah cara yang bagus untuk dapat membuka dokumen Word tersebut.

Anda memulai LibreOffice melalui menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) adalah aplikasi presentasi Omarchy sendiri. Deck Anda adalah satu berkas Markdown dengan gambar dan videonya di sampingnya: tulis setiap slide di bawah pratinjau langsung, seret slide ke urutan yang diinginkan, lalu presentasikan dalam layar penuh atau ekspor ke PDF dan PowerPoint. Aplikasi ini bahkan mengikuti tema Omarchy Anda.

![Hype mengedit sebuah slide, dengan thumbnail slide di sebelah kiri dan Markdown slide di bawah pratinjau](images/guis-hype.webp)

Anda memulai Hype melalui menu Omarchy (`Super + Space`). Tekan `?` di dalamnya untuk melihat setiap pintasan.

### Signed

[Signed](https://github.com/omacom/signed) adalah cara Omarchy sendiri untuk menandatangani PDF dan mengisinya. Letakkan tanda tangan tersimpan, teks, dan tanggal hari ini di mana saja pada halaman, lalu simpan salinan bertanda tangan di samping aslinya. Lihat [Mengisi PDF](21-filling-out-pdfs.md) untuk caranya.

![Signed dengan perjanjian sewa yang diisi dengan tanggal dan tanda tangan](images/guis-signed.webp)

Anda memulai Signed melalui menu Omarchy (`Super + Space`), atau membuka PDF dengannya dari pengelola berkas.

## Gambar, video, dan musik

### Omaview

[Omaview](https://github.com/omacom/omaview) adalah penampil gambar dan pemutar media Omarchy sendiri: satu jendela untuk foto, video, dan musik Anda. Buka sebuah foto dan tombol panah melangkah melalui isi foldernya, `N` dan `P` melakukan hal yang sama untuk apa pun, dan `Ctrl + M` menampilkan seluruh folder sebagai kisi. Aplikasi ini juga menampilkan foto HEIC, AVIF, dan JPEG XL, dan melanjutkan dari tempat Anda berhenti pada apa pun yang panjang.

![Omaview menampilkan folder gambar sebagai kisi thumbnail](images/guis-omaview.webp)

Tekan `F` untuk layar penuh, `E` untuk mengedit gambar di Omasnap atau memangkas video di Omacut, `Ctrl + P` untuk mencetak gambar, dan `Delete` untuk memindahkan berkas ke Trash (`Ctrl + Z` mengembalikannya). Tekan `?` di dalamnya untuk melihat setiap pintasan.

Anda memulai Omaview sebagai _Media Viewer_ melalui menu Omarchy (`Super + Space`), atau cukup klik dua kali gambar, video, atau lagu di pengelola berkas.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) adalah pemangkas video Omarchy sendiri. Saat yang Anda butuhkan hanyalah memotong awal dan akhir klip, aplikasi ini lebih unggul daripada menyalakan editor video lengkap.

Anda memulai Omacut melalui menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) adalah perekam webcam Omarchy sendiri. Pilih kamera dan mikrofon Anda sekali, lalu tekan `Space` untuk merekam, dan lagi untuk menjeda dan melanjutkan pengambilan yang sama. Aplikasi ini selalu merekam pada resolusi tertinggi kamera Anda, dengan meter mikrofon langsung agar Anda dapat memeriksa level Anda sebelum mulai.

Hentikan pengambilan dan hasilnya langsung terbuka di editor bawaan. Klik dua kali klip untuk membaginya, seret handle untuk memangkas setiap bagian, dan hapus bagian yang tidak Anda inginkan. Lalu simpan sebagai MP4. Rekaman asli Anda disimpan sampai Anda membuangnya, jadi Anda selalu bisa kembali dan memotongnya secara berbeda.

Anda memulai Monologue melalui menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) membuat gambar, klip video, dan lagu di mesin Anda sendiri dengan [model lokal](32-ai.md#local-models) Omarchy. Jelaskan sebuah gambar dan saksikan gambar itu muncul, lalu ubah dengan mengatakan apa yang harus berubah.

![Fantasi menampilkan gambar yang dihasilkan dengan hasil sebelumnya di sisi bawah](images/guis-fantasi.webp)

Anda memulai Fantasi melalui menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) memutar musik tanpa henti dalam genre yang Anda pilih, dibuat di mesin Anda sendiri oleh model musik lokal.

![Flowtunes memutar lagu lo-fi dengan waveform dan kontrol pemutaran](images/guis-flowtunes.webp)

Anda memulai Flowtunes melalui menu Omarchy (`Super + Space`).

## Berbagi dan berkirim pesan

### LocalSend

[LocalSend](https://localsend.org/) memungkinkan Anda mengirim berkas ke perangkat lain di jaringan yang sama yang menjalankan aplikasi tersebut, seperti AirDrop dari Apple. Namun aplikasi ini lintas platform, jadi Anda dapat mengirim berkas ke dan dari Windows, macOS, Android, iOS, dan tentu saja Linux.

Anda dapat membuka menu Share pada `Super + Ctrl + S` atau di _Trigger > Share_ di menu Omarchy. Menu itu memberi Anda empat pilihan:

- **Clipboard** mengirim apa pun yang telah Anda salin sebagai berkas teks. Sangat bagus untuk mengirim tautan atau potongan teks ke ponsel Anda tanpa harus mengirim email ke diri sendiri.
- **File** membuka pemilih berkas tempat Anda dapat memilih beberapa sekaligus.
- **Folder** mengirim seluruh direktori.
- **Receive** membuka LocalSend yang sesungguhnya agar perangkat lain dapat mengirim sesuatu kepada Anda.

Hal yang sama bekerja dari terminal dengan `omarchy share clipboard`, `omarchy share file [path]`, dan `omarchy share folder [path]`. Hilangkan jalurnya dan Anda akan mendapatkan pemilih berkas.

Anda juga dapat mengirim langsung dari pengelola berkas: klik kanan pilihan apa pun di Files dan bagikan dengan LocalSend.

Firewall Omarchy tertutup secara bawaan kecuali untuk port LocalSend, jadi ini langsung bekerja pada instalasi baru. Lihat [keamanan](49-security.md).

### Signal

[Signal](https://signal.org/) adalah pelopor perpesanan terenkripsi end-to-end, dan pilihan komunikasi yang bagus bagi siapa pun yang lebih memilih untuk tidak melalui salah satu konglomerat teknologi besar.

Anda memulai Signal dengan `Super + Shift + G`. Aplikasi ini bukan bagian dari instalasi dasar, jadi pertama kali Anda menekan pintasan itu, Omarchy akan menawarkan untuk menginstalnya untuk Anda (aplikasi ini juga ada di _Install > Service_ di menu Omarchy).

## Utilitas dan permainan

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) adalah kalkulator Omarchy sendiri, yang terbuka di jendela melayang.

Anda memulai Omacalc dengan `Super + Shift + Q` (atau tombol kalkulator, jika keyboard Anda memilikinya).

### Aether

[Aether](https://github.com/bjarneo/aether) adalah aplikasi tema yang dapat mengekstrak warna dari gambar latar dan mengubahnya menjadi tema yang lengkap dan padu. Ini adalah cara termudah untuk [membuat tema Anda sendiri](43-making-your-own-theme.md).

Anda memulai Aether melalui menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, di menu Omarchy (`Super + Space`), adalah tempat permainan kecil Omarchy berada. Masing-masing adalah satu halaman web yang mengikuti tema Anda:

![Peluncur Game Vibes dengan Cards dipilih dan lebih banyak permainan di sebelah kanan](images/guis-game-vibes.webp)

- **Checkmate** adalah permainan catur 3D melawan teman atau lawan bawaan.
- **Cards** adalah solitaire Klondike.
- **Death Wish** adalah platformer pixel-precise berisi sepuluh ruangan penuh paku dan gergaji.
- **Neon Swarm** adalah shooter arcade.

Game Vibes terbuka dalam layar penuh: `Super + F` menjadikannya jendela, dan `Super + W` menutupnya.

| Key | Function |
| --- | --- |
| Arrows and `Return` | Pick a game |
| `Esc` from a game's title screen, or `Q` while it's paused | Come back to the list |
| `N` in the list | Start a new game with your [agent](32-ai.md) |
| `T` in the list | Switch the launcher's theme: Cracktro, Synthwave, Arcade, or Terminal |
| `V` on a game | Open it with the agent chat beside it and keep working on it live |

Permainan yang Anda buat dengan agent juga muncul di sini: pilih _Vibe Studios > Game_ di panel agents dan jelaskan satu permainan, atau sebutkan permainan yang sudah ada di Game Vibes untuk terus mengerjakannya. Agent menyalinnya ke `~/Games/vibes`, tempat permainan itu menjadi milik Anda untuk diubah, dan membukanya ketika selesai. Anda dapat membuat salinan itu sendiri dengan `omarchy games vibes copy <game>`.

Permainan yang dibagikan orang lain terinstal seperti tema: pilih _Install > Gaming > Game Vibes_ dan tempel alamat git-nya, atau jalankan `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ mengeluarkannya lagi, dan _Update > Game Vibes Games_ mengambil versi baru. Permainan menggunakan salinan three.js yang disertakan dengan Omarchy, jadi permainan dapat dimainkan tanpa koneksi.
