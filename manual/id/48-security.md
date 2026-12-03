# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Real Work_ di _Real World_. Di mana kehilangan laptop tidak dapat menyebabkan darurat keamanan. Jadi inilah yang kami lakukan:

1. *Enkripsi full-disk selalu aktif*: Ini adalah langkah terpenting untuk mengamankan perlindungan fisik data Anda. Jika komputer Anda hilang atau dicuri, data terenkripsi sepenuhnya menggunakan LUKS standar (Linux Unified Key Setup).
2. *Firewall diaktifkan secara default*: Semua lalu lintas masuk diblokir secara default, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); query DNS ke resolver milik komputer sendiri di alamat bridge Docker (172.17.0.1), diterima dari rentang alamat privat yang diberikan Docker kepada container-nya; dan multicast DNS (port 5353), yang memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan dan juga mengumumkan nama komputer Anda di sana. Di atas itu, firewall mempertahankan izin standar UFW untuk ping, mendapatkan alamat dari router Anda (DHCP), dan penemuan UPnP. Bahkan ssh mati sampai Anda menyalakannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, mematikan login kata sandi, dan baru kemudian membuka port 22 (dibatasi laju terhadap brute force). Kami bahkan mengunci akses Docker menggunakan setup [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk mencegah container Anda terekspos ke dunia secara tidak sengaja.
3. *Arch selalu memiliki pembaruan terbaru*: Arch, distro yang mendasari Omarchy, adalah distribusi rolling. Ini berarti kerentanan keamanan apa pun yang ditemukan dan ditambal di paket mana pun dengan cepat tersedia untuk diinstal menggunakan `omarchy-update`. Dengan cara itu Anda selalu menjalankan versi terbaru dan paling aman dari semuanya.
4. *Omarchy memelihara paket dan mirror-nya sendiri*: Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM di mesin ARM) dan Omarchy Package Repository miliknya sendiri secara default. Anda dapat menginstal perangkat lunak langsung dari AUR, tetapi instalasi dasar tidak melakukannya — hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.
5. *Cloudflare melindungi kami dari DDoS*: Infrastruktur distribusi Omarchy — ISO, paket Omarchy, mirror Arch — dilindungi di balik perisai DDoS Cloudflare yang tangguh dan dihosting di CDN mereka. Ini memberikan ketersediaan yang luar biasa.

## Mengubah kata sandi Anda

