# Aplikasi Desktop

Ini adalah aplikasi grafis yang disertakan dengan Omarchy, untuk hal-hal yang lebih baik tidak kamu lakukan di terminal. Sebagian besar dimulai dari menu Omarchy (`Super + Space`, lalu ketik namanya), dan yang akan kamu gunakan setiap hari punya hotkey tersendiri. Browser punya [bab tersendiri](18-browsers.md), begitu juga [aplikasi web](19-web-apps.md) dan [aplikasi terminal](29-tuis.md).

## File dan disk

### Files

Files (Folio) adalah pengelola file grafis. `Super + Shift + F` membukanya, dan `Super + Shift + Alt + F` membukanya di direktori tempat terminalmu berada, yang menghemat banyak klik. `Ctrl + L` memungkinkanmu mengetik path, dan menekan `Space` pada file apa pun mempratinjaunya dalam ukuran penuh tanpa membukanya.

![Files menampilkan folder Pictures dalam kolom dengan pratinjau dan detail gambar yang dipilih](images/guis-folio.webp)

Colokkan stik USB atau kartu SD dan itu akan terpasang otomatis, jadi langsung muncul di sidebar. Untuk hal yang lebih rumit — memformat drive, memeriksa kesehatan SMART, membuat partisi — jalankan _Disks_ dari menu Omarchy (`Super + Space`). SMART adalah laporan kesehatan drive itu sendiri.

Drive terenkripsi meminta kata sandinya saat dicolokkan. Agar satu drive terbuka sendiri:

1. Tambahkan keyfile ke dalamnya dengan `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Temukan UUID partisi terenkripsi dengan `lsblk -dno UUID /dev/sdX1`.
3. Letakkan keyfile di `~/.config/omarchy/drive-keys/<UUID>`, hanya bisa dibaca olehmu (`chmod 600`).

Jika keyfile itu hilang atau ditolak, kamu akan diminta kata sandi seperti biasa.

Klik dua kali mengikuti default yang masuk akal: gambar, video, dan musik terbuka di Omaview, PDF di Document Viewer, Markdown di Omawrite, dan teks biasa di editormu, Plain kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

#### Komputer lain, berbagi jaringan, dan ponsel

Mesin di jaringan [Tailscale](36-networking.md#tailscale) milikmu muncul sendiri di sidebar Files, dan terbuka melalui SFTP. Itulah cara termudah menjangkau komputermu sendiri.

Berbagi Windows atau NAS perlu satu perintah di terminal terlebih dahulu. Omarchy disertai dengan yang dibutuhkan untuk memasangnya, tetapi Files tidak punya tombol untuk itu:

```
gio mount smb://nas.local/photos
```

Ia meminta nama pengguna dan kata sandi jika berbagi itu membutuhkannya. Berbagi itu kemudian muncul sebagai folder di bawah `/run/user/$UID/gvfs/`, yang bisa kamu buka di Files dengan menekan `Ctrl + L` dan mengetik path itu, dan sematkan dengan `Ctrl + P` agar berikutnya tinggal satu klik. NFS bekerja dengan cara yang sama dengan `nfs://server/path`. `gio mount -u smb://nas.local/photos` memutuskannya.

Ponsel Android bekerja dengan cara yang sama melalui kabel USB. Atur ponsel ke _File transfer_ saat ia menanyakan untuk apa kabel itu, lalu jalankan `gio mount -li` untuk melihat alamatnya (diawali `mtp://`), pasang alamat itu dengan `gio mount`, dan penyimpanannya muncul di folder yang sama.

