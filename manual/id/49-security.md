# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Pekerjaan Nyata_ di _Dunia Nyata_, di mana kehilangan laptop tidak dapat berujung pada keadaan darurat keamanan. Langsung sejak awal, tanpa ada yang perlu Anda atur:

- **ISO Omarchy saat ini mengenkripsi sistem dan berkas Anda.** Ia menggunakan LUKS, enkripsi disk Linux standar. Kata sandi disk Anda melindungi berkas Anda jika komputer Anda hilang atau dicuri. Instalasi yang lebih lama mungkin telah diatur tanpa enkripsi.
- **Firewall menyala.** Semua lalu lintas masuk diblokir kecuali sedikit yang dibutuhkan jaringan rumah. Lihat [firewall](#the-firewall).
- **Perbaikan keamanan tiba dengan cepat.** Arch, distribusi yang menjadi dasar Omarchy, adalah distribusi rolling, jadi perbaikan untuk kerentanan apa pun tersedia segera setelah dikemas. Jalankan `omarchy update` dan Anda mendapatkannya.
- **Perangkat lunak Anda berasal dari daftar sumber yang singkat.** Lihat [dari mana perangkat lunak Anda berasal](#where-your-software-comes-from).

Sisa bab ini adalah hal yang dapat Anda ubah: kata sandi Anda, kapan mesin meminta kata sandi, cara menyerahkan mesin, dan Secure Boot. Untuk login sidik jari dan FIDO2, lihat [autentikasi perangkat keras](38-hardware-authentication.md).

## Mengubah kata sandi Anda

Instalasi terenkripsi memiliki dua kata sandi: satu membuka kunci drive saat boot, yang lain untuk login dan `sudo`. Pengaturan awal membuatnya sama, dan _Update > Password_ di menu Omarchy (`Super + Space`) mengubah keduanya bersamaan, jadi keduanya tetap sama. Ia meminta kata sandi drive saat ini, lalu kata sandi baru, mengubah kata sandi drive, lalu mengatur kata sandi login Anda agar cocok.

- Di mesin tanpa enkripsi drive, ia hanya mengubah kata sandi login Anda.
- Jika perubahan terputus, jalankan _Update > Password_ lagi. Ia meminta kata sandi yang membuka kunci drive saat ini, menyelesaikan perubahan, dan mengatur kata sandi login Anda ke kata sandi tersebut.
- Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy drive password` di terminal.

## sudo tanpa kata sandi

Terkadang Anda ingin `sudo` berhenti meminta kata sandi, paling sering saat agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Secara Permanen**. Ikon peringatan merah muncul di samping indikator lain di bilah atas selagi akses aktif. Klik ikon itu atau jalankan perintahnya lagi untuk mematikan akses. Anda juga dapat memberikan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy security passwordless sudo 30`, atau gunakan `omarchy security passwordless sudo permanent`.

Akses berjangka waktu kedaluwarsa secara otomatis, termasuk segera setelah melanjutkan dari suspend yang melewati tenggat. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen bertahan melewati reboot dan tetap aktif hingga Anda menonaktifkannya.

Pembaruan Omarchy dapat mengakhiri akses berjangka waktu lebih awal. Dan jika perintah tersebut melaporkan kesalahan otorisasi atau pembersihan, selesaikan sebelum mencoba lagi: kesalahan tidak berarti akses tanpa kata sandi dalam keadaan mati.

Pahami ini dengan jernih: selagi aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa ditanya. Itulah intinya, dan itulah juga seluruh risikonya.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetikkan kata sandi disk: mesin jarak jauh, server rumah, atau mesin yang Anda serahkan ke agen. _Setup > Security > Passwordless Login_ memasukkan kunci yang membuka kunci disk ke dalam citra boot, jadi mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari tidur juga berhenti meminta kata sandi Anda. Jalankan lagi untuk mematikannya, yang menghapus kunci dari disk.

Selagi aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kuncinya ikut bersamanya. Aktifkan hanya selama Anda membutuhkannya. (Untuk instalasi tanpa campur tangan mesin semacam itu, lihat [instalasi tanpa pengawasan](06-unattended-installs.md).)

## Agen SSH

Jika kunci SSH Anda memiliki frasa sandi, Anda akan dimintanya setiap kali Anda `ssh` atau `git push`. Agen SSH menyimpan kunci yang sudah dibuka untuk Anda, jadi Anda mengetikkan frasa sandi sekali. Omarchy tidak menjalankannya secara bawaan, tetapi mengaktifkannya hanya satu langkah:

1. Pilih _Setup > Security > SSH Agent_ di menu Omarchy.
2. Keluar dan masuk kembali, agar setiap aplikasi mengetahuinya.

Pertama kali Anda menggunakan kunci dengan frasa sandi, sebuah dialog akan memintanya, dengan opsi untuk mengingatnya di keyring Anda agar Anda tidak diminta lagi.

Untuk mematikannya, pilih _Remove > Services > SSH Agent_, dan keluar lalu masuk kembali.

Jika Anda menggunakan 1Password untuk kunci SSH Anda, Anda tidak memerlukan ini. 1Password memiliki agennya sendiri.

## Firewall

Firewall menyala secara bawaan dan memblokir semua lalu lintas masuk, dengan beberapa pengecualian:

| Yang diizinkan masuk | Alasan |
| --- | --- |
| Port 53317 | Berbagi berkas [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan. Ia juga mengumumkan nama komputer Anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Izin standar UFW, termasuk mendapatkan alamat dari router Anda |
| Kueri DNS dari container Docker | Diterima hanya di alamat bridge Docker (172.17.0.1), resolver milik komputer itu sendiri, dari rentang alamat privat yang diberikan Docker ke container-nya |

Dua hal lain dikunci yang mungkin Anda kira terbuka:

- **SSH mati** hingga Anda mengaktifkannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, mematikan login dengan kata sandi, dan baru kemudian membuka port 22 (dibatasi kecepatannya terhadap brute force).
- **Docker tidak dapat membuka port ke dunia tanpa sengaja.** Omarchy menggunakan pengaturan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menjaga container Anda agar tidak terekspos.

## Dari mana perangkat lunak Anda berasal

Secara bawaan, Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM di mesin ARM) dan Omarchy Package Repository miliknya sendiri. Anda dapat menginstal perangkat lunak dari AUR, tetapi instalasi dasar tidak melakukannya. Hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.

Infrastruktur distribusi Omarchy (ISO, paket Omarchy, mirror Arch) dihosting di CDN Cloudflare, di balik perlindungan DDoS-nya, yang membuatnya tetap tersedia. Semuanya ditandatangani, lihat [kunci penandatanganan](#signing-keys).

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda ke orang lain, Anda tidak harus menginstal ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot.

Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan menghapus identitas mesin: koneksi jaringan, host key, dan semuanya. Yang muncul kembali adalah wizard pengaturan dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama mereka sendiri dan kata sandi, yang juga membuka kunci drive jika terenkripsi.

Tiga hal yang perlu diketahui terlebih dahulu:

- Ia bekerja dengan memulihkan [snapshot](48-system-snapshots.md) dasar yang diambil installer, jadi hanya tersedia di mesin yang diinstal dari ISO Omarchy.
- Reset pabrik bukan penghapusan aman. Di drive yang tidak terenkripsi ia menghapus berkas Anda, dan di drive terenkripsi ia mengubah kata sandi tanpa mengenkripsi ulang apa yang ada di sana. Jika datanya sensitif, gunakan prosedur secure erase dari produsen drive sebelum menginstal ulang dan menyerahkan mesin.
- Jika Anda mengaktifkan Secure Boot, [matikan](#turn-off-secure-boot) sebelum reset. Mesin yang dipindahkan ke systemd-boot untuk Secure Boot akan kembali ke bootloader aslinya, jadi pemilik berikutnya mengatur Secure Boot dari awal.

## Kunci Penandatanganan

Setiap ISO dan paket Omarchy ditandatangani, jadi Anda dapat memeriksa bahwa yang Anda unduh adalah yang diterbitkan Omarchy. Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga memuatnya, dan merupakan cara setiap perubahan kunci di masa mendatang mencapai mesin Anda.

Anda dapat menemukan tanda tangan untuk rilis ISO apa pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China diawali dengan `omarchy-cn` sebagai gantinya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer Anda memeriksa bahwa bootloader (program kecil yang memulai Omarchy) dan kernel ditandatangani sebelum memulainya, jadi tidak ada yang sudah diubah-ubah dapat dimuat saat boot. Anda tidak membutuhkannya untuk penggunaan sehari-hari, tetapi beberapa game membutuhkannya, seperti [Fortnite](23-gaming.md#fortnite).

Ia bekerja di sebagian besar PC Intel dan AMD, dan di mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti laptop Snapdragon yang didukung). Ia tidak tersedia di Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, atau mesin ARM tanpa TPM 2.0 atau manajemen kunci UEFI Secure Boot. ZBook membutuhkan workaround tidur yang bertentangan dengan Secure Boot.

Cara termudah untuk mengaturnya adalah _Setup > Security > Secure Boot_ di menu Omarchy (`Super + Space`), yang memandu Anda melalui semua hal di bawah ini dan terbuka kembali setelah setiap reboot. Jika item menu itu tidak ada, Secure Boot tidak tersedia di instalasi ini. Langkah-langkah di bawah ini adalah hal yang sama yang dilakukan secara manual.

Beberapa langkah terjadi di pengaturan UEFI Anda, layar pengaturan firmware yang dulu disebut BIOS. `systemctl reboot --firmware-setup` memulai ulang langsung ke sana.

### Sebelum Anda mulai

Ketahui apa yang Anda lepaskan:

- Hibernasi tidak bekerja selagi Secure Boot aktif.
- Beberapa snapshot yang lebih lama tidak dapat dipulihkan.

Lalu periksa setiap hal berikut:

- **Windows dengan BitLocker?** [Tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa pun di pengaturan UEFI Anda.
- **Sudah mutakhir?** Jalankan `omarchy update` dan reboot jika diminta.
- **TPM 2.0 dan IOMMU aktif?** Di pengaturan UEFI Anda, aktifkan **TPM 2.0**, chip keamanan di komputer Anda (sering disebut Intel PTT atau AMD fTPM), dan **IOMMU**, yang membatasi apa yang dapat dijangkau perangkat di memori (Intel VT-d atau AMD-Vi).
- **Bisakah Anda menghapus kunci Secure Boot?** Pengaturan UEFI Anda harus mengizinkannya. Beberapa laptop, seperti banyak Razer Blade, tidak mengizinkan, dan belum dapat menggunakan Secure Boot.
- **Masih di Limine dengan disk MBR?** Sebelum Omarchy dapat beralih ke systemd-boot untuk Secure Boot, disk yang menyimpan partisi sistem EFI Anda harus menggunakan GPT. Peralihan berhenti sebelum membuat perubahan jika menemukan MBR (`dos`).
- **Bootloader yang mana?** Jalankan `omarchy boot backend`. Jika hasilnya `limine`, Anda harus menggunakan menu daripada langkah-langkah di bawah ini, karena ia pertama-tama memindahkan komputer Anda ke systemd-boot, bootloader yang dibutuhkan Secure Boot. Itu membutuhkan dua kali reboot dan tidak dapat dibatalkan. Pemindahan tersebut menghapus snapshot lama Anda, dan Windows mungkin hilang dari menu boot, jadi pastikan menu boot bawaan komputer Anda dapat memulai Windows sebelum Anda mulai.

### Mengaktifkan Secure Boot

1. Periksa apakah komputer Anda siap.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika tidak mencetak apa pun, Anda siap. Jika melaporkan masalah, perbaiki (lihat [Pemecahan masalah](#troubleshooting)) dan jalankan pemeriksaan lagi.

2. Jika Anda sudah mengatur Omarchy Secure Boot dan mempertahankan kuncinya, atau Anda mengelola kunci Anda dengan `sbctl`, lewati ke langkah 3. Jika Anda mengandalkan kunci Secure Boot kustom lain, berhenti di sini dan periksa dengan siapa pun yang mengelola kunci tersebut. Menghapusnya dapat membuat sistem operasi lain berhenti boot. Jika tidak, reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup`, hapus semua kunci Secure Boot seperti yang ditunjukkan di tabel di bawah, lalu simpan dan keluar.

3. Kembali di Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Di Snapdragon X2 HP OmniBook Ultra 14, reboot langsung ke pengaturan UEFI dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Enabled** sebelum boot Omarchy. Pada boot pertama segera setelah **Clear All Secure Boot Keys**, firmware HP dapat menghapus kunci yang baru didaftarkan satu kali (bahkan saat masuk UEFI secara langsung); jika UEFI masih menampilkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftar sekali lagi, lalu aktifkan **Secure Boot** di UEFI. Di model lain, reboot seperti biasa.

4. Sebagian besar komputer mengaktifkan Secure Boot dengan sendirinya setelah ini. Jika komputer Anda tidak, aktifkan di pengaturan UEFI Anda. Di board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**.

5. Periksa bahwa ia bekerja. Setiap baris harus bertuliskan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika Anda menangguhkan BitLocker, boot ke Windows dan [nyalakan kembali](#windows-and-bitlocker).

### Menghapus kunci Secure Boot

Pilih opsi yang menghapus **semua** kunci. Jangan pilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeda-beda antar model, jadi periksa manual komputer Anda jika Anda tidak dapat menemukannya.

| Merek | Di mana menemukannya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, lalu **Delete All Keys**. Biarkan Custom Mode tetap aktif. Jika layar tetap hitam saat startup setelahnya di desktop dengan kartu grafis, colokkan monitor ke motherboard sebagai gantinya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Di beberapa model, **Reset to Setup Mode** tidak menghapus semuanya. |
| **ASUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, matikan **Provision Factory Default Keys**, lalu _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ di OmniBook): **Clear All Secure Boot Keys**, lalu konfirmasi saat Anda reboot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** tetap aktif. |

### Windows dan BitLocker

BitLocker adalah enkripsi disk Windows, dan ia dapat meminta kunci pemulihannya saat pengaturan boot berubah. Jadi jika Anda juga menggunakan Windows dengan BitLocker, tangguhkan selagi Anda mengatur Secure Boot. (Menangguhkan sudah cukup di sini. Menginstal Omarchy di samping Windows berbeda: untuk itu, BitLocker harus [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit Anda di tempat selain komputer ini. Lalu, sebelum mengubah pengaturan UEFI apa pun, buka terminal sebagai administrator di Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Saat Anda siap mengaktifkan BitLocker kembali, mulai Windows dari menu boot bawaan komputer Anda dan jalankan ini di terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Mematikan Secure Boot

1. Jika Anda menggunakan Windows dengan BitLocker, [tangguhkan](#windows-and-bitlocker) terlebih dahulu.
2. Reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Disabled**.
3. Kembali di Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika Anda menangguhkan BitLocker, boot ke Windows dan [nyalakan kembali](#windows-and-bitlocker).

### Pemecahan masalah

| Masalah | Perbaikan |
|---|---|
| Pemeriksaan menyebutkan modul DKMS | Modul DKMS adalah driver yang dibangun sendiri oleh komputer Anda, dan Secure Boot tidak dapat memuatnya. Hapus paket `-dkms` yang disebutkannya dan folder sisanya di `/var/lib/dkms`, atau ganti dengan versi bertanda tangan Omarchy, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk controller Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver yang ditandatangani membutuhkan `linux-omarchy` sebagai satu-satunya kernel Anda, dan tidak ditahan dari pembaruan. |
| TPM 2.0 hilang | Aktifkan **TPM 2.0** (Intel PTT atau AMD fTPM) di pengaturan UEFI Anda. Jika ada pengaturan PCR bank, pilih **SHA-256**. |
| IOMMU tidak tersedia | Aktifkan **Intel VT-d** atau **AMD-Vi** di pengaturan UEFI Anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan reboot. |
| Kesalahan kunci `immutable` saat pendaftaran | Firmware Anda mungkin hanya menghapus satu kunci. Jika Anda mengatur dengan kunci baru, gunakan opsi yang menghapus **semua** kunci Secure Boot. |
| `SecureBoot=0` setelah reboot | Aktifkan **Secure Boot** di pengaturan UEFI Anda. Di board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**. |
| Kesalahan `extra signature` | Alat lain, seperti `sbctl sign`, menandatangani ulang berkas boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap path yang tercantum di baris `sbctl tracking`. Jika kesalahan menyebutkan kernel, instal ulang dengan `sudo pacman -S linux-omarchy`. Jika menyebutkan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Lalu jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada berkas Omarchy. |
| Reset pabrik atau pemulihan snapshot menolak berjalan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
