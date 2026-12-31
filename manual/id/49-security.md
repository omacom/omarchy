# Keamanan

Omarchy menganggap keamanan sangat serius. Ini dimaksudkan sebagai sistem operasi yang dapat Anda gunakan untuk melakukan _Pekerjaan Nyata_ di _Dunia Nyata_, di mana kehilangan laptop tidak dapat menyebabkan keadaan darurat keamanan. Sejak awal, tanpa apa pun yang perlu Anda siapkan:

- **ISO Omarchy saat ini mengenkripsi sistem dan file Anda.** Ia menggunakan LUKS, enkripsi disk Linux standar. Kata sandi disk Anda melindungi file Anda jika komputer Anda hilang atau dicuri. Instalasi yang lebih lama mungkin telah disiapkan tanpa enkripsi.
- **Firewall aktif.** Semua lalu lintas masuk diblokir kecuali sedikit yang dibutuhkan jaringan rumah. Lihat [firewall](#the-firewall).
- **Perbaikan keamanan tiba dengan cepat.** Arch, distribusi tempat Omarchy dibangun, adalah distribusi rolling, jadi perbaikan untuk kerentanan apa pun tersedia segera setelah dipaketkan. Jalankan `omarchy update` dan Anda memilikinya.
- **Perangkat lunak Anda berasal dari daftar sumber yang singkat.** Lihat [dari mana perangkat lunak Anda berasal](#where-your-software-comes-from).

Sisa bab ini adalah apa yang dapat Anda ubah: kata sandi Anda, kapan mesin meminta kata sandi tersebut, cara menyerahkan mesin, dan Secure Boot. Untuk login sidik jari dan FIDO2, lihat [autentikasi perangkat keras](38-hardware-authentication.md).

## Mengubah kata sandi Anda

Instalasi terenkripsi memiliki dua kata sandi: satu membuka drive saat boot, yang lain adalah untuk login dan `sudo`. Penyiapan membuat keduanya sama, dan _Perbarui > Kata Sandi_ di menu Omarchy (`Super + Space`) mengubah keduanya bersama-sama, jadi keduanya tetap sama. Ia meminta kata sandi drive saat ini, lalu yang baru, mengubah kata sandi drive, dan kemudian mengatur kata sandi login Anda agar cocok.

- Pada mesin tanpa enkripsi drive, ia hanya mengubah kata sandi login Anda.
- Jika perubahan terputus, jalankan _Perbarui > Kata Sandi_ lagi. Ia meminta kata sandi yang membuka drive sekarang, menyelesaikan perubahan, dan mengatur kata sandi login Anda ke kata sandi tersebut.
- Untuk mengubah kata sandi drive terenkripsi lain, jalankan `omarchy drive password` di terminal.

## Berbagi komputer

_Penyiapan > Pengguna > Tambah_ memberi orang lain akun di komputer Anda. Setiap orang memilih kata sandi mereka sendiri, dan kata sandi tersebut adalah satu-satunya yang dibutuhkan untuk menyatakan siapa Anda: ketik kata sandi Anda saat komputer mulai dan ia membuka desktop Anda, ketik kata sandi mereka dan ia membuka desktop mereka. Layar login bekerja dengan cara yang sama.

Untuk berganti orang, kunci layar dan minta mereka mengetik kata sandi mereka. Desktop Anda tetap terbuka di belakang desktop mereka, dan kembali seperti saat Anda meninggalkannya ketika Anda mengunci desktop mereka dan mengetik kata sandi Anda. Ikon orang di ujung kanan bilah atas menunjukkan siapa yang masuk dan berapa banyak ruang yang digunakan file setiap orang; memilih seseorang di sana mengunci layar untuk Anda. Mematikan atau memulai ulang memperingatkan Anda ketika orang lain masih masuk.

- **Administrator** dapat mengubah sistem dan menambah atau menghapus orang. Pengguna **Standar** tidak dapat melakukannya.
- Setiap kata sandi harus berbeda dari kata sandi semua orang lain. Administrator dapat mengatur kata sandi baru untuk siapa pun di bawah _Penyiapan > Pengguna_. Pengguna standar mengubah kata sandi mereka sendiri di bawah _Perbarui > Kata Sandi_, kecuali komputer terenkripsi, di mana administrator melakukannya.
- Pada komputer terenkripsi, setiap kata sandi orang membuka disk, jadi disk hanya seaman kata sandi terlemah di antara mereka. Akun menjaga orang agar tidak masuk ke file satu sama lain dalam penggunaan sehari-hari, tetapi seseorang yang dapat membuka disk dan tahu caranya dapat membaca semua yang ada di dalamnya, jadi bagikan komputer dengan orang yang Anda percayai.
- Kunci Disk (di bawah) bekerja untuk satu orang. Menambah orang kedua mematikannya, bersama dengan kunci pemulihannya.
- Ketika Anda menghapus seseorang, kata sandi mereka berhenti membuka disk. Anda dapat menyimpan file mereka, yang kemudian menjadi milik Anda.

## Sudo tanpa kata sandi

Terkadang Anda ingin `sudo` berhenti meminta, paling sering ketika agen AI sedang melakukan pekerjaan sistem yang panjang untuk Anda. _Penyiapan > Keamanan > Sudo Tanpa Kata Sandi_ mengaktifkan itu, dan ia tetap aktif, juga setelah reboot, sampai Anda mematikannya. Ikon peringatan, merah di sebagian besar tema, berada di samping indikator lain di bilah atas sepanjang waktu. Klik ikon tersebut, atau jalankan perintah tersebut lagi, untuk mematikan sudo tanpa kata sandi. Dari terminal, perintahnya adalah `omarchy security passwordless sudo`.

Jika perintah melaporkan kesalahan otorisasi atau pembersihan, selesaikan kesalahan tersebut sebelum mencoba lagi: kesalahan tidak berarti sudo tanpa kata sandi mati.

Bersikaplah jernih tentang hal ini: selama ia aktif, apa pun yang berjalan sebagai pengguna Anda dapat melakukan apa pun sebagai root tanpa ditanya. Itulah intinya, dan itulah juga seluruh risikonya.

## Kunci disk

Pada komputer dengan chip keamanan TPM 2.0, _Penyiapan > Keamanan > Kunci Disk_ mengikat disk terenkripsi Anda ke komputer ini. Anda masih mengetik kata sandi disk yang sama saat startup, tetapi kata sandi itu hanya bekerja bersama dengan chip, jadi seseorang yang mengeluarkan disk, atau menyalinnya, tidak dapat membukanya hanya dengan kata sandi saja. Instalasi baru biasanya mengaktifkan ini dengan sendirinya ketika komputer mendukungnya, tetapi membiarkannya mati pada disk terenkripsi yang Anda siapkan sendiri.

Mengaktifkannya memberi Anda kunci pemulihan, kecuali disk sudah memilikinya. Simpan kunci tersebut di pengelola kata sandi Anda: kunci tersebut membuka disk jika chip pernah direset atau diganti. Pilih Kunci Disk lagi untuk mematikannya, yang harus Anda lakukan sebelum memindahkan disk ke komputer lain atau mengganti motherboard. Di terminal, `omarchy security tpm` melakukan hal yang sama.

## Login tanpa kata sandi

Beberapa mesin harus mulai tanpa ada orang di sana untuk mengetik kata sandi disk: mesin jarak jauh, server rumah, atau mesin yang telah Anda serahkan ke agen. _Penyiapan > Keamanan > Login Tanpa Kata Sandi_ menempatkan kunci yang membuka disk ke dalam citra boot, jadi mesin boot langsung ke desktop Anda. Bangun dari tidur atau dari layar diam berhenti meminta kata sandi Anda juga, jadi Anda hanya diminta ketika Anda mengunci layar sendiri. Ia tetap aktif, dengan ikon peringatan di bilah atas, sampai Anda mengklik ikon tersebut atau menjalankannya lagi untuk mematikannya, yang menghapus kunci dari disk.

Selama ia aktif, enkripsi tidak lagi melindungi mesin dari seseorang yang mengambilnya: kunci berjalan bersamanya. Aktifkan hanya selama Anda membutuhkannya. (Untuk instalasi tanpa pengawasan pada mesin semacam itu, lihat [instalasi tanpa pengawasan](06-unattended-installs.md).)

## Kunci SSH

Setiap komputer dengan TPM, chip keamanan yang terpasang di sebagian besar laptop sejak 2016, dapat memiliki kunci SSH sendiri, yang terikat ke chip tersebut. Tidak ada rahasia yang pernah disalin di antara komputer Anda, dan kehilangan laptop berarti menghapus satu kunci. Jalankan `omarchy security ssh key` untuk melihat kunci publik komputer ini. Pertama kali, ia membuat satu kunci.

Kunci bekerja tanpa frasa sandi atau prompt, dan filenya tidak berguna di mesin lain mana pun, jadi ia tidak dapat disalin dan digunakan di tempat lain. Program yang berjalan sebagai Anda di komputer ini masih dapat menggunakannya selama ia berjalan. Kunci TPM adalah ECDSA, bukan Ed25519, yang diterima oleh GitHub dan OpenSSH.

Komputer tanpa TPM, seperti Mac Apple Silicon, tidak mendapatkan kunci dari Omarchy. Bawa kunci Anda sendiri, dengan frasa sandi.

Untuk menggunakan kunci di antara komputer Anda, masuk dengan `gh auth login` untuk menampilkan Publikasikan dan Cabut di menu SSH.

1. Pilih _Penyiapan > Keamanan > SSH > Publikasikan Kunci ke GitHub_ di setiap komputer, atau jalankan `omarchy security ssh publish`. Ia membuat kunci jika belum ada, menyalinnya, dan membuka halaman GitHub untuk menambahkannya. Beri judul dengan nama komputer, agar Anda dapat membedakannya. Itu juga yang memungkinkan Anda melakukan `git push` melalui SSH.
2. Pada komputer yang ingin Anda masuki, pilih _Penyiapan > Keamanan > SSH > Izinkan Login_ dan pilih untuk mengambil kunci Anda dari GitHub.
3. Ketika Anda menambah atau menghentikan komputer, pilih _Penyiapan > Keamanan > SSH > Sinkronkan Kunci dari GitHub_ (atau jalankan `omarchy security ssh sync`) pada komputer yang Anda masuki. Ia menambahkan kunci yang dipublikasikan sejak itu dan menghapus kunci yang telah Anda hapus dari GitHub. Kunci yang Anda tambahkan secara manual dibiarkan saja. Setiap akun dipatok ke ID akun GitHub-nya, jadi jika orang lain pernah mengambil alih nama pengguna Anda, sinkronisasi menolak daripada membiarkan kunci mereka masuk. Setelah mengganti nama akun Anda sendiri, sinkronkan nama baru tersebut.

Untuk menghentikan komputer, atau memutus komputer yang telah hilang dari Anda, pilih _Penyiapan > Keamanan > SSH > Cabut Kunci di GitHub_ (atau jalankan `omarchy security ssh revoke`). Ia membuka halaman kunci Anda di GitHub dan menunjukkan sidik jari komputer ini, agar Anda dapat menghapus yang benar, lalu sinkronkan seperti pada langkah 3. Jika Anda menghapus kunci terakhir di akun GitHub Anda, sinkronisasi menolak daripada mengunci Anda keluar, jadi hapus baris `github:`-nya dari `~/.ssh/authorized_keys` secara manual.

Jika setiap kunci pada akun yang disinkronkan sudah memiliki pembatasan SSH lokal, sinkronisasi mencatat ID akun GitHub-nya dalam komentar `# omarchy-ssh-sync` di `~/.ssh/authorized_keys`. Hapus komentar tersebut untuk berhenti menyinkronkan sambil tetap menyimpan kunci Anda yang terbatas.

GitHub menghapus kunci yang belum digunakan dengannya selama setahun. Komputer yang hanya masuk ke komputer Anda yang lain akan hilang dengan cara itu, dan sinkronisasi berikutnya menghapus aksesnya.

## Agen SSH

Pada komputer dengan TPM, Omarchy menjalankan agen SSH sejak awal: agen TPM, yang memegang kunci komputer ini. Kunci lain yang Anda tambahkan dengan `ssh-add` diteruskan ke agen OpenSSH sendiri di belakangnya, jadi satu agen melayani keduanya, dan Anda mengetik frasa sandi kunci sekali per login.

Jika Anda menyiapkan agen gcr yang lebih lama sebelumnya, Omarchy membiarkannya saja. Pilih _Penyiapan > Keamanan > SSH > Beralih ke TPM_ untuk beralih, lalu keluar dan masuk kembali. Ia membuat kunci komputer ini, dan jika `~/.ssh/config` mengirim ssh ke gcr, ia mengarahkan baris tersebut ke agen TPM dan menyimpan file lama sebagai `~/.ssh/config.bak`. Jalankan `ssh-add path/to/private-key` setelah setiap login untuk membuka kunci yang dulu dibuka gcr dari keyring Anda.

Jika Anda menggunakan 1Password untuk SSH, baris `IdentityAgent`-nya di `~/.ssh/config` mengirim ssh melewati kunci komputer ini, dan `omarchy security ssh key` mengatakan demikian. Hapus baris tersebut untuk menggunakan kunci TPM, atau simpan keduanya: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` menunjukkan cara membiarkan agen TPM menjangkau kunci 1Password juga.

## Firewall

Firewall aktif secara default dan memblokir semua lalu lintas masuk, dengan beberapa pengecualian:

| Yang diizinkan masuk | Alasan |
| --- | --- |
| Port 53317 | Berbagi file [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Memungkinkan printer dan perangkat lain di jaringan Anda saling menemukan. Ia juga mengumumkan nama komputer Anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Izin standar UFW, termasuk mendapatkan alamat dari router Anda |
| Kueri DNS dari kontainer Docker | Diterima hanya di alamat bridge Docker (172.17.0.1), resolver komputer itu sendiri, dari rentang alamat privat yang diberikan Docker ke kontainernya |

Dua hal lagi dikunci yang mungkin Anda harapkan terbuka:

- **SSH mati** sampai Anda mengaktifkannya melalui _Penyiapan > Keamanan > SSH > Izinkan Login_, yang mengotorisasi kunci SSH Anda, mematikan login kata sandi, dan hanya setelah itu membuka port 22 (dibatasi lajunya terhadap brute force). _Hentikan Login_ di menu yang sama mematikannya lagi.
- **Docker tidak dapat membuka port ke dunia secara tidak sengaja.** Omarchy menggunakan penyiapan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menjaga kontainer Anda agar tidak terekspos.

## Dari mana perangkat lunak Anda berasal

Secara default, Omarchy hanya mengandalkan paket dari repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri. Penginstal browser dan editor bawaan juga menggunakan repositori ini. Anda masih dapat menginstal perangkat lunak dari AUR menggunakan _Instal > AUR_.

Infrastruktur distribusi Omarchy (ISO, paket Omarchy, mirror Arch) dihosting di CDN Cloudflare, di balik perlindungan DDoS-nya, yang membuatnya tetap tersedia. Semuanya ditandatangani, lihat [kunci penandatanganan](#signing-keys).

## Menyerahkan mesin yang sudah Anda gunakan

Jika Anda menyerahkan mesin Anda ke orang lain, Anda tidak perlu menginstalnya ulang. Jalankan _Hapus > Reset Pabrik_ di menu Omarchy, ketik `reset` untuk mengonfirmasi, masukkan kata sandi enkripsi drive Anda jika diminta, dan reboot.

Itu menghapus setiap akun pengguna dan semua yang ada di `/home`, membuang semua paket dan perubahan sistem yang Anda buat sejak instalasi, dan menghapus identitas mesin: koneksi jaringan, kunci host, dan semuanya. Yang muncul kembali adalah wizard penyiapan dari boot pertama, siap untuk pemilik barunya memasukkan nama mereka sendiri dan kata sandi, yang juga membuka drive jika ia terenkripsi.

Tiga hal yang perlu diketahui terlebih dahulu:

- Ia bekerja dengan memulihkan [snapshot](48-system-snapshots.md) dasar yang diambil penginstal, jadi ia hanya tersedia pada mesin yang diinstal dari ISO Omarchy.
- Reset pabrik bukan penghapusan aman. Pada drive yang tidak terenkripsi ia menghapus file Anda, dan pada drive yang terenkripsi ia mengubah kata sandi tanpa mengenkripsi ulang apa yang ada di sana. Jika data bersifat sensitif, gunakan prosedur penghapusan aman dari produsen drive sebelum menginstal ulang dan menyerahkan mesin.
- Jika Anda mengaktifkan Secure Boot, [matikan](#turn-off-secure-boot) sebelum reset. Mesin yang dipindahkan ke systemd-boot untuk Secure Boot kembali ke bootloader aslinya, jadi pemilik berikutnya menyiapkan Secure Boot dari awal.

## Kunci Penandatanganan

Setiap ISO dan paket Omarchy ditandatangani, jadi Anda dapat memeriksa bahwa apa yang Anda unduh adalah apa yang diterbitkan Omarchy. Kunci publik untuk semua tanda tangan ISO dan paket repo Omarchy adalah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifikasi di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` juga berisi kunci tersebut, dan merupakan cara perubahan kunci di masa depan menjangkau mesin Anda.

Anda dapat menemukan tanda tangan untuk rilis ISO apa pun dengan menambahkan `.sig` ke URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China dimulai dengan `omarchy-cn` sebagai gantinya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer Anda memeriksa bahwa bootloader (program kecil yang memulai Omarchy) dan kernel ditandatangani sebelum ia memulainya, jadi tidak ada yang telah dirusak yang dapat dimuat saat boot. Anda tidak membutuhkannya untuk penggunaan sehari-hari, tetapi beberapa game membutuhkannya, seperti [Fortnite](23-gaming.md#fortnite).

Ia bekerja pada sebagian besar PC Intel dan AMD, dan pada mesin ARM64 UEFI dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti laptop Snapdragon yang didukung). Ia tidak tersedia di Mac, Raspberry Pi, Steam Deck, atau mesin ARM tanpa TPM 2.0 atau manajemen kunci UEFI Secure Boot.

Cara termudah untuk menyiapkannya adalah _Penyiapan > Keamanan > Secure Boot_ di menu Omarchy (`Super + Space`), yang memandu Anda melalui penyiapan dan membuka kembali setelah setiap reboot. Jika item menu tersebut tidak ada, Secure Boot tidak tersedia pada instalasi ini. Langkah-langkah di bawah adalah hal yang sama yang dilakukan secara manual. Pada papan MSI, juga periksa preset firmware pada langkah 4 [Mengaktifkan Secure Boot](#turn-on-secure-boot).

Beberapa langkah terjadi di pengaturan UEFI Anda, layar penyiapan firmware yang dulu disebut BIOS. `systemctl reboot --firmware-setup` memulai ulang langsung ke sana.

### Sebelum Anda mulai

Ketahui apa yang Anda korbankan:

- Hibernasi tidak bekerja selama Secure Boot aktif.
- Beberapa snapshot yang lebih lama tidak dapat dipulihkan.

Kemudian periksa masing-masing hal ini:

- **Windows dengan BitLocker?** [Tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa pun di pengaturan UEFI Anda.
- **Terbaru?** Jalankan `omarchy update` dan reboot jika ia meminta Anda melakukannya.
- **TPM 2.0 dan IOMMU aktif?** Di pengaturan UEFI Anda, aktifkan **TPM 2.0**, chip keamanan di komputer Anda (sering disebut Intel PTT atau AMD fTPM), dan **IOMMU**, yang memagari apa yang dapat dijangkau perangkat dalam memori (Intel VT-d atau AMD-Vi).
- **Dapatkah Anda menghapus kunci Secure Boot?** Pengaturan UEFI Anda harus memungkinkannya. Beberapa laptop, seperti banyak Razer Blades, tidak dapat melakukannya, dan belum dapat menggunakan Secure Boot.
- **Masih menggunakan Limine dengan disk MBR?** Sebelum Omarchy dapat beralih ke systemd-boot untuk Secure Boot, disk yang memegang partisi sistem EFI Anda harus menggunakan GPT. Peralihan berhenti sebelum membuat perubahan jika ia menemukan MBR (`dos`).
- **Bootloader yang mana?** Jalankan `omarchy boot backend`. Jika ia mengatakan `limine`, Anda harus menggunakan menu daripada langkah-langkah di bawah, karena ia pertama-tama memindahkan komputer Anda ke systemd-boot, bootloader yang dibutuhkan Secure Boot. Itu membutuhkan dua reboot dan tidak dapat dibatalkan. Pemindahan menghapus snapshot Anda yang lebih lama, dan Windows mungkin hilang dari menu boot, jadi pastikan menu boot komputer Anda sendiri dapat memulai Windows sebelum Anda mulai.

### Mengaktifkan Secure Boot

1. Periksa apakah komputer Anda siap.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika ia tidak mencetak apa pun, Anda siap. Jika ia melaporkan masalah, perbaiki masalah tersebut (lihat [Pemecahan masalah](#troubleshooting)) dan jalankan pemeriksaan lagi.

2. Jika Anda sudah menyiapkan Omarchy Secure Boot dan menyimpan kuncinya, atau Anda mengelola kunci Anda dengan `sbctl`, lewati ke langkah 3. Jika Anda mengandalkan kunci Secure Boot kustom lain, berhenti di sini dan periksa dengan siapa pun yang mengelola kunci tersebut. Mengubahnya dapat menghentikan sistem operasi lain dari boot. Jika tidak, reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup` dan ikuti langkah-langkah untuk firmware Anda di bawah untuk masuk ke Setup Mode. Simpan perubahan terakhir Anda dan boot Omarchy.

3. Kembali di Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pada Snapdragon X2 HP OmniBook Ultra 14, reboot langsung ke pengaturan UEFI dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Enabled** sebelum boot Omarchy. Pada boot pertama segera setelah **Clear All Secure Boot Keys**, firmware HP dapat menghapus kunci yang baru didaftarkan sekali (bahkan ketika masuk ke UEFI secara langsung); jika UEFI masih menunjukkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftarkan sekali lagi, kemudian aktifkan **Secure Boot** di UEFI. Pada model lain, reboot secara normal.

4. Sebagian besar komputer mengaktifkan Secure Boot sendiri setelah ini. Jika komputer Anda tidak melakukannya, aktifkan di pengaturan UEFI Anda. Pada papan ASUS, juga atur **OS Type** ke **Windows UEFI Mode**.

   Pada papan MSI, jika pengaturan UEFI Anda memiliki opsi **Secure Boot Preset**, pastikan ia diatur ke **Maximum Security**, bahkan jika Secure Boot aktif secara otomatis. Lakukan ini sebelum melanjutkan BitLocker jika Anda menangguhkannya. Preset **Hardware/OS Compatibility** dapat mengizinkan komponen boot yang gagal dalam pemeriksaan tanda tangan.

5. Periksa bahwa ia bekerja. Setiap baris harus mengatakan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika Anda menangguhkan BitLocker, boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Menghapus kunci Secure Boot

Gunakan langkah-langkah untuk firmware Anda untuk masuk ke Setup Mode. Pada merek lain, pilih opsi yang menghapus **semua** kunci Secure Boot. Pilih **Restore Factory Keys** hanya ketika langkah-langkah tersebut memintanya. Hindari **Reset All Keys** dan **Reset BIOS Defaults**. Nama menu bervariasi antar model, jadi periksa manual komputer Anda jika Anda tidak dapat menemukan opsi tersebut.

| Merek | Di mana menemukannya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, kemudian **Delete All Keys**. Biarkan Custom Mode aktif. Pada model dengan menu _Security_ InsydeH2O (seperti XPS 13 DX13260), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, kemudian di bawah _Expert Key Management_ aktifkan **Custom Mode** dan atur **Delete all Keys** ke **YES**; terima kode konfirmasi apa pun yang ditampilkan saat reboot. Lihat [Pemecahan masalah](#troubleshooting). Jika layar tetap hitam saat startup setelahnya pada desktop dengan kartu grafis, colokkan monitor ke motherboard sebagai gantinya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada beberapa model, **Reset to Setup Mode** tidak menghapus semuanya. |
| **ASUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, matikan **Provision Factory Default Keys**, kemudian _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, kemudian _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: atur **Secure Boot Mode** ke **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ pada OmniBook): **Clear All Secure Boot Keys**, kemudian konfirmasi ketika Anda reboot. |
| **Framework** | _Security > Secure Boot > PK Options_: hapus hanya **Platform Key (PK)**. Biarkan **Enforce Secure Boot** apa adanya saat menghapus PK. Hindari **Erase all Secure Boot Settings**, yang dapat menyembunyikan status Secure Boot dari Linux pada firmware yang terdampak. Jika Anda sudah menghapus kunci, matikan **Enforce Secure Boot**, pilih **Restore Secure Boot to Factory Settings**, kemudian simpan dan boot Omarchy sekali. Kembali ke firmware untuk menghapus PK dan biarkan **Enforce Secure Boot** mati sampai Omarchy mendaftarkan kuncinya. Setelah mendaftarkan dan reboot, aktifkan kembali **Enforce Secure Boot** di UEFI jika Secure Boot tetap mati. |

### Windows dan BitLocker

BitLocker adalah enkripsi disk Windows, dan ia dapat meminta kunci pemulihannya ketika penyiapan boot berubah. Jadi jika Anda juga menggunakan Windows dengan BitLocker, tangguhkan ia selama Anda menyiapkan Secure Boot. (Menangguhkan sudah cukup di sini. Menginstal Omarchy di samping Windows berbeda: untuk itu, BitLocker harus [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit Anda di tempat lain selain komputer ini. Kemudian, sebelum mengubah pengaturan UEFI apa pun, buka terminal sebagai administrator di Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Ketika Anda siap untuk mengaktifkan kembali BitLocker, mulai Windows dari menu boot komputer Anda sendiri dan jalankan ini di terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Mematikan Secure Boot

1. Jika Anda menggunakan Windows dengan BitLocker, [tangguhkan ia](#windows-and-bitlocker) terlebih dahulu.
2. Reboot ke pengaturan UEFI Anda dengan `systemctl reboot --firmware-setup` dan atur **Secure Boot** ke **Disabled**.
3. Kembali di Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika Anda menangguhkan BitLocker, boot ke Windows dan [aktifkan kembali](#windows-and-bitlocker).

### Pemecahan masalah

| Masalah | Perbaikan |
|---|---|
| Pemeriksaan menyebutkan modul DKMS | Modul DKMS adalah driver yang dibangun sendiri oleh komputer Anda, dan Secure Boot tidak dapat memuatnya. Hapus paket `-dkms` yang disebutkannya dan folder sisanya di `/var/lib/dkms`, atau ganti dengan versi Omarchy yang ditandatangani, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk kontroler Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver yang ditandatangani membutuhkan `linux-omarchy` menjadi satu-satunya kernel Anda, dan tidak ditahan dari pembaruan. |
| TPM 2.0 hilang | Aktifkan **TPM 2.0** (Intel PTT atau AMD fTPM) di pengaturan UEFI Anda. Jika ada pengaturan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Aktifkan **Intel VT-d** atau **AMD-Vi** di pengaturan UEFI Anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan reboot. |
| Kesalahan kunci `immutable` selama pendaftaran | Kunci firmware yang ada mungkin memblokir pendaftaran. Jika Anda menyiapkan dengan kunci baru, ikuti [petunjuk untuk firmware Anda](#clearing-secure-boot-keys) untuk masuk ke Setup Mode. |
| Penyiapan terus meminta Anda menghapus kunci, atau UEFI hanya menawarkan **Audit Mode** | Pada firmware Dell yang terdampak, hapus semua kunci Secure Boot dan pilih **Audit Mode** di UEFI. Pada firmware InsydeH2O XPS 13 DX13260 (tab _Security_), atur **Secure Boot** ke **Enabled**, **Select Secure Mode** ke **Audit Mode**, kemudian di bawah _Expert Key Management_ atur **Custom Mode** ke **Enabled** dan **Delete all Keys** ke **YES**, dan terima kode konfirmasi yang ditampilkan saat reboot. Penegakan Secure Boot tetap mati selama firmware dalam Audit Mode. Boot Omarchy dan buka _Penyiapan > Keamanan > Secure Boot_. Pilih **Daftarkan ulang kunci Secure Boot** jika ditawarkan, kemudian konfirmasi **Aktifkan Secure Boot sekarang?** dan ikuti petunjuk reboot wizard. |
| `SecureBoot=0` setelah reboot | Aktifkan **Secure Boot** di pengaturan UEFI Anda. Pada papan ASUS, juga atur **OS Type** ke **Windows UEFI Mode**. |
| Kesalahan `extra signature` | Alat lain, seperti `sbctl sign`, menandatangani ulang file boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap path yang tercantum pada baris `sbctl tracking`. Jika kesalahan menyebutkan kernel, instal ulang dengan `sudo pacman -S linux-omarchy`. Jika ia menyebutkan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada file Omarchy. |
| Reset pabrik atau pemulihan snapshot menolak untuk berjalan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
