# Keamanan

Omarchy menganggap keamanan dengan sangat serius. Sistem operasi ini memang dibuat agar bisa Anda gunakan untuk melakukan _Pekerjaan Nyata_ di _Dunia Nyata_. Di mana kehilangan laptop tidak sampai berubah menjadi darurat keamanan. Jadi inilah yang kami lakukan:

1. *Enkripsi full-disk selalu aktif*: Ini adalah langkah terpenting untuk mengamankan perlindungan fisik data Anda. Jika komputer Anda hilang atau dicuri, data terenkripsi sepenuhnya menggunakan LUKS standar (Linux Unified Key Setup).
2. *Firewall aktif secara default*: Semua lalu lintas masuk diblokir secara default, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); kueri DNS ke resolver milik komputer sendiri di alamat bridge Docker (172.17.0.1), yang diterima dari rentang alamat privat yang diberikan Docker ke container-nya; dan multicast DNS (port 5353), yang memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan dan juga mengumumkan nama komputer Anda di sana. Di atas itu semua, firewall mempertahankan izin standar UFW untuk ping, mendapatkan alamat dari router Anda (DHCP), dan penemuan UPnP. Bahkan ssh mati sampai Anda menyalakannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, mematikan login dengan kata sandi, dan baru kemudian membuka port 22 (dibatasi laju terhadap brute force). Kami bahkan mengunci akses Docker menggunakan penyiapan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk mencegah container Anda terekspos ke dunia secara tidak sengaja.
3. *Arch selalu memiliki pembaruan terbaru*: Arch, distro dasar yang menjadi fondasi Omarchy, adalah distribusi rolling. Artinya, setiap kerentanan keamanan yang ditemukan dan diperbaiki di paket apa pun akan dengan cepat tersedia untuk dipasang menggunakan `omarchy-update`. Dengan cara itu Anda selalu menjalankan versi terbaru dan paling aman dari segala sesuatu.
4. *Omarchy memelihara paket dan mirror-nya sendiri*: Omarchy hanya bergantung pada paket dari repository core/extra/multilib milik Arch sendiri (milik Arch Linux ARM di mesin ARM) dan Omarchy Package Repository miliknya sendiri secara default. Anda dapat memasang perangkat lunak langsung dari AUR, tetapi instalasi dasar tidak melakukannya — hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.
5. *Cloudflare melindungi kami dari DDoS*: Infrastruktur distribusi Omarchy — ISO, paket Omarchy, mirror Arch — dilindungi di balik perisai DDoS Cloudflare yang tangguh dan di-host di CDN mereka. Ini memberikan ketersediaan yang sangat baik.

## Mengganti kata sandi Anda

Anda memiliki dua kata sandi pada instalasi terenkripsi: satu yang membuka drive saat boot, dan satu yang Anda gunakan untuk login dan `sudo`. Setup membuat keduanya sama. _Update > Password_ di menu Omarchy mengganti keduanya sekaligus, jadi keduanya tetap sama: ia meminta kata sandi drive saat ini, lalu yang baru, mengganti kata sandi drive, lalu mengatur kata sandi login Anda agar cocok. Tanpa enkripsi drive, ia hanya mengganti kata sandi login Anda. Jika perubahan terputus di tengah jalan, jalankan _Update > Password_ lagi: ia akan meminta kata sandi yang membuka drive sekarang, menyelesaikan perubahan, dan mengatur kata sandi login Anda ke kata sandi tersebut. Untuk mengganti kata sandi drive terenkripsi lain, jalankan `omarchy-drive-password` di terminal.

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak perlu menginstal ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot. Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan membersihkan identitas mesin — koneksi jaringan, host key, dan semuanya. Yang muncul kembali adalah wizard penyiapan dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama mereka sendiri dan kata sandi, yang juga membuka drive jika terenkripsi.

