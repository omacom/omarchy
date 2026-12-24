# Aplikasi Desktop

Ini adalah aplikasi grafis yang disertakan bersama Omarchy, untuk hal-hal yang lebih enak tidak kamu lakukan di terminal. Sebagian besar dimulai dari menu Omarchy (`Super + Space`, lalu ketik namanya), dan yang akan kamu pakai setiap hari punya hotkey-nya sendiri. Browser punya [babnya sendiri](18-browsers.md), begitu juga [aplikasi web](19-web-apps.md) dan [aplikasi terminal](29-tuis.md).

## Berkas dan disk

### Files

Files (Folio) adalah pengelola berkas grafis. `Super + Shift + F` membukanya, dan `Super + Shift + Alt + F` membukanya di direktori tempat terminalmu sedang berada, yang menghemat banyak klik. `Ctrl + L` memungkinkanmu mengetik sebuah path, dan menekan `Space` pada berkas apa pun mempratinjaunya dalam ukuran penuh tanpa membukanya.

![Files menampilkan folder Pictures dalam kolom dengan pratinjau dan detail gambar yang dipilih](images/guis-folio.webp)

Colokkan stik USB atau kartu SD dan perangkat itu akan di-mount secara otomatis, jadi langsung muncul di sidebar. Untuk hal yang lebih rumit — memformat drive, memeriksa kesehatan SMART, membuat partisi — jalankan _Disks_ dari menu Omarchy (`Super + Space`). SMART adalah laporan kesehatan drive itu sendiri.

Drive terenkripsi akan meminta kata sandinya saat dicolokkan. Agar drive bisa terbuka sendiri:

1. Tambahkan keyfile ke drive itu dengan `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Temukan UUID partisi terenkripsi dengan `lsblk -dno UUID /dev/sdX1`.
3. Letakkan keyfile di `~/.config/omarchy/drive-keys/<UUID>`, yang hanya bisa dibaca olehmu (`chmod 600`).

Jika keyfile itu hilang atau ditolak, kamu akan diminta memasukkan kata sandi seperti biasa.

Klik dua kali mengikuti default yang masuk akal: gambar, video, dan musik terbuka di Omaview, PDF di Document Viewer, Markdown di Omawrite, dan teks biasa di editormu, Plain kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

#### Komputer lain, berbagi jaringan, dan ponsel

Mesin di jaringan [Tailscale](36-networking.md#tailscale)-mu muncul sendiri di sidebar Files, dan terbuka melalui SFTP. Itulah cara termudah untuk menjangkau komputer-komputermu sendiri.

Berbagi Windows atau NAS membutuhkan satu perintah di terminal terlebih dahulu. Omarchy sudah dilengkapi dengan yang dibutuhkan untuk me-mount-nya, tetapi Files tidak punya tombol untuk itu:

```
gio mount smb://nas.local/photos
```

Perintah itu akan meminta nama pengguna dan kata sandi jika berbagi tersebut membutuhkannya. Berbagi itu kemudian muncul sebagai folder di bawah `/run/user/$UID/gvfs/`, yang bisa kamu buka di Files dengan menekan `Ctrl + L` dan mengetik path tersebut, lalu sematkan dengan `Ctrl + P` agar berikutnya cukup satu klik. NFS bekerja dengan cara yang sama dengan `nfs://server/path`. `gio mount -u smb://nas.local/photos` memutuskannya.

Ponsel Android bekerja dengan cara yang sama melalui kabel USB. Atur ponsel ke _File transfer_ saat ponsel menanyakan untuk apa kabel itu digunakan, lalu jalankan `gio mount -li` untuk melihat alamatnya (dimulai dengan `mtp://`), mount alamat itu dengan `gio mount`, dan penyimpanannya muncul di folder yang sama.