iPhone tidak didukung melalui kabel. Gunakan [LocalSend](#localsend) sebagai gantinya, yang bekerja dengan ponsel apa pun di Wi-Fi yang sama dan sama sekali tidak perlu kabel.

#### Membuka file di aplikasi lain

Untuk membuka satu file di aplikasi selain default, klik kanan file itu di Files (atau tekan `Alt + Enter`) dan pilih untuk membukanya dengan aplikasi lain.

Browser, terminal, dan editormu dipilih di _Setup > Defaults_ di menu Omarchy, dan setiap aplikasi mengikuti pilihan itu.

Untuk jenis file lain apa pun, kamu mengubah default dari terminal. Misalnya kamu ingin PDF terbuka di Chrome alih-alih Document Viewer:

1. Tanyakan jenis file itu: `xdg-mime query filetype ~/Documents/report.pdf` menjawab `application/pdf`.
2. Temukan nama aplikasinya: `ls /usr/share/applications ~/.local/share/applications` mencantumkan setiap aplikasi sebagai file `.desktop`, dan Chrome adalah `google-chrome.desktop`.
3. Gabungkan keduanya: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` menunjukkan yang diatur saat ini.

### Disktree

Saat drive penuh dan kamu tidak tahu apa yang memakannya, jalankan [Disktree](https://github.com/tobi/disktree) dari menu Omarchy (`Super + Space`). Ia menampilkan treemap grafis direktori home milikmu. Blok yang lebih besar memakan lebih banyak ruang; masuki direktori dengan keyboard atau mouse, tandai yang harus dibuang, dan tinjau pilihanmu sebelum menghapus apa pun. Jalankan `disktree --disk` untuk memindai seluruh disk.

## Menulis dan perkantoran

### Plain

[Plain](https://github.com/omacom/plain) adalah editor teks Omarchy sendiri yang sangat sederhana untuk file konfigurasi, dengan tombol biasa seperti `Ctrl + S`, `Ctrl + Z`, dan `Ctrl + F`. Ini adalah editor default pada instalasi baru, jadi inilah yang membuka file konfigurasi dan teks kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

![Plain mengedit file konfigurasi Lua dengan daftar file di sidebar](images/guis-plain.webp)

Kamu memulai Plain dengan `Super + Shift + N`, atau sebagai _Text Editor_ melalui menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) adalah aplikasi menulis Markdown Omarchy sendiri yang sangat sederhana. Tanpa vault, tanpa plugin, hanya kamu dan kata-kata.

Kamu memulai Omawrite dengan `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) adalah aplikasi pencatat yang gratis dan sangat bisa diperluas yang menggunakan file Markdown sederhana untuk penyimpanan.

Obsidian gratis untuk semua tujuan, termasuk penggunaan pribadi, komersial, dan nirlaba. Ia juga menawarkan [add-on komersial untuk sinkronisasi](https://obsidian.md/sync) dengan aplikasi seluler di iOS dan Android (lihat [harga](https://obsidian.md/pricing)).

Kamu memulai Obsidian dengan `Super + Shift + O`. Agar ia mengikuti tema Omarchy milikmu, pilih tema Omarchy melalui _Appearance > Themes_ di dalam aplikasi.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) adalah paket perkantoran lengkap dengan pengolah kata, spreadsheet, presentasi, aplikasi menggambar, dan lainnya. Ia kompatibel dengan file dari Microsoft Office, jadi ini cara yang bagus untuk bisa membuka dokumen Word itu.

Kamu memulai LibreOffice melalui menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) adalah aplikasi presentasi Omarchy sendiri. Dekmu adalah satu file Markdown dengan gambar dan video di sampingnya: tulis setiap slide di bawah pratinjau langsung, seret slide ke urutan yang diinginkan, lalu presentasikan layar penuh atau ekspor ke PDF dan PowerPoint. Ia bahkan mengikuti tema Omarchy milikmu.

![Hype mengedit slide, dengan thumbnail slide di sebelah kiri dan Markdown slide di bawah pratinjau](images/guis-hype.webp)

Kamu memulai Hype melalui menu Omarchy (`Super + Space`). Tekan `?` di dalamnya untuk melihat setiap hotkey.

### Signed

