# Keselamatan

Omarchy memandang keselamatan dengan amat serius. Ini bertujuan untuk menjadi sistem pengendalian yang boleh anda gunakan untuk melakukan _Kerja Sebenar_ di _Dunia Sebenar_. Di mana kehilangan komputer riba tidak boleh membawa kepada kecemasan keselamatan. Jadi inilah yang kami lakukan:

1. *Penyulitan cakera penuh sentiasa dihidupkan*: Ini langkah paling penting untuk menjamin perlindungan fizikal data anda. Jika komputer anda hilang atau dicuri, data tersebut disulitkan sepenuhnya menggunakan LUKS standard (Linux Unified Key Setup).
2. *Firewall dihidupkan secara lalai*: Semua trafik masuk disekat secara lalai, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); pertanyaan DNS kepada resolver komputer itu sendiri di alamat jambatan Docker (172.17.0.1), diterima daripada julat alamat peribadi yang diberikan Docker kepada bekasnya; dan DNS multicast (port 5353), yang membolehkan pencetak dan peranti lain pada rangkaian anda saling mencari dan juga mengumumkan nama komputer anda di sana. Selain itu, firewall mengekalkan kebenaran standard UFW untuk ping, mendapatkan alamat daripada penghala anda (DHCP), dan penemuan UPnP. Malah ssh dimatikan sehingga anda menghidupkannya melalui _Setup > Security > SSHD_, yang membenarkan kunci SSH anda, mematikan log masuk kata laluan, dan hanya selepas itu membuka port 22 (dihadkan kadarnya terhadap brute force). Kami malah mengunci akses Docker menggunakan persediaan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menghalang bekas anda daripada terdedah secara tidak sengaja kepada dunia luar.
3. *Arch sentiasa mempunyai kemas kini terkini*: Arch, distro asas yang menjadi dasar binaan Omarchy, ialah pengedaran bergulir. Ini bermakna sebarang kerentanan keselamatan yang ditemui dan ditampal dalam mana-mana pakej akan segera tersedia untuk dipasang menggunakan `omarchy-update`. Dengan cara itu anda sentiasa menjalankan versi terkini dan paling selamat bagi segala-galanya.
4. *Omarchy menyelenggara pakej dan cerminnya sendiri*: Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Repositori Pakej Omarchynya sendiri secara lalai. Anda boleh memasang perisian terus daripada AUR, tetapi pemasangan asas tidak berbuat demikian — hanya beberapa pemasangan pilihan, seperti pelayar pihak ketiga, yang mengambil daripada AUR.
5. *Cloudflare melindungi kami daripada DDoS*: Infrastruktur pengedaran Omarchy — ISO, pakej Omarchy, cermin Arch — dilindungi di sebalik perisai DDoS Cloudflare yang kukuh dan dihoskan pada CDN mereka. Ini memberikan ketersediaan yang sangat baik.

## Menukar kata laluan anda

Anda mempunyai dua kata laluan pada pemasangan yang disulitkan: kata laluan yang membuka kunci pemacu semasa but, dan kata laluan yang anda gunakan untuk log masuk dan `sudo`. Persediaan menjadikannya sama. _Update > Password_ dalam menu Omarchy menukar kedua-duanya sekali gus, supaya ia kekal sama: ia meminta kata laluan pemacu semasa, kemudian kata laluan baharu, menukar kata laluan pemacu dan kemudian menetapkan kata laluan log masuk anda supaya sepadan. Tanpa penyulitan pemacu, ia hanya menukar kata laluan log masuk anda. Jika perubahan terganggu, jalankan _Update > Password_ semula: ia meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan perubahan, dan menetapkan kata laluan log masuk anda kepadanya. Untuk menukar kata laluan pemacu tersulit yang lain, jalankan `omarchy-drive-password` dalam terminal.

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Remove > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan but semula. Itu memadam setiap akaun pengguna dan segala-galanya dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan membersihkan identiti mesin — sambungan rangkaian, kunci hos, dan segala-galanya. Apa yang muncul semula ialah wizard persediaan daripada but pertama, bersedia untuk pemilik baharunya memasukkan nama mereka sendiri dan kata laluan, yang juga membuka kunci pemacu jika ia disulitkan.

