# Keselamatan

Omarchy memandang keselamatan dengan amat serius. Ini dimaksudkan sebagai sistem pengendalian yang anda boleh gunakan untuk melakukan _Real Work_ dalam _Real World_, di mana kehilangan komputer riba tidak boleh membawa kepada kecemasan keselamatan. Di luar kotak, tanpa apa-apa yang perlu anda sediakan:

- **ISO Omarchy semasa menyulitkan sistem dan fail anda.** Ia menggunakan LUKS, penyulitan cakera Linux standard. Kata laluan cakera anda melindungi fail anda jika komputer anda hilang atau dicuri. Pemasangan lama mungkin telah disediakan tanpa penyulitan.
- **Dinding api dihidupkan.** Semua trafik masuk disekat kecuali sedikit yang diperlukan oleh rangkaian rumah. Lihat [dinding api](#the-firewall).
- **Pembaikan keselamatan tiba dengan pantas.** Arch, pengedaran yang menjadi asas binaan Omarchy, ialah pengedaran bergolek, jadi pembaikan untuk sebarang kerentanan tersedia sebaik sahaja ia dibungkus. Jalankan `omarchy update` dan anda sudah memilikinya.
- **Perisian anda datang daripada senarai sumber yang pendek.** Lihat [dari mana perisian anda datang](#where-your-software-comes-from).

Selebihnya bab ini adalah tentang apa yang anda boleh ubah: kata laluan anda, bila mesin meminta kata laluan tersebut, cara menyerahkan mesin kepada orang lain, dan Secure Boot. Untuk log masuk cap jari dan FIDO2, lihat [pengesahan perkakasan](38-hardware-authentication.md).

## Menukar kata laluan anda

Pemasangan yang disulitkan mempunyai dua kata laluan: satu membuka kunci pemacu semasa but, satu lagi untuk log masuk dan `sudo`. Persediaan menjadikannya sama, dan _Update > Password_ dalam menu Omarchy (`Super + Space`) menukar kedua-duanya bersama, supaya ia kekal sama. Ia meminta kata laluan pemacu semasa, kemudian kata laluan baharu, menukar kata laluan pemacu, dan kemudian menetapkan kata laluan log masuk anda supaya sepadan.

- Pada mesin tanpa penyulitan pemacu, ia hanya menukar kata laluan log masuk anda.
- Jika penukaran terganggu, jalankan _Update > Password_ semula. Ia meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan penukaran, dan menetapkan kata laluan log masuk anda kepadanya.
- Untuk menukar kata laluan pemacu disulitkan yang lain, jalankan `omarchy drive password` dalam terminal.

## Sudo tanpa kata laluan

Kadang-kadang anda mahu `sudo` berhenti meminta, selalunya apabila ejen AI sedang melakukan kerja sistem yang panjang untuk anda. _Setup > Security > Passwordless Sudo_ meminta berapa lama akses dibenarkan: **15 minit**, **1 Jam**, **1 Hari**, atau **Kekal**. Ikon amaran merah muncul di sebelah penunjuk lain dalam bar atas selagi akses aktif. Klik ikon itu atau jalankan arahan itu semula untuk mematikan akses. Anda juga boleh memberikan bilangan minit anda sendiri (dari 1 hingga 1440) dengan `omarchy security passwordless sudo 30`, atau gunakan `omarchy security passwordless sudo permanent`.

Akses bermasa tamat tempoh secara automatik, termasuk serta-merta selepas disambung semula daripada penangguhan yang melepasi tarikh akhir. Memulakan semula komputer menamatkannya lebih awal. Akses kekal kekal selepas but semula dan kekal dihidupkan sehingga anda mematikannya.

Kemas kini Omarchy boleh menamatkan akses bermasa lebih awal. Dan jika arahan itu melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum mencuba lagi: ralat tidak bermakna akses tanpa kata laluan telah dimatikan.

Fahami perkara ini dengan jelas: selagi ia dihidupkan, apa-apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa sahaja sebagai root tanpa ditanya. Itulah tujuan sebenarnya, dan itulah juga risiko sebenarnya.

## Log masuk tanpa kata laluan

Sesetengah mesin perlu dimulakan tanpa sesiapa di sana untuk menaip kata laluan cakera: mesin jauh, pelayan rumah, atau mesin yang telah anda serahkan kepada ejen. _Setup > Security > Passwordless Login_ meletakkan kunci yang membuka kunci cakera ke dalam imej but, supaya mesin but terus ke desktop anda, untuk **But seterusnya**, **3 but seterusnya**, atau **Sentiasa**. Bangun daripada tidur juga berhenti meminta kata laluan anda. Jalankannya semula untuk mematikannya, yang membuang kunci daripada cakera.

Selagi ia dihidupkan, penyulitan tidak lagi melindungi mesin daripada seseorang yang mengambilnya: kunci itu bergerak bersamanya. Hidupkannya hanya selama yang anda perlukan. (Untuk pemasangan tanpa pengawasan bagi mesin sedemikian, lihat [pemasangan tanpa pengawasan](06-unattended-installs.md).)

## Ejen SSH

Jika kunci SSH anda mempunyai frasa laluan, anda akan diminta memasukkannya setiap kali anda `ssh` atau `git push`. Ejen SSH memegang kunci yang telah dibuka untuk anda, jadi anda hanya menaip frasa laluan sekali. Omarchy tidak menjalankan ejen secara lalai, tetapi hanya satu langkah untuk menghidupkannya:

1. Pilih _Setup > Security > SSH Agent_ dalam menu Omarchy.
2. Log keluar dan log masuk semula, supaya setiap aplikasi mengetahuinya.

Kali pertama anda menggunakan kunci dengan frasa laluan, dialog akan meminta frasa laluan tersebut, dengan pilihan untuk mengingatinya dalam rantai kunci anda supaya anda tidak diminta lagi.

Untuk mematikannya, pilih _Remove > Services > SSH Agent_, dan log keluar dan log masuk semula.

Jika anda menggunakan 1Password untuk kunci SSH anda, anda tidak memerlukan ini. 1Password mempunyai ejennya sendiri.

## Dinding api

Dinding api dihidupkan secara lalai dan menyekat semua trafik masuk, dengan beberapa pengecualian:

| Dibenarkan masuk | Sebab |
| --- | --- |
| Port 53317 | Perkongsian fail [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Membolehkan pencetak dan peranti lain pada rangkaian anda saling mencari. Ia juga mengumumkan nama komputer anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Keizinan standard UFW, termasuk mendapatkan alamat daripada penghala anda |
| Pertanyaan DNS daripada bekas Docker | Diterima hanya pada alamat jambatan Docker (172.17.0.1), penyelesai komputer itu sendiri, daripada julat alamat peribadi yang Docker berikan kepada bekasnya |

Dua perkara lagi dikunci yang mungkin anda jangkakan terbuka:

- **SSH dimatikan** sehingga anda menghidupkannya melalui _Setup > Security > SSHD_, yang membenarkan kunci SSH anda, mematikan log masuk kata laluan, dan hanya selepas itu membuka port 22 (dihadkan kadarnya terhadap serangan brute force).
- **Docker tidak boleh membuka port kepada dunia secara tidak sengaja.** Omarchy menggunakan persediaan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menghalang bekas anda daripada terdedah.

## Dari mana perisian anda datang

Secara lalai, Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib Arch sendiri (repositori Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri. Anda boleh memasang perisian daripada AUR, tetapi pemasangan asas tidak berbuat demikian. Hanya beberapa pemasangan pilihan, seperti pelayar pihak ketiga, yang mengambil daripada AUR.

Infrastruktur pengedaran Omarchy (ISO, pakej Omarchy, cermin Arch) dihoskan pada CDN Cloudflare, di sebalik perlindungan DDoS-nya, yang memastikan ia kekal tersedia. Semuanya ditandatangani, lihat [kunci tandatangan](#signing-keys).

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Remove > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan but semula.

Itu memadamkan setiap akaun pengguna dan semua dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan membersihkan identiti mesin: sambungan rangkaian, kunci hos, dan semuanya. Apa yang muncul semula ialah wizard persediaan daripada but pertama, bersedia untuk pemilik baharunya memasukkan nama mereka sendiri dan kata laluan, yang juga membuka kunci pemacu jika ia disulitkan.

Tiga perkara yang perlu diketahui terlebih dahulu:

- Ia berfungsi dengan memulihkan [snapshot](48-system-snapshots.md) garis asas yang diambil oleh pemasang, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy.
- Tetapan semula kilang bukan pemadaman selamat. Pada pemacu tidak disulitkan ia memadamkan fail anda, dan pada pemacu disulitkan ia menukar kata laluan tanpa menyulitkan semula apa yang ada di sana. Jika data tersebut sensitif, gunakan prosedur pemadaman selamat pengeluar pemacu sebelum memasang semula dan menyerahkan mesin tersebut.
- Jika anda menghidupkan Secure Boot, [matikannya](#turn-off-secure-boot) sebelum tetapan semula. Mesin yang telah dipindahkan kepada systemd-boot untuk Secure Boot akan kembali kepada pemuat but asalnya, jadi pemilik seterusnya menyediakan Secure Boot dari awal.

## Kunci Tandatangan

Setiap ISO dan pakej Omarchy ditandatangani, jadi anda boleh menyemak bahawa apa yang anda muat turun adalah apa yang diterbitkan oleh Omarchy. Kunci awam untuk semua tandatangan ISO dan pakej repo Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` turut mengandunginya, dan merupakan cara sebarang perubahan kunci pada masa depan sampai ke mesin anda.

Anda boleh mendapatkan tandatangan untuk sebarang keluaran ISO dengan menambahkan `.sig` pada URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China bermula dengan `omarchy-cn` sebaliknya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer anda menyemak bahawa pemuat but (program kecil yang memulakan Omarchy) dan kernel ditandatangani sebelum ia memulakannya, supaya tiada apa yang telah diubah boleh dimuatkan semasa but. Anda tidak memerlukannya untuk kegunaan harian, tetapi sesetengah permainan memerlukannya, seperti [Fortnite](23-gaming.md#fortnite).

Ia berfungsi pada kebanyakan PC Intel dan AMD, dan pada mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti komputer riba Snapdragon yang disokong). Ia tidak tersedia pada Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, atau mesin ARM tanpa TPM 2.0 atau pengurusan kunci UEFI Secure Boot. ZBook memerlukan penyelesaian tidur yang bercanggah dengan Secure Boot.

Cara paling mudah untuk menyediakannya ialah _Setup > Security > Secure Boot_ dalam menu Omarchy (`Super + Space`), yang membimbing anda melalui semua di bawah dan dibuka semula selepas setiap but semula. Jika item menu itu tiada, Secure Boot tidak tersedia pada pemasangan ini. Langkah-langkah di bawah adalah perkara yang sama dilakukan secara manual.

Beberapa langkah berlaku dalam tetapan UEFI anda, skrin persediaan perisian tegar yang dahulunya dipanggil BIOS. `systemctl reboot --firmware-setup` memulakan semula terus ke dalamnya.

### Sebelum anda bermula

Ketahui apa yang anda korbankan:

- Hibernasi tidak berfungsi selagi Secure Boot dihidupkan.
- Sesetengah snapshot lama tidak boleh dipulihkan.

Kemudian semak setiap perkara ini:

- **Windows dengan BitLocker?** [Gantung BitLocker](#windows-and-bitlocker) sebelum mengubah apa-apa dalam tetapan UEFI anda.
- **Terkini?** Jalankan `omarchy update` dan but semula jika diminta.
- **TPM 2.0 dan IOMMU dihidupkan?** Dalam tetapan UEFI anda, hidupkan **TPM 2.0**, cip keselamatan dalam komputer anda (sering dipanggil Intel PTT atau AMD fTPM), dan **IOMMU**, yang mengehadkan apa yang peranti boleh capai dalam ingatan (Intel VT-d atau AMD-Vi).
- **Bolehkah anda membersihkan kunci Secure Boot?** Tetapan UEFI anda mesti membenarkannya. Sesetengah komputer riba, seperti banyak Razer Blade, tidak membenarkannya, dan belum boleh menggunakan Secure Boot.
- **Pemuat but yang mana?** Jalankan `omarchy boot backend`. Jika ia menyebut `limine`, anda perlu menggunakan menu dan bukannya langkah di bawah, kerana ia terlebih dahulu memindahkan komputer anda kepada systemd-boot, pemuat but yang diperlukan oleh Secure Boot. Itu memerlukan dua but semula dan tidak boleh dibatalkan. Pemindahan itu memadamkan snapshot lama anda, dan Windows mungkin hilang daripada menu but, jadi pastikan menu but komputer anda sendiri boleh memulakan Windows sebelum anda bermula.

### Hidupkan Secure Boot

1. Semak sama ada komputer anda bersedia.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika ia tidak mencetak apa-apa, anda bersedia. Jika ia melaporkan masalah, betulkannya (lihat [Penyelesaian masalah](#troubleshooting)) dan jalankan semakan semula.

2. Jika anda telah menyediakan Omarchy Secure Boot dan mengekalkan kuncinya, atau anda mengurus kunci anda dengan `sbctl`, langkau ke langkah 3. Jika anda bergantung pada kunci Secure Boot tersuai lain, berhenti di sini dan semak dengan sesiapa yang mengurus kunci tersebut. Membersihkannya boleh menghalang sistem pengendalian lain daripada but. Jika tidak, but semula ke dalam tetapan UEFI anda dengan `systemctl reboot --firmware-setup`, bersihkan semua kunci Secure Boot seperti yang ditunjukkan dalam jadual di bawah, kemudian simpan dan keluar.

3. Kembali dalam Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pada Snapdragon X2 HP OmniBook Ultra 14, but semula terus ke dalam tetapan UEFI dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Enabled** sebelum but Omarchy. Pada but pertama serta-merta selepas **Clear All Secure Boot Keys**, perisian tegar HP boleh memadamkan kunci yang baru didaftarkan sekali (walaupun semasa memasuki UEFI secara langsung); jika UEFI masih menunjukkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftar sekali lagi, kemudian hidupkan **Secure Boot** dalam UEFI. Pada model lain, but semula seperti biasa.

4. Kebanyakan komputer menghidupkan Secure Boot dengan sendiri selepas ini. Jika komputer anda tidak berbuat demikian, hidupkannya dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**.

5. Semak bahawa ia berfungsi. Setiap baris sepatutnya menyebut `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika anda menggantung BitLocker, but ke dalam Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Membersihkan kunci Secure Boot

Pilih pilihan yang membersihkan **semua** kunci. Jangan pilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeza antara model, jadi semak manual komputer anda jika anda tidak menemuinya.

| Jenama | Di mana untuk mencarinya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: hidupkan **Custom Mode**, kemudian **Delete All Keys**. Biarkan Custom Mode dihidupkan. Jika skrin kekal hitam semasa permulaan selepas itu pada desktop dengan kad grafik, palamkan monitor ke papan induk sebaliknya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada sesetengah model, **Reset to Setup Mode** tidak membersihkan semuanya. |
| **ASUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, matikan **Provision Factory Default Keys**, kemudian _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ pada OmniBook): **Clear All Secure Boot Keys**, kemudian sahkan apabila anda but semula. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** dihidupkan. |

### Windows dan BitLocker

BitLocker ialah penyulitan cakera Windows, dan ia boleh menuntut kunci pemulihannya apabila persediaan but berubah. Jadi jika anda juga menggunakan Windows dengan BitLocker, gantungkannya selagi anda menyediakan Secure Boot. (Penggantungan sudah cukup di sini. Memasang Omarchy di sebelah Windows adalah berbeza: untuk itu, BitLocker perlu [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit anda di tempat lain selain komputer ini. Kemudian, sebelum mengubah sebarang tetapan UEFI, buka terminal sebagai pentadbir dalam Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Apabila anda bersedia untuk menghidupkan semula BitLocker, mulakan Windows daripada menu but komputer anda sendiri dan jalankan ini dalam terminal pentadbir.

```powershell
manage-bde -protectors -enable C:
```

### Matikan Secure Boot

1. Jika anda menggunakan Windows dengan BitLocker, [gantungkannya](#windows-and-bitlocker) terlebih dahulu.
2. But semula ke dalam tetapan UEFI anda dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Disabled**.
3. Kembali dalam Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika anda menggantung BitLocker, but ke dalam Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Penyelesaian masalah

| Masalah | Pembaikan |
|---|---|
| Semakan menyebut modul DKMS | Modul DKMS ialah pemacu yang komputer anda bina sendiri, dan Secure Boot tidak boleh memuatkannya. Buang pakej `-dkms` yang dinamakannya dan folder sisanya dalam `/var/lib/dkms`, atau gantikannya dengan versi ditandatangani Omarchy, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk alat kawalan Xbox, jalankan `omarchy install gaming xbox-controllers`. Pemacu ditandatangani memerlukan `linux-omarchy` menjadi satu-satunya kernel anda, dan tidak ditahan daripada kemas kini. |
| TPM 2.0 tiada | Hidupkan **TPM 2.0** (Intel PTT atau AMD fTPM) dalam tetapan UEFI anda. Jika terdapat tetapan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Hidupkan **Intel VT-d** atau **AMD-Vi** dalam tetapan UEFI anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan but semula. |
| Ralat kunci `immutable` semasa pendaftaran | Perisian tegar anda mungkin hanya membersihkan satu kunci. Jika anda menyediakan dengan kunci baharu, gunakan pilihan yang membersihkan **semua** kunci Secure Boot. |
| `SecureBoot=0` selepas but semula | Hidupkan **Secure Boot** dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**. |
| Ralat `extra signature` | Alat lain, seperti `sbctl sign`, telah menandatangani semula fail but Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap laluan yang disenaraikan pada baris `sbctl tracking`. Jika ralat menamakan kernel, pasang semula dengan `sudo pacman -S linux-omarchy`. Jika ia menamakan pemuat, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada fail Omarchy. |
| Tetapan semula kilang atau pemulihan snapshot enggan berjalan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
