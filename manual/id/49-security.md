# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Pekerjaan Nyata_ di _Dunia Nyata_, di mana kehilangan laptop tidak boleh sampai menimbulkan keadaan darurat keamanan. Langsung siap pakai, tanpa ada yang perlu Anda siapkan:

- **ISO Omarchy saat ini mengenkripsi sistem dan file Anda.** ISO ini menggunakan LUKS, enkripsi disk standar Linux. Kata sandi disk Anda melindungi file Anda jika komputer Anda hilang atau dicuri. Instalasi yang lebih lama mungkin telah disiapkan tanpa enkripsi.
- **Firewall aktif.** Semua lalu lintas masuk diblokir kecuali sedikit yang dibutuhkan jaringan rumah. Lihat [firewall](#the-firewall).
- **Perbaikan keamanan tiba dengan cepat.** Arch, distribusi yang menjadi dasar Omarchy, adalah distribusi rolling, sehingga perbaikan untuk kerentanan apa pun tersedia segera setelah dikemas. Jalankan `omarchy update` dan Anda mendapatkannya.
- **Perangkat lunak Anda berasal dari daftar sumber yang singkat.** Lihat [dari mana perangkat lunak Anda berasal](#where-your-software-comes-from).

Sisa bab ini adalah hal-hal yang dapat Anda ubah: kata sandi Anda, kapan mesin meminta kata sandi, cara menyerahkan mesin, dan Secure Boot. Untuk login dengan sidik jari dan FIDO2, lihat [otentikasi perangkat keras](38-hardware-authentication.md).

## Mengganti kata sandi Anda

Instalasi terenkripsi memiliki dua kata sandi: satu membuka kunci drive saat boot, yang lain untuk login dan `sudo`. Penyiapan membuatnya sama, dan _Update > Password_ di menu Omarchy (`Super + Space`) mengganti keduanya bersama-sama, sehingga keduanya tetap sama. Menu tersebut meminta kata sandi drive saat ini, lalu kata sandi baru, mengganti kata sandi drive, dan kemudian mengatur kata sandi login Anda agar cocok.

- Pada mesin tanpa enkripsi drive, menu tersebut hanya mengganti kata sandi login Anda.
- Jika penggantian terputus, jalankan _Update > Password_ lagi. Menu tersebut meminta kata sandi yang membuka kunci drive saat ini, menyelesaikan penggantian, dan mengatur kata sandi login Anda ke kata sandi tersebut.
- Untuk mengganti kata sandi drive terenkripsi lain, jalankan `omarchy drive password` di terminal.

## sudo tanpa kata sandi

Kadang Anda ingin `sudo` berhenti bertanya, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ menanyakan berapa lama akses diizinkan: **15 menit**, **1 Jam**, **1 Hari**, atau **Permanen**. Ikon peringatan merah muncul di samping indikator lain di bar atas selama akses aktif. Klik ikon tersebut atau jalankan perintahnya lagi untuk menonaktifkan akses. Anda juga dapat memberikan jumlah menit Anda sendiri (dari 1 hingga 1440) dengan `omarchy security passwordless sudo 30`, atau menggunakan `omarchy security passwordless sudo permanent`.

Akses berwaktu berakhir secara otomatis, termasuk segera setelah melanjutkan dari penangguhan yang melewati batas waktu. Memulai ulang komputer mengakhirinya lebih awal. Akses permanen tetap bertahan setelah reboot dan tetap aktif hingga Anda menonaktifkannya.

Pembaruan Omarchy dapat mengakhiri akses berwaktu lebih awal. Dan jika perintah tersebut melaporkan kesalahan otorisasi atau pembersihan, selesaikan sebelum mencoba lagi: kesalahan tidak berarti akses tanpa kata sandi nonaktif.

Pahami hal ini dengan jernih: selama fitur ini aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa diminta. Itulah tujuan utamanya, dan itu juga seluruh risikonya.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetikkan kata sandi disk: mesin jarak jauh, server rumah, atau mesin yang telah Anda serahkan kepada agen. _Setup > Security > Passwordless Login_ memasukkan kunci yang membuka kunci disk ke dalam citra boot, sehingga mesin boot langsung ke desktop Anda, untuk **Boot berikutnya**, **3 boot berikutnya**, atau **Selalu**. Bangun dari tidur juga berhenti meminta kata sandi Anda. Jalankan lagi untuk menonaktifkannya, yang menghapus kunci dari disk.

Selama fitur ini aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kuncinya ikut bersamanya. Aktifkan hanya selama Anda membutuhkannya. (Untuk instalasi mesin seperti itu tanpa campur tangan, lihat [instalasi tanpa pengawasan](06-unattended-installs.md).)

## Agen SSH

Jika kunci SSH Anda memiliki frasa sandi, Anda dimintai frasa sandi setiap kali Anda melakukan `ssh` atau `git push`. Agen SSH menyimpan kunci yang telah dibuka kuncinya untuk Anda, sehingga Anda mengetikkan frasa sandi sekali saja. Omarchy tidak menjalankannya secara bawaan, tetapi mengaktifkannya hanya perlu satu langkah:

1. Pilih _Setup > Security > SSH Agent_ di menu Omarchy.
2. Keluar dan masuk kembali, agar setiap aplikasi mengetahuinya.

Pertama kali Anda menggunakan kunci dengan frasa sandi, dialog akan memintanya, dengan opsi untuk mengingatnya di keyring Anda agar Anda tidak diminta lagi.

Untuk menonaktifkannya, pilih _Remove > Services > SSH Agent_, dan keluar lalu masuk kembali.

Jika Anda menggunakan 1Password untuk kunci SSH Anda, Anda tidak memerlukan ini. 1Password memiliki agennya sendiri.

## Firewall

Firewall aktif secara bawaan dan memblokir semua lalu lintas masuk, dengan beberapa pengecualian:

| Diizinkan masuk | Alasan |
| --- | --- |
| Port 53317 | Berbagi file [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan. Ini juga mengumumkan nama komputer Anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Izin standar UFW, termasuk mendapatkan alamat dari router Anda |
| Kueri DNS dari kontainer Docker | Diterima hanya di alamat bridge Docker (172.17.0.1), resolver komputer itu sendiri, dari rentang alamat privat yang diberikan Docker kepada kontainernya |

Dua hal lain dikunci yang mungkin Anda kira terbuka:

- **SSH nonaktif** hingga Anda mengaktifkannya melalui _Setup > Security > SSHD_, yang mengotorisasi kunci SSH Anda, menonaktifkan login kata sandi, dan baru kemudian membuka port 22 (dibatasi kecepatannya terhadap brute force).
- **Docker tidak bisa membuka port ke dunia luar secara tidak sengaja.** Omarchy menggunakan penyiapan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menjaga kontainer Anda agar tidak terekspos.

## Dari mana perangkat lunak Anda berasal

Secara bawaan, Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri. Anda dapat menginstal perangkat lunak dari AUR, tetapi instalasi dasar tidak melakukannya. Hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.

Infrastruktur distribusi Omarchy (ISO, paket Omarchy, mirror Arch) dihosting di CDN Cloudflare, di balik perlindungan DDoS-nya, yang membuatnya tetap tersedia. Semuanya ditandatangani, lihat [kunci penandatanganan](#signing-keys).

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak harus menginstal ulangnya. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot.

Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan menghapus identitas mesin: koneksi jaringan, kunci host, dan semuanya. Yang muncul kembali adalah wizard penyiapan dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama mereka sendiri dan kata sandi, yang juga membuka kunci drive jika terenkripsi.

Tiga hal yang perlu diketahui terlebih dahulu:

- Cara kerjanya adalah dengan memulihkan [snapshot](48-system-snapshots.md) baseline yang diambil installer, sehingga hanya tersedia pada mesin yang diinstal dari ISO Omarchy.
- Reset pabrik bukanlah penghapusan aman. Pada drive yang tidak terenkripsi, reset ini menghapus file Anda, dan pada drive terenkripsi, reset ini mengganti kata sandi tanpa mengenkripsi ulang apa yang ada di sana. Jika datanya sensitif, gunakan prosedur penghapusan aman dari produsen drive sebelum menginstal ulang dan menyerahkan mesin.
- Jika Anda mengaktifkan Secure Boot, [nonaktifkan](#turn-off-secure-boot) sebelum reset. Mesin yang dipindahkan ke systemd-boot untuk Secure Boot akan kembali ke bootloader aslinya, sehingga pemilik berikutnya menyiapkan Secure Boot dari awal.

## Kunci Penandatanganan

Setiap ISO dan paket Omarchy ditandatangani, sehingga Anda dapat memeriksa bahwa apa yang Anda unduh adalah apa yang diterbitkan Omarchy. Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga memuatnya, dan begitulah setiap perubahan kunci di masa mendatang mencapai mesin Anda.

Anda dapat menemukan tanda tangan untuk rilis ISO mana pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China diawali dengan `omarchy-cn` sebagai gantinya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer Anda memeriksa bahwa bootloader (program kecil yang memulai Omarchy) dan kernel telah ditandatangani sebelum memulainya, sehingga tidak ada yang telah diubah dapat dimuat saat boot. Anda tidak membutuhkannya untuk penggunaan sehari-hari, tetapi beberapa game membutuhkannya, seperti [Fortnite](23-gaming.md#fortnite).

Fitur ini bekerja pada sebagian besar PC Intel dan AMD, dan pada mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti laptop Snapdragon yang didukung). Fitur ini tidak tersedia pada Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, atau mesin ARM tanpa TPM 2.0 atau manajemen kunci UEFI Secure Boot. ZBook memerlukan solusi tidur yang bertentangan dengan Secure Boot.

Cara termudah untuk menyiapkannya adalah _Setup > Security > Secure Boot_ di menu Omarchy (`Super + Space`), yang memandu Anda melalui semua hal di bawah ini dan dibuka kembali setelah setiap reboot. Jika item menu itu tidak ada, Secure Boot tidak tersedia pada instalasi ini. Langkah-langkah di bawah ini adalah hal yang sama yang dilakukan secara manual.

Beberapa langkah terjadi di pengaturan UEFI Anda, layar penyiapan firmware yang dahulu disebut BIOS. `systemctl reboot --firmware-setup` memulai ulang langsung ke dalamnya.

### Sebelum Anda mulai

Ketahui apa yang Anda lepaskan:

- Hibernasi tidak berfungsi selama Secure Boot aktif.
- Beberapa snapshot yang lebih lama tidak dapat dipulihkan.

Kemudian periksa masing-masing hal berikut:

- **Windows dengan BitLocker?** [Tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa pun di pengaturan UEFI Anda.
- **Sudah terbaru?** Jalankan `omarchy update` dan reboot jika diminta.
- **TPM 2.0 dan IOMMU aktif?** Di pengaturan UEFI Anda, aktifkan **TPM 2.0**, chip keamanan di komputer Anda (sering disebut Intel PTT atau AMD fTPM), dan **IOMMU**, yang membatasi apa yang dapat dijangkau perangkat di memori (Intel VT-d atau AMD-Vi).
- **Dapatkah Anda menghapus kunci Secure Boot?** Pengaturan UEFI Anda harus memungkinkan Anda melakukannya. Beberapa laptop, seperti banyak Razer Blade, tidak bisa, dan belum dapat menggunakan Secure Boot.
- **Bootloader yang mana?** Jalankan `omarchy boot backend`. Jika hasilnya `limine`, Anda harus menggunakan menu daripada langkah-langkah di bawah ini, karena menu tersebut terlebih dahulu memindahkan komputer Anda ke systemd-boot, bootloader yang dibutuhkan Secure Boot. Itu memerlukan dua kali reboot dan tidak dapat dibatalkan. Pemindahan tersebut menghapus snapshot Anda yang lebih lama, dan Windows mungkin hilang dari menu boot, jadi pastikan menu boot komputer Anda sendiri dapat memulai Windows sebelum Anda mulai.

### Mengaktifkan Secure Boot

1. Periksa apakah komputer Anda siap.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika tidak mencetak apa pun, Anda siap. Jika melaporkan masalah, perbaiki (lihat [Pemecahan masalah](#troubleshooting)) dan jalankan pemeriksaan lagi.

2. Jika Anda sudah menyiapkan Omarchy Secure Boot dan menyimpan kuncinya, atau Anda mengelola kunci Anda dengan `sbctl`, lewati ke langkah 3. Jika Anda mengandalkan kunci Secure Boot kustom lain, berhenti di sini dan periksa dengan siapa pun yang mengelola kunci tersebut. Menghapusnya dapat menghentikan sistem operasi lain dari boot. Jika tidak, reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup`, hapus semua kunci Secure Boot seperti yang ditunjukkan pada tabel di bawah, lalu simpan dan keluar.

3. Kembali di Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pada Snapdragon X2 HP OmniBook Ultra 14, reboot langsung ke pengaturan UEFI dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Enabled** sebelum boot Omarchy. Pada boot pertama segera setelah **Clear All Secure Boot Keys**, firmware HP dapat menghapus kunci yang baru didaftarkan sekali (bahkan saat masuk ke UEFI secara langsung); jika UEFI masih menampilkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftarkan sekali lagi, lalu aktifkan **Secure Boot** di UEFI. Pada model lain, reboot seperti biasa.

4. Sebagian besar komputer mengaktifkan Secure Boot dengan sendirinya setelah ini. Jika komputer Anda tidak, aktifkan di pengaturan UEFI Anda. Pada board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**.

5. Periksa bahwa fitur ini bekerja. Setiap baris harus bertuliskan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika Anda menangguhkan BitLocker, boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Menghapus kunci Secure Boot

Pilih opsi yang menghapus **semua** kunci. Jangan memilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeda-beda antar model, jadi periksa manual komputer Anda jika Anda tidak dapat menemukannya.

| Merek | Tempat menemukannya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, lalu **Delete All Keys**. Biarkan Custom Mode aktif. Jika layar tetap hitam saat startup setelahnya pada desktop dengan kartu grafis, colokkan monitor ke motherboard sebagai gantinya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada beberapa model, **Reset to Setup Mode** tidak menghapus semuanya. |
| **ASUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, nonaktifkan **Provision Factory Default Keys**, lalu _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Reset to Setup Mode_. Jawab tidak jika ditawari **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ pada OmniBook): **Clear All Secure Boot Keys**, lalu konfirmasi saat Anda reboot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** aktif. |

### Windows dan BitLocker

BitLocker adalah enkripsi disk Windows, dan fitur ini dapat meminta kunci pemulihannya ketika penyiapan boot berubah. Jadi jika Anda juga menggunakan Windows dengan BitLocker, tangguhkan selama Anda menyiapkan Secure Boot. (Menangguhkan sudah cukup di sini. Menginstal Omarchy di samping Windows berbeda: untuk itu, BitLocker harus [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit Anda di tempat lain selain komputer ini. Kemudian, sebelum mengubah pengaturan UEFI apa pun, buka terminal sebagai administrator di Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ketika Anda siap untuk mengaktifkan kembali BitLocker, mulai Windows dari menu boot komputer Anda sendiri dan jalankan ini di terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Menonaktifkan Secure Boot

1. Jika Anda menggunakan Windows dengan BitLocker, [tangguhkan terlebih dahulu](#windows-and-bitlocker).
2. Reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Disabled**.
3. Kembali di Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika Anda menangguhkan BitLocker, boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Pemecahan masalah

| Masalah | Perbaikan |
|---|---|
| Pemeriksaan menyebutkan modul DKMS | Modul DKMS adalah driver yang dibuat sendiri oleh komputer Anda, dan Secure Boot tidak dapat memuatnya. Hapus paket `-dkms` yang disebutkan namanya dan folder sisanya di `/var/lib/dkms`, atau ganti dengan versi bertanda tangan dari Omarchy, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk kontroler Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver bertanda tangan memerlukan `linux-omarchy` sebagai satu-satunya kernel Anda, dan tidak ditahan dari pembaruan. |
| TPM 2.0 tidak ada | Aktifkan **TPM 2.0** (Intel PTT atau AMD fTPM) di pengaturan UEFI Anda. Jika ada pengaturan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Aktifkan **Intel VT-d** atau **AMD-Vi** di pengaturan UEFI Anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan reboot. |
| Kesalahan kunci `immutable` saat pendaftaran | Firmware Anda mungkin hanya menghapus satu kunci. Jika Anda menyiapkan dengan kunci baru, gunakan opsi yang menghapus **semua** kunci Secure Boot. |
| `SecureBoot=0` setelah reboot | Aktifkan **Secure Boot** di pengaturan UEFI Anda. Pada board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**. |
| Kesalahan `extra signature` | Alat lain, seperti `sbctl sign`, telah menandatangani ulang file boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap path yang tercantum pada baris `sbctl tracking`. Jika kesalahan menyebutkan kernel, instal ulang dengan `sudo pacman -S linux-omarchy`. Jika menyebutkan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada file Omarchy. |
| Reset pabrik atau pemulihan snapshot menolak untuk berjalan | [Nonaktifkan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