[Signed](https://github.com/omacom/signed) adalah cara Omarchy sendiri untuk menandatangani PDF dan mengisinya. Letakkan tanda tangan tersimpanmu, teks, dan tanggal hari ini di mana pun pada halaman, lalu simpan salinan yang ditandatangani di samping aslinya. Lihat [Mengisi PDF](21-filling-out-pdfs.md) untuk caranya.

![Signed dengan perjanjian sewa yang diisi dengan tanggal dan tanda tangan](images/guis-signed.webp)

Kamu memulai Signed melalui menu Omarchy (`Super + Space`), atau membuka PDF dengannya dari pengelola file.

## Gambar, video, dan musik

### Omaview

[Omaview](https://github.com/omacom/omaview) adalah penampil gambar dan pemutar media Omarchy sendiri: satu jendela untuk foto, video, dan musikmu. Buka sebuah foto dan tombol panah melangkah melalui foldernya yang lain, `N` dan `P` melakukannya untuk apa pun, dan `Ctrl + M` menampilkan seluruh folder sebagai grid. Ia juga menampilkan foto HEIC, AVIF, dan JPEG XL, dan melanjutkan dari tempat terakhir kamu berhenti pada apa pun yang panjang.

![Omaview menampilkan folder berisi gambar sebagai grid thumbnail](images/guis-omaview.webp)

Tekan `F` untuk layar penuh, `E` untuk mengedit gambar di Omasnap atau memotong video di Omacut, `Ctrl + P` untuk mencetak gambar, dan `Delete` untuk memindahkan file ke Trash (`Ctrl + Z` mengembalikannya). Tekan `?` di dalamnya untuk melihat setiap hotkey.

Kamu memulai Omaview sebagai _Media Viewer_ melalui menu Omarchy (`Super + Space`), atau cukup klik dua kali gambar, video, atau lagu di pengelola file.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) adalah pemotong video Omarchy sendiri. Saat yang kamu butuhkan hanya memotong awal dan akhir klip, ia mengalahkan membuka editor video lengkap.

Kamu memulai Omacut melalui menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) adalah perekam webcam Omarchy sendiri. Pilih kamera dan mikrofonmu sekali, lalu tekan `Space` untuk merekam, dan lagi untuk menjeda dan melanjutkan pengambilan yang sama. Ia selalu merekam pada resolusi tertinggi kameramu, dengan meter mikrofon langsung agar kamu bisa memeriksa levelmu sebelum memulai.

Hentikan pengambilan dan ia langsung terbuka di editor bawaan. Klik dua kali klip untuk membaginya, seret handle untuk memotong setiap bagian, dan hapus bagian yang tidak kamu inginkan. Lalu simpan sebagai MP4. Rekaman aslimu disimpan sampai kamu membuangnya, jadi kamu selalu bisa kembali dan memotongnya secara berbeda.

Kamu memulai Monologue melalui menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) membuat gambar, klip video, dan lagu di mesinmu sendiri dengan [model lokal](32-ai.md#local-models) Omarchy. Jelaskan sebuah gambar dan saksikan ia muncul, lalu ubah dengan mengatakan apa yang harus berubah.

![Fantasi menampilkan gambar yang dihasilkan dengan hasil sebelumnya di sisi](images/guis-fantasi.webp)

Kamu memulai Fantasi melalui menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) memainkan musik tanpa henti dalam genre yang kamu pilih, dibuat di mesinmu sendiri oleh model musik lokal.

![Flowtunes memainkan lagu lo-fi dengan waveform dan kontrol pemutaran](images/guis-flowtunes.webp)

Kamu memulai Flowtunes melalui menu Omarchy (`Super + Space`).

## Berbagi dan berkirim pesan

### LocalSend

