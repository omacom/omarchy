# GUIs

## Files

Files (Folio) adalah pengelola berkas grafis. `Super + Shift + F` membukanya, dan `Super + Shift + Alt + F` membukanya di direktori tempat terminalmu berada, yang menghemat banyak klik. `Ctrl + L` memungkinkanmu mengetik sebuah jalur, dan menekan `Space` pada berkas apa pun akan mempratinaunya dalam ukuran penuh tanpa membukanya.

Colokkan stik USB atau kartu SD dan perangkat itu terpasang secara otomatis, jadi langsung muncul di bilah sisi. Untuk hal yang lebih rumit — memformat drive, memeriksa kesehatan SMART, membuat partisi — luncurkan _Disks_ dari peluncur aplikasi (`Super + Space`).

Drive terenkripsi akan meminta kata sandinya saat dicolokkan. Agar sebuah drive terbuka sendiri, tambahkan keyfile ke dalamnya dengan `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` dan letakkan keyfile itu di `~/.config/omarchy/drive-keys/<UUID>`, dinamai menurut UUID yang dicetak `lsblk -dno UUID /dev/sdX1` untuk partisi terenkripsi tersebut, dan hanya bisa dibaca olehmu (`chmod 600`). Jika keyfile itu hilang atau ditolak, kamu akan dimintai kata sandi seperti biasa.

Klik ganda mengikuti default yang masuk akal: gambar, video, dan musik dibuka di Omaview, PDF di Document Viewer, Markdown di Omawrite, dan teks biasa di editormu, Plain kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

## Disktree

