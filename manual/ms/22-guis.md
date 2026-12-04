# GUIs

## Files

Files (Folio) ialah pengurus fail grafik. `Super + Shift + F` membukanya, dan `Super + Shift + Alt + F` membukanya dalam direktori tempat terminal anda berada, yang menjimatkan banyak klik. `Ctrl + L` membolehkan anda menaip laluan, dan menekan `Space` pada mana-mana fail mempratontonnya pada saiz penuh tanpa membukanya.

Pasangkan batang USB atau kad SD dan ia dilekapkan secara automatik, jadi ia terus muncul dalam bar sisi. Untuk apa-apa yang lebih rumit — memformat pemacu, menyemak kesihatan SMART, mencipta partition — lancarkan _Disks_ daripada pelancar aplikasi (`Super + Space`).

Pemacu tersulit meminta kata laluannya apabila dipasang. Untuk membolehkan satu pemacu dibuka kuncinya sendiri, tambahkan fail kunci kepadanya dengan `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` dan letakkan fail kunci itu di `~/.config/omarchy/drive-keys/<UUID>`, dinamakan mengikut UUID yang `lsblk -dno UUID /dev/sdX1` cetak untuk partition tersulit itu, dan hanya boleh dibaca oleh anda (`chmod 600`). Jika fail kunci itu tiada atau ditolak, anda akan diminta memasukkan kata laluan seperti biasa.

Klik dua kali mengikut lalai yang munasabah: gambar, video, dan muzik dibuka dalam Omaview, PDF dalam Document Viewer, Markdown dalam Omawrite, dan teks biasa dalam editor anda, Plain melainkan anda memilih yang lain di bawah _Setup > Defaults > Editor_.

## Disktree

