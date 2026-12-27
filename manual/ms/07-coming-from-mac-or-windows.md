# Beralih dari Mac atau Windows

Jika anda sudah bertahun-tahun menggunakan macOS atau Windows, jari anda tahu seratus perkara yang otak anda sudah lupa pernah mempelajarinya. Bab ini ialah lapisan penterjemahannya: ke mana perginya gerak naluri itu dalam Omarchy. Ciri-cirinya sendiri dibincangkan secara mendalam di tempat lain. Ini hanyalah petanya.

### Super ialah pusat segala-galanya

Semua ingatan otot yang anda bina di sekitar Cmd atau kekunci Windows berpindah kepada satu kekunci: Super. Itu ialah kekunci Windows pada papan kekunci PC, dan ia menjadi sauh kepada hampir setiap kekunci pintas dalam Omarchy.

Refleks Spotlight atau Raycast atau menu Start anda menjadi `Super + Space`. Itu membuka menu Omarchy, yang melancarkan aplikasi, menukar tetapan, memasang perisian, menangkap skrin, dan hampir semua perkara lain. Mula menaip untuk menapis. `Super + Alt + Space` menunjukkan setiap aplikasi pada satu grid, seperti yang dilakukan oleh Launchpad. Lihat [tingkap & ruang kerja](08-navigation.md).

### Tiada ikon desktop, dan dok tidak mengganggu