Cara kerjanya adalah dengan memulihkan snapshot baseline yang diambil installer, jadi fitur ini hanya tersedia di mesin yang diinstal dari ISO Omarchy. Dan pada drive yang diinstal tanpa enkripsi, seperti yang diizinkan installer lama, reset adalah penghapusan, bukan penghapusan aman, jadi jika datanya sensitif, lakukan instalasi baru sebagai gantinya. Jika Anda menyalakan Secure Boot, [matikan](#turn-off-secure-boot) sebelum reset. Mesin yang dipindahkan ke systemd-boot untuk Secure Boot akan kembali ke boot loader aslinya, jadi pemilik berikutnya menyiapkan Secure Boot dari awal.

## sudo Tanpa Kata Sandi

Kadang Anda ingin `sudo` berhenti meminta kata sandi, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Permanen**. Ikon peringatan merah muncul di samping indikator bilah menu lain selama akses aktif. Klik ikon tersebut atau jalankan perintah lagi untuk mematikan akses. Anda juga dapat memberikan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses berbatas waktu kedaluwarsa secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati batas waktu. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen tetap bertahan setelah reboot dan tetap aktif sampai Anda menonaktifkannya.

Memperbarui atau menghapus paket pengaturan Omarchy mengakhiri setiap pemberian sementara sebelum dukungan kedaluwarsanya berubah. Jika perintah melaporkan kesalahan otorisasi atau pembersihan, selesaikan sebelum mencoba mengaktifkan pemberian lain; kesalahan tidak berarti akses tanpa kata sandi tidak aktif.

Pahami ini dengan jernih: selama fitur ini aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa diminta. Itulah intinya, dan itulah juga seluruh risikonya.

## Login Tanpa Kata Sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetik kata sandi disk: mesin jarak jauh, server rumahan, atau mesin yang telah Anda serahkan ke agen. _Setup > Security > Passwordless Login_ memasukkan kunci yang membuka disk ke dalam image boot, sehingga mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari sleep juga berhenti meminta kata sandi Anda. Jalankan lagi untuk mematikannya, yang akan menghapus kunci dari disk.

Selama fitur ini aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kunci ikut bersamanya. Nyalakan hanya selama Anda membutuhkannya.

## Secure Boot

Secure Boot membuat komputer Anda memeriksa bahwa bootloader dan kernel telah ditandatangani sebelum memulainya. Beberapa game membutuhkannya, seperti [Fortnite](26-gaming.md#fortnite). Ini bekerja di sebagian besar PC Intel dan AMD. Ini tidak tersedia di mesin ARM (laptop RTX Spark, DGX Spark, laptop Snapdragon, Raspberry Pi), Mac, Steam Deck, atau HP ZBook Ultra G3a 16. ZBook memerlukan workaround sleep yang bertentangan dengan Secure Boot.

### Sebelum Anda mulai

- Jika Anda juga menggunakan Windows dengan BitLocker, [tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa pun di pengaturan UEFI Anda.
- Jalankan `omarchy update` dan reboot jika diminta.
- Di pengaturan UEFI Anda, nyalakan **TPM 2.0** (sering disebut Intel PTT atau AMD fTPM) dan **IOMMU** (Intel VT-d atau AMD-Vi).
- Pengaturan UEFI Anda harus memungkinkan Anda menghapus kunci Secure Boot. Beberapa laptop, seperti banyak Razer Blade, tidak bisa, dan belum dapat menggunakan Secure Boot.
- Cara termudah adalah _Setup > Security > Secure Boot_ di menu Omarchy (`Super + Space`), yang memandu Anda melalui semua langkah di bawah ini dan membuka kembali setelah setiap reboot. Jika item menu itu tidak ada, Secure Boot tidak tersedia di instalasi ini.
- Jalankan `omarchy-boot-backend` terlebih dahulu. Jika hasilnya `limine`, Anda harus menggunakan menu, karena menu itu pertama-tama memindahkan komputer Anda ke systemd-boot, boot loader yang dibutuhkan Secure Boot. Proses itu memerlukan dua kali reboot dan tidak dapat dibatalkan. Pemindahan tersebut menghapus snapshot lama Anda, dan Windows mungkin hilang dari menu boot, jadi pastikan menu boot bawaan komputer Anda dapat memulai Windows sebelum Anda mulai.
- Hibernasi tidak bekerja selama Secure Boot aktif, dan beberapa snapshot lama tidak dapat dipulihkan.

### Menyalakan Secure Boot

1. Periksa apakah komputer Anda siap.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika tidak mencetak apa pun, Anda siap. Jika melaporkan masalah, perbaiki (lihat [Pemecahan Masalah](#troubleshooting)) dan jalankan pemeriksaan lagi.

2. Jika Anda sudah menyiapkan Omarchy Secure Boot dan menyimpan kuncinya, atau Anda mengelola kunci Anda dengan `sbctl`, lewati ke langkah 3. Jika Anda mengandalkan kunci Secure Boot khusus lainnya, berhenti di sini dan periksa dengan siapa pun yang mengelola kunci tersebut. Menghapusnya dapat membuat sistem operasi lain tidak dapat boot. Jika tidak, reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup`, hapus semua kunci Secure Boot seperti yang ditunjukkan dalam tabel di bawah, lalu simpan dan keluar.

3. Kembali di Omarchy, nyalakan Secure Boot dan reboot:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Sebagian besar komputer menyalakan Secure Boot sendiri setelah ini. Jika komputer Anda tidak, nyalakan di pengaturan UEFI Anda. Pada board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**.

5. Periksa bahwa fitur ini bekerja. Setiap baris harus bertuliskan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika Anda menangguhkan BitLocker, boot ke Windows dan [nyalakan kembali](#windows-and-bitlocker).

### Menghapus kunci Secure Boot

Pilih opsi yang menghapus **semua** kunci. Jangan pilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu bervariasi antar model, jadi periksa manual komputer Anda jika Anda tidak dapat menemukannya.

| Merek | Di mana menemukannya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, lalu **Delete All Keys**. Biarkan Custom Mode tetap aktif. Jika layar tetap hitam saat startup setelahnya pada desktop dengan kartu grafis, colokkan monitor ke motherboard sebagai gantinya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada beberapa model, **Reset to Setup Mode** tidak menghapus semuanya. |
| **ASUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, matikan **Provision Factory Default Keys**, lalu _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, lalu konfirmasi saat Anda reboot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** tetap aktif. |

### Windows dan BitLocker

Jika Anda juga menggunakan Windows dengan BitLocker, simpan kunci pemulihan 48 digit Anda di tempat lain selain komputer ini. Sebelum mengubah pengaturan UEFI apa pun, buka terminal sebagai administrator di Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Saat Anda siap menyalakan BitLocker kembali, mulai Windows dari menu boot bawaan komputer Anda dan jalankan ini di terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Mematikan Secure Boot

1. Jika Anda menggunakan Windows dengan BitLocker, [tangguhkan terlebih dahulu](#windows-and-bitlocker).
2. Reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Disabled**.
3. Kembali di Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika Anda menangguhkan BitLocker, boot ke Windows dan [nyalakan kembali](#windows-and-bitlocker).

### Pemecahan Masalah

| Masalah | Perbaikan |
|---|---|
| Pemeriksaan menyebutkan modul DKMS | Secure Boot tidak dapat memuat driver yang dibuat komputer Anda sendiri. Hapus paket `-dkms` yang disebutkannya dan folder sisanya di `/var/lib/dkms`, atau ganti dengan versi bertandatangan Omarchy, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk controller Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver bertandatangan memerlukan `linux-omarchy` sebagai satu-satunya kernel Anda, dan tidak ditahan dari pembaruan. |
| TPM 2.0 tidak ada | Nyalakan **TPM 2.0** (Intel PTT atau AMD fTPM) di pengaturan UEFI Anda. Jika ada pengaturan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Nyalakan **Intel VT-d** atau **AMD-Vi** di pengaturan UEFI Anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy-boot-rebuild` dan reboot. |
| Kesalahan kunci `immutable` selama pendaftaran | Firmware Anda mungkin hanya menghapus satu kunci. Jika Anda menyiapkan dengan kunci baru, gunakan opsi yang menghapus **semua** kunci Secure Boot. |
| `SecureBoot=0` setelah reboot | Nyalakan **Secure Boot** di pengaturan UEFI Anda. Pada board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**. |
| Kesalahan `extra signature` | Alat lain, seperti `sbctl sign`, menandatangani ulang file boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap path yang tercantum pada baris `sbctl tracking`. Jika kesalahan menyebutkan kernel, instal ulang dengan `sudo pacman -S linux-omarchy`. Jika menyebutkan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy-boot-rebuild`. Jangan gunakan `sbctl sign` pada file Omarchy. |
| Factory reset atau pemulihan snapshot menolak berjalan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |

## Kunci Penandatanganan

Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci ini dan akan digunakan untuk meluncurkan setiap pembaruan potensial dengan mulus.

Anda dapat menemukan tanda tangan untuk setiap rilis ISO dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China diawali dengan `omarchy-cn` sebagai gantinya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
