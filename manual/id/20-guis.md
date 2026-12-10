# Aplikasi Desktop

Ini adalah aplikasi grafis yang disertakan bersama Omarchy, untuk hal-hal yang lebih kamu hindari dilakukan di terminal. Sebagian besar dimulai dari menu Omarchy (`Super + Space`, lalu ketik namanya), dan yang akan kamu gunakan setiap hari punya hotkey-nya sendiri. Browser punya [babnya sendiri](18-browsers.md), begitu juga [aplikasi web](19-web-apps.md) dan [aplikasi terminal](29-tuis.md).

## Berkas dan disk

### Files

Files (Folio) adalah pengelola berkas grafis. `Super + Shift + F` membukanya, dan `Super + Shift + Alt + F` membukanya di direktori tempat terminalmu sedang berada, yang menghemat banyak klik. `Ctrl + L` memungkinkanmu mengetik sebuah path, dan menekan `Space` pada berkas apa pun mempratinjaunya dalam ukuran penuh tanpa membukanya.

![Files menampilkan folder Pictures dalam kolom dengan pratinjau dan detail gambar yang dipilih](images/guis-folio.webp)

Colokkan stik USB atau kartu SD dan itu akan terpasang secara otomatis, jadi langsung muncul di sidebar. Untuk hal yang lebih rumit — memformat drive, memeriksa kesehatan SMART, membuat partisi — jalankan _Disks_ dari menu Omarchy (`Super + Space`). SMART adalah laporan kesehatan drive itu sendiri.

Drive terenkripsi akan meminta kata sandinya saat dicolokkan. Agar satu drive bisa terbuka sendiri:

1. Tambahkan keyfile ke drive tersebut dengan `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Temukan UUID partisi terenkripsi dengan `lsblk -dno UUID /dev/sdX1`.
3. Letakkan keyfile di `~/.config/omarchy/drive-keys/<UUID>`, hanya bisa dibaca olehmu (`chmod 600`).

Jika keyfile itu hilang atau ditolak, kamu akan diminta kata sandi seperti biasa.

Klik dua kali mengikuti default yang masuk akal: gambar, video, dan musik dibuka di Omaview, PDF di Document Viewer, Markdown di Omawrite, dan teks biasa di editormu, Plain kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

#### Komputer lain, berbagi jaringan, dan ponsel

Mesin di jaringan [Tailscale](36-networking.md#tailscale)-mu muncul sendiri di sidebar Files, dan dibuka melalui SFTP. Itu cara termudah untuk menjangkau komputer-komputermu sendiri.

Berbagi Windows atau NAS memerlukan satu perintah di terminal terlebih dahulu. Omarchy disertai dengan yang dibutuhkan untuk memasangnya, tetapi Files tidak punya tombol untuk itu:

```
gio mount smb://nas.local/photos
```

Itu akan meminta nama pengguna dan kata sandi jika berbagi tersebut menginginkannya. Berbagi itu kemudian muncul sebagai folder di `/run/user/$UID/gvfs/`, yang bisa kamu buka di Files dengan menekan `Ctrl + L` dan mengetik path tersebut, dan sematkan dengan `Ctrl + P` agar berikutnya tinggal satu klik. NFS bekerja dengan cara yang sama dengan `nfs://server/path`. `gio mount -u smb://nas.local/photos` memutuskannya.

Ponsel Android bekerja dengan cara yang sama melalui kabel USB. Atur ponsel ke _File transfer_ saat ponsel menanyakan untuk apa kabel tersebut, lalu jalankan `gio mount -li` untuk melihat alamatnya (alamatnya dimulai dengan `mtp://`), pasang alamat itu dengan `gio mount`, dan penyimpanannya muncul di folder yang sama.

