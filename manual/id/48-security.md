# Keamanan

Omarchy menganggap keamanan sangat-sangat serius. Ini dimaksudkan sebagai sistem operasi yang bisa Anda gunakan untuk melakukan _Real Work_ di _Real World_. Di mana kehilangan laptop tidak bisa berujung pada keadaan darurat keamanan. Jadi inilah yang kami lakukan:

1. *Enkripsi disk penuh aktif secara default*: Ini langkah terpenting untuk mengamankan perlindungan fisik data Anda. Jika komputer Anda hilang atau dicuri, datanya terenkripsi sepenuhnya menggunakan LUKS (Linux Unified Key Setup) standar. Pemasang memungkinkan Anda menonaktifkannya untuk mesin sekali pakai (lihat [Memulai](02-getting-started.md)); pemasangan tanpa enkripsi tidak memiliki perlindungan ini sama sekali, dan siapa pun yang memegang drive tersebut bisa membacanya.
2. *Firewall aktif secara default*: Semua lalu lintas masuk diblokir secara default, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); kueri DNS ke resolver milik komputer itu sendiri di alamat bridge Docker (172.17.0.1), yang diterima dari rentang alamat privat yang diberikan Docker kepada container-nya; dan DNS multicast (port 5353), yang memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan dan juga mengumumkan nama komputer Anda di sana. Selain itu, firewall mempertahankan izin standar UFW untuk ping, mendapatkan alamat dari router Anda (DHCP), dan penemuan UPnP. Bahkan ssh nonaktif sampai Anda mengaktifkannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, menonaktifkan login kata sandi, dan baru setelah itu membuka port 22 (dibatasi lajunya untuk melawan brute force). Kami bahkan mengunci akses Docker menggunakan pengaturan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk mencegah container Anda terekspos ke dunia luar secara tidak sengaja.
3. *Arch selalu memiliki pembaruan terbaru*: Arch, distro dasar yang menjadi fondasi Omarchy, adalah distribusi rolling. Artinya, setiap kerentanan keamanan yang ditemukan dan ditambal di paket mana pun akan dengan cepat tersedia untuk dipasang menggunakan `omarchy-update`. Dengan cara itu Anda selalu menjalankan versi terbaru dan paling aman dari segalanya.
4. *Omarchy memelihara paket dan mirror-nya sendiri*: Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (Arch Linux ARM di mesin ARM, ditambah Asahi ALARM di Apple Silicon) dan Omarchy Package Repository miliknya sendiri secara default. Anda bisa memasang perangkat lunak langsung dari AUR, tetapi pemasangan dasar tidak melakukannya — hanya beberapa pemasangan opsional, seperti browser pihak ketiga, yang mengambil dari AUR.
5. *Cloudflare melindungi kami dari DDoS*: Infrastruktur distribusi Omarchy — ISO, paket Omarchy, mirror Arch — dilindungi di balik perisai DDoS Cloudflare yang tangguh dan dihosting di CDN mereka. Ini memberikan ketersediaan yang luar biasa.

## Mengubah kata sandi Anda

Anda memiliki dua kata sandi pada pemasangan terenkripsi: kata sandi yang membuka kunci drive saat boot, dan kata sandi yang Anda gunakan untuk login dan `sudo`. Proses pengaturan membuatnya sama. _Update > Password_ di menu Omarchy mengubah keduanya sekaligus, sehingga keduanya tetap sama: ia meminta kata sandi drive saat ini, lalu kata sandi baru, mengubah kata sandi drive, lalu mengatur kata sandi login Anda agar cocok. Tanpa enkripsi drive, ia hanya mengubah kata sandi login Anda. Jika perubahan terinterupsi, jalankan _Update > Password_ lagi: ia akan meminta kata sandi yang membuka kunci drive saat ini, menyelesaikan perubahan, dan mengatur kata sandi login Anda menjadi kata sandi tersebut. Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy-drive-password` di terminal.

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak perlu memasangnya ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot. Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak pemasangan, dan membersihkan identitas mesin — koneksi jaringan, kunci host, dan semuanya. Yang muncul kembali adalah wizard pengaturan dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama, kata sandi, dan kata sandi enkripsi mereka sendiri.

Cara kerjanya adalah dengan memulihkan snapshot baseline yang diambil pemasang, jadi fitur ini hanya tersedia pada mesin yang dipasang dari ISO Omarchy. Dan pada drive tanpa enkripsi, reset adalah penghapusan biasa, bukan penghapusan aman, jadi jika datanya sensitif, lakukan pemasangan baru saja.

## sudo tanpa kata sandi

Terkadang Anda ingin `sudo` berhenti bertanya, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Permanen**. Ikon peringatan merah muncul di samping indikator bilah menu lainnya selama akses aktif. Klik ikon tersebut atau jalankan perintah itu lagi untuk menonaktifkan akses. Anda juga bisa memberikan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses berjangka waktu berakhir secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati tenggat. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen bertahan dari reboot dan tetap aktif sampai Anda menonaktifkannya.

Memperbarui atau menghapus paket pengaturan Omarchy mengakhiri setiap pemberian sementara sebelum dukungan kedaluwarsanya berubah. Jika perintah melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan tersebut sebelum mencoba mengaktifkan pemberian lain; kesalahan bukan berarti akses tanpa kata sandi tidak aktif.

Pandanglah ini dengan jernih: selama fitur ini aktif, apa pun yang berjalan sebagai pengguna Anda bisa melakukan apa pun sebagai root tanpa ditanya. Itulah inti tujuannya, dan itulah juga seluruh risikonya.

## Kunci Penandatanganan

Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci ini dan akan digunakan untuk meluncurkan setiap pembaruan potensial dengan mulus.

Anda dapat menemukan tanda tangan untuk rilis ISO mana pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
