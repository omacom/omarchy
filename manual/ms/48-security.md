# Keselamatan

Omarchy memandang keselamatan dengan amat serius. Ini bertujuan menjadi sistem pengendalian yang boleh anda gunakan untuk melakukan _Kerja Sebenar_ dalam _Dunia Sebenar_. Dalam keadaan kehilangan komputer riba tidak boleh membawa kepada kecemasan keselamatan. Jadi inilah yang kami lakukan:

1. *Penyulitan cakera penuh sentiasa dihidupkan*: Ini langkah paling penting untuk menjamin perlindungan fizikal data anda. Jika komputer anda hilang atau dicuri, data tersebut disulitkan sepenuhnya menggunakan LUKS standard (Linux Unified Key Setup).
2. *Firewall dihidupkan secara lalai*: Semua trafik masuk disekat secara lalai, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); pertanyaan DNS kepada penyelesai komputer itu sendiri di alamat jambatan Docker (172.17.0.1), diterima daripada julat alamat peribadi yang diberikan Docker kepada containernya; dan DNS multicast (port 5353), yang membolehkan pencetak dan peranti lain pada rangkaian anda saling mencari dan juga mengumumkan nama komputer anda di situ. Selain itu, firewall mengekalkan kebenaran standard UFW untuk ping, mendapatkan alamat daripada router anda (DHCP), dan penemuan UPnP. Malah ssh pun dimatikan sehingga anda menghidupkannya melalui _Setup > Security > SSHD_, yang membenarkan kunci SSH anda, mematikan log masuk kata laluan, dan hanya selepas itu membuka port 22 (dihadkan kadarnya terhadap brute force). Kami malah mengunci akses Docker menggunakan persediaan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menghalang container anda daripada terdedah kepada dunia secara tidak sengaja.
3. *Arch sentiasa mempunyai kemas kini terkini*: Arch, distro asas yang menjadi dasar binaan Omarchy, ialah pengedaran rolling. Ini bermakna sebarang kelemahan keselamatan yang ditemui dan ditampal dalam mana-mana pakej akan segera tersedia untuk dipasang menggunakan `omarchy-update`. Dengan cara itu anda sentiasa menjalankan versi terkini dan paling selamat bagi segala-galanya.
4. *Omarchy menyelenggara pakej dan mirrornya sendiri*: Secara lalai Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri. Anda boleh memasang perisian terus daripada AUR, tetapi pemasangan asas tidak berbuat demikian — hanya beberapa pemasangan pilihan, seperti pelayar pihak ketiga, yang mengambil daripada AUR.
5. *Cloudflare melindungi kami daripada DDoS*: Infrastruktur pengedaran Omarchy — ISO, pakej Omarchy, mirror Arch — dilindungi di sebalik perisai DDoS Cloudflare yang hebat dan dihoskan pada CDN mereka. Ini memberikan ketersediaan yang cemerlang.

## Menukar kata laluan anda

Anda mempunyai dua kata laluan pada pemasangan yang disulitkan: satu yang membuka kunci pemacu semasa boot, dan satu yang anda gunakan untuk log masuk dan `sudo`. Proses persediaan menjadikannya sama. _Update > Password_ dalam menu Omarchy menukar kedua-duanya sekali gus, supaya ia kekal sama: ia meminta kata laluan pemacu semasa, kemudian kata laluan baharu, menukar kata laluan pemacu dan kemudian menetapkan kata laluan log masuk anda agar sepadan. Tanpa penyulitan pemacu ia hanya menukar kata laluan log masuk anda. Jika perubahan terganggu, jalankan semula _Update > Password_: ia meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan perubahan, dan menetapkan kata laluan log masuk anda kepadanya. Untuk menukar kata laluan pemacu tersulit lain, jalankan `omarchy-drive-password` dalam terminal.

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Remove > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan reboot. Itu memadamkan setiap akaun pengguna dan segala-galanya dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan mengosongkan identiti mesin — sambungan rangkaian, kunci hos, dan segala-galanya. Apa yang muncul semula ialah wizard persediaan daripada boot pertama, bersedia untuk pemilik baharunya memasukkan nama dan kata laluan mereka sendiri, yang juga membuka kunci pemacu jika ia disulitkan.

Ia berfungsi dengan memulihkan snapshot garis dasar yang diambil oleh pemasang, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy. Dan pada pemacu yang dipasang tanpa penyulitan, seperti yang dibenarkan oleh pemasang lama, penetapan semula ialah pemadaman dan bukannya pemadaman selamat, jadi jika data itu sensitif, buat pemasangan baharu sebaliknya.

## sudo tanpa kata laluan

