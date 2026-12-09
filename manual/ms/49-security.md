# Keselamatan

Omarchy memandang keselamatan dengan amat serius. Sistem pengendalian ini memang dimaksudkan untuk anda gunakan bagi melakukan _Kerja Sebenar_ di _Dunia Sebenar_, di mana kehilangan komputer riba tidak boleh membawa kepada kecemasan keselamatan. Terus daripada kotak, tanpa apa-apa yang perlu anda sediakan:

- **ISO Omarchy semasa menyulitkan sistem dan fail anda.** Ia menggunakan LUKS, penyulitan cakera Linux standard. Kata laluan cakera anda melindungi fail anda jika komputer anda hilang atau dicuri. Pemasangan lama mungkin telah disediakan tanpa penyulitan.
- **Tembok api dihidupkan.** Semua trafik masuk disekat kecuali sebahagian kecil yang diperlukan rangkaian rumah. Lihat [tembok api](#the-firewall).
- **Pembetulan keselamatan tiba dengan cepat.** Arch, pengedaran yang menjadi asas binaan Omarchy, ialah pengedaran bergolek, jadi pembetulan untuk sebarang kerentanan tersedia sebaik sahaja ia dipakejkan. Jalankan `omarchy update` dan anda sudah mendapatnya.
- **Perisian anda datang daripada senarai sumber yang pendek.** Lihat [dari mana perisian anda datang](#where-your-software-comes-from).

Selebihnya dalam bab ini ialah perkara yang boleh anda ubah: kata laluan anda, bila mesin memintanya, cara menyerahkan mesin kepada orang lain, dan Secure Boot. Untuk log masuk cap jari dan FIDO2, lihat [pengesahan perkakasan](38-hardware-authentication.md).

## Menukar kata laluan anda

Pemasangan yang disulitkan mempunyai dua kata laluan: satu membuka kunci pemacu semasa but, satu lagi untuk log masuk dan `sudo`. Proses persediaan menjadikannya sama, dan _Update > Password_ dalam menu Omarchy (`Super + Space`) menukar kedua-duanya bersama, supaya ia kekal sama. Ia meminta kata laluan pemacu semasa, kemudian kata laluan baharu, menukar kata laluan pemacu, dan kemudian menetapkan kata laluan log masuk anda supaya sepadan.

- Pada mesin tanpa penyulitan pemacu, ia hanya menukar kata laluan log masuk anda.
- Jika perubahan terganggu, jalankan _Update > Password_ sekali lagi. Ia meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan perubahan, dan menetapkan kata laluan log masuk anda kepadanya.
- Untuk menukar kata laluan pemacu disulitkan yang lain, jalankan `omarchy drive password` dalam terminal.

## Sudo tanpa kata laluan

Kadangkala anda mahu `sudo` berhenti meminta, selalunya apabila ejen AI sedang melakukan kerja sistem yang panjang untuk anda. _Setup > Security > Passwordless Sudo_ bertanya berapa lama akses dibenarkan: **15 minutes**, **1 Hour**, **1 Day**, atau **Permanently**. Ikon amaran merah muncul di sebelah penunjuk lain dalam bar atas selagi akses aktif. Klik ikon itu atau jalankan perintah itu sekali lagi untuk mematikan akses. Anda juga boleh berikan bilangan minit anda sendiri (daripada 1 hingga 1440) dengan `omarchy security passwordless sudo 30`, atau gunakan `omarchy security passwordless sudo permanent`.

Akses bermasa tamat secara automatik, termasuk serta-merta selepas menyambung semula daripada penangguhan yang melepasi tarikh akhir. Memulakan semula komputer menamatkannya lebih awal. Akses kekal bertahan melalui but semula dan kekal diaktifkan sehingga anda mematikannya.

Kemas kini Omarchy boleh menamatkan akses bermasa lebih awal. Dan jika perintah itu melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum mencuba lagi: ralat tidak bermakna akses tanpa kata laluan telah dimatikan.

Fahami perkara ini dengan jelas: selagi ia dihidupkan, apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa sahaja sebagai root tanpa ditanya. Itulah tujuan keseluruhannya, dan itulah juga risiko keseluruhannya.

## Log masuk tanpa kata laluan

Sesetengah mesin perlu dimulakan tanpa sesiapa di sana untuk menaip kata laluan cakera: mesin jauh, pelayan rumah, atau mesin yang telah anda serahkan kepada ejen. _Setup > Security > Passwordless Login_ meletakkan kunci yang membuka kunci cakera ke dalam imej but, supaya mesin but terus ke desktop anda, untuk **Next boot**, **Next 3 boots**, atau **Always**. Bangun daripada tidur juga berhenti meminta kata laluan anda. Jalankannya sekali lagi untuk mematikannya, yang membuang kunci daripada cakera.

Selagi ia dihidupkan, penyulitan tidak lagi melindungi mesin daripada seseorang yang mengambilnya: kunci itu bergerak bersamanya. Hidupkannya hanya selama yang anda perlukan. (Untuk pemasangan mesin sebegini tanpa campur tangan, lihat [pemasangan tanpa pengawasan](06-unattended-installs.md).)

## Kunci SSH

Setiap komputer dengan TPM, cip keselamatan yang terbina dalam kebanyakan komputer riba sejak 2016, boleh mempunyai kunci SSH tersendiri, yang terikat pada cip itu. Tiada rahsia yang pernah disalin antara komputer anda, dan kehilangan komputer riba bermakna membuang satu kunci. Jalankan `omarchy security ssh key` untuk melihat kunci awam komputer ini. Pada kali pertama, ia mencipta satu kunci.

Kunci itu berfungsi tanpa frasa laluan atau gesaan, dan failnya tidak berguna pada mana-mana mesin lain, jadi ia tidak boleh disalin keluar dan digunakan di tempat lain. Program yang berjalan sebagai anda pada komputer ini masih boleh menggunakannya selagi ia berjalan. Kunci TPM ialah ECDSA, bukan Ed25519, yang diterima oleh GitHub dan OpenSSH.

Komputer tanpa TPM, seperti Mac Apple Silicon, tidak mendapat kunci daripada Omarchy. Bawa kunci anda sendiri, dengan frasa laluan.

Untuk menggunakan kunci itu antara komputer anda, log masuk dengan `gh auth login` untuk menunjukkan Publish dan Revoke dalam menu SSH.

1. Pilih _Setup > Security > SSH > Publish SSH Key to GitHub_ pada setiap komputer, atau jalankan `omarchy security ssh publish`. Ia mencipta kunci jika belum ada, menyalinnya, dan membuka halaman GitHub untuk menambahnya. Berikan tajuk dengan nama komputer, supaya anda boleh membezakannya. Itu juga yang membolehkan anda membuat `git push` melalui SSH.
2. Pada komputer yang anda mahu log masuk, pilih _Setup > Security > SSH > Allow SSH Logins_ dan pilih untuk mengambil kunci anda daripada GitHub.
3. Apabila anda menambah atau memberhentikan komputer, pilih _Setup > Security > SSH > Sync SSH Keys from GitHub_ (atau jalankan `omarchy security ssh sync`) pada komputer yang anda log masuk. Ia menambah kunci yang diterbitkan sejak itu dan membuang kunci yang telah anda padam daripada GitHub. Kunci yang anda tambah dengan tangan dibiarkan sahaja. Setiap akaun dipautkan kepada ID akaun GitHubnya, jadi jika orang lain mengambil alih nama pengguna anda, penyegerakan akan menolak dan bukannya membenarkan kunci mereka masuk. Selepas menamakan semula akaun anda sendiri, segerakkan nama baharu itu.

Untuk memberhentikan komputer, atau memutuskan komputer yang telah anda hilangkan, pilih _Setup > Security > SSH > Revoke SSH Key on GitHub_ (atau jalankan `omarchy security ssh revoke`). Ia membuka halaman GitHub bagi kunci anda dan menunjukkan cap jari komputer ini, supaya anda boleh memadam kunci yang betul, kemudian segerakkan seperti dalam langkah 3. Jika anda memadam kunci terakhir pada akaun GitHub anda, penyegerakan akan menolak dan bukannya mengunci anda keluar, jadi buang baris `github:`nya daripada `~/.ssh/authorized_keys` dengan tangan.

Jika setiap kunci pada akaun yang disegerakkan sudah mempunyai sekatan SSH setempat, penyegerakan merekodkan ID akaun GitHubnya dalam komen `# omarchy-ssh-sync` dalam `~/.ssh/authorized_keys`. Buang komen itu untuk berhenti menyegerak sambil mengekalkan kunci anda yang disekat.

GitHub membuang kunci yang tidak digunakan dengannya selama setahun. Komputer yang hanya log masuk ke komputer anda yang lain akan hilang dengan cara itu, dan penyegerakan seterusnya membuang aksesnya.

## Ejen SSH

Pada komputer dengan TPM, Omarchy menjalankan ejen SSH terus daripada kotak: ejen TPM, yang memegang kunci komputer ini. Kunci lain yang anda tambah dengan `ssh-add` diteruskan kepada ejen OpenSSH sendiri di belakangnya, jadi satu ejen melayani kedua-duanya, dan anda menaip frasa laluan kunci sekali bagi setiap log masuk.

Jika anda menyediakan ejen gcr lama sebelum ini, Omarchy membiarkannya sahaja. Pilih _Setup > Security > SSH > Switch SSH to TPM_ untuk beralih, kemudian log keluar dan masuk semula. Ia mencipta kunci komputer ini, dan jika `~/.ssh/config` menghantar ssh kepada gcr, ia menghalakan baris itu kepada ejen TPM dan mengekalkan fail lama sebagai `~/.ssh/config.bak`. Jalankan `ssh-add path/to/private-key` selepas setiap log masuk untuk membuka kunci kunci yang dahulu dibuka oleh gcr daripada rantai kunci anda.

Jika anda menggunakan 1Password untuk SSH, baris `IdentityAgent`nya dalam `~/.ssh/config` menghantar ssh melepasi kunci komputer ini, dan `omarchy security ssh key` menyatakan demikian. Buang baris itu untuk menggunakan kunci TPM, atau kekalkan kedua-duanya: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` menunjukkan cara membenarkan ejen TPM mencapai kunci 1Password juga.

## Tembok api

Tembok api dihidupkan secara lalai dan menyekat semua trafik masuk, dengan beberapa pengecualian:

| Dibenarkan masuk | Sebab |
| --- | --- |
| Port 53317 | Perkongsian fail [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Membenarkan pencetak dan peranti lain pada rangkaian anda saling menemukan. Ia juga mengumumkan nama komputer anda di sana. |
| Penemuan Ping, DHCP, dan UPnP | Kebenaran standard UFW, termasuk mendapatkan alamat daripada penghala anda |
| Pertanyaan DNS daripada kontena Docker | Diterima hanya pada alamat jambatan Docker (172.17.0.1), penyelesai komputer itu sendiri, daripada julat alamat peribadi yang diberikan Docker kepada kontenanya |

Dua perkara lagi dikunci yang mungkin anda jangka terbuka:

- **SSH dimatikan** sehingga anda menghidupkannya melalui _Setup > Security > SSH > Allow SSH Logins_, yang membenarkan kunci SSH anda, mematikan log masuk kata laluan, dan hanya selepas itu membuka port 22 (dihadkan kadarnya terhadap brute force). _Stop SSH Logins_ dalam menu yang sama mematikannya semula.
- **Docker tidak boleh membuka port ke dunia luar secara tidak sengaja.** Omarchy menggunakan persediaan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk memastikan kontena anda tidak terdedah.

## Dari mana perisian anda datang

Secara lalai, Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib milik Arch sendiri (milik Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri. Anda boleh memasang perisian daripada AUR, tetapi pemasangan asas tidak berbuat demikian. Hanya sebilangan kecil pemasangan pilihan, seperti pelayar pihak ketiga, yang mengambil daripada AUR.

Infrastruktur pengedaran Omarchy (ISO, pakej Omarchy, cermin Arch) dihoskan pada CDN Cloudflare, di sebalik perlindungan DDoSnya, yang mengekalkannya tersedia. Semuanya ditandatangani, lihat [kunci tandatangan](#signing-keys).

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Remove > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan but semula.

Itu memadam setiap akaun pengguna dan segala-galanya dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan mengosongkan identiti mesin: sambungan rangkaian, kunci hos, dan segala-galanya. Apa yang muncul semula ialah wizard persediaan daripada but pertama, bersedia untuk pemilik baharunya memasukkan nama mereka sendiri dan kata laluan, yang juga membuka kunci pemacu jika ia disulitkan.

Tiga perkara yang perlu diketahui dahulu:

- Ia berfungsi dengan memulihkan [syot kilat](48-system-snapshots.md) garis dasar yang diambil oleh pemasang, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy.
- Tetapan semula kilang bukan pemadaman selamat. Pada pemacu yang tidak disulitkan ia memadam fail anda, dan pada pemacu yang disulitkan ia menukar kata laluan tanpa menyulitkan semula apa yang ada di sana. Jika data itu sensitif, gunakan prosedur pemadaman selamat pengeluar pemacu sebelum memasang semula dan menyerahkan mesin itu.
- Jika anda menghidupkan Secure Boot, [matikannya](#turn-off-secure-boot) sebelum penetapan semula. Mesin yang telah dipindahkan kepada systemd-boot untuk Secure Boot kembali kepada pemuat but asalnya, jadi pemilik seterusnya menyediakan Secure Boot dari awal.

## Kunci Tandatangan

Setiap ISO dan pakej Omarchy ditandatangani, jadi anda boleh menyemak bahawa apa yang anda muat turun ialah apa yang diterbitkan Omarchy. Kunci awam untuk semua tandatangan ISO dan pakej repo Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` juga mengandunginya, dan begitulah sebarang perubahan kunci pada masa depan sampai ke mesin anda.

Anda boleh menemukan tandatangan untuk sebarang keluaran ISO dengan menambah `.sig` pada URLnya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China bermula dengan `omarchy-cn` sebaliknya, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer anda menyemak bahawa pemuat but (program kecil yang memulakan Omarchy) dan kernel ditandatangani sebelum ia memulakannya, jadi tiada apa yang telah diusik boleh dimuatkan semasa but. Anda tidak memerlukannya untuk kegunaan harian, tetapi sesetengah permainan memerlukannya, seperti [Fortnite](23-gaming.md#fortnite).

Ia berfungsi pada kebanyakan PC Intel dan AMD, dan pada mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti komputer riba Snapdragon yang disokong). Ia tidak tersedia pada Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, atau mesin ARM tanpa TPM 2.0 atau pengurusan kunci UEFI Secure Boot. ZBook memerlukan penyelesaian tidur yang bercanggah dengan Secure Boot.

Cara paling mudah untuk menyediakannya ialah _Setup > Security > Secure Boot_ dalam menu Omarchy (`Super + Space`), yang memandu anda melalui segala-galanya di bawah dan dibuka semula selepas setiap but semula. Jika item menu itu tiada di sana, Secure Boot tidak tersedia pada pemasangan ini. Langkah di bawah ialah perkara yang sama dilakukan dengan tangan.

Beberapa langkah berlaku dalam tetapan UEFI anda, skrin persediaan perisian tegar yang dahulu dipanggil BIOS. `systemctl reboot --firmware-setup` memulakan semula terus ke dalamnya.

### Sebelum anda bermula

Ketahui apa yang anda lepaskan:

- Hibernasi tidak berfungsi selagi Secure Boot dihidupkan.
- Sesetengah syot kilat lama tidak boleh dipulihkan.

Kemudian semak setiap perkara ini:

- **Windows dengan BitLocker?** [Tangguhkan BitLocker](#windows-and-bitlocker) sebelum menukar apa-apa dalam tetapan UEFI anda.
- **Sudah terkini?** Jalankan `omarchy update` dan but semula jika ia meminta anda berbuat demikian.
- **TPM 2.0 dan IOMMU dihidupkan?** Dalam tetapan UEFI anda, hidupkan **TPM 2.0**, cip keselamatan dalam komputer anda (sering dipanggil Intel PTT atau AMD fTPM), dan **IOMMU**, yang memagari apa yang boleh dicapai peranti dalam ingatan (Intel VT-d atau AMD-Vi).
- **Bolehkah anda mengosongkan kunci Secure Boot?** Tetapan UEFI anda mesti membenarkannya. Sesetengah komputer riba, seperti banyak Razer Blade, tidak membenarkannya, dan belum boleh menggunakan Secure Boot.
- **Masih menggunakan Limine dengan cakera MBR?** Sebelum Omarchy boleh beralih kepada systemd-boot untuk Secure Boot, cakera yang memegang partition sistem EFI anda mesti menggunakan GPT. Peralihan itu berhenti sebelum membuat perubahan jika ia menemui MBR (`dos`).
- **Pemuat but yang mana?** Jalankan `omarchy boot backend`. Jika ia menyatakan `limine`, anda mesti menggunakan menu dan bukannya langkah di bawah, kerana ia mula-mula memindahkan komputer anda kepada systemd-boot, pemuat but yang diperlukan Secure Boot. Itu mengambil dua but semula dan tidak boleh dibatalkan. Pemindahan itu memadam syot kilat lama anda, dan Windows mungkin hilang daripada menu but, jadi pastikan menu but komputer anda sendiri boleh memulakan Windows sebelum anda bermula.

### Hidupkan Secure Boot

1. Semak sama ada komputer anda bersedia.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika ia tidak mencetak apa-apa, anda bersedia. Jika ia melaporkan masalah, betulkannya (lihat [Penyelesaian masalah](#troubleshooting)) dan jalankan semakan itu sekali lagi.

2. Jika anda sudah menyediakan Omarchy Secure Boot dan mengekalkan kuncinya, atau anda menguruskan kunci anda dengan `sbctl`, langkau ke langkah 3. Jika anda bergantung pada kunci Secure Boot tersuai lain, berhenti di sini dan semak dengan sesiapa yang menguruskan kunci tersebut. Mengosongkannya boleh menghalang sistem pengendalian lain daripada but. Jika tidak, but semula ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup`, kosongkan semua kunci Secure Boot seperti yang ditunjukkan dalam jadual di bawah, kemudian simpan dan keluar.

3. Kembali dalam Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pada Snapdragon X2 HP OmniBook Ultra 14, but semula terus ke tetapan UEFI dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Enabled** sebelum membut Omarchy. Pada but pertama sejurus selepas **Clear All Secure Boot Keys**, perisian tegar HP boleh menghapuskan kunci yang baru didaftarkan sekali (walaupun semasa memasuki UEFI secara terus); jika UEFI masih menunjukkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftar semula sekali lagi, kemudian aktifkan **Secure Boot** dalam UEFI. Pada model lain, but semula seperti biasa.

4. Kebanyakan komputer menghidupkan Secure Boot dengan sendiri selepas ini. Jika komputer anda tidak berbuat demikian, hidupkannya dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**.

5. Semak bahawa ia berfungsi. Setiap baris sepatutnya menyatakan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika anda menangguhkan BitLocker, but ke dalam Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Mengosongkan kunci Secure Boot

Pilih pilihan yang mengosongkan **semua** kunci. Jangan pilih **Restore Factory Keys**, **Reset All Keys**, atau **Reset BIOS Defaults**. Nama menu berbeza antara model, jadi semak manual komputer anda jika anda tidak menemuinya.

| Jenama | Di mana mencarinya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: aktifkan **Custom Mode**, kemudian **Delete All Keys**. Biarkan Custom Mode dihidupkan. Jika skrin kekal hitam semasa permulaan selepas itu pada desktop dengan kad grafik, palamkan monitor ke papan induk sebaliknya. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada sesetengah model, **Reset to Setup Mode** tidak mengosongkan kesemuanya. |
| **ASUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, matikan **Provision Factory Default Keys**, kemudian _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ pada OmniBook): **Clear All Secure Boot Keys**, kemudian sahkan apabila anda but semula. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Biarkan **Enforce Secure Boot** dihidupkan. |

### Windows dan BitLocker

BitLocker ialah penyulitan cakera Windows, dan ia boleh menuntut kunci pemulihannya apabila persediaan but berubah. Jadi jika anda juga menggunakan Windows dengan BitLocker, tangguhkannya selagi anda menyediakan Secure Boot. (Menangguhkannya sudah memadai di sini. Memasang Omarchy di sebelah Windows adalah berbeza: untuk itu, BitLocker mesti [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit anda di tempat lain selain komputer ini. Kemudian, sebelum menukar sebarang tetapan UEFI, buka terminal sebagai pentadbir dalam Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Apabila anda bersedia untuk menghidupkan BitLocker semula, mulakan Windows daripada menu but komputer anda sendiri dan jalankan ini dalam terminal pentadbir.

```powershell
manage-bde -protectors -enable C:
```

### Matikan Secure Boot

1. Jika anda menggunakan Windows dengan BitLocker, [tangguhkannya](#windows-and-bitlocker) dahulu.
2. But semula ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Disabled**.
3. Kembali dalam Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika anda menangguhkan BitLocker, but ke dalam Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Penyelesaian masalah

| Masalah | Pembetulan |
|---|---|
| Semakan menyebut modul DKMS | Modul DKMS ialah pemacu yang dibina sendiri oleh komputer anda, dan Secure Boot tidak boleh memuatkannya. Buang pakej `-dkms` yang dinamakannya dan folder sisanya dalam `/var/lib/dkms`, atau gantikannya dengan versi Omarchy yang ditandatangani, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk alat kawalan Xbox, jalankan `omarchy install gaming xbox-controllers`. Pemacu yang ditandatangani memerlukan `linux-omarchy` menjadi satu-satunya kernel anda, dan tidak ditahan daripada kemas kini. |
| TPM 2.0 tiada | Hidupkan **TPM 2.0** (Intel PTT atau AMD fTPM) dalam tetapan UEFI anda. Jika terdapat tetapan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Hidupkan **Intel VT-d** atau **AMD-Vi** dalam tetapan UEFI anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan but semula. |
| Ralat kunci `immutable` semasa pendaftaran | Perisian tegar anda mungkin hanya mengosongkan satu kunci. Jika anda menyediakan dengan kunci baharu, gunakan pilihan yang mengosongkan **semua** kunci Secure Boot. |
| `SecureBoot=0` selepas but semula | Hidupkan **Secure Boot** dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**. |
| Ralat `extra signature` | Alat lain, seperti `sbctl sign`, telah menandatangani semula fail but Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap laluan yang disenaraikan pada baris `sbctl tracking`. Jika ralat itu menamakan kernel, pasang semula dengan `sudo pacman -S linux-omarchy`. Jika ia menamakan pemuat, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada fail Omarchy. |
| Tetapan semula kilang atau pemulihan syot kilat enggan dijalankan | [Matikan Secure Boot](#turn-off-secure-boot) terlebih dahulu. |