Tiada ikon untuk disusun pada desktop. Memang ada dok, tetapi ia menyorok sebaik sahaja ruang kerja mempunyai tingkap, sehingga anda menolak penunjuk ke tepinya pada skrin (tepi bawah melainkan anda mengalihkannya). Lihat [dok](08-navigation.md#the-dock).

Aplikasi bermula dari kekunci pintas atau dari menu: `Super + Return` untuk terminal, `Super + Shift + Return` untuk pelayar, dan `Super + K` untuk senarai semua yang telah dipetakan.

Satu-satunya bahagian UI yang kekal ialah [bar atas](09-the-top-bar.md), yang merangkumi apa yang bar menu, dulang sistem, dan Notification Center lakukan untuk anda sebelum ini. Hampir setiap widget padanya melakukan sesuatu apabila diklik kiri, kanan, dan tengah.

### Tingkap menyusun dirinya sendiri

Perubahan minda terbesar: anda tidak menyeret tingkap ke sana sini atau melekapkannya pada separuh skrin. Buka satu tingkap dan ia memenuhi seluruh skrin. Buka yang kedua dan mereka membahagikan skrin itu. Anda tidak perlu mencari-cari tingkap dari bawah tingkap lain, kerana tingkap tidak bertindih.

Apabila anda benar-benar memerlukan tingkap terapung, `Super + T` menogol tingkap aktif keluar dari susunan jubin (dan kembali). Tetapi berilah susunan jubin peluang yang sebenar terlebih dahulu. Itulah nadi kepada segala-galanya. [Tingkap & ruang kerja](08-navigation.md) membimbing anda melaluinya.

Ruang kerja akan terasa biasa: ia seperti Spaces pada macOS atau desktop maya pada Windows, kecuali anda benar-benar akan menggunakannya, kerana `Super + 1/2/3/4` melompat terus ke satu ruang kerja dan `Super + Shift + 1/2/3/4` menghantar tingkap aktif ke sana. Tiada kelewatan animasi, hanya lompatan serta-merta. Ini bermakna anda mungkin tidak memerlukan berbilang monitor pun, jika anda sudah biasa begitu sebelum ini.

### Salin dan tampal berfungsi begitu sahaja

Pada Mac anda menggunakan Cmd + C di mana-mana. Pada Windows anda menggunakan Ctrl + C di mana-mana, kecuali terminal, di mana ia mematikan program anda. Omarchy memberi anda `Super + C`, `Super + X`, dan `Super + V`, dan semuanya berfungsi di mana-mana, termasuk terminal. Tiada refleks berasingan untuk dipelajari bagi shell.

Untuk pengguna Windows: sejarah papan klip Win + V anda kini berada pada `Super + Ctrl + V`, dan ia menyimpan imej serta teks. Lihat [papan klip](11-unified-clipboard-history.md).

### Jadual penterjemahan

| Yang anda cari | Dalam Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menu Start | `Super + Space`, menu Omarchy |
| AirDrop | LocalSend, melalui `Super + Ctrl + S`. Lihat [aplikasi desktop](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` atau `Print Screen`. Lihat [tangkapan skrin & rakaman](14-screenshots-recording.md) |
| Kongsi skrin dalam panggilan | Mulakannya dari panggilan, kemudian pilih skrin, tingkap, atau kawasan. Lihat [perkongsian skrin](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Pencetak & Pengimbas | _Print Settings_ dalam grid aplikasi (`Super + Alt + Space`). Lihat [bagaimana saya menambah pencetak?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Sejarah pemberitahuan pada `Super + Shift + Alt + ,` |
| Time Machine (untuk sistem) | [snapshot sistem](48-system-snapshots.md) automatik pada setiap kemas kini |
| App Store / memuat turun pemasang | _Install_ dalam menu, atau `omarchy pkg add`. Lihat [pakej lain](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ dalam menu, yang menyunting fail konfigurasi biasa. Lihat [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, pada `Super + Shift + F`. Lihat [aplikasi desktop](20-guis.md#files) |
| Safari / Edge | Google Chrome pada `Super + Shift + Return`; pilih yang lain di bawah _Setup > Defaults > Browser_. Lihat [pelayar](18-browsers.md) |
| Preview / Photos | Omaview untuk gambar, video dan muzik, Document Viewer untuk PDF. Lihat [aplikasi desktop](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, pada `Super + Shift + N`; pilih yang lain di bawah _Setup > Defaults > Editor_ |

### Sesetengah perkara memang benar-benar berbeza

Banyak tetapan berada dalam fail teks yang anda sunting, bukan panel yang anda klik satu demi satu. Itu kedengaran primitif sehingga anda sedar ia bermakna setiap pelarasan boleh dilihat, disalin ke mesin anda yang seterusnya, dan dimasukkan ke dalam kawalan versi. Menu _Setup_ membawa anda terus ke fail yang betul dan memulakan semula apa sahaja yang perlu dimulakan semula apabila anda selesai.

Kemas kini datang melalui satu arahan, _Update > Omarchy_, yang mengemas kini Omarchy itu sendiri dan setiap pakej pada sistem, dengan mengambil snapshot terlebih dahulu. Tiada pengemas kini bagi setiap aplikasi yang mengganggu anda pada masa rawak. Lihat [kemas kini](47-updates.md).

Perisian datang dari pengurus pakej, bukan dari pemasang yang dimuat turun. Lihat [pakej lain](17-other-packages.md).

Dan apabila anda menutup tingkap, aplikasi itu benar-benar berhenti. Tiada keadaan limbo macOS di mana program terus berjalan tanpa tingkap. `Super + W` (atau `Super + Q`, jika itu ingatan jari yang anda bawa bersama) bermakna terus hilang.

### Pada perkakasan Mac

Omarchy berjalan dengan baik pada Mac Intel, dan pada Mac M1, M2 dan M3 dengan Omarchy for Apple Silicon. Lihat [sokongan Mac](05-mac-support.md). Dan papan kekunci bersikap baik kepada anda: Omarchy tidak memetakan semula apa-apa, dan Linux menganggap kekunci Command sebagai Super, jadi Super berada betul-betul di tempat Cmd sentiasa berada. Ibu jari anda tidak akan perasan perpindahan itu.

### Berikannya dua minggu

Gerak naluri itu berpindah lebih pantas daripada yang anda sangka. Imbas bab [kekunci pintas](10-hotkeys.md) sekali, dan setiap kali anda terlupa tentang sesuatu ikatan kekunci, tekan `Super + K`. Ia menunjukkan semuanya kepada anda. Itulah satu-satunya kekunci pintas yang benar-benar perlu anda hafal.