Kadangkala anda mahu `sudo` berhenti meminta, paling kerap apabila ejen AI sedang melakukan kerja sistem yang panjang untuk anda. _Setup > Security > Passwordless Sudo_ meminta berapa lama akses dibenarkan: **15 minit**, **1 Jam**, **1 Hari**, atau **Secara Kekal**. Ikon amaran merah muncul di sebelah penunjuk bar menu lain semasa akses aktif. Klik ikon itu atau jalankan arahan itu semula untuk mematikan akses. Anda juga boleh menghantar bilangan minit anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses bermasa tamat secara automatik, termasuk serta-merta selepas menyambung semula daripada suspend yang melepasi tarikh akhir. Memulakan semula komputer menamatkannya lebih awal. Akses kekal kekal selepas reboot dan kekal dihidupkan sehingga anda mematikannya.

Mengemas kini atau mengalih keluar pakej tetapan Omarchy menamatkan sebarang pemberian sementara sebelum sokongan tamat tempohnya berubah. Jika arahan melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum cuba menghidupkan pemberian lain; ralat tidak bermakna akses tanpa kata laluan tidak aktif.

Fahami perkara ini dengan jelas: semasa ia dihidupkan, apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa sahaja sebagai root tanpa ditanya. Itulah tujuannya, dan itulah juga risikonya.

## Log masuk tanpa kata laluan

Sesetengah mesin perlu bermula tanpa sesiapa di situ untuk menaip kata laluan cakera: mesin jauh, pelayan rumah, atau mesin yang telah anda serahkan kepada ejen. _Setup > Security > Passwordless Login_ meletakkan kunci yang membuka kunci cakera ke dalam imej boot, supaya mesin boot terus ke desktop anda, untuk **Boot seterusnya**, **3 boot seterusnya**, atau **Sentiasa**. Bangun daripada tidur juga tidak lagi meminta kata laluan anda. Jalankannya semula untuk mematikannya, yang mengalih keluar kunci daripada cakera.

Semasa ia dihidupkan, penyulitan tidak lagi melindungi mesin daripada seseorang yang mengambilnya: kunci itu ikut bersamanya. Hidupkannya hanya selama yang anda perlukan.

## Secure Boot

