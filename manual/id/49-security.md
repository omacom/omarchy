# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Real Work_ di _Real World_, di mana kehilangan laptop tidak dapat berujung pada keadaan darurat keamanan. Langsung sejak awal, tanpa ada yang perlu Anda atur:

- **ISO Omarchy saat ini mengenkripsi sistem dan berkas Anda.** ISO ini menggunakan LUKS, enkripsi disk Linux standar. Kata sandi disk Anda melindungi berkas Anda jika komputer Anda hilang atau dicuri. Instalasi yang lebih lama mungkin telah diatur tanpa enkripsi.
- **Firewall menyala.** Semua lalu lintas masuk diblokir kecuali sedikit yang dibutuhkan jaringan rumahan. Lihat [firewall](#the-firewall).
- **Perbaikan keamanan tiba dengan cepat.** Arch, distribusi yang menjadi dasar Omarchy, adalah distribusi rolling, jadi perbaikan untuk kerentanan apa pun tersedia segera setelah dikemas. Jalankan `omarchy update` dan Anda mendapatkannya.
- **Perangkat lunak Anda berasal dari daftar pendek sumber.** Lihat [dari mana perangkat lunak Anda berasal](#where-your-software-comes-from).

Sisa bab ini adalah hal-hal yang dapat Anda ubah: kata sandi Anda, kapan mesin meminta kata sandi, cara menyerahkan mesin, dan Secure Boot. Untuk masuk dengan sidik jari dan FIDO2, lihat [autentikasi perangkat keras](38-hardware-authentication.md).

## Mengubah kata sandi Anda

Instalasi terenkripsi memiliki dua kata sandi: satu membuka kunci drive saat boot, yang lainnya untuk masuk dan `sudo`. Setup membuat keduanya sama, dan _Update > Password_ di menu Omarchy (`Super + Space`) mengubah keduanya bersama-sama, jadi keduanya tetap sama. Fitur ini meminta kata sandi drive saat ini, lalu kata sandi baru, mengubah kata sandi drive, lalu mengatur kata sandi masuk Anda agar cocok.

- Pada mesin tanpa enkripsi drive, fitur ini hanya mengubah kata sandi masuk Anda.
- Jika perubahan terinterupsi, jalankan _Update > Password_ lagi. Fitur ini meminta kata sandi yang membuka kunci drive sekarang, menyelesaikan perubahan, dan mengatur kata sandi masuk Anda ke kata sandi tersebut.
- Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy drive password` di terminal.

## Sudo tanpa kata sandi

Kadang Anda ingin `sudo` berhenti bertanya, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Permanen**. Ikon peringatan merah muncul di samping indikator lain di bilah atas selagi akses aktif. Klik ikon tersebut atau jalankan perintah itu lagi untuk mematikan akses. Anda juga dapat memberikan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy security passwordless sudo 30`, atau gunakan `omarchy security passwordless sudo permanent`.

Akses berjangka waktu berakhir secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati batas waktu. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen tetap ada melewati reboot dan tetap aktif hingga Anda menonaktifkannya.

Pembaruan Omarchy dapat mengakhiri akses berjangka waktu lebih awal. Dan jika perintah melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan itu sebelum mencoba lagi: kesalahan tidak berarti akses tanpa kata sandi mati.

Sadari ini dengan jernih: selagi fitur ini menyala, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa diminta. Itulah intinya, dan itulah juga seluruh risikonya.

## Masuk tanpa kata sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetikkan kata sandi disk: mesin jarak jauh, server rumahan, atau mesin yang telah Anda serahkan kepada agen. _Setup > Security > Passwordless Login_ menempatkan kunci yang membuka kunci disk ke dalam citra boot, jadi mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari tidur juga berhenti meminta kata sandi Anda. Jalankan lagi untuk mematikannya, yang menghapus kunci dari disk.

Selagi fitur ini menyala, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kunci itu ikut bersamanya. Aktifkan hanya selama Anda membutuhkannya. (Untuk instalasi mesin semacam itu tanpa campur tangan, lihat [instalasi tanpa pengawasan](06-unattended-installs.md).)

## Kunci SSH

Setiap komputer dengan TPM, chip keamanan yang terpasang di sebagian besar laptop sejak 2016, dapat memiliki kunci SSH sendiri, yang terikat pada chip tersebut. Tidak ada rahasia yang pernah disalin antar komputer Anda, dan kehilangan laptop berarti menghapus satu kunci. Jalankan `omarchy security ssh key` untuk melihat kunci publik komputer ini. Pertama kali, perintah ini membuat satu kunci.

Kunci tersebut bekerja tanpa frasa sandi atau prompt, dan berkasnya tidak berguna di mesin lain mana pun, jadi kunci itu tidak dapat disalin dan digunakan di tempat lain. Program yang berjalan sebagai Anda di komputer ini masih dapat menggunakannya selagi program itu berjalan. Kunci TPM adalah ECDSA, bukan Ed25519, yang diterima oleh GitHub dan OpenSSH.

Komputer tanpa TPM, seperti Mac Apple Silicon, tidak mendapatkan kunci dari Omarchy. Bawa kunci Anda sendiri, dengan frasa sandi.

Untuk menggunakan kunci di antara komputer Anda, masuk dengan `gh auth login` untuk menampilkan Publish dan Revoke di menu SSH.

1. Pilih _Setup > Security > SSH > Publish SSH Key to GitHub_ di setiap komputer, atau jalankan `omarchy security ssh publish`. Perintah ini membuat kunci jika belum ada, menyalinnya, dan membuka halaman GitHub untuk menambahkannya. Beri judul dengan nama komputer, agar Anda dapat membedakannya. Itulah juga yang memungkinkan Anda melakukan `git push` melalui SSH.
2. Di komputer yang ingin Anda masuki, pilih _Setup > Security > SSH > Allow SSH Logins_ dan pilih untuk mengambil kunci Anda dari GitHub.
3. Ketika Anda menambah atau memensiunkan komputer, pilih _Setup > Security > SSH > Sync SSH Keys from GitHub_ (atau jalankan `omarchy security ssh sync`) di komputer yang Anda masuki. Perintah ini menambahkan kunci yang diterbitkan sejak saat itu dan menghapus kunci yang telah Anda hapus dari GitHub. Kunci yang Anda tambahkan secara manual dibiarkan saja. Setiap akun dipatok ke ID akun GitHub-nya, jadi jika orang lain pernah mengambil alih nama pengguna Anda, sinkronisasi menolak daripada membiarkan kunci mereka masuk. Setelah mengganti nama akun Anda sendiri, sinkronkan nama baru tersebut.

Untuk memensiunkan komputer, atau memutus komputer yang hilang, pilih _Setup > Security > SSH > Revoke SSH Key on GitHub_ (atau jalankan `omarchy security ssh revoke`). Perintah ini membuka halaman kunci Anda di GitHub dan menunjukkan sidik jari komputer ini, agar Anda dapat menghapus kunci yang tepat, lalu sinkronkan seperti pada langkah 3. Jika Anda menghapus kunci terakhir di akun GitHub Anda, sinkronisasi menolak daripada mengunci Anda keluar, jadi hapus baris `github:`-nya dari `~/.ssh/authorized_keys` secara manual.

Jika setiap kunci pada akun yang disinkronkan sudah memiliki pembatasan SSH lokal, sinkronisasi mencatat ID akun GitHub-nya dalam komentar `# omarchy-ssh-sync` di `~/.ssh/authorized_keys`. Hapus komentar tersebut untuk berhenti menyinkronkan sambil tetap menyimpan kunci Anda yang dibatasi.

GitHub menghapus kunci yang belum digunakan dengannya selama satu tahun. Komputer yang hanya pernah masuk ke komputer Anda yang lain akan terlepas dengan cara itu, dan sinkronisasi berikutnya menghapus aksesnya.

## Agen SSH

Di komputer dengan TPM, Omarchy menjalankan agen SSH langsung sejak awal: agen TPM, yang menyimpan kunci komputer ini. Kunci lain yang Anda tambahkan dengan `ssh-add` diteruskan ke agen OpenSSH sendiri di belakangnya, jadi satu agen melayani keduanya, dan Anda mengetikkan frasa sandi kunci sekali per sesi masuk.

Jika Anda mengatur agen gcr yang lebih lama sebelumnya, Omarchy membiarkannya saja. Pilih _Setup > Security > SSH > Switch SSH to TPM_ untuk beralih, lalu keluar dan masuk kembali. Perintah ini membuat kunci komputer ini, dan jika `~/.ssh/config` mengirim ssh ke gcr, perintah ini mengarahkan baris tersebut ke agen TPM dan menyimpan berkas lama sebagai `~/.ssh/config.bak`. Jalankan `ssh-add path/to/private-key` setelah setiap sesi masuk untuk membuka kunci yang dulu dibuka gcr dari gantungan kunci Anda.

Jika Anda menggunakan 1Password untuk SSH, baris `IdentityAgent`-nya di `~/.ssh/config` mengirim ssh melewati kunci komputer ini, dan `omarchy security ssh key` mengatakan demikian. Hapus baris tersebut untuk menggunakan kunci TPM, atau simpan keduanya: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` menunjukkan cara membiarkan agen TPM menjangkau kunci 1Password juga.

## Firewall

Firewall menyala secara default dan memblokir semua lalu lintas masuk, dengan beberapa pengecualian:

| Yang diizinkan masuk | Alasan |
| --- | --- |
| Port 53317 | Berbagi berkas [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan. Ini juga mengumumkan nama komputer Anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Izin standar UFW, termasuk mendapatkan alamat dari router Anda |
| Kueri DNS dari kontainer Docker | Diterima hanya di alamat bridge Docker (172.17.0.1), resolver milik komputer itu sendiri, dari rentang alamat privat yang diberikan Docker kepada kontainernya |

Dua hal lagi dikunci yang mungkin Anda harapkan terbuka:

- **SSH mati** hingga Anda menyalakannya melalui _Setup > Security > SSH > Allow SSH Logins_, yang mengotorisasi kunci SSH Anda, mematikan masuk dengan kata sandi, dan baru kemudian membuka port 22 (dibatasi lajunya terhadap brute force). _Stop SSH Logins_ di menu yang sama mematikannya lagi.
- **Docker tidak dapat membuka port ke dunia luar secara tidak sengaja.** Omarchy menggunakan setup [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menjaga kontainer Anda agar tidak terekspos.

## Dari mana perangkat lunak Anda berasal

Secara default, Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri. Anda dapat menginstal perangkat lunak dari AUR, tetapi instalasi dasar tidak melakukannya. Hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.

Infrastruktur distribusi Omarchy (ISO, paket Omarchy, mirror Arch) dihosting di CDN Cloudflare, di balik perlindungan DDoS-nya, yang membuatnya tetap tersedia. Semuanya ditandatangani, lihat [kunci penandatanganan](#signing-keys).

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak harus menginstal ulang mesin itu. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot.

Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan menghapus identitas mesin: koneksi jaringan, kunci host, dan semuanya. Yang muncul kembali adalah wizard setup dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama dan kata sandi mereka sendiri, yang juga membuka kunci drive jika terenkripsi.

Tiga hal yang perlu diketahui terlebih dahulu:

- Ini bekerja dengan memulihkan [snapshot](48-system-snapshots.md) baseline yang diambil installer, jadi ini hanya tersedia pada mesin yang diinstal dari ISO Omarchy.
- Reset pabrik bukanlah penghapusan aman. Pada drive yang tidak terenkripsi ini menghapus berkas Anda, dan pada drive terenkripsi ini mengubah kata sandi tanpa mengenkripsi ulang apa yang ada di sana. Jika datanya sensitif, gunakan prosedur penghapusan aman dari produsen drive sebelum menginstal ulang dan menyerahkan mesin.
- Jika Anda menyalakan Secure Boot, [matikan](#turn-off-secure-boot) sebelum reset. Mesin yang dipindahkan ke systemd-boot untuk Secure Boot kembali ke bootloader aslinya, jadi pemilik berikutnya mengatur Secure Boot dari awal.

## Kunci Penandatanganan

Setiap ISO dan paket Omarchy ditandatangani, jadi Anda dapat memeriksa bahwa apa yang Anda unduh adalah apa yang diterbitkan Omarchy. Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga memuatnya, dan begitulah setiap perubahan kunci di masa mendatang mencapai mesin Anda.

Anda dapat menemukan tanda tangan untuk setiap rilis ISO dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi Tiongkok diawali dengan `omarchy-cn` sebagai gantinya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer Anda memeriksa bahwa bootloader (program kecil yang memulai Omarchy) dan kernel ditandatangani sebelum memulainya, jadi tidak ada yang telah diubah secara diam-diam dapat dimuat saat boot. Anda tidak membutuhkannya untuk penggunaan sehari-hari, tetapi beberapa game membutuhkannya, seperti [Fortnite](23-gaming.md#fortnite).

Ini bekerja pada sebagian besar PC Intel dan AMD, dan pada mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti laptop Snapdragon yang didukung). Ini tidak tersedia pada Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, atau mesin ARM tanpa TPM 2.0 atau manajemen kunci UEFI Secure Boot. ZBook membutuhkan solusi sementara untuk tidur yang bertentangan dengan Secure Boot.

Cara termudah untuk mengaturnya adalah _Setup > Security > Secure Boot_ di menu Omarchy (`Super + Space`), yang memandu Anda melalui setup dan terbuka kembali setelah setiap reboot. Jika item menu tersebut tidak ada, Secure Boot tidak tersedia pada instalasi ini. Langkah-langkah di bawah ini adalah hal yang sama yang dilakukan secara manual. Pada motherboard MSI, periksa juga preset firmware pada langkah 4 dari [Mengaktifkan Secure Boot](#turn-on-secure-boot).

Beberapa langkah terjadi di pengaturan UEFI Anda, layar setup firmware yang dulu disebut BIOS. `systemctl reboot --firmware-setup` memulai ulang langsung ke dalamnya.

### Sebelum Anda mulai

Ketahui apa yang Anda lepaskan:

- Hibernasi tidak bekerja selagi Secure Boot menyala.
- Beberapa snapshot yang lebih lama tidak dapat dipulihkan.

Lalu periksa masing-masing hal ini:

- **Windows dengan BitLocker?** [Tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa pun di pengaturan UEFI Anda.
- **Sudah terbaru?** Jalankan `omarchy update` dan reboot jika diminta.
- **TPM 2.0 dan IOMMU menyala?** Di pengaturan UEFI Anda, nyalakan **TPM 2.0**, chip keamanan di komputer Anda (sering disebut Intel PTT atau AMD fTPM), dan **IOMMU**, yang membatasi apa yang dapat dijangkau perangkat di memori (Intel VT-d atau AMD-Vi).
- **Dapatkah Anda menghapus kunci Secure Boot?** Pengaturan UEFI Anda harus memungkinkannya. Beberapa laptop, seperti banyak Razer Blade, tidak dapat melakukannya, dan belum dapat menggunakan Secure Boot.
- **Masih menggunakan Limine dengan disk MBR?** Sebelum Omarchy dapat beralih ke systemd-boot untuk Secure Boot, disk yang menyimpan partisi sistem EFI Anda harus menggunakan GPT. Pengalihan berhenti sebelum membuat perubahan jika menemukan MBR (`dos`).
- **Bootloader yang mana?** Jalankan `omarchy boot backend`. Jika hasilnya `limine`, Anda harus menggunakan menu daripada langkah-langkah di bawah ini, karena menu itu pertama-tama memindahkan komputer Anda ke systemd-boot, bootloader yang dibutuhkan Secure Boot. Itu memerlukan dua reboot dan tidak dapat dibatalkan. Pemindahan tersebut menghapus snapshot Anda yang lebih lama, dan Windows mungkin terlepas dari menu boot, jadi pastikan menu boot milik komputer Anda sendiri dapat memulai Windows sebelum Anda mulai.

### Mengaktifkan Secure Boot

1. Periksa apakah komputer Anda siap.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika tidak mencetak apa pun, Anda siap. Jika melaporkan masalah, perbaiki (lihat [Pemecahan masalah](#troubleshooting)) dan jalankan pemeriksaan lagi.

2. Jika Anda sudah mengatur Omarchy Secure Boot dan menyimpan kuncinya, atau Anda mengelola kunci Anda dengan `sbctl`, lewati ke langkah 3. Jika Anda mengandalkan kunci Secure Boot kustom lain, berhenti di sini dan periksa dengan siapa pun yang mengelola kunci tersebut. Menghapusnya dapat menghentikan sistem operasi lain dari boot. Jika tidak, reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup`, hapus semua kunci Secure Boot seperti yang ditunjukkan dalam tabel di bawah ini, lalu simpan dan keluar.

3. Kembali di Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pada Snapdragon X2 HP OmniBook Ultra 14, reboot langsung ke pengaturan UEFI dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Enabled** sebelum boot Omarchy. Pada boot pertama segera setelah **Clear All Secure Boot Keys**, firmware HP dapat menghapus kunci yang baru didaftarkan sekali (bahkan ketika masuk UEFI secara langsung); jika UEFI masih menunjukkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftarkan sekali lagi, lalu aktifkan **Secure Boot** di UEFI. Pada model lain, reboot seperti biasa.

4. Sebagian besar komputer mengaktifkan Secure Boot sendiri setelah ini. Jika komputer Anda tidak melakukannya, nyalakan di pengaturan UEFI Anda. Pada motherboard ASUS, atur juga **OS Type** ke **Windows UEFI Mode**.

   Pada motherboard MSI, jika pengaturan UEFI Anda memiliki opsi **Secure Boot Preset**, pastikan diatur ke **Maximum Security**, bahkan jika Secure Boot menyala secara otomatis. Lakukan ini sebelum melanjutkan BitLocker jika Anda menangguhkannya. Preset **Hardware/OS Compatibility** dapat mengizinkan komponen boot yang gagal dalam pemeriksaan tanda tangan.

5. Periksa bahwa ini bekerja. Setiap baris harus mengatakan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika Anda menangguhkan BitLocker, boot ke Windows dan [nyalakan kembali](#windows-and-bitlocker).

### Menghapus kunci Secure Boot

Pilih opsi yang menghapus **semua** kunci. Jangan pilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeda-beda antar model, jadi periksa manual komputer Anda jika Anda tidak dapat menemukannya.

| Merek | Di mana menemukannya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, lalu **Delete All Keys**. Biarkan Custom Mode menyala. Pada model dengan menu _Security_ InsydeH2O (seperti XPS 13 DX13260), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, lalu di bawah _Expert Key Management_ aktifkan **Custom Mode** dan atur **Delete all Keys** ke **YES**; terima kode konfirmasi apa pun yang ditunjukkan saat reboot. Lihat [Pemecahan masalah](#troubleshooting). Jika layar tetap hitam saat startup setelahnya pada desktop dengan kartu grafis, colokkan monitor ke motherboard sebagai gantinya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada beberapa model, **Reset to Setup Mode** tidak menghapus semuanya. |
| **ASUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, matikan **Provision Factory Default Keys**, lalu _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Reset to Setup Mode_. Jawab tidak jika ditawari **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ pada OmniBook): **Clear All Secure Boot Keys**, lalu konfirmasi ketika Anda reboot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** menyala. |

### Windows dan BitLocker

BitLocker adalah enkripsi disk Windows, dan ini dapat menuntut kunci pemulihannya ketika setup boot berubah. Jadi jika Anda juga menggunakan Windows dengan BitLocker, tangguhkan selagi Anda mengatur Secure Boot. (Menangguhkan sudah cukup di sini. Menginstal Omarchy di samping Windows berbeda: untuk itu, BitLocker harus [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit Anda di tempat selain komputer ini. Lalu, sebelum mengubah pengaturan UEFI apa pun, buka terminal sebagai administrator di Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ketika Anda siap menyalakan BitLocker kembali, mulai Windows dari menu boot milik komputer Anda sendiri dan jalankan ini di terminal administrator.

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

### Pemecahan masalah

| Masalah | Perbaikan |
|---|---|
| Pemeriksaan menyebutkan modul DKMS | Modul DKMS adalah driver yang dibangun sendiri oleh komputer Anda, dan Secure Boot tidak dapat memuatnya. Hapus paket `-dkms` yang disebutkannya dan folder sisanya di `/var/lib/dkms`, atau ganti dengan versi Omarchy yang ditandatangani, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk kontroler Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver yang ditandatangani membutuhkan `linux-omarchy` sebagai satu-satunya kernel Anda, dan tidak ditahan dari pembaruan. |
| TPM 2.0 hilang | Nyalakan **TPM 2.0** (Intel PTT atau AMD fTPM) di pengaturan UEFI Anda. Jika ada pengaturan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Nyalakan **Intel VT-d** atau **AMD-Vi** di pengaturan UEFI Anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan reboot. |
| Kesalahan kunci `immutable` selama pendaftaran | Firmware Anda mungkin hanya menghapus satu kunci. Jika Anda mengatur dengan kunci baru, gunakan opsi yang menghapus **semua** kunci Secure Boot. |
| Setup terus meminta Anda menghapus kunci, atau UEFI hanya menawarkan **Audit Mode** | Pada firmware Dell yang terdampak, hapus semua kunci Secure Boot dan pilih **Audit Mode** di UEFI. Pada firmware InsydeH2O XPS 13 DX13260 (tab _Security_), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, lalu di bawah _Expert Key Management_ atur **Custom Mode** ke **Enabled** dan **Delete all Keys** ke **YES**, dan terima kode konfirmasi yang ditunjukkan saat reboot. Penegakan Secure Boot tetap mati selagi firmware berada dalam Audit Mode. Boot Omarchy dan buka _Setup > Security > Secure Boot_. Pilih **Re-enroll Secure Boot keys** jika ditawarkan, lalu konfirmasi **Enable Secure Boot now?** dan ikuti instruksi reboot wizard. |
| `SecureBoot=0` setelah reboot | Nyalakan **Secure Boot** di pengaturan UEFI Anda. Pada motherboard ASUS, atur juga **OS Type** ke **Windows UEFI Mode**. |
| Kesalahan `extra signature` | Alat lain, seperti `sbctl sign`, menandatangani ulang berkas boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap path yang tercantum pada baris `sbctl tracking`. Jika kesalahan menyebutkan kernel, instal ulang dengan `sudo pacman -S linux-omarchy`. Jika menyebutkan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Lalu jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada berkas Omarchy. |
| Reset pabrik atau pemulihan snapshot menolak berjalan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
