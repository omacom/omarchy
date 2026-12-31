# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Real Work_ di _Real World_, di mana kehilangan laptop tidak boleh berujung pada keadaan darurat keamanan. Langsung dari awal, tanpa perlu Anda atur apa pun:

- **ISO Omarchy saat ini mengenkripsi sistem dan file Anda.** ISO ini menggunakan LUKS, enkripsi disk Linux standar. Kata sandi disk Anda melindungi file Anda jika komputer Anda hilang atau dicuri. Instalasi lama mungkin telah diatur tanpa enkripsi.
- **Firewall aktif.** Semua lalu lintas masuk diblokir kecuali sedikit yang dibutuhkan jaringan rumahan. Lihat [firewall](#the-firewall).
- **Perbaikan keamanan tiba dengan cepat.** Arch, distribusi yang menjadi basis Omarchy, adalah distribusi rolling, jadi perbaikan untuk kerentanan apa pun tersedia segera setelah dikemas. Jalankan `omarchy update` dan Anda sudah mendapatkannya.
- **Perangkat lunak Anda berasal dari daftar sumber yang singkat.** Lihat [dari mana perangkat lunak Anda berasal](#where-your-software-comes-from).

Sisa bab ini berisi hal-hal yang dapat Anda ubah: kata sandi Anda, kapan mesin meminta kata sandi tersebut, cara menyerahkan mesin kepada orang lain, dan Secure Boot. Untuk login dengan sidik jari dan FIDO2, lihat [autentikasi perangkat keras](38-hardware-authentication.md).

## Mengubah kata sandi Anda

Instalasi terenkripsi memiliki dua kata sandi: satu membuka kunci drive saat boot, yang lain untuk login dan `sudo`. Penyiapan membuat keduanya sama, dan _Update > Password_ di menu Omarchy (`Super + Space`) mengubah keduanya bersamaan, jadi keduanya tetap sama. Menu tersebut meminta kata sandi drive saat ini, lalu yang baru, mengubah kata sandi drive, dan kemudian mengatur kata sandi login Anda agar cocok.

- Pada mesin tanpa enkripsi drive, menu tersebut hanya mengubah kata sandi login Anda.
- Jika perubahan terputus, jalankan _Update > Password_ lagi. Menu tersebut meminta kata sandi yang membuka kunci drive sekarang, menyelesaikan perubahan, dan mengatur kata sandi login Anda sesuai kata sandi tersebut.
- Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy drive password` di terminal.

## Sudo tanpa kata sandi

Kadang Anda ingin `sudo` berhenti meminta kata sandi, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Setup > Security > Passwordless Sudo_ mengaktifkannya, dan fitur ini tetap aktif, juga setelah reboot, sampai Anda mematikannya. Ikon peringatan, merah di sebagian besar tema, berada di samping indikator lain di bilah atas sepanjang waktu. Klik ikon tersebut, atau jalankan perintahnya lagi, untuk mematikan sudo tanpa kata sandi. Dari terminal, perintahnya adalah `omarchy security passwordless sudo`.

Jika perintah tersebut melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan tersebut sebelum mencoba lagi: kesalahan tidak berarti sudo tanpa kata sandi sudah mati.

Pahami ini dengan jelas: selagi aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa diminta. Itulah tujuannya, dan itulah juga seluruh risikonya.

## Kunci disk

Pada komputer dengan chip keamanan TPM 2.0, _Setup > Security > Disk Lock_ mengikat disk terenkripsi Anda ke komputer ini. Anda tetap mengetikkan kata sandi disk yang sama saat startup, tetapi kata sandi tersebut hanya berfungsi bersama chip tersebut, jadi seseorang yang mengeluarkan disk, atau menyalinnya, tidak dapat membukanya hanya dengan kata sandi. Instalasi baru biasanya mengaktifkan ini dengan sendirinya ketika komputer mendukungnya, tetapi membiarkannya mati pada disk terenkripsi yang Anda siapkan sendiri.

Mengaktifkannya memberi Anda kunci pemulihan, kecuali disk sudah memilikinya. Simpan kunci tersebut di pengelola kata sandi Anda: kunci itu membuka disk jika chip pernah direset atau diganti. Pilih Disk Lock lagi untuk mematikannya, yang harus Anda lakukan sebelum memindahkan disk ke komputer lain atau mengganti motherboard. Di terminal, `omarchy security tpm` melakukan hal yang sama.

## Login tanpa kata sandi

Beberapa mesin harus menyala tanpa ada orang di sana untuk mengetikkan kata sandi disk: mesin jarak jauh, server rumahan, atau mesin yang telah Anda serahkan kepada agen. _Setup > Security > Passwordless Login_ menempatkan kunci yang membuka kunci disk ke dalam image boot, jadi mesin boot langsung ke desktop Anda. Bangun dari tidur juga berhenti meminta kata sandi Anda. Fitur ini tetap aktif, dengan ikon peringatan di bilah atas, sampai Anda mengklik ikon tersebut atau menjalankannya lagi untuk mematikannya, yang menghapus kunci dari disk.

Selagi aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kuncinya ikut bersamanya. Aktifkan hanya selama Anda membutuhkannya. (Untuk instalasi hands-off pada mesin semacam itu, lihat [instalasi tanpa pengawasan](06-unattended-installs.md).)

## Kunci SSH

Setiap komputer dengan TPM, chip keamanan yang terpasang di sebagian besar laptop sejak 2016, dapat memiliki kunci SSH-nya sendiri, yang terikat ke chip tersebut. Tidak ada rahasia yang pernah disalin antar komputer Anda, dan kehilangan laptop berarti menghapus satu kunci. Jalankan `omarchy security ssh key` untuk melihat kunci publik komputer ini. Pertama kali, perintah tersebut membuat satu kunci.

Kunci tersebut bekerja tanpa frasa sandi atau prompt, dan filenya tidak berguna di mesin lain mana pun, jadi kunci itu tidak dapat disalin dan digunakan di tempat lain. Program yang berjalan sebagai Anda di komputer ini tetap dapat menggunakannya selagi berjalan. Kunci TPM adalah ECDSA, bukan Ed25519, yang diterima oleh GitHub dan OpenSSH.

Komputer tanpa TPM, seperti Mac Apple Silicon, tidak mendapatkan kunci dari Omarchy. Bawa kunci Anda sendiri, dengan frasa sandi.

Untuk menggunakan kunci antar komputer Anda, masuk dengan `gh auth login` untuk menampilkan Publish dan Revoke di menu SSH.

1. Pilih _Setup > Security > SSH > Publish Key to GitHub_ di setiap komputer, atau jalankan `omarchy security ssh publish`. Perintah tersebut membuat kunci jika belum ada, menyalinnya, dan membuka halaman GitHub untuk menambahkannya. Beri judul dengan nama komputer, agar Anda dapat membedakannya. Itu juga yang memungkinkan Anda melakukan `git push` melalui SSH.
2. Di komputer yang ingin Anda masuki, pilih _Setup > Security > SSH > Allow Logins_ dan pilih untuk mengambil kunci Anda dari GitHub.
3. Ketika Anda menambah atau menghentikan komputer, pilih _Setup > Security > SSH > Sync Keys from GitHub_ (atau jalankan `omarchy security ssh sync`) di komputer yang Anda masuki. Perintah tersebut menambahkan kunci yang diterbitkan sejak saat itu dan menghapus kunci yang telah Anda hapus dari GitHub. Kunci yang Anda tambahkan secara manual dibiarkan saja. Setiap akun dipasangkan ke ID akun GitHub-nya, jadi jika orang lain pernah mengambil alih nama pengguna Anda, sinkronisasi akan menolak daripada membiarkan kunci mereka masuk. Setelah mengganti nama akun Anda sendiri, sinkronkan nama baru tersebut.

Untuk menghentikan komputer, atau memutus komputer yang hilang, pilih _Setup > Security > SSH > Revoke Key on GitHub_ (atau jalankan `omarchy security ssh revoke`). Perintah tersebut membuka halaman kunci Anda di GitHub dan menampilkan sidik jari komputer ini, agar Anda dapat menghapus yang benar, lalu sinkronkan seperti pada langkah 3. Jika Anda menghapus kunci terakhir di akun GitHub Anda, sinkronisasi menolak daripada mengunci Anda di luar, jadi hapus baris `github:`-nya dari `~/.ssh/authorized_keys` secara manual.

Jika setiap kunci pada akun tersinkron sudah memiliki pembatasan SSH lokal, sinkronisasi mencatat ID akun GitHub-nya dalam komentar `# omarchy-ssh-sync` di `~/.ssh/authorized_keys`. Hapus komentar tersebut untuk berhenti menyinkronkan sambil tetap menyimpan kunci terbatas Anda.

GitHub menghapus kunci yang belum digunakan dengannya selama setahun. Komputer yang hanya masuk ke komputer Anda yang lain akan terlepas dengan cara itu, dan sinkronisasi berikutnya menghapus aksesnya.

## Agen SSH

Di komputer dengan TPM, Omarchy menjalankan agen SSH langsung dari awal: agen TPM, yang memegang kunci komputer ini. Kunci lain yang Anda tambahkan dengan `ssh-add` diteruskan ke agen OpenSSH sendiri di belakangnya, jadi satu agen melayani keduanya, dan Anda mengetikkan frasa sandi kunci sekali per login.

Jika Anda mengatur agen gcr lama sebelumnya, Omarchy membiarkannya saja. Pilih _Setup > Security > SSH > Switch to TPM_ untuk berpindah, lalu keluar dan masuk lagi. Pilihan tersebut membuat kunci komputer ini, dan jika `~/.ssh/config` mengirim ssh ke gcr, pilihan tersebut mengarahkan baris itu ke agen TPM dan menyimpan file lama sebagai `~/.ssh/config.bak`. Jalankan `ssh-add path/to/private-key` setelah setiap login untuk membuka kunci yang dulu dibuka gcr dari keyring Anda.

Jika Anda menggunakan 1Password untuk SSH, baris `IdentityAgent`-nya di `~/.ssh/config` mengirim ssh melewati kunci komputer ini, dan `omarchy security ssh key` menyatakan demikian. Hapus baris tersebut untuk menggunakan kunci TPM, atau simpan keduanya: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` menunjukkan cara membiarkan agen TPM menjangkau kunci 1Password juga.

## Firewall

Firewall aktif secara default dan memblokir semua lalu lintas masuk, dengan beberapa pengecualian:

| Diizinkan masuk | Mengapa |
| --- | --- |
| Port 53317 | Berbagi file [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan. Ini juga mengumumkan nama komputer Anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Izin standar UFW, termasuk mendapatkan alamat dari router Anda |
| Kueri DNS dari kontainer Docker | Diterima hanya di alamat bridge Docker (172.17.0.1), resolver komputer itu sendiri, dari rentang alamat privat yang diberikan Docker kepada kontainernya |

Dua hal lagi dikunci yang mungkin Anda harapkan terbuka:

- **SSH mati** sampai Anda mengaktifkannya melalui _Setup > Security > SSH > Allow Logins_, yang mengotorisasi kunci SSH Anda, mematikan login kata sandi, dan baru kemudian membuka port 22 (dibatasi kecepatannya terhadap brute force). _Stop Logins_ di menu yang sama mematikannya lagi.
- **Docker tidak dapat membuka port ke dunia tanpa sengaja.** Omarchy menggunakan penyiapan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menjaga kontainer Anda agar tidak terekspos.

## Dari mana perangkat lunak Anda berasal

Secara default, Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM di mesin ARM) dan Omarchy Package Repository miliknya sendiri. Penginstal browser dan editor bawaan juga menggunakan repositori ini. Anda tetap dapat menginstal perangkat lunak dari AUR menggunakan _Install > AUR_.

Infrastruktur distribusi Omarchy (ISO, paket Omarchy, mirror Arch) dihosting di CDN Cloudflare, di balik perlindungan DDoS-nya, yang membuatnya tetap tersedia. Semuanya ditandatangani, lihat [kunci penandatanganan](#signing-keys).

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda kepada orang lain, Anda tidak perlu menginstalnya ulang. Jalankan _Remove > Factory Reset_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot.

Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan membersihkan identitas mesin: koneksi jaringan, kunci host, dan semuanya. Yang muncul kembali adalah wizard penyiapan dari boot pertama, siap bagi pemilik barunya untuk memasukkan nama mereka sendiri dan kata sandi, yang juga membuka kunci drive jika terenkripsi.

Tiga hal yang perlu diketahui terlebih dahulu:

- Ini bekerja dengan memulihkan [snapshot](48-system-snapshots.md) baseline yang diambil penginstal, jadi hanya tersedia di mesin yang diinstal dari ISO Omarchy.
- Reset pabrik bukanlah penghapusan aman. Di drive yang tidak terenkripsi, ini menghapus file Anda, dan di drive terenkripsi, ini mengubah kata sandi tanpa mengenkripsi ulang apa yang ada di sana. Jika datanya sensitif, gunakan prosedur penghapusan aman dari produsen drive sebelum menginstal ulang dan menyerahkan mesin.
- Jika Anda mengaktifkan Secure Boot, [matikan](#turn-off-secure-boot) sebelum reset. Mesin yang dipindahkan ke systemd-boot untuk Secure Boot kembali ke bootloader aslinya, jadi pemilik berikutnya mengatur Secure Boot dari awal.

## Kunci Penandatanganan

Setiap ISO dan paket Omarchy ditandatangani, jadi Anda dapat memeriksa bahwa yang Anda unduh adalah yang diterbitkan Omarchy. Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci tersebut, dan merupakan cara setiap perubahan kunci di masa mendatang mencapai mesin Anda.

Anda dapat menemukan tanda tangan untuk rilis ISO apa pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China dimulai dengan `omarchy-cn` sebagai gantinya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer Anda memeriksa bahwa bootloader (program kecil yang memulai Omarchy) dan kernel ditandatangani sebelum memulainya, jadi tidak ada yang dirusak dapat dimuat saat boot. Anda tidak membutuhkannya untuk penggunaan sehari-hari, tetapi beberapa game membutuhkannya, seperti [Fortnite](23-gaming.md#fortnite).

Ini bekerja di sebagian besar PC Intel dan AMD, dan di mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti laptop Snapdragon yang didukung). Ini tidak tersedia di Mac, Raspberry Pi, Steam Deck, atau mesin ARM tanpa TPM 2.0 atau manajemen kunci UEFI Secure Boot.

Cara termudah untuk mengaturnya adalah _Setup > Security > Secure Boot_ di menu Omarchy (`Super + Space`), yang memandu Anda melalui penyiapan dan membuka kembali setelah setiap reboot. Jika item menu tersebut tidak ada, Secure Boot tidak tersedia di instalasi ini. Langkah-langkah di bawah ini adalah hal yang sama yang dilakukan secara manual. Di board MSI, periksa juga preset firmware di langkah 4 dari [Mengaktifkan Secure Boot](#turn-on-secure-boot).

Beberapa langkah terjadi di pengaturan UEFI Anda, layar penyiapan firmware yang dulu disebut BIOS. `systemctl reboot --firmware-setup` melakukan restart langsung ke sana.

### Sebelum Anda mulai

Ketahui apa yang Anda lepaskan:

- Hibernasi tidak bekerja selagi Secure Boot aktif.
- Beberapa snapshot lama tidak dapat dipulihkan.

Kemudian periksa masing-masing hal ini:

- **Windows dengan BitLocker?** [Tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa pun di pengaturan UEFI Anda.
- **Sudah terbaru?** Jalankan `omarchy update` dan reboot jika diminta.
- **TPM 2.0 dan IOMMU aktif?** Di pengaturan UEFI Anda, aktifkan **TPM 2.0**, chip keamanan di komputer Anda (sering disebut Intel PTT atau AMD fTPM), dan **IOMMU**, yang membatasi apa yang dapat dijangkau perangkat di memori (Intel VT-d atau AMD-Vi).
- **Dapatkah Anda menghapus kunci Secure Boot?** Pengaturan UEFI Anda harus mengizinkannya. Beberapa laptop, seperti banyak Razer Blade, tidak mengizinkannya, dan belum dapat menggunakan Secure Boot.
- **Masih menggunakan Limine dengan disk MBR?** Sebelum Omarchy dapat beralih ke systemd-boot untuk Secure Boot, disk yang menampung partisi sistem EFI Anda harus menggunakan GPT. Peralihan berhenti sebelum membuat perubahan jika menemukan MBR (`dos`).
- **Bootloader mana?** Jalankan `omarchy boot backend`. Jika tertulis `limine`, Anda harus menggunakan menu daripada langkah-langkah di bawah ini, karena menu tersebut pertama-tama memindahkan komputer Anda ke systemd-boot, bootloader yang dibutuhkan Secure Boot. Itu memerlukan dua reboot dan tidak dapat dibatalkan. Pemindahan tersebut menghapus snapshot lama Anda, dan Windows mungkin hilang dari menu boot, jadi pastikan menu boot komputer Anda sendiri dapat memulai Windows sebelum Anda mulai.

### Mengaktifkan Secure Boot

1. Periksa apakah komputer Anda siap.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika tidak mencetak apa pun, Anda siap. Jika melaporkan masalah, perbaiki (lihat [Pemecahan Masalah](#troubleshooting)) dan jalankan pemeriksaan lagi.

2. Jika Anda sudah mengatur Omarchy Secure Boot dan menyimpan kuncinya, atau Anda mengelola kunci Anda dengan `sbctl`, lewati ke langkah 3. Jika Anda mengandalkan kunci Secure Boot kustom lain, berhenti di sini dan periksa dengan siapa pun yang mengelola kunci tersebut. Mengubahnya dapat menghentikan sistem operasi lain dari boot. Jika tidak, reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup` dan ikuti langkah-langkah untuk firmware Anda di bawah ini untuk masuk ke Setup Mode. Simpan perubahan terakhir Anda dan boot Omarchy.
3. Kembali di Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Di Snapdragon X2 HP OmniBook Ultra 14, reboot langsung ke pengaturan UEFI dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Enabled** sebelum boot Omarchy. Pada boot pertama segera setelah **Clear All Secure Boot Keys**, firmware HP dapat menghapus kunci yang baru terdaftar sekali (bahkan saat masuk ke UEFI secara langsung); jika UEFI masih menunjukkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftarkan sekali lagi, lalu aktifkan **Secure Boot** di UEFI. Di model lain, reboot secara normal.
4. Sebagian besar komputer mengaktifkan Secure Boot dengan sendirinya setelah ini. Jika komputer Anda tidak, aktifkan di pengaturan UEFI Anda. Di board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**.

   Di board MSI, jika pengaturan UEFI Anda memiliki opsi **Secure Boot Preset**, pastikan diatur ke **Maximum Security**, bahkan jika Secure Boot aktif secara otomatis. Lakukan ini sebelum melanjutkan BitLocker jika Anda menangguhkannya. Preset **Hardware/OS Compatibility** dapat mengizinkan komponen boot yang gagal pemeriksaan tanda tangan.
5. Periksa bahwa ini bekerja. Setiap baris harus bertuliskan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```
6. Jika Anda menangguhkan BitLocker, boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Menghapus kunci Secure Boot

Gunakan langkah-langkah untuk firmware Anda untuk masuk ke Setup Mode. Di merek lain, pilih opsi yang menghapus **semua** kunci Secure Boot. Pilih **Restore Factory Keys** hanya ketika langkah-langkah tersebut memintanya. Hindari **Reset All Keys** dan **Reset BIOS Defaults**. Nama menu bervariasi antar model, jadi periksa manual komputer Anda jika Anda tidak dapat menemukan opsi tersebut.

| Merek | Tempat menemukannya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, lalu **Delete All Keys**. Biarkan Custom Mode aktif. Di model dengan menu _Security_ InsydeH2O (seperti XPS 13 DX13260), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, lalu di bawah _Expert Key Management_ aktifkan **Custom Mode** dan atur **Delete all Keys** ke **YES**; terima kode konfirmasi apa pun yang ditampilkan saat reboot. Lihat [Pemecahan Masalah](#troubleshooting). Jika layar tetap hitam saat startup setelahnya di desktop dengan kartu grafis, colokkan monitor ke motherboard sebagai gantinya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Di beberapa model, **Reset to Setup Mode** tidak menghapus semuanya. |
| **ASUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, matikan **Provision Factory Default Keys**, lalu _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Reset to Setup Mode_. Jawab tidak jika ditawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, lalu _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ di OmniBook): **Clear All Secure Boot Keys**, lalu konfirmasi saat Anda reboot. |
| **Framework** | _Security > Secure Boot > PK Options_: hapus hanya **Platform Key (PK)**. Biarkan **Enforce Secure Boot** sebagaimana adanya selagi menghapus PK. Hindari **Erase all Secure Boot Settings**, yang dapat menyembunyikan status Secure Boot dari Linux di firmware yang terpengaruh. Jika Anda sudah menghapus kunci, matikan **Enforce Secure Boot**, pilih **Restore Secure Boot to Factory Settings**, lalu simpan dan boot Omarchy sekali. Kembali ke firmware untuk menghapus PK dan biarkan **Enforce Secure Boot** mati sampai Omarchy mendaftarkan kuncinya. Setelah mendaftar dan reboot, aktifkan kembali **Enforce Secure Boot** di UEFI jika Secure Boot tetap mati. |

### Windows dan BitLocker

BitLocker adalah enkripsi disk Windows, dan dapat meminta kunci pemulihannya ketika penyiapan boot berubah. Jadi jika Anda juga menggunakan Windows dengan BitLocker, tangguhkan selagi Anda mengatur Secure Boot. (Penangguhan sudah cukup di sini. Menginstal Omarchy di samping Windows berbeda: untuk itu, BitLocker harus [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit Anda di tempat lain selain komputer ini. Kemudian, sebelum mengubah pengaturan UEFI apa pun, buka terminal sebagai administrator di Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ketika Anda siap mengaktifkan BitLocker kembali, mulai Windows dari menu boot komputer Anda sendiri dan jalankan ini di terminal administrator.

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
4. Jika Anda menangguhkan BitLocker, boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Pemecahan Masalah

| Masalah | Perbaikan |
|---|---|
| Pemeriksaan menyebutkan modul DKMS | Modul DKMS adalah driver yang dibuat komputer Anda sendiri, dan Secure Boot tidak dapat memuatnya. Hapus paket `-dkms` yang disebutkan dan folder sisanya di `/var/lib/dkms`, atau ganti dengan versi bertanda tangan Omarchy, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk kontroler Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver bertanda tangan membutuhkan `linux-omarchy` sebagai satu-satunya kernel Anda, dan tidak ditahan dari pembaruan. |
| TPM 2.0 hilang | Aktifkan **TPM 2.0** (Intel PTT atau AMD fTPM) di pengaturan UEFI Anda. Jika ada pengaturan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Aktifkan **Intel VT-d** atau **AMD-Vi** di pengaturan UEFI Anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan reboot. |
| Kesalahan kunci `immutable` selama pendaftaran | Kunci firmware yang ada mungkin memblokir pendaftaran. Jika Anda mengatur dengan kunci baru, ikuti [petunjuk untuk firmware Anda](#clearing-secure-boot-keys) untuk masuk ke Setup Mode. |
| Penyiapan terus meminta Anda menghapus kunci, atau UEFI hanya menawarkan **Audit Mode** | Di firmware Dell yang terpengaruh, hapus semua kunci Secure Boot dan pilih **Audit Mode** di UEFI. Di firmware InsydeH2O XPS 13 DX13260 (tab _Security_), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, lalu di bawah _Expert Key Management_ atur **Custom Mode** ke **Enabled** dan **Delete all Keys** ke **YES**, dan terima kode konfirmasi yang ditampilkan saat reboot. Penegakan Secure Boot tetap mati selagi firmware berada di Audit Mode. Boot Omarchy dan buka _Setup > Security > Secure Boot_. Pilih **Re-enroll Secure Boot keys** jika ditawarkan, lalu konfirmasi **Enable Secure Boot now?** dan ikuti petunjuk reboot wizard. |
| `SecureBoot=0` setelah reboot | Aktifkan **Secure Boot** di pengaturan UEFI Anda. Di board ASUS, atur juga **OS Type** ke **Windows UEFI Mode**. |
| Kesalahan `extra signature` | Alat lain, seperti `sbctl sign`, menandatangani ulang file boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap jalur yang tercantum di baris `sbctl tracking`. Jika kesalahan menyebutkan kernel, instal ulang dengan `sudo pacman -S linux-omarchy`. Jika menyebutkan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada file Omarchy. |
| Reset pabrik atau pemulihan snapshot menolak berjalan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