Secure Boot membuat komputer anda menyemak bahawa bootloader dan kernel ditandatangani sebelum memulakannya. Sesetengah permainan memerlukannya, seperti [Fortnite](26-gaming.md#fortnite). Ia berfungsi pada kebanyakan PC Intel dan AMD. Mac, Steam Deck, dan HP ZBook Ultra G3a 16 dikecualikan. ZBook memerlukan penyelesaian tidur yang bercanggah dengan Secure Boot.

### Sebelum anda bermula

- Jika anda juga menggunakan Windows dengan BitLocker, [tangguhkan BitLocker](#windows-and-bitlocker) sebelum menukar apa-apa dalam tetapan UEFI anda.
- Jalankan `omarchy update` dan reboot jika ia meminta anda berbuat demikian.
- Dalam tetapan UEFI anda, hidupkan **TPM 2.0** (sering dipanggil Intel PTT atau AMD fTPM) dan **IOMMU** (Intel VT-d atau AMD-Vi).
- Tetapan UEFI anda mesti membenarkan anda mengosongkan kunci Secure Boot. Sesetengah komputer riba, seperti kebanyakan Razer Blade, tidak membenarkannya, dan belum boleh menggunakan Secure Boot.
- Jalankan `omarchy-boot-backend`. Jika ia menyebut `limine`, gunakan _Setup > Security > Secure Boot_ dalam menu Omarchy (`Super + Space`) dan bukannya langkah di bawah. Ia mula-mula memindahkan komputer anda kepada systemd-boot, bootloader yang diperlukan Secure Boot, yang memerlukan dua reboot dan tidak boleh dibuat asal, kemudian membimbing anda menghidupkan Secure Boot. Pemindahan itu memadamkan snapshot lama anda, dan Windows mungkin hilang daripada menu boot, jadi pastikan menu boot komputer anda sendiri boleh memulakan Windows sebelum anda bermula. Jika item menu itu tiada, Secure Boot tidak tersedia pada pemasangan ini.
- Hibernasi tidak berfungsi semasa Secure Boot dihidupkan, dan sesetengah snapshot lama tidak boleh dipulihkan.

### Hidupkan Secure Boot

1. Semak sama ada komputer anda sudah bersedia.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika ia tidak memaparkan apa-apa, anda sudah bersedia. Jika ia melaporkan masalah, baikinya (lihat [Penyelesaian Masalah](#troubleshooting)) dan jalankan semakan semula.

2. Jika anda telah menyediakan Omarchy Secure Boot dan menyimpan kuncinya, atau anda menguruskan kunci anda dengan `sbctl`, langkau ke langkah 3. Jika anda bergantung pada kunci Secure Boot tersuai lain, berhenti di sini dan semak dengan sesiapa yang menguruskan kunci tersebut. Mengosongkannya boleh menghalang sistem pengendalian lain daripada boot. Jika tidak, reboot ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup`, kosongkan semua kunci Secure Boot seperti yang ditunjukkan dalam jadual di bawah, kemudian simpan dan keluar.

3. Kembali dalam Omarchy, hidupkan Secure Boot dan reboot:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Kebanyakan komputer menghidupkan Secure Boot sendiri selepas ini. Jika komputer anda tidak berbuat demikian, hidupkannya dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**.

5. Semak bahawa ia berfungsi. Setiap baris sepatutnya menyebut `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika anda menangguhkan BitLocker, boot ke Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Mengosongkan kunci Secure Boot

Pilih pilihan yang mengosongkan **semua** kunci. Jangan pilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeza antara model, jadi semak manual komputer anda jika anda tidak dapat menemuinya.

| Jenama | Tempat mencarinya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: hidupkan **Custom Mode**, kemudian **Delete All Keys**. Biarkan Custom Mode dihidupkan. Jika skrin kekal hitam semasa permulaan selepas itu pada desktop dengan kad grafik, palamkan monitor ke motherboard sebaliknya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada sesetengah model, **Reset to Setup Mode** tidak mengosongkan semuanya. |
| **ASUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, matikan **Provision Factory Default Keys**, kemudian _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, kemudian sahkan apabila anda reboot. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** dihidupkan. |

### Windows dan BitLocker

Jika anda juga menggunakan Windows dengan BitLocker, simpan kunci pemulihan 48 digit anda di tempat lain selain komputer ini. Sebelum menukar sebarang tetapan UEFI, buka terminal sebagai administrator dalam Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Apabila anda bersedia untuk menghidupkan semula BitLocker, mulakan Windows daripada menu boot komputer anda sendiri dan jalankan ini dalam terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Matikan Secure Boot

1. Jika anda menggunakan Windows dengan BitLocker, [tangguhkannya](#windows-and-bitlocker) dahulu.
2. Reboot ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Disabled**.
3. Kembali dalam Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika anda menangguhkan BitLocker, boot ke Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Penyelesaian Masalah

| Masalah | Pembaikan |
|---|---|
| Semakan menyebut modul DKMS | Secure Boot tidak dapat memuatkan driver yang dibina oleh komputer anda sendiri. Alih keluar pakej `-dkms` yang dinamakannya dan folder sisanya di `/var/lib/dkms`, atau gantikannya dengan versi bertandatangan Omarchy, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk alat kawalan Xbox, jalankan `omarchy install gaming xbox-controllers`. Driver bertandatangan memerlukan `linux-omarchy` menjadi satu-satunya kernel anda, dan tidak ditahan daripada kemas kini. |
| TPM 2.0 tiada | Hidupkan **TPM 2.0** (Intel PTT atau AMD fTPM) dalam tetapan UEFI anda. Jika terdapat tetapan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Hidupkan **Intel VT-d** atau **AMD-Vi** dalam tetapan UEFI anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy-boot-rebuild` dan reboot. |
| Ralat kunci `immutable` semasa pendaftaran | Firmware anda mungkin hanya mengosongkan satu kunci. Jika anda menyediakan dengan kunci baharu, gunakan pilihan yang mengosongkan **semua** kunci Secure Boot. |
| `SecureBoot=0` selepas reboot | Hidupkan **Secure Boot** dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**. |
| Ralat `extra signature` | Alat lain, seperti `sbctl sign`, telah menandatangani semula fail boot Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap laluan yang disenaraikan pada baris `sbctl tracking`. Jika ralat menamakan kernel, pasang semula dengan `sudo pacman -S linux-omarchy`. Jika ia menamakan loader, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy-boot-rebuild`. Jangan gunakan `sbctl sign` pada fail Omarchy. |
| Tetapan semula kilang atau pemulihan snapshot enggan dijalankan | [Matikan Secure Boot](#turn-off-secure-boot) dahulu. |

## Kunci Tandatangan

Kunci awam untuk semua tandatangan ISO dan pakej repo Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` turut mengandungi kunci ini dan akan digunakan untuk melancarkan sebarang kemas kini yang berpotensi dengan lancar.

Anda boleh menemui tandatangan untuk mana-mana keluaran ISO dengan menambahkan `.sig` pada URLnya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
