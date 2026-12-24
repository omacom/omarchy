# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Pekerjaan Nyata_ di _Dunia Nyata_, di mana kehilangan laptop tidak dapat menyebabkan darurat keamanan. Langsung dari awal, tanpa apa pun yang perlu Anda siapkan:

- **ISO Omarchy saat ini mengenkripsi sistem dan berkas Anda.** ISO ini menggunakan LUKS, enkripsi disk Linux standar. Kata sandi disk Anda melindungi berkas Anda jika komputer Anda hilang atau dicuri. Instalasi lama mungkin telah disiapkan tanpa enkripsi.
- **Firewall menyala.** Semua lalu lintas masuk diblokir kecuali sedikit yang dibutuhkan jaringan rumah. Lihat [firewall](#the-firewall).
- **Perbaikan keamanan tiba dengan cepat.** Arch, distribusi yang menjadi dasar Omarchy, adalah distribusi rolling, jadi perbaikan untuk kerentanan apa pun tersedia segera setelah dikemas. Jalankan `omarchy update` dan Anda mendapatkannya.
- **Perangkat lunak Anda berasal dari daftar sumber yang singkat.** Lihat [dari mana perangkat lunak Anda berasal](#where-your-software-comes-from).

Sisanya di bab ini adalah hal yang dapat Anda ubah: kata sandi Anda, kapan mesin meminta kata sandi, cara menyerahkan mesin, dan Secure Boot. Untuk login dengan sidik jari dan FIDO2, lihat [autentikasi perangkat keras](38-hardware-authentication.md).

## Mengganti kata sandi Anda

Instalasi terenkripsi memiliki dua kata sandi: satu membuka drive saat boot, yang lainnya untuk login dan `sudo`. Penyiapan membuat keduanya sama, dan _Update > Password_ di menu Omarchy (`Super + Space`) mengganti keduanya bersamaan, jadi keduanya tetap sama. Menu itu meminta kata sandi drive saat ini, lalu kata sandi baru, mengganti kata sandi drive, lalu mengatur kata sandi login Anda agar cocok.

- Pada mesin tanpa enkripsi drive, menu itu hanya mengganti kata sandi login Anda.
- Jika penggantian terputus, jalankan _Update > Password_ lagi. Menu itu meminta kata sandi yang membuka drive sekarang, menyelesaikan penggantian, dan mengatur kata sandi login Anda ke kata sandi tersebut.
- Untuk mengganti kata sandi drive terenkripsi lain, jalankan `omarchy drive password` di terminal.

## sudo tanpa kata sandi

Kadang Anda ingin `sudo` berhenti meminta kata sandi, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ mengaktifkan itu, dan itu tetap aktif, juga setelah reboot, sampai Anda menonaktifkannya. Ikon peringatan merah berada di samping indikator lain di bilah atas selama itu berlangsung. Klik ikon itu, atau jalankan perintahnya lagi, untuk menonaktifkan sudo tanpa kata sandi. Dari terminal, perintahnya adalah `omarchy security passwordless sudo`.

Jika perintah itu melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan itu sebelum mencoba lagi: kesalahan tidak berarti sudo tanpa kata sandi nonaktif.

Bersikaplah jernih tentang yang satu ini: selama itu aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa ditanya. Itulah tujuan keseluruhannya, dan itulah juga risiko keseluruhannya.

## Kunci disk

Pada komputer dengan chip keamanan TPM 2.0, _Setup > Security > Disk Lock_ mengikat disk terenkripsi Anda ke komputer ini. Anda masih mengetik kata sandi disk yang sama saat startup, tetapi kata sandi itu hanya berfungsi bersama chip, jadi seseorang yang mengeluarkan disk, atau menyalinnya, tidak dapat membukanya hanya dengan kata sandi. Instalasi baru biasanya mengaktifkan ini dengan sendirinya ketika komputer mendukungnya, tetapi membiarkannya nonaktif pada disk terenkripsi yang Anda siapkan sendiri.

Mengaktifkannya memberi Anda kunci pemulihan, kecuali disk sudah memilikinya. Simpan kunci itu di pengelola kata sandi Anda: kunci itu membuka disk jika chip pernah diatur ulang atau diganti. Pilih Disk Lock lagi untuk menonaktifkannya, yang harus Anda lakukan sebelum memindahkan disk ke komputer lain atau mengganti motherboard. Di terminal, `omarchy security tpm` melakukan hal yang sama.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetik kata sandi disk: mesin jarak jauh, server rumah, atau mesin yang telah Anda serahkan ke agen. _Setup > Security > Passwordless Login_ memasukkan kunci yang membuka disk ke dalam citra boot, jadi mesin melakukan boot langsung ke desktop Anda. Bangun dari tidur juga berhenti meminta kata sandi Anda. Fitur itu tetap aktif, dengan ikon peringatan merah di bilah atas, sampai Anda mengklik ikon itu atau menjalankannya lagi untuk menonaktifkannya, yang menghapus kunci dari disk.

Selama itu aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kunci itu ikut bersamanya. Aktifkan hanya selama Anda membutuhkannya. (Untuk instalasi mesin seperti itu tanpa campur tangan, lihat [instalasi tanpa pengawasan](06-unattended-installs.md).)

## Kunci SSH

Setiap komputer dengan TPM, chip keamanan yang terpasang di sebagian besar laptop sejak 2016, dapat memiliki kunci SSH sendiri, yang terikat ke chip tersebut. Tidak ada hal rahasia yang pernah disalin di antara komputer Anda, dan kehilangan laptop berarti menghapus satu kunci. Jalankan `omarchy security ssh key` untuk melihat kunci publik komputer ini. Pertama kali, perintah itu membuat satu kunci.

Kunci itu berfungsi tanpa frasa sandi atau prompt, dan berkasnya tidak berguna di mesin lain mana pun, jadi kunci itu tidak dapat disalin keluar dan digunakan di tempat lain. Program yang berjalan sebagai Anda di komputer ini tetap dapat menggunakannya selama program itu berjalan. Kunci TPM adalah ECDSA, bukan Ed25519, yang diterima oleh GitHub dan OpenSSH.

Komputer tanpa TPM, seperti Mac Apple Silicon, tidak mendapatkan kunci dari Omarchy. Bawa kunci Anda sendiri, dengan frasa sandi.

Untuk menggunakan kunci di antara komputer Anda, masuk dengan `gh auth login` untuk menampilkan Publish dan Revoke di menu SSH.

1. Pilih _Setup > Security > SSH > Publish SSH Key to GitHub_ di setiap komputer, atau jalankan `omarchy security ssh publish`. Perintah itu membuat kunci jika belum ada, menyalinnya, dan membuka halaman GitHub untuk menambahkannya. Beri judul dengan nama komputer, agar Anda dapat membedakannya. Itu juga yang memungkinkan Anda melakukan `git push` melalui SSH.
2. Pada komputer yang ingin Anda masuki, pilih _Setup > Security > SSH > Allow SSH Logins_ dan pilih untuk mengambil kunci Anda dari GitHub.
3. Ketika Anda menambah atau menghentikan komputer, pilih _Setup > Security > SSH > Sync SSH Keys from GitHub_ (atau jalankan `omarchy security ssh sync`) pada komputer yang Anda masuki. Perintah itu menambahkan kunci yang diterbitkan sejak saat itu dan menghapus kunci yang telah Anda hapus dari GitHub. Kunci yang Anda tambahkan secara manual dibiarkan saja. Setiap akun dipasangkan ke ID akun GitHub-nya, jadi jika orang lain pernah mengambil alih nama pengguna Anda, sinkronisasi menolak dan tidak membiarkan kunci mereka masuk. Setelah mengganti nama akun Anda sendiri, sinkronkan nama baru tersebut.

Untuk menghentikan komputer, atau memutus komputer yang hilang, pilih _Setup > Security > SSH > Revoke SSH Key on GitHub_ (atau jalankan `omarchy security ssh revoke`). Perintah itu membuka halaman kunci Anda di GitHub dan menunjukkan sidik jari komputer ini, agar Anda dapat menghapus kunci yang benar, lalu melakukan sinkronisasi seperti pada langkah 3. Jika Anda menghapus kunci terakhir di akun GitHub Anda, sinkronisasi menolak dan tidak mengunci Anda di luar, jadi hapus baris `github:`-nya dari `~/.ssh/authorized_keys` secara manual.

Jika setiap kunci pada akun yang disinkronkan sudah memiliki pembatasan SSH lokal, sinkronisasi mencatat ID akun GitHub-nya dalam komentar `# omarchy-ssh-sync` di `~/.ssh/authorized_keys`. Hapus komentar itu untuk berhenti menyinkronkan sambil tetap menyimpan kunci yang dibatasi.

GitHub menghapus kunci yang belum digunakan dengannya selama satu tahun. Komputer yang hanya pernah masuk ke komputer Anda yang lain akan terlepas dengan cara itu, dan sinkronisasi berikutnya menghapus aksesnya.

## Agen SSH

Pada komputer dengan TPM, Omarchy menjalankan agen SSH langsung dari awal: agen TPM, yang menyimpan kunci komputer ini. Kunci lain yang Anda tambahkan dengan `ssh-add` diteruskan ke agen OpenSSH sendiri di belakangnya, jadi satu agen melayani keduanya, dan Anda mengetik frasa sandi kunci sekali per login.

Jika Anda sebelumnya menyiapkan agen gcr lama, Omarchy membiarkannya saja. Pilih _Setup > Security > SSH > Switch SSH to TPM_ untuk beralih, lalu keluar dan masuk kembali. Perintah itu membuat kunci komputer ini, dan jika `~/.ssh/config` mengirim ssh ke gcr, perintah itu mengarahkan baris tersebut ke agen TPM dan menyimpan berkas lama sebagai `~/.ssh/config.bak`. Jalankan `ssh-add path/to/private-key` setelah setiap login untuk membuka kunci yang dahulu dibuka gcr dari keyring Anda.

Jika Anda menggunakan 1Password untuk SSH, baris `IdentityAgent`-nya di `~/.ssh/config` mengirim ssh melewati kunci komputer ini, dan `omarchy security ssh key` menyatakan demikian. Hapus baris itu untuk menggunakan kunci TPM, atau simpan keduanya: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` menunjukkan cara membiarkan agen TPM menjangkau kunci 1Password juga.

## Firewall

Firewall menyala secara default dan memblokir semua lalu lintas masuk, dengan beberapa pengecualian:

| Yang diizinkan masuk | Alasan |
| --- | --- |
| Port 53317 | Berbagi berkas [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan. Ini juga mengumumkan nama komputer Anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Izin standar UFW, termasuk mendapatkan alamat dari router Anda |
| Kueri DNS dari kontainer Docker | Hanya diterima di alamat bridge Docker (172.17.0.1), resolver komputer itu sendiri, dari rentang alamat privat yang diberikan Docker ke kontainernya |

Dua hal lain dikunci yang mungkin Anda kira terbuka:

- **SSH nonaktif** sampai Anda mengaktifkannya melalui _Setup > Security > SSH > Allow SSH Logins_, yang mengotorisasi kunci SSH Anda, menonaktifkan login kata sandi, dan hanya setelah itu membuka port 22 (dibatasi laju terhadap brute force). _Stop SSH Logins_ di menu yang sama menonaktifkannya lagi.
- **Docker tidak dapat membuka port ke dunia secara tidak sengaja.** Omarchy menggunakan penyiapan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menjaga kontainer Anda agar tidak terekspos.

## Dari mana perangkat lunak Anda berasal

Secara default, Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri. Anda dapat menginstal perangkat lunak dari AUR, tetapi instalasi dasar tidak melakukannya. Hanya beberapa instalasi opsional, seperti browser pihak ketiga, yang mengambil dari AUR.

Infrastruktur distribusi Omarchy (ISO, paket Omarchy, mirror Arch) dihosting di CDN Cloudflare, di balik perlindungan DDoS-nya, yang membuatnya tetap tersedia. Semuanya ditandatangani, lihat [kunci penandatanganan](#signing-keys).

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak perlu menginstalnya ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot.

Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan menghapus identitas mesin: koneksi jaringan, kunci host, dan semuanya. Yang muncul kembali adalah wizard penyiapan dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama mereka sendiri dan kata sandi, yang juga membuka drive jika terenkripsi.

Tiga hal yang perlu diketahui terlebih dahulu:

- Ini bekerja dengan memulihkan [snapshot](48-system-snapshots.md) dasar yang diambil installer, jadi ini hanya tersedia pada mesin yang diinstal dari ISO Omarchy.
- Pengaturan ulang pabrik bukan penghapusan aman. Pada drive yang tidak terenkripsi, ini menghapus berkas Anda, dan pada drive yang terenkripsi, ini mengganti kata sandi tanpa mengenkripsi ulang apa yang ada di sana. Jika data itu sensitif, gunakan prosedur penghapusan aman dari produsen drive sebelum menginstal ulang dan menyerahkan mesin.
- Jika Anda mengaktifkan Secure Boot, [nonaktifkan](#turn-off-secure-boot) sebelum pengaturan ulang. Mesin yang dipindahkan ke systemd-boot untuk Secure Boot kembali ke bootloader aslinya, jadi pemilik berikutnya menyiapkan Secure Boot dari awal.

## Kunci Penandatanganan

Setiap ISO dan paket Omarchy ditandatangani, jadi Anda dapat memeriksa bahwa apa yang Anda unduh adalah apa yang diterbitkan Omarchy. Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci itu, dan merupakan cara setiap perubahan kunci di masa mendatang menjangkau mesin Anda.

Anda dapat menemukan tanda tangan untuk setiap rilis ISO dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China dimulai dengan `omarchy-cn` sebagai gantinya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer Anda memeriksa bahwa bootloader (program kecil yang memulai Omarchy) dan kernel ditandatangani sebelum memulainya, jadi tidak ada yang telah diubah dapat dimuat saat boot. Anda tidak membutuhkannya untuk penggunaan sehari-hari, tetapi beberapa game membutuhkannya, seperti [Fortnite](23-gaming.md#fortnite).

Ini bekerja pada sebagian besar PC Intel dan AMD, dan pada mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti laptop Snapdragon yang didukung). Ini tidak tersedia pada Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, atau mesin ARM tanpa TPM 2.0 atau manajemen kunci UEFI Secure Boot. ZBook membutuhkan solusi sementara untuk tidur yang bertentangan dengan Secure Boot.

Cara termudah untuk menyiapkannya adalah _Setup > Security > Secure Boot_ di menu Omarchy (`Super + Space`), yang memandu Anda melalui penyiapan dan terbuka kembali setelah setiap reboot. Jika item menu itu tidak ada, Secure Boot tidak tersedia pada instalasi ini. Langkah-langkah di bawah adalah hal yang sama yang dilakukan secara manual. Pada papan MSI, periksa juga preset firmware pada langkah 4 di [Mengaktifkan Secure Boot](#turn-on-secure-boot).

Beberapa langkah terjadi di pengaturan UEFI Anda, layar penyiapan firmware yang dahulu disebut BIOS. `systemctl reboot --firmware-setup` melakukan restart langsung ke dalamnya.

### Sebelum Anda mulai

Ketahui apa yang Anda lepaskan:

- Hibernasi tidak bekerja selagi Secure Boot aktif.
- Beberapa snapshot yang lebih lama tidak dapat dipulihkan.

Kemudian periksa masing-masing hal ini:

- **Windows dengan BitLocker?** [Tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa pun di pengaturan UEFI Anda.
- **Sudah mutakhir?** Jalankan `omarchy update` dan reboot jika diminta.
- **TPM 2.0 dan IOMMU aktif?** Di pengaturan UEFI Anda, aktifkan **TPM 2.0**, chip keamanan di komputer Anda (sering disebut Intel PTT atau AMD fTPM), dan **IOMMU**, yang memagari apa yang dapat dijangkau perangkat di memori (Intel VT-d atau AMD-Vi).
- **Dapatkah Anda menghapus kunci Secure Boot?** Pengaturan UEFI Anda harus memungkinkan Anda melakukannya. Beberapa laptop, seperti banyak Razer Blade, tidak dapat melakukannya, dan belum dapat menggunakan Secure Boot.
- **Masih menggunakan Limine dengan disk MBR?** Sebelum Omarchy dapat beralih ke systemd-boot untuk Secure Boot, disk yang menyimpan partisi sistem EFI Anda harus menggunakan GPT. Peralihan berhenti sebelum membuat perubahan jika menemukan MBR (`dos`).
- **Bootloader yang mana?** Jalankan `omarchy boot backend`. Jika hasilnya `limine`, Anda harus menggunakan menu dan bukan langkah-langkah di bawah, karena menu itu pertama-tama memindahkan komputer Anda ke systemd-boot, bootloader yang dibutuhkan Secure Boot. Itu membutuhkan dua reboot dan tidak dapat dibatalkan. Pemindahan menghapus snapshot Anda yang lebih lama, dan Windows mungkin terlepas dari menu boot, jadi pastikan menu boot komputer Anda sendiri dapat memulai Windows sebelum Anda mulai.

### Mengaktifkan Secure Boot

1. Periksa apakah komputer Anda siap.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika tidak mencetak apa pun, Anda siap. Jika melaporkan masalah, perbaiki masalah itu (lihat [Pemecahan masalah](#troubleshooting)) dan jalankan pemeriksaan lagi.

2. Jika Anda sudah menyiapkan Omarchy Secure Boot dan menyimpan kuncinya, atau Anda mengelola kunci dengan `sbctl`, lewati ke langkah 3. Jika Anda mengandalkan kunci Secure Boot khusus lain, berhenti di sini dan periksa dengan siapa pun yang mengelola kunci tersebut. Menghapus kunci tersebut dapat menghentikan sistem operasi lain dari booting. Jika tidak, reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup`, hapus semua kunci Secure Boot seperti yang ditunjukkan dalam tabel di bawah, lalu simpan dan keluar.

3. Kembali di Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pada Snapdragon X2 HP OmniBook Ultra 14, reboot langsung ke pengaturan UEFI dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Enabled** sebelum melakukan boot Omarchy. Pada boot pertama segera setelah **Clear All Secure Boot Keys**, firmware HP dapat menghapus kunci yang baru didaftarkan satu kali (bahkan ketika langsung masuk UEFI); jika UEFI masih menunjukkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftarkan sekali lagi, lalu aktifkan **Secure Boot** di UEFI. Pada model lain, reboot secara normal.

4. Sebagian besar komputer mengaktifkan Secure Boot dengan sendirinya setelah ini. Jika komputer Anda tidak melakukannya, aktifkan di pengaturan UEFI Anda. Pada papan ASUS, atur juga **OS Type** ke **Windows UEFI Mode**.

   Pada papan MSI, jika pengaturan UEFI Anda memiliki opsi **Secure Boot Preset**, pastikan opsi itu diatur ke **Maximum Security**, bahkan jika Secure Boot aktif secara otomatis. Lakukan ini sebelum melanjutkan BitLocker jika Anda menangguhkannya. Preset **Hardware/OS Compatibility** dapat mengizinkan komponen boot yang gagal dalam pemeriksaan tanda tangan.

5. Periksa bahwa ini bekerja. Setiap baris harus menyatakan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika Anda menangguhkan BitLocker, lakukan boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Menghapus kunci Secure Boot

Pilih opsi yang menghapus **semua** kunci. Jangan memilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeda-beda di antara model, jadi periksa manual komputer Anda jika Anda tidak dapat menemukannya.

| Merek | Di mana menemukannya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, lalu **Delete All Keys**. Biarkan Custom Mode aktif. Pada model dengan menu _Security_ InsydeH2O (seperti XPS 13 DX13260), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, lalu di bawah _Expert Key Management_ aktifkan **Custom Mode** dan atur **Delete all Keys** ke **YES**; terima kode konfirmasi apa pun yang ditampilkan saat reboot. Lihat [Pemecahan masalah](#troubleshooting). Jika layar tetap hitam saat startup setelahnya pada desktop dengan kartu grafis, colokkan monitor ke motherboard sebagai gantinya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada beberapa model, **Reset to Setup Mode** tidak menghapus semuanya. |
| **ASUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, nonaktifkan **Provision Factory Default Keys**, lalu _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Reset to Setup Mode_. Jawab tidak jika itu menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ pada OmniBook): **Clear All Secure Boot Keys**, lalu konfirmasi ketika Anda reboot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** aktif. |

### Windows dan BitLocker

BitLocker adalah enkripsi disk Windows, dan itu dapat menuntut kunci pemulihannya ketika penyiapan boot berubah. Jadi jika Anda juga menggunakan Windows dengan BitLocker, tangguhkan itu selagi Anda menyiapkan Secure Boot. (Menangguhkan sudah cukup di sini. Menginstal Omarchy di samping Windows berbeda: untuk itu, BitLocker harus [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit Anda di tempat lain selain komputer ini. Kemudian, sebelum mengubah pengaturan UEFI apa pun, buka terminal sebagai administrator di Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ketika Anda siap mengaktifkan BitLocker kembali, mulai Windows dari menu boot komputer Anda sendiri dan jalankan ini di terminal administrator.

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

4. Jika Anda menangguhkan BitLocker, lakukan boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Pemecahan masalah

| Masalah | Perbaikan |
|---|---|
| Pemeriksaan menyebutkan modul DKMS | Modul DKMS adalah driver yang dibangun sendiri oleh komputer Anda, dan Secure Boot tidak dapat memuatnya. Hapus paket `-dkms` yang disebutkannya dan folder sisanya di `/var/lib/dkms`, atau ganti dengan versi Omarchy yang ditandatangani, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk pengontrol Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver yang ditandatangani membutuhkan `linux-omarchy` menjadi satu-satunya kernel Anda, dan tidak ditahan dari pembaruan. |
| TPM 2.0 hilang | Aktifkan **TPM 2.0** (Intel PTT atau AMD fTPM) di pengaturan UEFI Anda. Jika ada pengaturan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Aktifkan **Intel VT-d** atau **AMD-Vi** di pengaturan UEFI Anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan reboot. |
| Kesalahan kunci `immutable` selama pendaftaran | Firmware Anda mungkin hanya menghapus satu kunci. Jika Anda menyiapkan dengan kunci baru, gunakan opsi yang menghapus **semua** kunci Secure Boot. |
| Penyiapan terus meminta Anda menghapus kunci, atau UEFI hanya menawarkan **Audit Mode** | Pada firmware Dell yang terdampak, hapus semua kunci Secure Boot dan pilih **Audit Mode** di UEFI. Pada firmware InsydeH2O XPS 13 DX13260 (tab _Security_), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, lalu di bawah _Expert Key Management_ atur **Custom Mode** ke **Enabled** dan **Delete all Keys** ke **YES**, dan terima kode konfirmasi yang ditampilkan saat reboot. Penegakan Secure Boot tetap nonaktif selagi firmware berada dalam Audit Mode. Lakukan boot Omarchy dan buka _Setup > Security > Secure Boot_. Pilih **Re-enroll Secure Boot keys** jika ditawarkan, lalu konfirmasi **Enable Secure Boot now?** dan ikuti instruksi reboot wizard. |
| `SecureBoot=0` setelah reboot | Aktifkan **Secure Boot** di pengaturan UEFI Anda. Pada papan ASUS, atur juga **OS Type** ke **Windows UEFI Mode**. |
| Kesalahan `extra signature` | Alat lain, seperti `sbctl sign`, menandatangani ulang berkas boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap jalur yang tercantum pada baris `sbctl tracking`. Jika kesalahan menyebutkan kernel, instal ulang dengan `sudo pacman -S linux-omarchy`. Jika menyebutkan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada berkas Omarchy. |
| Pengaturan ulang pabrik atau pemulihan snapshot menolak berjalan | [Nonaktifkan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