iPhone tidak didukung melalui kabel. Gunakan [LocalSend](#localsend) sebagai gantinya, yang bekerja dengan ponsel apa pun di Wi-Fi yang sama dan tidak membutuhkan kabel sama sekali.

#### Membuka berkas di aplikasi lain

Untuk membuka satu berkas di aplikasi selain default, klik kanan berkas itu di Files (atau tekan `Alt + Enter`) dan pilih untuk membukanya dengan aplikasi lain.

Browser, terminal, dan editormu dipilih di _Setup > Defaults_ di menu Omarchy, dan setiap aplikasi mengikuti pilihan itu.

Untuk jenis berkas lainnya, kamu mengubah default dari terminal. Misalnya kamu ingin PDF terbuka di Chrome, bukan Document Viewer:

1. Tanyakan jenis berkasnya: `xdg-mime query filetype ~/Documents/report.pdf` menjawab `application/pdf`.
2. Temukan nama aplikasinya: `ls /usr/share/applications ~/.local/share/applications` mencantumkan setiap aplikasi sebagai berkas `.desktop`, dan Chrome adalah `google-chrome.desktop`.
3. Gabungkan keduanya: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` menunjukkan apa yang diatur saat ini.

### Disktree

Saat drive penuh dan kamu tidak tahu apa yang memakannya, jalankan [Disktree](https://github.com/tobi/disktree) dari menu Omarchy (`Super + Space`). Aplikasi ini menampilkan treemap grafis dari direktori home-mu. Blok yang lebih besar memakan lebih banyak ruang; masuk ke direktori dengan keyboard atau mouse, tandai apa yang harus dibuang, dan tinjau pilihanmu sebelum menghapus apa pun. Jalankan `disktree --disk` untuk memindai seluruh disk.

## Menulis dan perkantoran

### Plain

[Plain](https://github.com/omacom/plain) adalah editor teks Omarchy sendiri yang sangat sederhana untuk berkas konfigurasi, dengan tombol biasa seperti `Ctrl + S`, `Ctrl + Z`, dan `Ctrl + F`. Ini adalah editor default pada instalasi baru, jadi inilah yang membuka berkas konfigurasi dan teks kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

![Plain mengedit berkas konfigurasi Lua dengan daftar berkas di sidebar](images/guis-plain.webp)

Kamu memulai Plain dengan `Super + Shift + N`, atau sebagai _Text Editor_ melalui menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) adalah aplikasi menulis Markdown Omarchy sendiri yang sangat sederhana. Tanpa vault, tanpa plugin, hanya kamu dan kata-kata.

Kamu memulai Omawrite dengan `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) adalah aplikasi pencatat yang gratis dan sangat bisa diperluas yang menggunakan berkas Markdown sederhana untuk penyimpanan.

Obsidian gratis untuk semua tujuan, termasuk penggunaan pribadi, komersial, dan nirlaba. Aplikasi ini juga menawarkan [add-on komersial untuk sinkronisasi](https://obsidian.md/sync) dengan aplikasi seluler di iOS dan Android (lihat [harga](https://obsidian.md/pricing)).

Kamu memulai Obsidian dengan `Super + Shift + O`. Agar Obsidian mengikuti tema Omarchy-mu, pilih tema Omarchy melalui _Appearance > Themes_ di dalam aplikasi.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) adalah paket perkantoran lengkap dengan pengolah kata, spreadsheet, presentasi, aplikasi menggambar, dan lainnya. Aplikasi ini kompatibel dengan berkas dari Microsoft Office, jadi ini adalah cara yang bagus untuk bisa membuka dokumen Word tersebut.

Kamu memulai LibreOffice melalui menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) adalah aplikasi presentasi Omarchy sendiri. Deck-mu adalah satu berkas Markdown dengan gambar dan videonya di sampingnya: tulis setiap slide di bawah pratinjau langsung, seret slide ke urutannya, lalu presentasikan dalam layar penuh atau ekspor ke PDF dan PowerPoint. Aplikasi ini bahkan mengikuti tema Omarchy-mu.

![Hype mengedit sebuah slide, dengan thumbnail slide di kiri dan Markdown slide di bawah pratinjau](images/guis-hype.webp)

Kamu memulai Hype melalui menu Omarchy (`Super + Space`). Tekan `?` di dalamnya untuk melihat setiap hotkey.

### Signed

