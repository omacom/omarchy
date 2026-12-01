# Keamanan

Omarchy menganggap keamanan dengan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Real Work_ di _Real World_. Di mana kehilangan laptop tidak dapat berujung pada keadaan darurat keamanan. Jadi inilah yang kami lakukan:

1. *Enkripsi full-disk selalu aktif*: Ini adalah langkah terpenting untuk mengamankan perlindungan fisik data Anda. Jika komputer Anda hilang atau dicuri, datanya terenkripsi sepenuhnya menggunakan LUKS (Linux Unified Key Setup) standar.
2. *Firewall aktif secara default*: Semua lalu lintas masuk diblokir secara default, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); kueri DNS ke resolver milik komputer itu sendiri di alamat bridge Docker (172.17.0.1), yang diterima dari rentang alamat privat yang diberikan Docker kepada kontainernya; dan DNS multicast (port 5353), yang memungkinkan printer dan perangkat lain di jaringan Anda untuk saling menemukan dan juga mengumumkan nama komputer Anda di sana. Selain itu, firewall tetap mempertahankan izin standar UFW untuk ping, mendapatkan alamat dari router Anda (DHCP), dan penemuan UPnP. Bahkan ssh mati hingga Anda mengaktifkannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, mematikan login kata sandi, dan barulah kemudian membuka port 22 (dibatasi kecepatannya terhadap brute force). Kami bahkan mengunci akses Docker menggunakan setup [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk mencegah kontainer Anda terekspos ke dunia tanpa sengaja.
3. *Arch selalu memiliki pembaruan terbaru*: Arch, distro dasar yang menjadi fondasi pembangunan Omarchy, adalah distribusi rolling. Ini berarti setiap kerentanan keamanan yang ditemukan dan diperbaiki di paket mana pun dengan cepat tersedia untuk diinstal menggunakan `omarchy-update`. Dengan cara itu Anda selalu menjalankan versi terbaru dan paling aman dari segalanya.
4. *Omarchy memelihara paket dan mirror-nya sendiri*: Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri secara default. Anda dapat menginstal perangkat lunak langsung dari AUR, tetapi instalasi dasar tidak melakukannya — hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.
5. *Cloudflare melindungi kami dari DDoS*: Infrastruktur distribusi Omarchy — ISO, paket Omarchy, mirror Arch — dilindungi di balik perisai DDoS Cloudflare yang tangguh dan dihosting di CDN mereka. Ini memberikan ketersediaan yang luar biasa.

## Mengubah kata sandi Anda

Anda memiliki dua kata sandi pada instalasi terenkripsi: kata sandi yang membuka kunci drive saat boot, dan kata sandi yang Anda gunakan untuk login dan `sudo`. Setup membuat keduanya sama. _Update > Password_ di menu Omarchy mengubah keduanya sekaligus, sehingga keduanya tetap sama: ia meminta kata sandi drive saat ini, lalu kata sandi baru, mengubah kata sandi drive lalu menetapkan kata sandi login Anda agar cocok dengannya. Tanpa enkripsi drive, ia hanya mengubah kata sandi login Anda. Jika perubahan terputus, jalankan _Update > Password_ lagi: ia meminta kata sandi yang membuka kunci drive sekarang, menyelesaikan perubahan, dan menetapkan kata sandi login Anda menjadi kata sandi tersebut. Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy-drive-password` di terminal.

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak harus menginstal ulangnya. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot. Tindakan itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan membersihkan identitas mesin — koneksi jaringan, kunci host, dan semuanya. Yang muncul kembali adalah wizard setup dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama mereka sendiri dan kata sandi, yang juga membuka kunci drive jika terenkripsi.

Cara kerjanya adalah dengan memulihkan snapshot baseline yang diambil installer, jadi fitur ini hanya tersedia pada mesin yang diinstal dari ISO Omarchy. Dan pada drive yang diinstal tanpa enkripsi, sebagaimana dimungkinkan oleh installer lama, reset adalah penghapusan, bukan penghapusan aman, jadi jika datanya sensitif, lakukan instalasi baru sebagai gantinya.

## Sudo tanpa kata sandi

Terkadang Anda ingin `sudo` berhenti meminta kata sandi, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Permanen**. Ikon peringatan merah muncul di samping indikator bilah menu lainnya selama akses aktif. Klik ikon itu atau jalankan perintahnya lagi untuk mematikan akses. Anda juga dapat memberikan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau menggunakan `omarchy-sudo-passwordless permanent`.

Akses berjangka waktu kedaluwarsa secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati batas waktu. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen bertahan setelah reboot dan tetap aktif hingga Anda menonaktifkannya.

Memperbarui atau menghapus paket settings Omarchy mengakhiri setiap pemberian akses sementara sebelum dukungan kedaluwarsanya berubah. Jika perintah melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan itu sebelum mencoba mengaktifkan pemberian akses lain; kesalahan tidak berarti akses tanpa kata sandi tidak aktif.

Sadari hal ini dengan jernih: selama fitur ini aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa diminta. Itulah intinya, dan itulah juga seluruh risikonya.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada siapa pun di sana untuk mengetik kata sandi disk: mesin jarak jauh, server rumah, atau mesin yang telah Anda serahkan kepada agen. _Setup > Security > Passwordless Login_ memasukkan kunci yang membuka kunci disk ke dalam image boot, sehingga mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari tidur juga berhenti meminta kata sandi Anda. Jalankan lagi untuk mematikannya, yang menghapus kunci dari disk.

Selama fitur ini aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kuncinya ikut bersamanya. Aktifkan hanya selama Anda membutuhkannya.

## Kunci Penandatanganan

Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci ini dan akan digunakan untuk menyebarkan setiap pembaruan potensial dengan mulus.

Anda dapat menemukan tanda tangan untuk setiap rilis ISO dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