iPhone tidak didukung melalui kabel. Gunakan [LocalSend](#localsend) sebagai gantinya, yang berfungsi dengan ponsel apa pun di Wi-Fi yang sama dan sama sekali tidak memerlukan kabel.

#### Membuka berkas di aplikasi yang berbeda

Untuk membuka satu berkas di sesuatu selain default, klik kanan berkas itu di Files (atau tekan `Alt + Enter`) dan pilih untuk membukanya dengan aplikasi lain.

Browser, terminal, dan editormu dipilih di _Setup > Defaults_ dalam menu Omarchy, dan setiap aplikasi mengikuti pilihan itu.

Untuk jenis berkas lain apa pun, kamu mengubah default-nya dari terminal. Misalnya kamu ingin PDF dibuka di Chrome, bukan Document Viewer:

1. Tanyakan jenis berkasnya: `xdg-mime query filetype ~/Documents/report.pdf` menjawab `application/pdf`.
2. Temukan nama aplikasinya: `ls /usr/share/applications ~/.local/share/applications` mencantumkan setiap aplikasi sebagai berkas `.desktop`, dan Chrome adalah `google-chrome.desktop`.
3. Gabungkan keduanya: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` menunjukkan apa yang diatur saat ini.

### Disktree

Saat drive penuh dan kamu tidak tahu apa yang memakannya, jalankan [Disktree](https://github.com/tobi/disktree) dari menu Omarchy (`Super + Space`). Itu menunjukkan treemap grafis dari direktori home-mu. Blok yang lebih besar memakan ruang lebih banyak; masuk ke direktori dengan keyboard atau mouse, tandai apa yang harus dibuang, dan tinjau pilihanmu sebelum menghapus apa pun. Jalankan `disktree --disk` untuk memindai seluruh disk.

## Menulis dan perkantoran

### Plain

[Plain](https://github.com/omacom/plain) adalah editor teks Omarchy sendiri yang sangat sederhana untuk berkas konfigurasi, dengan tombol biasa seperti `Ctrl + S`, `Ctrl + Z`, dan `Ctrl + F`. Ini adalah editor default pada instalasi baru, jadi inilah yang membuka berkas konfigurasi dan teks kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

![Plain mengedit berkas konfigurasi Lua dengan daftar berkas di sidebar](images/guis-plain.webp)

Kamu memulai Plain dengan `Super + Shift + N`, atau sebagai _Text Editor_ melalui menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) adalah aplikasi menulis Markdown Omarchy sendiri yang sangat sederhana. Tanpa vault, tanpa plugin, hanya kamu dan kata-kata.

Kamu memulai Omawrite dengan `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) adalah aplikasi mencatat yang gratis dan sangat dapat diperluas yang menggunakan berkas Markdown sederhana untuk penyimpanan.

Obsidian gratis untuk semua keperluan, termasuk penggunaan pribadi, komersial, dan nirlaba. Obsidian juga menawarkan [add-on komersial untuk sinkronisasi](https://obsidian.md/sync) dengan aplikasi mobile di iOS dan Android (lihat [harga](https://obsidian.md/pricing)).

Kamu memulai Obsidian dengan `Super + Shift + O`. Agar Obsidian mengikuti tema Omarchy-mu, pilih tema Omarchy melalui _Appearance > Themes_ di dalam aplikasi.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) adalah paket perkantoran lengkap dengan pengolah kata, spreadsheet, presentasi, aplikasi menggambar, dan banyak lagi. Ini kompatibel dengan berkas dari Microsoft Office, jadi ini cara yang bagus untuk bisa membuka dokumen Word tersebut.

Kamu memulai LibreOffice melalui menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) adalah aplikasi presentasi Omarchy sendiri. Deck-mu adalah satu berkas Markdown dengan gambar dan videonya di sampingnya: tulis setiap slide di bawah pratinjau langsung, seret slide ke urutan yang diinginkan, lalu presentasikan layar penuh atau ekspor ke PDF dan PowerPoint. Itu bahkan menyesuaikan tema Omarchy-mu.

![Hype mengedit sebuah slide, dengan thumbnail slide di sebelah kiri dan Markdown slide di bawah pratinjau](images/guis-hype.webp)

Kamu memulai Hype melalui menu Omarchy (`Super + Space`). Tekan `?` di dalamnya untuk melihat setiap hotkey.

### Signed

