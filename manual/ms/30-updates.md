# Kemas Kini

Omarchy dan pakej anda dikekalkan terkini melalui _Update > Omarchy_ dalam menu Omarchy (`Super + Space`).

Omarchy sendiri dipasang sebagai pakej pacman biasa daripada [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), jadi kemas kini akan memasang [keluaran Omarchy terkini](https://github.com/omacom/omarchy/releases), menjalankan sebarang migrasi yang belum selesai untuk menyegerakkan sistem anda dengan versi terkini, dan mengemas kini semua pakej sistem daripada [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) dan [AUR](https://aur.archlinux.org/) (jika anda telah memasang sebarang pakej AUR).

Apabila keluaran baharu diterbitkan, ikon anak panah bulat akan muncul di sebelah kanan jam anda. Klik ikon itu dan proses kemas kini akan bermula.

![update-available](images/update-available.webp)

### Empat saluran

Omarchy dikemas kini melalui empat saluran: stable, RC, edge, dan dev. Pemasangan baharu bermula pada saluran stable (edge pada Apple Silicon, yang mana anda boleh memilih stable di bawah _Update > Channel_), yang menjejaki [keluaran rasmi](https://github.com/omacom/omarchy/releases/), serta [mirror Omarchy Arch stable](https://github.com/omacom-io/omarchy-mirror) yang ketinggalan satu bulan di belakang versi terkini, supaya kami dapat mengesan sebarang ketidakserasian baharu yang memerlukan perubahan konfigurasi sebelum ia menimbulkan masalah kepada pengguna.

Tetapi jika anda ingin membantu mengesan isu-isu yang berpotensi itu, anda boleh menggunakan saluran edge. Saluran itu akan memastikan pakej Omarchy anda menjejaki binaan pembangunan terkini, dan membolehkan anda mengemas kini kepada pakej Arch terkini sebaik sahaja ia tersedia. Anda hanya patut melakukan ini jika anda berpengalaman dengan Linux, dan tahu cara memulihkan sistem yang bermasalah.

Sebelum sebarang keluaran utama baharu, kami akan melakukan pengesahan akhir menggunakan saluran RC. Jika anda berminat untuk membantu dengan sentuhan akhir, mari sertai kami di #omarchy-release-candidates di Discord.

Akhir sekali, terdapat saluran dev, yang menghubungkan Omarchy terus kepada checkout git kod sumber dalam `~/omarchy`, digabungkan dengan pakej edge. Anda hanya patut menggunakan saluran ini jika anda pengguna Linux yang berpengalaman, bekerja secara langsung pada Omarchy, dan sanggup bertoleransi dengan kerosakan.

Anda boleh bertukar antara saluran menggunakan _Update > Channel_ daripada menu Omarchy (atau `omarchy channel set <stable|rc|edge|dev>` dalam terminal, dengan `omarchy channel current` untuk melihat kedudukan anda).

### Menukar kernel

Omarchy membut kernel `linux-omarchy` miliknya sendiri, tetapi anda boleh menyimpan kernel lain yang dipasang bersamanya, seperti kernel Arch standard `linux` atau binaan eksperimen yang sedang anda uji. Apabila terdapat lebih daripada satu, _Update > Kernel_ dalam menu Omarchy menyenaraikannya dengan tanda semak di sebelah kernel yang dibut secara lalai. Pilih yang lain, masukkan kata laluan anda sekali, dan ia akan dibut selepas but semula yang seterusnya. Kernel-kernel lain kekal dalam menu but, jadi anda masih boleh memilihnya secara manual jika kernel lalai baharu menimbulkan masalah kepada anda. Dalam terminal, gunakan `omarchy kernel` untuk melihat lalai semasa, `omarchy kernel list` untuk senarai apa yang dipasang, dan `omarchy kernel set <kernel>` untuk menukar.

### Kemas kini firmware

Pakej anda bukan satu-satunya perkara yang akan lapuk. Banyak komputer riba dan peranti menghantar firmware BIOS, SSD, dan dok melalui Linux Vendor Firmware Service, dan _Update > Firmware_ dalam menu Omarchy akan mengambil dan memasang apa sahaja yang telah menanti untuk perkakasan anda. Ia akan memasang `fwupd` pada kali pertama anda menjalankannya. Banyak firmware hanya boleh ditulis semasa but semula, jadi jangan terkejut jika anda diminta untuk melakukannya.

Apabila anda perlu menukar tetapan dalam BIOS itu sendiri, tahan `Alt` dalam menu sistem (`Super + Escape`) dan _Reboot_ akan bertukar menjadi _Reboot to BIOS_, yang akan memulakan semula terus ke dalam persediaan firmware tanpa perlu menangkap kekunci yang betul semasa but. Daripada terminal, gunakan `omarchy system firmware`.

### Amaran tentang kemas kini pacman/yay secara langsung

Jika anda sudah biasa dengan Arch, anda mungkin tergoda untuk hanya menjalankan `pacman -Syu` atau `yay -Syu` sendiri, tetapi jika anda berbuat demikian, anda akan terlepas snapshot, migrasi, dan kemas kini konfigurasi yang dijalankan Omarchy bersama-sama dengan pakej baharu. Itulah sebabnya Omarchy sebenarnya akan menghentikan naik taraf sistem secara langsung dan mengarahkan anda kepada `omarchy update` sebaliknya. (Jika anda benar-benar tahu apa yang anda lakukan, pengawal itu akan memberitahu anda cara memintasnya untuk satu transaksi sahaja.)

### Mengundurkan kemas kini yang bermasalah

Jika anda pernah menghadapi masalah selepas melakukan kemas kini, anda boleh mengundurkan sistem anda kepada snapshot yang diambil sebelum kemas kini. Pada pemasangan baharu, pilih _System > Snapshots_ dalam menu Omarchy, atau tahan `Space` semasa mesin dimulakan, dan pilih snapshot dari sebelum kemas kini. Pada pemasangan lama yang dibut dengan Limine, tekan sebarang kekunci semasa Limine bermula dan pilih snapshot di sana. Lihat [snapshot sistem](47-system-snapshots.md) untuk menjadikan snapshot itu sistem anda semula.

![bootloader](images/bootloader.webp)

Jika entah bagaimana fail konfigurasi anda telah rosak, anda juga boleh melakukan pemasangan semula Omarchy menggunakan `omarchy reinstall` dalam terminal. Ini akan memasang semula semua pakej Omarchy lalai, meletakkan anda pada stable (edge pada Apple Silicon) dan menurunkan taraf sebarang pakej yang terlalu baharu, serta menetapkan semula semua fail konfigurasi. Ambil perhatian bahawa semua perubahan konfigurasi pengguna anda pada tetapan lalai Omarchy akan ditimpa apabila melakukan ini!