Apabila pemacu penuh dan anda tidak tahu apa yang memakannya, lancarkan [Disktree](https://github.com/tobi/disktree) daripada pelancar aplikasi (`Super + Space`). Ia menunjukkan peta pokok grafik bagi direktori rumah anda. Blok yang lebih besar mengambil lebih banyak ruang; masuk ke dalam direktori dengan papan kekunci atau tetikus, tandakan apa yang patut dibuang, dan semak pilihan anda sebelum mengalih keluar apa-apa. Jalankan `disktree --disk` untuk mengimbas seluruh cakera.

## Obsidian

[Obsidian](https://obsidian.md/) ialah aplikasi mencatat nota percuma dan sangat boleh diperluas yang menggunakan fail Markdown ringkas untuk storan.

Obsidian percuma untuk semua tujuan, termasuk penggunaan peribadi, komersial, dan bukan keuntungan.

Obsidian juga menawarkan [tambahan komersial untuk penyegerakan](https://obsidian.md/sync) dengan aplikasi mudah alih pada iOS dan Android. (https://obsidian.md/pricing).

Anda memulakan Obsidian dengan `Super + Shift + O`. Untuk menggunakan penyegerakan tema, anda mesti memilih tema `Omarchy` di bawah tetapan.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ialah aplikasi menulis Markdown Omarchy sendiri yang sangat ringkas. Tiada vault, tiada plugin, hanya anda dan kata-kata.

Anda memulakan Omawrite dengan `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) ialah editor teks Omarchy sendiri yang sangat ringkas untuk fail konfigurasi, dengan kekunci biasa seperti `Ctrl + S`, `Ctrl + Z`, dan `Ctrl + F`. Ia editor lalai pada pemasangan baharu, jadi ia yang membuka fail konfigurasi dan teks melainkan anda memilih yang lain di bawah _Setup > Defaults > Editor_.

Anda memulakan Plain dengan `Super + Shift + N`, atau sebagai _Text Editor_ melalui pelancar aplikasi (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) membuat gambar, klip video, dan lagu pada mesin anda sendiri dengan [model setempat](17-ai.md#local-models) Omarchy. Huraikan gambar dan tonton ia muncul, kemudian ubahnya dengan menyatakan apa yang patut berubah.

Anda memulakan Fantasi melalui pelancar aplikasi (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) memainkan muzik tanpa henti dalam genre yang anda pilih, dibuat pada mesin anda sendiri oleh model muzik setempat.

Anda memulakan Flowtunes melalui pelancar aplikasi (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) ialah alat penyunting imej asas yang hebat untuk memangkas, mengubah saiz, dan manipulasi asas lain. Cuma jangan harapkan alternatif Photoshop. Tetapi ia masih mempunyai Magic Wand dan lapisan!

Anda memulakan Pinta melalui pelancar aplikasi (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) ialah aplikasi penetapan tema yang boleh mengekstrak warna daripada imej latar dan mengubahnya menjadi tema lengkap yang padu. Ia cara termudah untuk [membuat tema anda sendiri](43-making-your-own-theme.md).

Anda memulakan Aether melalui pelancar aplikasi (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) membolehkan anda menghantar fail ke peranti lain pada rangkaian yang sama yang menjalankan aplikasi itu, seperti AirDrop Apple. Ia merentas platform, jadi anda boleh menghantar fail ke dan dari Windows, macOS, Android, iOS, dan sudah tentu Linux.

Anda boleh membuka menu Share pada `Super + Ctrl + S` atau di bawah _Trigger > Share_ dalam menu Omarchy. Ia memberi anda empat pilihan:

- **Clipboard** menghantar apa sahaja yang telah anda salin sebagai fail teks. Hebat untuk mendapatkan pautan atau snippet ke telefon anda tanpa menghantar e-mel kepada diri sendiri.
- **File** membuka pemilih fail di mana anda boleh memilih beberapa sekali gus.
- **Folder** menghantar keseluruhan direktori.
- **Receive** membuka LocalSend sebenar supaya peranti lain boleh menghantar sesuatu kepada anda.

Perkara yang sama berfungsi dari terminal dengan `omarchy share clipboard`, `omarchy share file [path]`, dan `omarchy share folder [path]`. Tinggalkan laluan dan anda mendapat pemilih.

Anda juga boleh menghantar terus dari pengurus fail: klik kanan mana-mana pilihan dalam Files dan kongsi dengan LocalSend.

Firewall Omarchy ditutup secara lalai kecuali port LocalSend, jadi ini berfungsi serta-merta pada pemasangan baharu. Lihat [keselamatan](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) ialah pakej pejabat lengkap dengan pemproses kata, hamparan, pembentangan, aplikasi lukisan, dan banyak lagi. Ia serasi dengan fail daripada Microsoft Office, jadi ini cara hebat untuk dapat membuka dokumen Word itu.

Anda memulakan LibreOffice melalui pelancar aplikasi (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) ialah aplikasi pembentangan Omarchy sendiri yang sangat ringkas. Dek anda ialah satu fail Markdown dengan imej dan videonya di sisinya: tulis setiap slaid di bawah pratonton langsung, seret slaid mengikut susunan, kemudian bentangkan secara skrin penuh atau eksport ke PDF dan PowerPoint. Ia malah mengambil tema Omarchy anda.

Anda memulakan Hype melalui pelancar aplikasi (`Super + Space`). Tekan `?` di dalamnya untuk melihat setiap pintasan.

## Signed

[Signed](https://github.com/omacom/signed) ialah cara Omarchy sendiri yang sangat ringkas untuk menandatangani PDF dan mengisinya. Letakkan tandatangan tersimpan anda, teks, dan tarikh hari ini di mana-mana pada halaman, kemudian simpan salinan bertandatangan di sisi yang asal. Lihat [Mengisi PDF](27-filling-out-pdfs.md) untuk caranya.

Anda memulakan Signed melalui pelancar aplikasi (`Super + Space`), atau membuka PDF dengannya dari pengurus fail.

## Game Vibes

Game Vibes, dalam pelancar aplikasi (`Super + Space`), ialah tempat permainan kecil Omarchy berada: Checkmate, permainan catur 3D menentang rakan atau lawan terbina dalam; Cards, Klondike solitaire; Death Wish, platformer tepat piksel bagi sepuluh bilik yang penuh dengan pancang dan gergaji; dan Neon Swarm, penembak arked. Setiap satu ialah satu halaman web yang mengikut tema anda. Pilih satu dengan anak panah dan `Enter`, dan kembali ke senarai dengan `Esc` dari skrin tajuk permainan atau `Q` semasa ia dijeda. Ia dibuka skrin penuh: `Super + F` menjadikannya tetingkap, dan `Super + W` menutupnya. Tekan `N` dalam senarai untuk memulakan permainan baharu dengan ejen anda, atau `V` pada permainan untuk membukanya dengan sembang ejen di sisinya dan terus mengusahakannya secara langsung.

Permainan yang anda buat dengan ejen juga muncul di sini: pilih _Make something cool → Game_ dalam panel ejen dan huraikan satu, atau namakan permainan yang sudah ada dalam Game Vibes untuk terus mengusahakannya. Ejen menyalinnya ke dalam `~/Games/vibes`, di mana ia milik anda untuk diubah, dan membukanya apabila selesai. Anda boleh membuat salinan itu sendiri dengan `omarchy games vibes copy <game>`. Permainan yang dikongsi orang lain dipasang seperti tema: pilih _Install > Gaming > Game Vibes_ dan tampal alamat gitnya, atau jalankan `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ mengalih keluar satu semula, dan _Update > Game Vibes Games_ mengambil versi baharu. Permainan menggunakan salinan three.js yang disertakan dengan Omarchy, jadi ia bermain tanpa sambungan.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ialah kalkulator Omarchy sendiri yang sangat ringkas, yang dibuka dalam tetingkap terapung.

Anda memulakan Omacalc dengan `Super + Shift + Q` (atau kekunci kalkulator, jika papan kekunci anda mempunyai satu).

## Signal

[Signal](https://signal.org/) ialah perintis pemesejan tersulit E2E, dan pilihan komunikasi yang hebat untuk sesiapa yang lebih suka tidak melalui salah satu konglomerat teknologi besar.

Anda memulakan Signal dengan `Super + Shift + G`. Ia bukan sebahagian daripada pemasangan asas, jadi kali pertama anda menekannya, Omarchy akan menawarkan untuk memasangnya untuk anda (ia juga di bawah _Install > Service_ dalam menu Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) ialah pemapar gambar dan pemain media Omarchy sendiri yang sangat ringkas: satu tetingkap untuk foto, video, dan muzik anda. Buka foto dan kekunci anak panah melangkah melalui selebih foldernya, `N` dan `P` melakukannya untuk apa sahaja, dan `Ctrl + M` menunjukkan seluruh folder sebagai grid. Ia juga menunjukkan foto HEIC, AVIF, dan JPEG XL, dan menyambung dari tempat anda berhenti dalam apa sahaja yang panjang.

Tekan `F` untuk skrin penuh, `E` untuk menyunting gambar dalam Omasnap atau memangkas video dalam Omacut, `Ctrl + P` untuk mencetak gambar, dan `Delete` untuk mengalihkan fail ke Trash (`Ctrl + Z` membawanya kembali). Tekan `?` di dalamnya untuk melihat setiap pintasan.

Anda memulakan Omaview sebagai _Media Viewer_ melalui pelancar aplikasi (`Super + Space`), atau hanya klik dua kali gambar, video, atau lagu dalam pengurus fail.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) ialah pemangkas video Omarchy sendiri yang sangat ringkas. Apabila anda hanya perlu memotong permulaan dan penghujung klip, ia lebih baik daripada melancarkan editor video penuh.

Anda memulakan Omacut melalui pelancar aplikasi (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) ialah perakam kamera web Omarchy sendiri yang sangat ringkas. Pilih kamera dan mikrofon anda sekali, kemudian tekan `Space` untuk merakam, dan sekali lagi untuk menjeda dan menyambung semula rakaman yang sama. Ia sentiasa merakam pada resolusi tertinggi kamera anda, dengan meter mikrofon langsung supaya anda boleh menyemak tahap anda sebelum anda bermula.

Hentikan rakaman dan ia dibuka terus dalam editor terbina dalam. Klik dua kali klip untuk membelahnya, seret pemegang untuk memangkas setiap bahagian, dan alih keluar bahagian yang anda tidak mahu. Kemudian simpan ia sebagai MP4. Rakaman asal anda disimpan sehingga anda membuangnya, jadi anda sentiasa boleh kembali dan memotongnya secara berbeza.

Anda memulakan Monologue melalui pelancar aplikasi (`Super + Space`).