[Signed](https://github.com/omacom/signed) adalah cara Omarchy sendiri untuk menandatangani PDF dan mengisinya. Letakkan tanda tangan tersimpanmu, teks, dan tanggal hari ini di mana saja pada halaman, lalu simpan salinan yang sudah ditandatangani di samping aslinya. Lihat [Mengisi PDF](21-filling-out-pdfs.md) untuk caranya.

![Signed dengan perjanjian sewa yang telah diisi tanggal dan tanda tangan](images/guis-signed.webp)

Kamu memulai Signed melalui menu Omarchy (`Super + Space`), atau membuka PDF dengannya dari pengelola berkas.

## Gambar, video, dan musik

### Omaview

[Omaview](https://github.com/omacom/omaview) adalah penampil gambar dan pemutar media Omarchy sendiri: satu jendela untuk foto, video, dan musikmu. Buka sebuah foto dan tombol panah akan melangkah melalui sisa foldernya, `N` dan `P` melakukannya untuk apa saja, dan `Ctrl + M` menampilkan seluruh folder sebagai grid. Aplikasi ini juga menampilkan foto HEIC, AVIF, dan JPEG XL, dan melanjutkan dari tempat terakhir kamu berhenti pada apa pun yang panjang.

![Omaview menampilkan folder gambar sebagai grid thumbnail](images/guis-omaview.webp)

Tekan `F` untuk layar penuh, `E` untuk mengedit gambar di Omasnap atau memangkas video di Omacut, `Ctrl + P` untuk mencetak gambar, dan `Delete` untuk memindahkan berkas ke Trash (`Ctrl + Z` mengembalikannya). Tekan `?` di dalamnya untuk melihat setiap hotkey.

Kamu memulai Omaview sebagai _Media Viewer_ melalui menu Omarchy (`Super + Space`), atau cukup klik dua kali gambar, video, atau lagu di pengelola berkas.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) adalah pemangkas video Omarchy sendiri. Saat yang kamu butuhkan hanyalah memotong bagian awal dan akhir klip, aplikasi ini mengalahkan membuka editor video lengkap.

Kamu memulai Omacut melalui menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) adalah perekam webcam Omarchy sendiri. Pilih kamera dan mikrofonmu sekali, lalu tekan `Space` untuk merekam, dan lagi untuk menjeda dan melanjutkan pengambilan yang sama. Aplikasi ini selalu merekam pada resolusi tertinggi kameramu, dengan meter mikrofon langsung agar kamu bisa memeriksa levelmu sebelum mulai.

Hentikan pengambilan dan hasil rekaman langsung terbuka di editor bawaan. Klik dua kali klip untuk membaginya, seret handle untuk memangkas setiap potongan, dan hapus bagian yang tidak kamu inginkan. Lalu simpan sebagai MP4. Rekaman aslimu disimpan sampai kamu membuangnya, jadi kamu selalu bisa kembali dan memotongnya secara berbeda.

Kamu memulai Monologue melalui menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) membuat gambar, klip video, dan lagu di mesinmu sendiri dengan [model lokal](32-ai.md#local-models) Omarchy. Jelaskan sebuah gambar dan saksikan gambar itu muncul, lalu ubah dengan mengatakan apa yang harus berubah.

![Fantasi menampilkan gambar yang dihasilkan dengan hasil sebelumnya di sisi samping](images/guis-fantasi.webp)

Kamu memulai Fantasi melalui menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) memutar musik tanpa henti dalam genre pilihanmu, yang dibuat di mesinmu sendiri oleh model musik lokal.

![Flowtunes memutar lagu lo-fi dengan waveform dan kontrol pemutaran](images/guis-flowtunes.webp)

Kamu memulai Flowtunes melalui menu Omarchy (`Super + Space`).

## Berbagi dan berkirim pesan

### LocalSend