Ketika drive terisi penuh dan kamu tidak tahu apa yang memakannya, luncurkan [Disktree](https://github.com/tobi/disktree) dari peluncur aplikasi (`Super + Space`). Aplikasi ini menampilkan treemap grafis dari direktori home milikmu. Blok yang lebih besar memakan lebih banyak ruang; jelajahi direktori dengan keyboard atau mouse, tandai yang harus dihapus, dan periksa pilihanmu sebelum menghapus apa pun. Jalankan `disktree --disk` untuk memindai seluruh disk.

## Obsidian

[Obsidian](https://obsidian.md/) adalah aplikasi pencatatan gratis dan sangat bisa diperluas yang menggunakan berkas Markdown sederhana untuk penyimpanan.

Obsidian gratis untuk semua tujuan, termasuk penggunaan pribadi, komersial, dan nirlaba.

Obsidian juga menawarkan [add-on komersial untuk sinkronisasi](https://obsidian.md/sync) dengan aplikasi seluler di iOS dan Android. (https://obsidian.md/pricing).

Kamu memulai Obsidian dengan `Super + Shift + O`. Untuk menggunakan sinkronisasi tema, kamu harus memilih tema `Omarchy` di pengaturan.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) adalah aplikasi penulisan Markdown milik Omarchy sendiri yang sangat sederhana. Tanpa vault, tanpa plugin, hanya kamu dan kata-kata.

Kamu memulai Omawrite dengan `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) adalah editor teks milik Omarchy sendiri yang sangat sederhana untuk berkas konfigurasi, dengan tombol biasa seperti `Ctrl + S`, `Ctrl + Z`, dan `Ctrl + F`. Ini adalah editor default pada instalasi baru, jadi inilah yang membuka berkas konfigurasi dan teks kecuali kamu memilih yang lain di _Setup > Defaults > Editor_.

Kamu memulai Plain dengan `Super + Shift + N`, atau sebagai _Text Editor_ melalui peluncur aplikasi (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) membuat gambar, klip video, dan lagu di mesinmu sendiri dengan [model lokal](17-ai.md#local-models) Omarchy. Jelaskan sebuah gambar dan saksikan gambar itu muncul, lalu ubah dengan mengatakan apa yang harus berubah.

Kamu memulai Fantasi melalui peluncur aplikasi (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) memutar musik tanpa henti dalam genre yang kamu pilih, dibuat di mesinmu sendiri oleh model musik lokal.

Kamu memulai Flowtunes melalui peluncur aplikasi (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) adalah alat pengeditan gambar dasar yang hebat untuk memotong, mengubah ukuran, dan manipulasi dasar lainnya. Hanya saja jangan mengharapkan alternatif Photoshop. Tetapi aplikasi ini tetap punya Magic Wand dan layer!

Kamu memulai Pinta melalui peluncur aplikasi (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) adalah aplikasi tema yang bisa mengekstrak warna dari gambar latar belakang dan mengubahnya menjadi tema yang lengkap dan padu. Ini cara termudah untuk [membuat temamu sendiri](43-making-your-own-theme.md).

Kamu memulai Aether melalui peluncur aplikasi (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) memungkinkanmu mengirim berkas ke perangkat lain di jaringan yang sama yang menjalankan aplikasi tersebut, seperti AirDrop milik Apple. Namun aplikasi ini lintas platform, jadi kamu bisa mengirim berkas ke dan dari Windows, macOS, Android, iOS, dan tentu saja Linux.

Kamu bisa membuka menu Share dengan `Super + Ctrl + S` atau di _Trigger > Share_ di menu Omarchy. Menu itu memberimu empat opsi:

- **Clipboard** mengirim apa pun yang telah kamu salin sebagai berkas teks. Sangat cocok untuk memindahkan tautan atau potongan teks ke ponselmu tanpa mengirim email ke diri sendiri.
- **File** membuka pemilih berkas tempat kamu bisa memilih beberapa sekaligus.
- **Folder** mengirim seluruh direktori.
- **Receive** membuka LocalSend yang sebenarnya agar perangkat lain bisa mengirim sesuatu kepadamu.

Hal yang sama juga berfungsi dari terminal dengan `omarchy share clipboard`, `omarchy share file [path]`, dan `omarchy share folder [path]`. Hilangkan jalurnya dan kamu akan mendapatkan pemilih.

Kamu juga bisa mengirim langsung dari pengelola berkas: klik kanan pilihan apa pun di Files dan bagikan dengan LocalSend.

Firewall Omarchy tertutup secara default kecuali untuk port LocalSend, jadi ini berfungsi langsung pada instalasi baru. Lihat [keamanan](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) adalah paket perkantoran lengkap dengan pengolah kata, spreadsheet, presentasi, aplikasi menggambar, dan banyak lagi. Aplikasi ini kompatibel dengan berkas dari Microsoft Office, jadi ini cara yang hebat untuk bisa membuka dokumen Word tersebut.

Kamu memulai LibreOffice melalui peluncur aplikasi (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) adalah aplikasi presentasi milik Omarchy sendiri yang sangat sederhana. Dekmu adalah satu berkas Markdown dengan gambar dan videonya di sampingnya: tulis setiap slide di bawah pratinjau langsung, seret slide ke dalam urutan, lalu presentasikan dalam layar penuh atau ekspor ke PDF dan PowerPoint. Aplikasi ini bahkan mengambil tema Omarchy milikmu.

Kamu memulai Hype melalui peluncur aplikasi (`Super + Space`). Tekan `?` di dalamnya untuk melihat setiap pintasan.

## Signed

[Signed](https://github.com/omacom/signed) adalah cara milik Omarchy sendiri yang sangat sederhana untuk menandatangani PDF dan mengisinya. Letakkan tanda tangan tersimpanmu, teks, dan tanggal hari ini di mana pun pada halaman, lalu simpan salinan bertanda tangan di samping aslinya. Lihat [Mengisi PDF](27-filling-out-pdfs.md) untuk caranya.

Kamu memulai Signed melalui peluncur aplikasi (`Super + Space`), atau membuka PDF dengannya dari pengelola berkas.

## Game Vibes

Game Vibes, di peluncur aplikasi (`Super + Space`), adalah tempat game-game kecil Omarchy berada: Checkmate, game catur 3D melawan teman atau lawan bawaan; Cards, solitaire Klondike; Death Wish, platformer pixel-precise berisi sepuluh ruangan penuh duri dan gergaji; dan Neon Swarm, shooter arkade. Masing-masing adalah satu halaman web yang mengikuti temamu. Pilih satu dengan tombol panah dan `Enter`, dan kembali ke daftar dengan `Esc` dari layar judul game atau `Q` saat game dijeda. Game ini terbuka dalam layar penuh: `Super + F` menjadikannya jendela, dan `Super + W` menutupnya. Tekan `N` di daftar untuk memulai game baru dengan agenmu, atau `V` pada sebuah game untuk membukanya dengan obrolan agen di sampingnya dan terus mengerjakannya secara langsung.

Game yang kamu buat dengan agen juga muncul di sini: pilih _Make something cool → Game_ di panel agen dan jelaskan satu game, atau sebutkan game yang sudah ada di Game Vibes untuk terus mengerjakannya. Agen menyalinnya ke `~/Games/vibes`, tempat game itu menjadi milikmu untuk diubah, dan membukanya ketika selesai. Kamu bisa membuat salinan itu sendiri dengan `omarchy games vibes copy <game>`. Game yang dibagikan orang lain terinstal seperti tema: pilih _Install > Gaming > Game Vibes_ dan tempelkan alamat git-nya, atau jalankan `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ menghapusnya lagi, dan _Update > Game Vibes Games_ mengambil versi baru. Game menggunakan salinan three.js yang disertakan dengan Omarchy, jadi game tersebut bisa dimainkan tanpa koneksi.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) adalah kalkulator milik Omarchy sendiri yang sangat sederhana, yang terbuka dalam jendela mengambang.

Kamu memulai Omacalc dengan `Super + Shift + Q` (atau tombol kalkulator, jika keyboardmu memilikinya).

## Signal

[Signal](https://signal.org/) adalah pelopor perpesanan terenkripsi E2E, dan pilihan komunikasi yang hebat bagi siapa pun yang lebih suka tidak melalui salah satu konglomerat teknologi besar.

Kamu memulai Signal dengan `Super + Shift + G`. Aplikasi ini bukan bagian dari instalasi dasar, jadi pertama kali kamu menekannya, Omarchy akan menawarkan untuk menginstalnya untukmu (aplikasi ini juga ada di _Install > Service_ di menu Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) adalah penampil gambar dan pemutar media milik Omarchy sendiri yang sangat sederhana: satu jendela untuk foto, video, dan musikmu. Buka sebuah foto dan tombol panah akan melangkah melalui sisa foldernya, `N` dan `P` melakukannya untuk apa pun, dan `Ctrl + M` menampilkan seluruh folder sebagai grid. Aplikasi ini juga menampilkan foto HEIC, AVIF, dan JPEG XL, dan melanjutkan dari tempat terakhir kamu berhenti pada apa pun yang panjang.

Tekan `F` untuk layar penuh, `E` untuk mengedit gambar di Omasnap atau memangkas video di Omacut, `Ctrl + P` untuk mencetak gambar, dan `Delete` untuk memindahkan berkas ke Trash (`Ctrl + Z` mengembalikannya). Tekan `?` di dalamnya untuk melihat setiap pintasan.

Kamu memulai Omaview sebagai _Media Viewer_ melalui peluncur aplikasi (`Super + Space`), atau cukup klik ganda gambar, video, atau lagu di pengelola berkas.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) adalah pemangkas video milik Omarchy sendiri yang sangat sederhana. Ketika yang kamu butuhkan hanya memotong bagian awal dan akhir klip, aplikasi ini lebih baik daripada menyalakan editor video lengkap.

Kamu memulai Omacut melalui peluncur aplikasi (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) adalah perekam webcam milik Omarchy sendiri yang sangat sederhana. Pilih kamera dan mikrofonmu sekali, lalu tekan `Space` untuk merekam, dan lagi untuk menjeda dan melanjutkan rekaman yang sama. Aplikasi ini selalu merekam pada resolusi tertinggi kameramu, dengan meter mikrofon langsung agar kamu bisa memeriksa levelmu sebelum mulai.

Hentikan rekaman dan rekaman itu langsung terbuka di editor bawaan. Klik ganda klip untuk membaginya, seret gagangnya untuk memangkas setiap potongan, dan hapus bagian yang tidak kamu inginkan. Lalu simpan sebagai MP4. Rekaman aslimu disimpan sampai kamu membuangnya, jadi kamu selalu bisa kembali dan memotongnya secara berbeda.

Kamu memulai Monologue melalui peluncur aplikasi (`Super + Space`).
