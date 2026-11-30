# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Real Work_ di _Real World_. Di mana kehilangan laptop tidak dapat menyebabkan darurat keamanan. Jadi inilah yang kami lakukan:

1. *Enkripsi disk penuh selalu aktif*: Ini adalah langkah terpenting untuk mengamankan perlindungan fisik data Anda. Jika komputer Anda hilang atau dicuri, datanya terenkripsi penuh menggunakan LUKS standar (Linux Unified Key Setup).
2. *Firewall diaktifkan secara default*: Semua lalu lintas masuk diblokir secara default, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); kueri DNS ke resolver milik komputer sendiri di alamat bridge Docker (172.17.0.1), diterima dari rentang alamat privat yang diberikan Docker kepada container-nya; dan multicast DNS (port 5353), yang memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan dan juga mengumumkan nama komputer Anda di sana. Di atas itu, firewall mempertahankan izin standar UFW untuk ping, mendapatkan alamat dari router Anda (DHCP), dan penemuan UPnP. Bahkan ssh mati sampai Anda menyalakannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, mematikan login kata sandi, dan baru kemudian membuka port 22 (dibatasi lajunya terhadap brute force). Kami bahkan mengunci akses Docker menggunakan pengaturan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk mencegah container Anda terekspos ke dunia secara tidak sengaja.
3. *Arch selalu memiliki pembaruan terbaru*: Arch, distro dasar yang menjadi fondasi Omarchy, adalah distribusi rolling. Ini berarti setiap kerentanan keamanan yang ditemukan dan diperbaiki di paket mana pun dengan cepat tersedia untuk diinstal menggunakan `omarchy-update`. Dengan cara itu Anda selalu menjalankan versi terbaru dan paling aman dari segala sesuatu.
4. *Omarchy memelihara paket dan mirror-nya sendiri*: Omarchy hanya bergantung pada paket dari repositori core/extra/multilib milik Arch sendiri (Arch Linux ARM pada mesin ARM, plus Asahi ALARM pada Apple Silicon) dan Omarchy Package Repository miliknya sendiri secara default. Anda dapat menginstal perangkat lunak langsung dari AUR, tetapi instalasi dasar tidak melakukannya — hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.
5. *Cloudflare melindungi kami dari DDoS*: Infrastruktur distribusi Omarchy — ISO, paket Omarchy, mirror Arch — dilindungi di balik perisai DDoS Cloudflare yang tangguh dan dihosting di CDN mereka. Ini memberikan ketersediaan yang luar biasa.

## Mengganti kata sandi Anda

Anda memiliki dua kata sandi pada instalasi terenkripsi: satu yang membuka kunci drive saat boot, dan satu yang Anda gunakan untuk login dan `sudo`. Setup membuatnya sama. _Update > Password_ di menu Omarchy mengganti keduanya sekaligus, sehingga keduanya tetap sama: ia meminta kata sandi drive saat ini, lalu yang baru, mengganti kata sandi drive, lalu mengatur kata sandi login Anda agar cocok. Tanpa enkripsi drive, ia hanya mengganti kata sandi login Anda. Jika perubahan terputus, jalankan _Update > Password_ lagi: ia meminta kata sandi yang membuka kunci drive sekarang, menyelesaikan perubahan, dan mengatur kata sandi login Anda ke kata sandi tersebut. Untuk mengganti kata sandi drive terenkripsi lain, jalankan `omarchy-drive-password` di terminal.

## Menyerahkan mesin yang sudah pernah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak perlu menginstal ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot. Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan membersihkan identitas mesin — koneksi jaringan, host key, dan semuanya. Yang muncul kembali adalah wizard setup dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama, kata sandi, dan kata sandi enkripsi mereka sendiri.

Cara kerjanya adalah dengan memulihkan snapshot baseline yang diambil installer, jadi ini hanya tersedia pada mesin yang diinstal dari ISO Omarchy. Dan pada drive yang diinstal tanpa enkripsi, seperti yang dimungkinkan installer yang lebih lama, reset adalah penghapusan, bukan hapus aman, jadi jika datanya sensitif, lakukan instalasi baru sebagai gantinya.

## sudo tanpa kata sandi

Kadang Anda ingin `sudo` berhenti bertanya, paling sering ketika agen AI sedang melakukan pekerjaan sistem dalam waktu lama untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Permanen**. Ikon peringatan merah muncul di samping indikator bilah menu lainnya selama akses aktif. Klik ikon tersebut atau jalankan perintahnya lagi untuk mematikan akses. Anda juga dapat memberikan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses berjangka waktu kedaluwarsa secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati tenggat. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen bertahan melalui reboot dan tetap aktif hingga Anda menonaktifkannya.

Memperbarui atau menghapus paket pengaturan Omarchy mengakhiri setiap pemberian sementara sebelum dukungan kedaluwarsanya berubah. Jika perintah melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan tersebut sebelum mencoba mengaktifkan pemberian lain; kesalahan tidak berarti akses tanpa kata sandi tidak aktif.

Pahamilah ini dengan jernih: selama aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa ditanya. Itulah intinya, dan itulah juga seluruh risikonya.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetikkan kata sandi disk: mesin jarak jauh, server rumahan, atau mesin yang telah Anda serahkan kepada agen. _Setup > Security > Passwordless Login_ menempatkan kunci yang membuka kunci disk ke dalam citra boot, sehingga mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari tidur juga berhenti meminta kata sandi Anda. Jalankan lagi untuk mematikannya, yang menghapus kunci dari disk.

Selama aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kuncinya ikut bersamanya. Nyalakan hanya selama Anda membutuhkannya.

## Kunci Penandatanganan

Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci ini dan akan digunakan untuk meluncurkan setiap pembaruan potensial dengan mulus.

Anda dapat menemukan tanda tangan untuk rilis ISO apa pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