[LocalSend](https://localsend.org/) memungkinkanmu mengirim berkas ke perangkat lain di jaringan yang sama yang menjalankan aplikasi tersebut, seperti AirDrop dari Apple. Namun aplikasi ini lintas platform, jadi kamu bisa mengirim berkas ke dan dari Windows, macOS, Android, iOS, dan tentu saja Linux.

Kamu bisa membuka menu Share pada `Super + Ctrl + S` atau di _Trigger > Share_ di menu Omarchy. Menu itu memberimu empat pilihan:

- **Clipboard** mengirim apa pun yang telah kamu salin sebagai berkas teks. Bagus untuk memasukkan tautan atau cuplikan ke ponselmu tanpa mengirim email ke diri sendiri.
- **File** membuka pemilih berkas di mana kamu bisa memilih beberapa sekaligus.
- **Folder** mengirim seluruh direktori.
- **Receive** membuka LocalSend yang sebenarnya agar perangkat lain bisa mengirim sesuatu kepadamu.

Hal yang sama bekerja dari terminal dengan `omarchy share clipboard`, `omarchy share file [path]`, dan `omarchy share folder [path]`. Hilangkan path-nya dan kamu akan mendapatkan pemilihnya.

Kamu juga bisa mengirim langsung dari pengelola berkas: klik kanan pilihan apa pun di Files dan bagikan dengan LocalSend.

Firewall Omarchy tertutup secara default kecuali untuk port LocalSend, jadi ini bekerja langsung pada instalasi baru. Lihat [keamanan](49-security.md).

### Signal

[Signal](https://signal.org/) adalah pelopor perpesanan terenkripsi end-to-end, dan pilihan komunikasi yang bagus untuk siapa pun yang lebih suka tidak melalui salah satu konglomerat teknologi besar.

Kamu memulai Signal dengan `Super + Shift + G`. Aplikasi ini bukan bagian dari instalasi dasar, jadi pertama kali kamu menekan itu, Omarchy akan menawarkan untuk menginstalnya untukmu (aplikasi ini juga ada di _Install > Service_ di menu Omarchy).

## Utilitas dan permainan

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) adalah kalkulator Omarchy sendiri, yang terbuka di jendela melayang.

Kamu memulai Omacalc dengan `Super + Shift + Q` (atau tombol kalkulator, jika keyboard-mu punya).

### Aether

[Aether](https://github.com/bjarneo/aether) adalah aplikasi tema yang bisa mengekstrak warna dari gambar latar belakang dan mengubahnya menjadi tema yang lengkap dan padu. Ini adalah cara termudah untuk [membuat temamu sendiri](43-making-your-own-theme.md).

Kamu memulai Aether melalui menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, di menu Omarchy (`Super + Space`), adalah tempat permainan kecil Omarchy berada. Masing-masing adalah satu halaman web yang mengikuti temamu:

![Peluncur Game Vibes dengan Cards dipilih dan permainan lainnya di sebelah kanan](images/guis-game-vibes.webp)

- **Checkmate** adalah permainan catur 3D melawan teman atau lawan bawaan.
- **Cards** adalah Klondike solitaire.
- **Death Wish** adalah platformer presisi piksel berisi sepuluh ruangan yang penuh duri dan gergaji.
- **Neon Swarm** adalah shooter arcade.

Game Vibes terbuka dalam layar penuh: `Super + F` menjadikannya jendela, dan `Super + W` menutupnya.

| Tombol | Fungsi |
| --- | --- |
| Tombol panah dan `Return` | Pilih permainan |
| `Esc` dari layar judul permainan, atau `Q` saat permainan dijeda | Kembali ke daftar |
| `N` di daftar | Mulai permainan baru dengan [agent](32-ai.md)-mu |
| `T` di daftar | Ganti tema peluncur: Cracktro, Synthwave, Arcade, atau Terminal |
| `V` pada permainan | Buka permainan itu dengan obrolan agent di sampingnya dan terus kerjakan secara langsung |

Permainan yang kamu buat dengan agent juga muncul di sini: pilih _Make something cool > Game_ di panel agents dan jelaskan satu permainan, atau sebutkan permainan yang sudah ada di Game Vibes untuk terus mengerjakannya. Agent menyalinnya ke `~/Games/vibes`, tempat salinan itu menjadi milikmu untuk diubah, dan membukanya saat selesai. Kamu bisa membuat salinan itu sendiri dengan `omarchy games vibes copy <game>`.

Permainan yang dibagikan orang lain terinstal seperti tema: pilih _Install > Gaming > Game Vibes_ dan tempel alamat git-nya, atau jalankan `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ menghapusnya lagi, dan _Update > Game Vibes Games_ mengambil versi baru. Permainan menggunakan salinan three.js yang disertakan bersama Omarchy, jadi permainan itu bisa dimainkan tanpa koneksi.
