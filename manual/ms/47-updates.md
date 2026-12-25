# Kemas Kini

Satu entri menu memastikan semuanya sentiasa terkini: _Kemas Kini > Omarchy_ dalam menu Omarchy (`Super + Space`), atau `omarchy update` dalam terminal. Ia mengemas kini Omarchy itu sendiri dan setiap pakej pada sistem, dan mengambil [snapshot](48-system-snapshots.md) terlebih dahulu, jadi kemas kini yang bermasalah tidak pernah lebih jauh daripada satu mula semula untuk dibatalkan.

Apabila keluaran baharu tersedia, ikon anak panah bulatan muncul di sebelah kanan jam anda. Klik ikon itu dan proses kemas kini akan bermula.

![Ikon kemas kini di sebelah jam dalam bar atas](images/update-available.webp)

### Apa yang dilakukan oleh kemas kini

Omarchy itu sendiri dipasang sebagai pakej pacman biasa (pacman ialah pengurus pakej Arch) daripada [Repositori Pakej Omarchy](https://github.com/omacom-io/omarchy-pkgs). Satu kemas kini:

1. Mengambil snapshot sistem dalam keadaannya sekarang.
2. Memasang [keluaran Omarchy terkini](https://github.com/omacom/omarchy/releases) dan mengemas kini semua pakej sistem daripada [Cermin Arch Omarchy](https://github.com/omacom-io/omarchy-mirror).
3. Menjalankan sebarang migrasi yang masih tertunda, skrip-skrip kecil yang menyelaraskan persediaan sedia ada anda dengan keluaran baharu.
4. Mengemas kini pakej daripada [AUR](https://aur.archlinux.org/), jika anda ada memasang apa-apa daripadanya.

### Jangan kemas kini terus dengan pacman atau yay

Jika anda sudah biasa dengan Arch, anda mungkin tergoda untuk hanya menjalankan `pacman -Syu` atau `yay -Syu` sendiri. Tetapi kemudian anda akan terlepas snapshot, migrasi, dan kemas kini konfigurasi yang Omarchy jalankan bersama-sama pakej baharu. Sebab itulah Omarchy menghentikan naik taraf sistem secara langsung dan mengarahkan anda kepada `omarchy update` sebaliknya. (Jika anda benar-benar tahu apa yang anda lakukan, pengawal itu akan memberitahu anda cara memintasnya untuk satu transaksi sahaja.)

### Mengundurkan kemas kini yang bermasalah

Jika anda menghadapi masalah selepas sesuatu kemas kini, undurkan sistem kepada snapshot yang diambil sejurus sebelum kemas kini itu. Pilih _Sistem > Snapshots_ dalam menu Omarchy, atau tahan `Space` semasa mesin dimulakan, dan pilih snapshot dari sebelum kemas kini itu. Pada pemasangan lama yang but dengan Limine, tekan sebarang kekunci semasa Limine bermula dan pilih snapshot di situ. Lihat [snapshot sistem](48-system-snapshots.md) untuk prosedur penuh, termasuk apa yang perlu dilakukan apabila mesin tidak dapat dimulakan langsung.

Jika fail konfigurasi anda yang rosak dan bukannya kemas kini itu, lihat [menetapkan semula kepada tetapan lalai](44-dotfiles.md#resetting-to-the-defaults).

### Kemas kini perisian tegar

Pakej anda bukan satu-satunya benda yang menjadi lapuk. Banyak komputer riba dan peranti menghantar perisian tegar BIOS, SSD, dan dok melalui Linux Vendor Firmware Service, dan _Kemas Kini > Firmware_ dalam menu Omarchy akan mengambil dan memasang apa sahaja yang sedang menunggu untuk perkakasan anda. Ia memasang `fwupd` pada kali pertama anda menjalankannya. Banyak perisian tegar hanya boleh ditulis semasa but semula, jadi jangan terkejut jika anda diminta untuk but semula.

Apabila anda perlu menukar tetapan dalam BIOS itu sendiri, tahan `Alt` dalam menu sistem (`Super + Escape`) dan _But Semula_ bertukar menjadi _But Semula ke BIOS_, yang memulakan semula terus ke dalam persediaan perisian tegar tanpa perlu sempat menekan kekunci yang betul semasa but. Dari terminal, arahannya ialah `omarchy system firmware`.

### Empat saluran

Saluran menentukan sejauh mana segarnya kemas kini anda. Kebanyakan orang patut kekal pada stable.

| Saluran | Apa yang anda dapat | Untuk siapa |
| --- | --- | --- |
| stable | [Keluaran rasmi](https://github.com/omacom/omarchy/releases/), ditambah [cermin Arch Omarchy stabil](https://github.com/omacom-io/omarchy-mirror), yang ketinggalan satu bulan di belakang pakej Arch terkini supaya ketidakserasian baharu dapat dikesan sebelum ia menyebabkan masalah kepada anda | Semua orang. Pemasangan baharu bermula di sini (edge pada Apple Silicon, di mana anda boleh memilih stable di bawah _Kemas Kini > Channel_). |
| RC | Calon keluaran bagi keluaran utama seterusnya, untuk pengesahan akhir | Sesiapa yang mahu membantu dengan penggilapan akhir. Mari lepak di #omarchy-release-candidates di Discord. |
| edge | Binaan pembangunan Omarchy terkini, dan pakej Arch terkini sebaik sahaja ia tersedia | Orang yang berpengalaman dengan Linux yang tahu cara memulihkan sistem yang bermasalah, dan mahu membantu mengesan isu lebih awal. |
| dev | Omarchy yang dipautkan terus kepada checkout git kod sumber di `~/omarchy`, digabungkan dengan pakej edge | Pengguna Linux berpengalaman yang bekerja secara langsung pada Omarchy, dan sanggup bertolak ansur dengan kerosakan. |

Tukar antara saluran menggunakan _Kemas Kini > Channel_ daripada menu Omarchy, atau `omarchy channel set <stable|rc|edge|dev>` dalam terminal, dengan `omarchy channel current` untuk melihat anda berada di mana.

### Menukar kernel

Kernel ialah teras Linux, bahagian yang bercakap dengan perkakasan anda. Omarchy but kernel `linux-omarchy` miliknya sendiri, tetapi anda boleh mengekalkan kernel lain yang dipasang di sebelahnya, seperti kernel Arch stok `linux` atau binaan eksperimen yang sedang anda uji.

Apabila terdapat lebih daripada satu kernel, _Kemas Kini > Kernel_ dalam menu Omarchy menyenaraikannya dengan tanda semak di sebelah kernel yang but secara lalai. Pilih yang lain, masukkan kata laluan anda sekali, dan ia akan but selepas mula semula seterusnya. Kernel-kernel lain kekal dalam menu but, jadi anda masih boleh memilih satu secara manual jika tetapan lalai baharu itu menyusahkan anda.

Dalam terminal:

- `omarchy kernel` menunjukkan tetapan lalai semasa.
- `omarchy kernel list` menunjukkan apa yang dipasang.
- `omarchy kernel set <kernel>` menukarnya.