Ia berfungsi dengan memulihkan snapshot garis dasar yang diambil oleh pemasang, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy. Dan pada pemacu yang dipasang tanpa penyulitan, seperti yang dibenarkan oleh pemasang lama, tetapan semula ialah pemadaman dan bukannya pemadaman selamat, jadi jika data tersebut sensitif, lakukan pemasangan baharu sebaliknya. Jika anda menghidupkan Secure Boot, [matikannya](#turn-off-secure-boot) sebelum tetapan semula. Mesin yang telah dipindahkan kepada systemd-boot untuk Secure Boot akan kembali kepada pemuat but asalnya, jadi pemilik seterusnya menyediakan Secure Boot dari awal.

## sudo tanpa kata laluan

Kadang-kadang anda mahu `sudo` berhenti bertanya, paling kerap apabila ejen AI sedang melakukan kerja sistem yang panjang untuk anda. _Setup > Security > Passwordless Sudo_ bertanya berapa lama akses dibenarkan: **15 minit**, **1 Jam**, **1 Hari**, atau **Secara Kekal**. Ikon amaran merah muncul di sebelah penunjuk bar menu yang lain semasa akses aktif. Klik ikon itu atau jalankan arahan itu semula untuk mematikan akses. Anda juga boleh memberikan bilangan minit anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses bermasa tamat tempoh secara automatik, termasuk sejurus selepas disambung semula daripada penangguhan yang melepasi tarikh akhir. Memulakan semula komputer menamatkannya lebih awal. Akses kekal kekal melalui but semula dan kekal dihidupkan sehingga anda mematikannya.

Mengemas kini atau mengalih keluar pakej tetapan Omarchy menamatkan sebarang pemberian sementara sebelum sokongan tamat tempohnya berubah. Jika arahan melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum cuba mendayakan pemberian lain; ralat tidak bermakna akses tanpa kata laluan tidak aktif.

Pandang perkara ini dengan jelas: selagi ia dihidupkan, apa-apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa sahaja sebagai root tanpa ditanya. Itulah tujuan sebenarnya, dan itulah juga risiko sebenarnya.

## Log masuk tanpa kata laluan

Sesetengah mesin perlu dimulakan tanpa sesiapa di sana untuk menaip kata laluan cakera: mesin jauh, pelayan di rumah, atau mesin yang telah anda serahkan kepada ejen. _Setup > Security > Passwordless Login_ meletakkan kunci yang membuka kunci cakera ke dalam imej but, supaya mesin but terus ke desktop anda, untuk **But seterusnya**, **3 but seterusnya**, atau **Sentiasa**. Bangun daripada tidur juga berhenti meminta kata laluan anda. Jalankannya semula untuk mematikannya, yang mengalih keluar kunci daripada cakera.

Selagi ia dihidupkan, penyulitan tidak lagi melindungi mesin daripada seseorang yang mengambilnya: kunci itu bergerak bersamanya. Hidupkannya hanya selama yang anda perlukan.

## Secure Boot

Secure Boot membuat komputer anda menyemak bahawa pemuat but dan kernel telah ditandatangani sebelum memulakannya. Sesetengah permainan memerlukannya, seperti [Fortnite](26-gaming.md#fortnite). Ia berfungsi pada kebanyakan PC Intel dan AMD. Ia tidak tersedia pada mesin ARM (komputer riba RTX Spark, DGX Spark, komputer riba Snapdragon, Raspberry Pi), Mac, Steam Deck, atau HP ZBook Ultra G3a 16. ZBook memerlukan penyelesaian tidur yang bercanggah dengan Secure Boot.

### Sebelum anda bermula

- Jika anda juga menggunakan Windows dengan BitLocker, [tangguhkan BitLocker](#windows-and-bitlocker) sebelum mengubah apa-apa dalam tetapan UEFI anda.
- Jalankan `omarchy update` dan but semula jika ia meminta anda berbuat demikian.
- Dalam tetapan UEFI anda, hidupkan **TPM 2.0** (sering dipanggil Intel PTT atau AMD fTPM) dan **IOMMU** (Intel VT-d atau AMD-Vi).
- Tetapan UEFI anda mesti membenarkan anda mengosongkan kunci Secure Boot. Sesetengah komputer riba, seperti kebanyakan Razer Blade, tidak membenarkannya, dan belum boleh menggunakan Secure Boot.
- Cara paling mudah ialah _Setup > Security > Secure Boot_ dalam menu Omarchy (`Super + Space`), yang membimbing anda melalui segala-galanya di bawah dan dibuka semula selepas setiap but semula. Jika item menu itu tiada di sana, Secure Boot tidak tersedia pada pemasangan ini.
- Jalankan `omarchy-boot-backend` terlebih dahulu. Jika ia menyatakan `limine`, anda perlu menggunakan menu tersebut, kerana ia mula-mula memindahkan komputer anda kepada systemd-boot, pemuat but yang diperlukan Secure Boot. Itu mengambil dua but semula dan tidak boleh dibuat asal. Pemindahan itu memadam snapshot lama anda, dan Windows mungkin hilang daripada menu but, jadi pastikan menu but komputer anda sendiri boleh memulakan Windows sebelum anda bermula.
- Hibernasi tidak berfungsi semasa Secure Boot dihidupkan, dan sesetengah snapshot lama tidak boleh dipulihkan.

### Hidupkan Secure Boot

1. Semak sama ada komputer anda sudah bersedia.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika ia tidak mencetak apa-apa, anda sudah bersedia. Jika ia melaporkan masalah, baikinya (lihat [Penyelesaian masalah](#troubleshooting)) dan jalankan semakan itu semula.

2. Jika anda telah menyediakan Omarchy Secure Boot dan menyimpan kuncinya, atau anda mengurus kunci anda dengan `sbctl`, langkau ke langkah 3. Jika anda bergantung pada kunci Secure Boot tersuai lain, berhenti di sini dan semak dengan sesiapa yang mengurus kunci tersebut. Mengosongkannya boleh menghalang sistem pengendalian lain daripada but. Jika tidak, but semula ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup`, kosongkan semua kunci Secure Boot seperti yang ditunjukkan dalam jadual di bawah, kemudian simpan dan keluar.

3. Kembali dalam Omarchy, hidupkan Secure Boot dan but semula:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Kebanyakan komputer menghidupkan Secure Boot dengan sendiri selepas ini. Jika komputer anda tidak berbuat demikian, hidupkannya dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**.

5. Semak bahawa ia berfungsi. Setiap baris sepatutnya menyatakan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika anda menangguhkan BitLocker, but ke Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Mengosongkan kunci Secure Boot

Pilih pilihan yang mengosongkan **semua** kunci. Jangan pilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeza antara model, jadi semak manual komputer anda jika anda tidak dapat mencarinya.

| Jenama | Di mana untuk mencarinya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: dayakan **Custom Mode**, kemudian **Delete All Keys**. Kekalkan Custom Mode dihidupkan. Jika skrin kekal hitam semasa permulaan selepas itu pada desktop dengan kad grafik, palamkan monitor ke papan induk sebaliknya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada sesetengah model, **Reset to Setup Mode** tidak mengosongkan kesemuanya. |
| **ASUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, matikan **Provision Factory Default Keys**, kemudian _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, kemudian sahkan apabila anda but semula. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Kekalkan **Enforce Secure Boot** dihidupkan. |

### Windows dan BitLocker

Jika anda juga menggunakan Windows dengan BitLocker, simpan kunci pemulihan 48 digit anda di tempat lain selain komputer ini. Sebelum mengubah sebarang tetapan UEFI, buka terminal sebagai pentadbir dalam Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Apabila anda sudah bersedia untuk menghidupkan semula BitLocker, mulakan Windows daripada menu but komputer anda sendiri dan jalankan ini dalam terminal pentadbir.

```powershell
manage-bde -protectors -enable C:
```

### Matikan Secure Boot

1. Jika anda menggunakan Windows dengan BitLocker, [tangguhkannya](#windows-and-bitlocker) terlebih dahulu.
2. But semula ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Disabled**.
3. Kembali dalam Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika anda menangguhkan BitLocker, but ke Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Penyelesaian masalah

| Masalah | Penyelesaian |
|---|---|
| Pemeriksaan menyebut modul DKMS | Secure Boot tidak boleh memuatkan pemacu yang dibina sendiri oleh komputer anda. Alih keluar pakej `-dkms` yang dinamakannya dan folder sisanya dalam `/var/lib/dkms`, atau gantikannya dengan versi bertandatangan Omarchy, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk pengawal Xbox, jalankan `omarchy install gaming xbox-controllers`. Pemacu bertandatangan memerlukan `linux-omarchy` menjadi satu-satunya kernel anda, dan tidak ditahan daripada kemas kini. |
| TPM 2.0 tiada | Hidupkan **TPM 2.0** (Intel PTT atau AMD fTPM) dalam tetapan UEFI anda. Jika terdapat tetapan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Hidupkan **Intel VT-d** atau **AMD-Vi** dalam tetapan UEFI anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy-boot-rebuild` dan but semula. |
| Ralat kunci `immutable` semasa pendaftaran | Perisian tegar anda mungkin hanya mengosongkan satu kunci. Jika anda menyediakan dengan kunci baharu, gunakan pilihan yang mengosongkan **semua** kunci Secure Boot. |
| `SecureBoot=0` selepas but semula | Hidupkan **Secure Boot** dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**. |
| Ralat `extra signature` | Alat lain, seperti `sbctl sign`, telah menandatangani semula fail but Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap laluan yang disenaraikan pada baris `sbctl tracking`. Jika ralat menamakan kernel, pasang semula dengan `sudo pacman -S linux-omarchy`. Jika ia menamakan pemuat, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy-boot-rebuild`. Jangan gunakan `sbctl sign` pada fail Omarchy. |
| Tetapan semula kilang atau pemulihan snapshot enggan dijalankan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |

## Kunci Tandatangan

Kunci awam untuk semua tandatangan ISO dan pakej repo Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` turut mengandungi kunci ini dan akan digunakan untuk melancarkan sebarang kemas kini yang berpotensi dengan lancar.

Anda boleh mencari tandatangan untuk sebarang keluaran ISO dengan menambah `.sig` pada URLnya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China bermula dengan `omarchy-cn` sebaliknya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