Anda memiliki dua kata sandi pada instalasi terenkripsi: satu yang membuka kunci drive saat boot, dan satu yang Anda gunakan untuk login dan `sudo`. Setup membuat keduanya sama. _Update > Password_ di menu Omarchy mengubah keduanya sekaligus, sehingga keduanya tetap sama: ia meminta kata sandi drive saat ini, lalu yang baru, mengubah kata sandi drive dan kemudian mengatur kata sandi login Anda agar cocok. Tanpa enkripsi drive, ia hanya mengubah kata sandi login Anda. Jika perubahan terinterupsi, jalankan _Update > Password_ lagi: ia meminta kata sandi yang membuka kunci drive sekarang, menyelesaikan perubahan, dan mengatur kata sandi login Anda ke kata sandi tersebut. Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy-drive-password` di terminal.

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak perlu menginstal ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot. Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan menghapus identitas mesin — koneksi jaringan, host keys, dan semuanya. Yang muncul kembali adalah wizard setup dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama mereka sendiri dan kata sandi, yang juga membuka kunci drive jika terenkripsi.

Ia bekerja dengan memulihkan snapshot baseline yang diambil installer, jadi hanya tersedia pada mesin yang diinstal dari ISO Omarchy. Dan pada drive yang diinstal tanpa enkripsi, seperti yang dimungkinkan installer lama, reset adalah penghapusan bukan penghapusan aman, jadi jika datanya sensitif, lakukan instalasi baru sebagai gantinya.

## sudo tanpa kata sandi

Kadang Anda ingin `sudo` berhenti meminta, paling sering ketika agen AI melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Permanen**. Ikon peringatan merah muncul di samping indikator menu bar lainnya saat akses aktif. Klik ikon tersebut atau jalankan perintah lagi untuk mematikan akses. Anda juga dapat meneruskan jumlah menit Anda sendiri (dari 1 sampai 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses berjangka waktu berakhir secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati tenggat. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen bertahan melewati reboot dan tetap aktif sampai Anda menonaktifkannya.

Memperbarui atau menghapus paket pengaturan Omarchy mengakhiri setiap pemberian sementara sebelum dukungan kedaluwarsanya berubah. Jika perintah melaporkan kesalahan otorisasi atau pembersihan, selesaikan sebelum mencoba mengaktifkan pemberian lain; kesalahan tidak berarti akses tanpa kata sandi tidak aktif.

Pahami ini dengan jernih: saat aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa ditanya. Itulah intinya, dan itulah juga seluruh risikonya.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetikkan kata sandi disk: mesin jarak jauh, server rumah, atau mesin yang telah Anda serahkan kepada agen. _Setup > Security > Passwordless Login_ menempatkan kunci yang membuka kunci disk ke dalam image boot, sehingga mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari tidur juga berhenti meminta kata sandi Anda. Jalankan lagi untuk mematikannya, yang menghapus kunci dari disk.

Saat aktif, enkripsi tidak lagi melindungi mesin terhadap seseorang yang mengambilnya: kunci ikut bersamanya. Nyalakan hanya selama Anda membutuhkannya.

## Secure Boot

Omarchy menawarkan UEFI Secure Boot opt-in di x86_64 dengan bootloader dan kernel yang ditandatangani Omarchy. Anda tidak membuat, menyimpan, atau merotasi kunci penandatanganan kernel di mesin Anda: Omarchy menandatangani bootloader dan kernel secara terpusat, dan `omarchy-boot-secure` mendaftarkan Root CA publik Omarchy di samping kunci Microsoft.

Sebelum mengaktifkan Secure Boot, pastikan mesin Anda memenuhi persyaratan berikut:

- **Firmware UEFI x86_64** dengan **TPM 2.0** dan **IOMMU hardware** (Intel VT-d atau AMD-Vi) yang diaktifkan di pengaturan UEFI. BIOS/boot legacy, Mac Intel dan T2, Steam Deck, HP ZBook Ultra G3a 16, dan ARM (`aarch64`) tidak didukung saat ini.
- **`systemd-boot` aktif:** periksa dengan `omarchy-boot-backend`. Jika mesin Anda menggunakan Limine, beralihlah terlebih dahulu dengan _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), yang memerlukan dua boot berhasil untuk selesai, dan konfirmasikan `Switch: active` dengan `omarchy-boot-switch status`. Beralih menghapus snapshot Limine dan dapat menghilangkan entri OS lain dari menu boot.
- **Tidak ada modul DKMS aktif:** di bawah lockdown kernel, modul DKMS unsigned yang dibangun secara lokal tidak dapat dimuat. Hapus paket `*-dkms` apa pun dan pohon sisa di bawah `/var/lib/dkms`, atau beralih ke paket driver Omarchy prebuilt (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (atau kunci `sbctl` yang ada):** firmware Anda harus memungkinkan Anda menghapus kunci Secure Boot ke Setup Mode agar `omarchy-boot-secure` dapat mendaftarkan Root CA Omarchy. Laptop yang firmware-nya menyembunyikan manajemen kunci Secure Boot (seperti banyak model Razer Blade) tidak dapat mendaftarkan CA kustom sampai Omarchy mengirimkan shim yang ditandatangani Microsoft.
- **Kompromi hibernasi:** lockdown kernel memblokir melanjutkan image hibernasi yang tidak terverifikasi, jadi hibernasi tidak tersedia saat Secure Boot diaktifkan.

### Mengaktifkan Secure Boot

1. Jalankan `omarchy update` dan reboot jika kernel baru terinstal.

2. Instal alat setup dan periksa mesin Anda sebelum menyentuh pengaturan UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Jika Anda dual-boot Windows dengan **BitLocker**, tangguhkan BitLocker di Windows PowerShell yang ditinggikan **sebelum** mengubah kunci atau pengaturan Secure Boot apa pun (termasuk pembaruan kunci User Mode), dan siapkan kunci pemulihan BitLocker 48 digit Anda:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Masuk ke UEFI Setup Mode (langkah BIOS satu kali).** Lewati langkah ini jika Anda sudah mengelola kunci dengan `sbctl` di User Mode atau jika Root CA Omarchy sudah terdaftar. Cadangkan kunci kustom apa pun yang ingin Anda pertahankan, reboot ke pengaturan UEFI dengan `systemctl reboot --firmware-setup`, dan hapus **semua** kunci Secure Boot (jangan pilih _Restore Factory Keys_, _Reset All Keys_ milik Dell, atau _Reset BIOS Defaults_):

   | Firmware / Vendor | Tempat masuk ke Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (tetap aktifkan _Enforce Secure Boot_). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Biarkan _Custom Mode_ aktif dan hindari _Reset All Keys_. Pada desktop Dell XPS dengan GPU diskret (seperti XPS 8950/8960), alihkan monitor ke output display terintegrasi jika POST menjadi kosong setelah menghapus kunci. |
   | **ThinkPad / Lenovo** | Gunakan opsi spesifik model di bawah _Security > Secure Boot_ yang menghapus **semua** kunci Secure Boot. Menghapus hanya `PK` dapat membuat `KEK` dan `db` tidak dapat diubah. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktop)** | _Security_ atau _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (atau _Delete all Secure Boot variables_). |

5. Boot kembali ke Omarchy dan aktifkan Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reboot. Banyak board menyalakan Secure Boot secara otomatis setelah pendaftaran; jika board Anda membiarkannya mati, buka pengaturan UEFI dan atur **Secure Boot** ke **Enabled**. Setelah boot kembali ke Omarchy, verifikasi semua 14 pemeriksaan lulus:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Jika Anda dual-boot Windows, boot Windows melalui menu boot firmware Anda untuk memastikan ia menyala dengan bersih. Jika BitLocker ditangguhkan di langkah 3, verifikasi `Confirm-SecureBootUEFI` mengembalikan `True` di PowerShell yang ditinggikan dan lanjutkan BitLocker agar ia menyegel ulang terhadap database Secure Boot yang diperbarui:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Jangan pernah menjalankan `sbctl sign` pada kernel Omarchy atau `systemd-boot` — keduanya tiba sudah ditandatangani oleh Omarchy, dan `omarchy-boot-secure` menolak salinan yang ditandatangani ulang secara lokal.

### Menonaktifkan Secure Boot

1. Jika Anda dual-boot Windows dengan BitLocker, tangguhkan BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) sebelum mengubah pengaturan UEFI Secure Boot atau memulihkan kunci pabrik.
2. Reboot ke pengaturan firmware UEFI dan atur **Secure Boot** ke **Disabled**.
3. Boot kembali ke Omarchy dan jalankan:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` menolak saat firmware masih melaporkan Secure Boot aktif agar Anda tidak secara tidak sengaja membuat mesin Anda tidak dapat boot. Setelah dinonaktifkan, Anda dapat secara opsional memulihkan kunci pabrik di BIOS dan kemudian boot Windows untuk melanjutkan BitLocker.

### Pemecahan masalah

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Hapus paket `*-dkms` yang tercantum dan direktori sisa di bawah `/var/lib/dkms`, atau beralih ke paket prebuilt yang ditandatangani seperti `linux-omarchy-nvidia-open` atau `linux-omarchy-nvidia-580xx`, lalu jalankan ulang `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` atau `db-...`:** Hanya `PK` yang dihapus. Gunakan opsi firmware yang menghapus **semua** kunci Secure Boot, reboot, dan coba lagi `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` atau `Signed systemd-boot loader has an extra signature`:** Hentikan pelacakan path yang dilaporkan dengan `sudo sbctl remove-file <path>`, instal ulang `linux-omarchy` atau `systemd-boot-omarchy-signed`, jalankan `sudo omarchy-boot-rebuild`, dan coba lagi.
- **`Omarchy Secure Boot is enabled` selama factory reset atau pemulihan snapshot lama:** Matikan Secure Boot di firmware dan jalankan `sudo omarchy-boot-secure disable` terlebih dahulu.

## Kunci Penandatanganan

Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci ini dan akan digunakan untuk meluncurkan pembaruan potensial apa pun dengan mulus.

Anda dapat menemukan tanda tangan untuk rilis ISO apa pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