[Signed](https://github.com/omacom/signed) adalah cara Omarchy sendiri untuk menandatangani PDF dan mengisinya. Letakkan tanda tangan tersimpanmu, teks, dan tanggal hari ini di mana pun pada halaman, lalu simpan salinan bertanda tangan di samping aslinya. Lihat [Mengisi PDF](21-filling-out-pdfs.md) untuk caranya.

![Signed dengan perjanjian sewa yang diisi dengan tanggal dan tanda tangan](images/guis-signed.webp)

Kamu memulai Signed melalui menu Omarchy (`Super + Space`), atau membuka PDF dengannya dari pengelola berkas.

## Gambar, video, dan musik

### Omaview

[Omaview](https://github.com/omacom/omaview) adalah penampil gambar dan pemutar media Omarchy sendiri: satu jendela untuk foto, video, dan musikmu. Buka sebuah foto dan tombol panah akan melangkah melalui sisa foldernya, `N` dan `P` melakukannya untuk apa pun, dan `Ctrl + M` menampilkan seluruh folder sebagai grid. Itu juga menampilkan foto HEIC, AVIF, dan JPEG XL, dan melanjutkan dari tempat terakhirmu dalam apa pun yang panjang.

![Omaview menampilkan folder gambar sebagai grid thumbnail](images/guis-omaview.webp)

Tekan `F` untuk layar penuh, `E` untuk mengedit gambar di Omasnap atau memotong video di Omacut, `Ctrl + P` untuk mencetak gambar, dan `Delete` untuk memindahkan berkas ke Trash (`Ctrl + Z` mengembalikannya). Tekan `?` di dalamnya untuk melihat setiap hotkey.

Kamu memulai Omaview sebagai _Media Viewer_ melalui menu Omarchy (`Super + Space`), atau cukup klik dua kali gambar, video, atau lagu di pengelola berkas.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) adalah pemotong video Omarchy sendiri. Saat yang kamu butuhkan hanya memotong awal dan akhir sebuah klip, ini mengalahkan menyalakan editor video lengkap.

Kamu memulai Omacut melalui menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) adalah perekam webcam Omarchy sendiri. Pilih kamera dan mikrofonmu sekali, lalu tekan `Space` untuk merekam, dan lagi untuk menjeda dan melanjutkan pengambilan yang sama. Itu selalu merekam pada resolusi tertinggi kameramu, dengan pengukur mikrofon langsung agar kamu bisa memeriksa levelmu sebelum mulai.

Hentikan pengambilan dan itu langsung terbuka di editor bawaan. Klik dua kali klip untuk membaginya, seret pegangan untuk memotong setiap potongan, dan hapus bagian yang tidak kamu inginkan. Lalu simpan sebagai MP4. Rekaman aslimu disimpan sampai kamu membuangnya, jadi kamu selalu bisa kembali dan memotongnya secara berbeda.

Kamu memulai Monologue melalui menu Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) adalah alat pengedit gambar dasar yang bagus untuk memotong, mengubah ukuran, dan manipulasi dasar lainnya. Hanya saja jangan berharap ini menjadi alternatif Photoshop. Tapi tetap saja punya Magic Wand dan layers!

Kamu memulai Pinta melalui menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) membuat gambar, klip video, dan lagu di mesinmu sendiri dengan [model lokal](32-ai.md#local-models) Omarchy. Jelaskan sebuah gambar dan saksikan itu muncul, lalu ubah dengan mengatakan apa yang harus berubah.

![Fantasi menampilkan gambar yang dihasilkan dengan hasil sebelumnya di bagian samping](images/guis-fantasi.webp)

Kamu memulai Fantasi melalui menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) memutar musik tanpa henti dalam genre yang kamu pilih, dibuat di mesinmu sendiri oleh model musik lokal.

![Flowtunes memutar lagu lo-fi dengan waveform dan kontrol pemutaran](images/guis-flowtunes.webp)

Kamu memulai Flowtunes melalui menu Omarchy (`Super + Space`).

## Berbagi dan berkirim pesan

### LocalSend

