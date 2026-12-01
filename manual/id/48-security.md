# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Pekerjaan Nyata_ di _Dunia Nyata_. Di mana kehilangan laptop tidak dapat menyebabkan darurat keamanan. Jadi inilah yang kami lakukan:

1. *Enkripsi disk penuh selalu aktif*: Ini adalah langkah terpenting untuk mengamankan perlindungan fisik data Anda. Jika komputer Anda hilang atau dicuri, datanya terenkripsi sepenuhnya menggunakan LUKS (Linux Unified Key Setup) standar.
2. *Firewall diaktifkan secara default*: Semua lalu lintas masuk diblokir secara default, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); kueri DNS ke resolver milik komputer itu sendiri di alamat bridge Docker (172.17.0.1), diterima dari rentang alamat privat yang diberikan Docker kepada container-nya; dan DNS multicast (port 5353), yang memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan dan juga mengumumkan nama komputer Anda di sana. Di atas semua itu, firewall mempertahankan izin standar UFW untuk ping, mendapatkan alamat dari router Anda (DHCP), dan penemuan UPnP. Bahkan ssh mati sampai Anda menyalakannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, mematikan login kata sandi, dan hanya setelah itu membuka port 22 (dibatasi lajunya terhadap brute force). Kami bahkan mengunci akses Docker menggunakan pengaturan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk mencegah container Anda terekspos secara tidak sengaja ke dunia.
3. *Arch selalu memiliki pembaruan terbaru*: Arch, distro dasar tempat Omarchy dibangun, adalah distribusi rolling. Ini berarti bahwa kerentanan keamanan apa pun yang ditemukan dan ditambal di paket mana pun dengan cepat tersedia untuk diinstal menggunakan `omarchy-update`. Dengan cara itu Anda selalu menjalankan versi terbaru dan paling aman dari segala sesuatu.
4. *Omarchy memelihara paket dan mirror-nya sendiri*: Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri secara default. Anda dapat menginstal perangkat lunak langsung dari AUR, tetapi instalasi dasar tidak melakukannya — hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.
5. *Cloudflare melindungi kami dari DDoS*: Infrastruktur distribusi Omarchy — ISO-nya, paket Omarchy, mirror Arch — dilindungi di balik perisai DDoS Cloudflare yang tangguh dan di-hosting di CDN mereka. Ini memberikan ketersediaan yang luar biasa.

## Mengubah kata sandi Anda

Anda memiliki dua kata sandi pada instalasi terenkripsi: satu yang membuka kunci drive saat boot, dan satu yang Anda gunakan untuk login dan `sudo`. Setup membuat keduanya sama. _Update > Password_ di menu Omarchy mengubah keduanya sekaligus, sehingga keduanya tetap sama: ia meminta kata sandi drive saat ini, lalu yang baru, mengubah kata sandi drive dan kemudian menetapkan kata sandi login Anda agar cocok. Tanpa enkripsi drive, ia hanya mengubah kata sandi login Anda. Jika perubahan terinterupsi, jalankan _Update > Password_ lagi: ia meminta kata sandi yang membuka kunci drive sekarang, menyelesaikan perubahan, dan menetapkan kata sandi login Anda ke kata sandi tersebut. Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy-drive-password` di terminal.

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak harus menginstalnya ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot. Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan menghapus identitas mesin — koneksi jaringan, host key, dan semuanya. Yang muncul kembali adalah wizard penyiapan dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama, kata sandi, dan kata sandi enkripsi mereka sendiri.

Ini bekerja dengan memulihkan snapshot baseline yang diambil installer, jadi hanya tersedia pada mesin yang diinstal dari ISO Omarchy. Dan pada drive yang diinstal tanpa enkripsi, seperti yang dimungkinkan installer lama, reset adalah penghapusan dan bukan penghapusan aman, jadi jika datanya sensitif, lakukan instalasi baru sebagai gantinya.

## sudo tanpa kata sandi

Terkadang Anda ingin `sudo` berhenti meminta, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Secara Permanen**. Ikon peringatan merah muncul di samping indikator menu bar lainnya selagi akses aktif. Klik ikon itu atau jalankan perintahnya lagi untuk mematikan akses. Anda juga dapat meneruskan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses berjangka waktu kedaluwarsa secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati tenggat waktunya. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen tetap bertahan setelah reboot dan tetap aktif sampai Anda menonaktifkannya.

Memperbarui atau menghapus paket pengaturan Omarchy mengakhiri setiap pemberian sementara sebelum dukungan kedaluwarsanya berubah. Jika perintah tersebut melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan itu sebelum mencoba mengaktifkan pemberian lain; kesalahan tidak berarti akses tanpa kata sandi tidak aktif.

Bersikaplah jernih tentang yang satu ini: selagi aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa ditanya. Itulah intinya, dan itulah juga seluruh risikonya.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada siapa pun di sana untuk mengetikkan kata sandi disk: mesin jarak jauh, server rumahan, atau mesin yang telah Anda serahkan kepada agen. _Setup > Security > Passwordless Login_ menempatkan kunci yang membuka kunci disk ke dalam citra boot, sehingga mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari tidur juga berhenti meminta kata sandi Anda. Jalankan lagi untuk mematikannya, yang menghapus kunci dari disk.

Selagi aktif, enkripsi tidak lagi melindungi mesin terhadap seseorang yang mengambilnya: kuncinya ikut bersamanya. Nyalakan hanya selama Anda membutuhkannya.

## Kunci Penandatanganan

Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci ini dan akan digunakan untuk meluncurkan pembaruan potensial apa pun dengan mulus.

Anda dapat menemukan tanda tangan untuk rilis ISO mana pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