[LocalSend](https://localsend.org/) memungkinkanmu mengirim file ke perangkat lain di jaringan yang sama yang menjalankan aplikasi itu, seperti AirDrop milik Apple. Namun ia lintas platform, jadi kamu bisa mengirim file ke dan dari Windows, macOS, Android, iOS, dan tentu saja Linux.

Kamu bisa membuka menu Share pada `Super + Ctrl + S` atau di _Trigger > Share_ di menu Omarchy. Ia memberimu empat pilihan:

- **Clipboard** mengirim apa pun yang telah kamu salin sebagai file teks. Bagus untuk membawa tautan atau cuplikan ke ponselmu tanpa mengirim email ke diri sendiri.
- **File** membuka pemilih file tempat kamu bisa memilih beberapa sekaligus.
- **Folder** mengirim seluruh direktori.
- **Receive** membuka LocalSend yang sesungguhnya agar perangkat lain bisa mengirim sesuatu kepadamu.

Hal yang sama bekerja dari terminal dengan `omarchy share clipboard`, `omarchy share file [path]`, dan `omarchy share folder [path]`. Hilangkan path dan kamu mendapatkan pemilih.

Kamu juga bisa mengirim langsung dari pengelola file: klik kanan pilihan apa pun di Files dan bagikan dengan LocalSend.

Firewall Omarchy tertutup secara default kecuali untuk port LocalSend, jadi ini bekerja langsung pada instalasi baru. Lihat [keamanan](49-security.md).

### Signal

[Signal](https://signal.org/) adalah pelopor pesan terenkripsi end-to-end, dan pilihan komunikasi yang bagus untuk siapa pun yang lebih suka tidak melalui salah satu konglomerat teknologi besar.

Kamu memulai Signal dengan `Super + Shift + G`. Ia bukan bagian dari instalasi dasar, jadi pertama kali kamu menekan itu, Omarchy akan menawarkan untuk menginstalnya untukmu (ia juga ada di _Install > Service_ di menu Omarchy).

## Utilitas dan permainan

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) adalah kalkulator Omarchy sendiri, yang terbuka di jendela mengambang.

Kamu memulai Omacalc dengan `Super + Shift + Q` (atau tombol kalkulator, jika keyboardmu punya satu).

### Aether

[Aether](https://github.com/bjarneo/aether) adalah aplikasi tema yang bisa mengekstrak warna dari gambar latar dan mengubahnya menjadi tema yang lengkap dan padu. Ini cara termudah untuk [membuat temamu sendiri](43-making-your-own-theme.md).

Kamu memulai Aether melalui menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, di menu Omarchy (`Super + Space`), adalah tempat permainan kecil Omarchy berada. Masing-masing adalah satu halaman web yang mengikuti temamu:

![Peluncur Game Vibes dengan Cards dipilih dan lebih banyak permainan di sebelah kanan](images/guis-game-vibes.webp)

- **Checkmate** adalah permainan catur 3D melawan teman atau lawan bawaan.
- **Cards** adalah solitaire Klondike.
- **Death Wish** adalah platformer presisi piksel berisi sepuluh ruangan penuh paku dan gergaji.
- **Neon Swarm** adalah penembak arcade.

Game Vibes terbuka layar penuh: `Super + F` menjadikannya jendela, dan `Super + W` menutupnya.

| Tombol | Fungsi |
| --- | --- |
| Panah dan `Return` | Pilih permainan |
| `Esc` dari layar judul permainan, atau `Q` saat dijeda | Kembali ke daftar |
| `N` di daftar | Mulai permainan baru dengan [agent](32-ai.md) milikmu |
| `V` pada permainan | Buka dengan obrolan agent di sampingnya dan terus kerjakan secara langsung |

Permainan yang kamu buat dengan agent juga muncul di sini: pilih _Make something cool > Game_ di panel agent dan jelaskan satu, atau sebut permainan yang sudah ada di Game Vibes untuk terus mengerjakannya. Agent menyalinnya ke `~/Games/vibes`, tempat ia menjadi milikmu untuk diubah, dan membukanya saat selesai. Kamu bisa membuat salinan itu sendiri dengan `omarchy games vibes copy <game>`.

Permainan yang dibagikan orang lain terinstal seperti tema: pilih _Install > Gaming > Game Vibes_ dan tempel alamat git-nya, atau jalankan `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ mengeluarkannya lagi, dan _Update > Game Vibes Games_ mengambil versi baru. Permainan menggunakan salinan three.js yang disertakan dengan Omarchy, jadi ia bisa dimainkan tanpa koneksi.