[LocalSend](https://localsend.org/) memungkinkanmu mengirim berkas ke perangkat lain di jaringan yang sama yang menjalankan aplikasi tersebut, seperti AirDrop dari Apple. Namun ini lintas platform, jadi kamu bisa mengirim berkas ke dan dari Windows, macOS, Android, iOS, dan tentu saja Linux.

Kamu bisa membuka menu Share dengan `Super + Ctrl + S` atau di _Trigger > Share_ dalam menu Omarchy. Itu memberimu empat opsi:

- **Clipboard** mengirim apa pun yang sudah kamu salin sebagai berkas teks. Bagus untuk memasukkan tautan atau potongan ke ponselmu tanpa mengirim email ke diri sendiri.
- **File** membuka pemilih berkas tempat kamu bisa memilih beberapa sekaligus.
- **Folder** mengirim seluruh direktori.
- **Receive** membuka LocalSend yang sebenarnya agar perangkat lain bisa mengirim sesuatu kepadamu.

Hal yang sama bekerja dari terminal dengan `omarchy share clipboard`, `omarchy share file [path]`, dan `omarchy share folder [path]`. Hilangkan path-nya dan kamu mendapatkan pemilihnya.

Kamu juga bisa mengirim langsung dari pengelola berkas: klik kanan pilihan apa pun di Files dan bagikan dengan LocalSend.

Firewall Omarchy tertutup secara default kecuali untuk port LocalSend, jadi ini langsung bekerja pada instalasi baru. Lihat [keamanan](49-security.md).

### Signal

[Signal](https://signal.org/) adalah pelopor pesan terenkripsi end-to-end, dan pilihan komunikasi yang bagus bagi siapa pun yang lebih memilih untuk tidak melalui salah satu konglomerat teknologi besar.

Kamu memulai Signal dengan `Super + Shift + G`. Ini bukan bagian dari instalasi dasar, jadi pertama kali kamu menekan itu, Omarchy akan menawarkan untuk menginstalnya untukmu (ini juga ada di _Install > Service_ dalam menu Omarchy).

## Utilitas dan game

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) adalah kalkulator Omarchy sendiri, yang terbuka dalam jendela melayang.

Kamu memulai Omacalc dengan `Super + Shift + Q` (atau tombol kalkulator, jika keyboard-mu memilikinya).

### Aether

[Aether](https://github.com/bjarneo/aether) adalah aplikasi tema yang bisa mengekstrak warna dari gambar latar dan mengubahnya menjadi tema yang lengkap dan kohesif. Ini cara termudah untuk [membuat temamu sendiri](43-making-your-own-theme.md).

Kamu memulai Aether melalui menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, dalam menu Omarchy (`Super + Space`), adalah tempat game kecil Omarchy berada. Masing-masing adalah satu halaman web yang mengikuti temamu:

![Peluncur Game Vibes dengan Cards dipilih dan lebih banyak game di sebelah kanan](images/guis-game-vibes.webp)

- **Checkmate** adalah game catur 3D melawan teman atau lawan bawaan.
- **Cards** adalah Klondike solitaire.
- **Death Wish** adalah platformer presisi piksel berisi sepuluh ruangan yang penuh paku dan gergaji.
- **Neon Swarm** adalah shooter arcade.

Game Vibes terbuka layar penuh: `Super + F` menjadikannya jendela, dan `Super + W` menutupnya.

| Tombol | Fungsi |
| --- | --- |
| Panah dan `Return` | Pilih game |
| `Esc` dari layar judul game, atau `Q` saat dijeda | Kembali ke daftar |
| `N` dalam daftar | Mulai game baru dengan [agent](32-ai.md)-mu |
| `V` pada sebuah game | Buka dengan obrolan agent di sampingnya dan terus kerjakan secara langsung |

Game yang kamu buat dengan agent juga muncul di sini: pilih _Make something cool > Game_ di panel agents dan jelaskan satu game, atau sebutkan game yang sudah ada di Game Vibes untuk terus mengerjakannya. Agent menyalinnya ke `~/Games/vibes`, tempat itu menjadi milikmu untuk diubah, dan membukanya saat selesai. Kamu bisa membuat salinan itu sendiri dengan `omarchy games vibes copy <game>`.

Game yang dibagikan orang lain diinstal seperti tema: pilih _Install > Gaming > Game Vibes_ dan tempel alamat git-nya, atau jalankan `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ menghapus satu game lagi, dan _Update > Game Vibes Games_ mengambil versi baru. Game menggunakan salinan three.js yang disertakan bersama Omarchy, jadi game tersebut dimainkan tanpa koneksi.
