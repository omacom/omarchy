# Keselamatan

Omarchy mengambil keselamatan dengan amat serius. Sistem ini dimaksudkan sebagai sistem operasi yang boleh anda gunakan untuk melakukan _Kerja Sebenar_ di _Dunia Sebenar_, yang kehilangan laptop tidak boleh membawa kepada kecemasan keselamatan. Sedia digunakan, tanpa apa-apa yang perlu anda sediakan:

- **ISO Omarchy semasa menyulitkan sistem dan fail anda.** Ia menggunakan LUKS, penyulitan cakera Linux yang standard. Kata laluan cakera anda melindungi fail anda jika komputer anda hilang atau dicuri. Pemasangan yang lebih lama mungkin telah disediakan tanpa penyulitan.
- **Tembok api dihidupkan.** Semua trafik masuk disekat kecuali sedikit yang diperlukan oleh rangkaian rumah. Lihat [tembok api](#the-firewall).
- **Pembaikan keselamatan tiba dengan pantas.** Arch, pengedaran yang menjadi asas binaan Omarchy, ialah pengedaran bergulir, jadi pembaikan untuk sebarang kerentanan tersedia sebaik sahaja ia dibungkus. Jalankan `omarchy update` dan anda akan mendapatnya.
- **Perisian anda datang daripada senarai sumber yang pendek.** Lihat [dari mana perisian anda datang](#where-your-software-comes-from).

Selebihnya bab ini ialah perkara yang boleh anda ubah: kata laluan anda, bila mesin meminta kata laluan itu, cara menyerahkan mesin kepada orang lain, dan Secure Boot. Untuk log masuk cap jari dan FIDO2, lihat [pengesahan perkakasan](38-hardware-authentication.md).

## Menukar kata laluan anda

Pemasangan yang disulitkan mempunyai dua kata laluan: satu membuka kunci pemacu semasa but, satu lagi untuk log masuk dan `sudo`. Persediaan menjadikannya sama, dan _Kemas Kini > Kata Laluan_ dalam menu Omarchy (`Super + Space`) menukar kedua-duanya sekali, jadi kedua-duanya kekal sama. Ia meminta kata laluan pemacu semasa, kemudian kata laluan baharu, menukar kata laluan pemacu, dan kemudian menetapkan kata laluan log masuk anda supaya sepadan.

- Pada mesin tanpa penyulitan pemacu, ia menukar kata laluan log masuk anda sahaja.
- Jika penukaran terganggu, jalankan _Kemas Kini > Kata Laluan_ sekali lagi. Ia meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan penukaran, dan menetapkan kata laluan log masuk anda kepadanya.
- Untuk menukar kata laluan pemacu lain yang disulitkan, jalankan `omarchy drive password` dalam terminal.

## Sudo tanpa kata laluan

Kadangkala anda mahu `sudo` berhenti meminta kata laluan, selalunya apabila agen AI melakukan kerja sistem yang panjang untuk anda. _Persediaan > Keselamatan > Sudo Tanpa Kata Laluan_ menghidupkannya, dan ia kekal hidup, merentas but semula juga, sehingga anda mematikannya. Ikon amaran, berwarna merah dalam kebanyakan tema, berada di sebelah penunjuk lain dalam bar atas sepanjang masa itu. Klik ikon itu, atau jalankan arahan itu sekali lagi, untuk mematikan sudo tanpa kata laluan. Dari terminal, arahannya ialah `omarchy security passwordless sudo`.

Jika arahan itu melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum mencuba lagi: ralat tidak bermakna sudo tanpa kata laluan telah dimatikan.

Fahami perkara ini dengan jelas: selagi ia hidup, apa-apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa-apa sahaja sebagai root tanpa diminta. Itulah tujuannya, dan itulah juga risikonya.

## Kunci cakera

Pada komputer dengan cip keselamatan TPM 2.0, _Persediaan > Keselamatan > Kunci Cakera_ mengikat cakera anda yang disulitkan kepada komputer ini. Anda masih menaip kata laluan cakera yang sama semasa permulaan, tetapi ia hanya berfungsi bersama-sama dengan cip itu, jadi seseorang yang mengeluarkan cakera itu, atau menyalinnya, tidak boleh membukanya dengan kata laluan sahaja. Pemasangan baharu biasanya menghidupkan ciri ini dengan sendiri apabila komputer menyokongnya, tetapi membiarkannya mati pada cakera disulitkan yang anda sediakan sendiri.

Menghidupkannya memberi anda kunci pemulihan, kecuali cakera itu sudah mempunyainya. Simpan kunci itu dalam pengurus kata laluan anda: ia membuka cakera jika cip itu ditetapkan semula atau diganti. Pilih Kunci Cakera sekali lagi untuk mematikannya, yang patut anda lakukan sebelum memindahkan cakera itu ke komputer lain atau mengganti papan induk. Dalam terminal, `omarchy security tpm` melakukan perkara yang sama.

## Log masuk tanpa kata laluan

Sesetengah mesin perlu bermula tanpa sesiapa di sana untuk menaip kata laluan cakera: mesin jauh, pelayan rumah, atau mesin yang telah anda serahkan kepada agen. _Persediaan > Keselamatan > Log Masuk Tanpa Kata Laluan_ meletakkan kunci yang membuka kunci cakera ke dalam imej but, jadi mesin itu but terus ke desktop anda. Bangun daripada tidur atau daripada skrin terbiar juga berhenti meminta kata laluan anda, jadi anda hanya diminta apabila anda mengunci skrin itu sendiri. Ia kekal hidup, dengan ikon amaran dalam bar atas, sehingga anda mengklik ikon itu atau menjalankannya sekali lagi untuk mematikannya, yang membuang kunci itu daripada cakera.

Selagi ia hidup, penyulitan itu tidak lagi melindungi mesin itu daripada seseorang yang mengambilnya: kunci itu bergerak bersamanya. Hidupkannya hanya selama yang anda perlukan. (Untuk pemasangan tanpa pengawasan bagi mesin sedemikian, lihat [pemasangan tanpa pengawasan](06-unattended-installs.md).)

## Kunci SSH

Setiap komputer dengan TPM, cip keselamatan yang terbina dalam kebanyakan laptop sejak 2016, boleh mempunyai kunci SSH tersendiri, yang terikat pada cip itu. Tiada apa-apa rahsia yang pernah disalin antara komputer anda, dan kehilangan laptop bermakna membuang satu kunci. Jalankan `omarchy security ssh key` untuk melihat kunci awam komputer ini. Pada kali pertama, ia mencipta satu kunci.

Kunci itu berfungsi tanpa frasa laluan atau gesaan, dan failnya tidak berguna pada mana-mana mesin lain, jadi ia tidak boleh disalin keluar dan digunakan di tempat lain. Program yang berjalan sebagai anda pada komputer ini masih boleh menggunakannya semasa ia berjalan. Kunci TPM ialah ECDSA, bukan Ed25519, yang diterima oleh GitHub dan OpenSSH.

Komputer tanpa TPM, seperti Mac Apple Silicon, tidak mendapat kunci daripada Omarchy. Bawa kunci anda sendiri, dengan frasa laluan.

Untuk menggunakan kunci itu antara komputer anda, log masuk dengan `gh auth login` untuk menunjukkan Publish dan Revoke dalam menu SSH.

1. Pilih _Persediaan > Keselamatan > SSH > Publish Key to GitHub_ pada setiap komputer, atau jalankan `omarchy security ssh publish`. Ia mencipta kunci itu jika belum ada, menyalinnya, dan membuka halaman GitHub untuk menambahnya. Beri tajuk dengan nama komputer itu, supaya anda boleh membezakannya. Itu juga yang membolehkan anda `git push` melalui SSH.
2. Pada komputer yang anda mahu log masuk, pilih _Persediaan > Keselamatan > SSH > Allow Logins_ dan pilih untuk mengambil kunci anda daripada GitHub.
3. Apabila anda menambah atau menamatkan penggunaan komputer, pilih _Persediaan > Keselamatan > SSH > Sync Keys from GitHub_ (atau jalankan `omarchy security ssh sync`) pada komputer yang anda log masuk. Ia menambah kunci yang diterbitkan sejak itu dan membuang kunci yang telah anda padam daripada GitHub. Kunci yang anda tambah dengan tangan dibiarkan sahaja. Setiap akaun disematkan pada ID akaun GitHubnya, jadi jika orang lain mengambil alih nama pengguna anda, penyegerakan akan menolak dan bukannya membenarkan kunci mereka masuk. Selepas menamakan semula akaun anda, segerakkan nama baharu itu.

Untuk menamatkan penggunaan komputer, atau menyekat komputer yang telah anda hilang, pilih _Persediaan > Keselamatan > SSH > Revoke Key on GitHub_ (atau jalankan `omarchy security ssh revoke`). Ia membuka halaman GitHub bagi kunci anda dan menunjukkan cap jari komputer ini, supaya anda boleh memadam yang betul, kemudian segerakkan seperti dalam langkah 3. Jika anda memadam kunci terakhir pada akaun GitHub anda, penyegerakan akan menolak dan bukannya mengunci anda keluar, jadi buang baris `github:`nya daripada `~/.ssh/authorized_keys` dengan tangan.

Jika setiap kunci pada akaun yang disegerakkan sudah mempunyai sekatan SSH setempat, penyegerakan merekodkan ID akaun GitHubnya dalam komen `# omarchy-ssh-sync` dalam `~/.ssh/authorized_keys`. Buang komen itu untuk berhenti menyegerak sambil mengekalkan kunci anda yang disekat.

GitHub membuang kunci yang tidak digunakan dengannya selama setahun. Komputer yang hanya log masuk ke komputer anda yang lain akan terkeluar dengan cara itu, dan penyegerakan seterusnya akan membuang aksesnya.

## Agen SSH

Pada komputer dengan TPM, Omarchy menjalankan agen SSH sedia digunakan: agen TPM, yang memegang kunci komputer ini. Kunci lain yang anda tambah dengan `ssh-add` diteruskan ke agen OpenSSH sendiri di belakangnya, jadi satu agen melayani kedua-duanya, dan anda menaip frasa laluan kunci sekali bagi setiap log masuk.

Jika anda menyediakan agen gcr yang lebih lama sebelum ini, Omarchy membiarkannya sahaja. Pilih _Persediaan > Keselamatan > SSH > Switch to TPM_ untuk berpindah, kemudian log keluar dan log masuk semula. Ia mencipta kunci komputer ini, dan jika `~/.ssh/config` menghantar ssh ke gcr, ia menghalakan baris itu kepada agen TPM dan mengekalkan fail lama sebagai `~/.ssh/config.bak`. Jalankan `ssh-add path/to/private-key` selepas setiap log masuk untuk membuka kunci kunci yang dahulu dibuka oleh gcr daripada rantai kunci anda.

Jika anda menggunakan 1Password untuk SSH, baris `IdentityAgent`nya dalam `~/.ssh/config` menghantar ssh melepasi kunci komputer ini, dan `omarchy security ssh key` menyatakan demikian. Buang baris itu untuk menggunakan kunci TPM, atau kekalkan kedua-duanya: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` menunjukkan cara membenarkan agen TPM mencapai kunci 1Password juga.

## Tembok api

Tembok api dihidupkan secara lalai dan menyekat semua trafik masuk, dengan beberapa pengecualian:

| Dibenarkan masuk | Sebab |
| --- | --- |
| Port 53317 | Perkongsian fail [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Membolehkan pencetak dan peranti lain pada rangkaian anda menemui satu sama lain. Ia juga mengumumkan nama komputer anda di sana. |
| Ping, DHCP, dan penemuan UPnP | Kebenaran standard UFW, termasuk mendapatkan alamat daripada penghala anda |
| Pertanyaan DNS daripada bekas Docker | Diterima hanya pada alamat jambatan Docker (172.17.0.1), penyelesai komputer itu sendiri, daripada julat alamat peribadi yang diberikan Docker kepada bekasnya |

Dua lagi perkara dikunci yang mungkin anda jangka terbuka:

- **SSH dimatikan** sehingga anda menghidupkannya melalui _Persediaan > Keselamatan > SSH > Allow Logins_, yang membenarkan kunci SSH anda, mematikan log masuk kata laluan, dan hanya selepas itu membuka port 22 (terhad kadar terhadap serangan brute force). _Stop Logins_ dalam menu yang sama mematikannya semula.
- **Docker tidak boleh membuka port kepada dunia secara tidak sengaja.** Omarchy menggunakan persediaan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menghalang bekas anda daripada terdedah.

## Dari mana perisian anda datang

Secara lalai, Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib Arch sendiri (repositori Arch Linux ARM pada mesin ARM) dan Repositori Pakej Omarchy sendiri. Pemasang pelayar dan editor terbina dalam juga menggunakan repositori ini. Anda masih boleh memasang perisian daripada AUR menggunakan _Pasang > AUR_.

Infrastruktur pengedaran Omarchy (ISO, pakej Omarchy, cermin Arch) dihoskan pada CDN Cloudflare, di sebalik perlindungan DDoSnya, yang mengekalkannya tersedia. Semuanya ditandatangani, lihat [kunci penandatanganan](#signing-keys).

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Buang > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan but semula.

Itu memadam setiap akaun pengguna dan semua dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan mengosongkan identiti mesin: sambungan rangkaian, kunci hos, dan semuanya. Apa yang muncul semula ialah wizard persediaan daripada but pertama, bersedia untuk pemilik baharunya memasukkan nama mereka sendiri dan kata laluan, yang juga membuka kunci pemacu jika ia disulitkan.

Tiga perkara yang perlu diketahui dahulu:

- Ia berfungsi dengan memulihkan [snapshot](48-system-snapshots.md) garis dasar yang diambil pemasang, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy.
- Tetapan semula kilang bukan pemadaman selamat. Pada pemacu yang tidak disulitkan ia memadam fail anda, dan pada pemacu yang disulitkan ia menukar kata laluan tanpa menyulitkan semula apa yang ada di sana. Jika data itu sensitif, gunakan prosedur pemadaman selamat pengeluar pemacu sebelum memasang semula dan menyerahkan mesin itu.
- Jika anda menghidupkan Secure Boot, [matikannya](#turn-off-secure-boot) sebelum tetapan semula. Mesin yang telah dipindahkan ke systemd-boot untuk Secure Boot akan kembali kepada pemuat but asalnya, jadi pemilik seterusnya menyediakan Secure Boot dari awal.

## Kunci Penandatanganan

Setiap ISO dan pakej Omarchy ditandatangani, jadi anda boleh menyemak bahawa apa yang anda muat turun ialah apa yang diterbitkan Omarchy. Kunci awam untuk semua tandatangan ISO dan pakej repo Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` turut mengandungi kunci itu, dan begitulah sebarang perubahan kunci pada masa depan sampai ke mesin anda.

Anda boleh menemui tandatangan untuk sebarang keluaran ISO dengan menambah `.sig` pada URLnya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, atau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edisi China bermula dengan `omarchy-cn` pula, seperti `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot membuat komputer anda menyemak bahawa pemuat but (program kecil yang memulakan Omarchy) dan kernel ditandatangani sebelum ia memulakannya, jadi tiada apa yang telah diubah boleh dimuatkan semasa but. Anda tidak memerlukannya untuk kegunaan harian, tetapi sesetengah permainan memerlukannya, seperti [Fortnite](23-gaming.md#fortnite).

Ia berfungsi pada kebanyakan PC Intel dan AMD, dan pada mesin UEFI ARM64 dengan TPM 2.0, ARM SMMU, dan kernel ARM64 yang ditandatangani (`linux-omarchy-efi-signed`, seperti laptop Snapdragon yang disokong). Ia tidak tersedia pada Mac, Raspberry Pi, Steam Deck, atau mesin ARM tanpa TPM 2.0 atau pengurusan kunci UEFI Secure Boot.

Cara paling mudah untuk menyediakannya ialah _Persediaan > Keselamatan > Secure Boot_ dalam menu Omarchy (`Super + Space`), yang membimbing anda melalui persediaan dan dibuka semula selepas setiap but semula. Jika item menu itu tiada di sana, Secure Boot tidak tersedia pada pemasangan ini. Langkah di bawah ialah perkara yang sama dilakukan dengan tangan. Pada papan MSI, semak juga pratetap firmware dalam langkah 4 [Hidupkan Secure Boot](#turn-on-secure-boot).

Beberapa langkah berlaku dalam tetapan UEFI anda, skrin persediaan firmware yang dahulu dipanggil BIOS. `systemctl reboot --firmware-setup` memulakan semula terus ke dalamnya.

### Sebelum anda bermula

Ketahui apa yang anda lepaskan:

- Hibernasi tidak berfungsi selagi Secure Boot hidup.
- Sesetengah snapshot yang lebih lama tidak boleh dipulihkan.

Kemudian semak setiap perkara ini:

- **Windows dengan BitLocker?** [Gantung BitLocker](#windows-and-bitlocker) sebelum menukar apa-apa dalam tetapan UEFI anda.
- **Terkemas kini?** Jalankan `omarchy update` dan but semula jika ia meminta anda berbuat demikian.
- **TPM 2.0 dan IOMMU hidup?** Dalam tetapan UEFI anda, hidupkan **TPM 2.0**, cip keselamatan dalam komputer anda (sering dipanggil Intel PTT atau AMD fTPM), dan **IOMMU**, yang memagari apa yang boleh dicapai peranti dalam ingatan (Intel VT-d atau AMD-Vi).
- **Bolehkah anda mengosongkan kunci Secure Boot?** Tetapan UEFI anda mesti membenarkannya. Sesetengah laptop, seperti kebanyakan Razer Blades, tidak membenarkannya, dan belum boleh menggunakan Secure Boot.
- **Masih menggunakan Limine dengan cakera MBR?** Sebelum Omarchy boleh bertukar ke systemd-boot untuk Secure Boot, cakera yang memegang partition sistem EFI anda mesti menggunakan GPT. Pertukaran itu berhenti sebelum membuat perubahan jika ia menemui MBR (`dos`).
- **Pemuat but yang mana?** Jalankan `omarchy boot backend`. Jika ia menyatakan `limine`, anda perlu menggunakan menu dan bukannya langkah di bawah, kerana ia terlebih dahulu memindahkan komputer anda ke systemd-boot, pemuat but yang diperlukan Secure Boot. Itu mengambil dua but semula dan tidak boleh dibatalkan. Pemindahan itu memadam snapshot lama anda, dan Windows mungkin terkeluar daripada menu but, jadi pastikan menu but komputer anda sendiri boleh memulakan Windows sebelum anda bermula.

### Hidupkan Secure Boot

1. Semak sama ada komputer anda bersedia.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jika ia tidak mencetak apa-apa, anda bersedia. Jika ia melaporkan masalah, baiki masalah itu (lihat [Penyelesaian masalah](#troubleshooting)) dan jalankan semakan itu sekali lagi.

2. Jika anda telah menyediakan Omarchy Secure Boot dan mengekalkan kuncinya, atau anda mengurus kunci anda dengan `sbctl`, langkau ke langkah 3. Jika anda bergantung pada kunci Secure Boot tersuai lain, berhenti di sini dan semak dengan sesiapa yang mengurus kunci tersebut. Menukar kunci itu boleh menghalang sistem operasi lain daripada but. Jika tidak, but semula ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup` dan ikuti langkah untuk firmware anda di bawah untuk memasuki Setup Mode. Simpan perubahan terakhir anda dan but Omarchy.

3. Kembali dalam Omarchy, daftarkan kunci Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pada Snapdragon X2 HP OmniBook Ultra 14, but semula terus ke tetapan UEFI dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Enabled** sebelum but Omarchy. Pada but pertama sejurus selepas **Clear All Secure Boot Keys**, firmware HP boleh memadam kunci yang baru didaftarkan sekali (walaupun memasuki UEFI secara terus); jika UEFI masih menunjukkan **Platform Key: Not Enrolled**, keluar tanpa menyimpan, daftar sekali lagi, kemudian dayakan **Secure Boot** dalam UEFI. Pada model lain, but semula seperti biasa.

4. Kebanyakan komputer menghidupkan Secure Boot dengan sendiri selepas ini. Jika komputer anda tidak berbuat demikian, hidupkannya dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**.

   Pada papan MSI, jika tetapan UEFI anda mempunyai pilihan **Secure Boot Preset**, pastikan ia ditetapkan kepada **Maximum Security**, walaupun Secure Boot dihidupkan secara automatik. Lakukan ini sebelum menyambung semula BitLocker jika anda menggantungnya. Pratetap **Hardware/OS Compatibility** boleh membenarkan komponen but yang gagal semakan tandatangan.

5. Semak bahawa ia berfungsi. Setiap baris patut menyatakan `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jika anda menggantung BitLocker, but ke Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Mengosongkan kunci Secure Boot

Gunakan langkah untuk firmware anda untuk memasuki Setup Mode. Pada jenama lain, pilih pilihan yang mengosongkan **semua** kunci Secure Boot. Pilih **Restore Factory Keys** hanya apabila langkah tersebut memintanya. Elakkan **Reset All Keys** dan **Reset BIOS Defaults**. Nama menu berbeza antara model, jadi semak manual komputer anda jika anda tidak dapat menemui pilihan itu.

| Jenama | Di mana untuk mencarinya |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: dayakan **Custom Mode**, kemudian **Delete All Keys**. Biarkan Custom Mode hidup. Pada model dengan menu _Security_ InsydeH2O (seperti XPS 13 DX13260), tetapkan **Secure Boot** kepada **Enabled**, **Select Secure Mode** kepada **Audit Mode**, kemudian di bawah _Expert Key Management_ dayakan **Custom Mode** dan tetapkan **Delete all Keys** kepada **YES**; terima sebarang kod pengesahan yang ditunjukkan semasa but semula. Lihat [Penyelesaian masalah](#troubleshooting). Jika skrin kekal hitam semasa permulaan selepas itu pada desktop dengan kad grafik, palamkan monitor ke papan induk pula. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pada sesetengah model, **Reset to Setup Mode** tidak mengosongkan semuanya. |
| **ASUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, matikan **Provision Factory Default Keys**, kemudian _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Reset to Setup Mode_. Jawab tidak jika ia menawarkan **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: tetapkan **Secure Boot Mode** kepada **Custom**, kemudian _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (atau _Boot Options_ pada OmniBook): **Clear All Secure Boot Keys**, kemudian sahkan apabila anda but semula. |
| **Framework** | _Security > Secure Boot > PK Options_: padam hanya **Platform Key (PK)**. Biarkan **Enforce Secure Boot** seperti sedia ada semasa memadam PK. Elakkan **Erase all Secure Boot Settings**, yang boleh menyembunyikan keadaan Secure Boot daripada Linux pada firmware yang terjejas. Jika anda telah memadam kunci itu, matikan **Enforce Secure Boot**, pilih **Restore Secure Boot to Factory Settings**, kemudian simpan dan but Omarchy sekali. Kembali ke firmware untuk memadam PK dan biarkan **Enforce Secure Boot** mati sehingga Omarchy mendaftarkan kuncinya. Selepas mendaftar dan but semula, hidupkan semula **Enforce Secure Boot** dalam UEFI jika Secure Boot kekal mati. |

### Windows dan BitLocker

BitLocker ialah penyulitan cakera Windows, dan ia boleh menuntut kunci pemulihannya apabila persediaan but berubah. Jadi jika anda juga menggunakan Windows dengan BitLocker, gantungnya semasa anda menyediakan Secure Boot. (Menggantungnya sudah cukup di sini. Memasang Omarchy di sebelah Windows adalah berbeza: untuk itu, BitLocker perlu [dimatikan sepenuhnya](04-dual-boot-install.md#bitlocker).)

Pertama, simpan kunci pemulihan 48 digit anda di tempat lain selain komputer ini. Kemudian, sebelum menukar sebarang tetapan UEFI, buka terminal sebagai pentadbir dalam Windows dan jalankan:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Apabila anda bersedia untuk menghidupkan semula BitLocker, mulakan Windows daripada menu but komputer anda sendiri dan jalankan ini dalam terminal pentadbir.

```powershell
manage-bde -protectors -enable C:
```

### Matikan Secure Boot

1. Jika anda menggunakan Windows dengan BitLocker, [gantungnya](#windows-and-bitlocker) dahulu.
2. But semula ke tetapan UEFI anda dengan `systemctl reboot --firmware-setup` dan tetapkan **Secure Boot** kepada **Disabled**.
3. Kembali dalam Omarchy, jalankan:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jika anda menggantung BitLocker, but ke Windows dan [hidupkannya semula](#windows-and-bitlocker).

### Penyelesaian masalah

| Masalah | Penyelesaian |
|---|---|
| Semakan menyebut modul DKMS | Modul DKMS ialah pemacu yang dibina sendiri oleh komputer anda, dan Secure Boot tidak boleh memuatkannya. Buang pakej `-dkms` yang dinamakannya dan folder sisanya dalam `/var/lib/dkms`, atau gantikannya dengan versi Omarchy yang ditandatangani, seperti `linux-omarchy-nvidia-open` untuk `nvidia-open-dkms`. Untuk pengawal Xbox, jalankan `omarchy install gaming xbox-controllers`. Pemacu yang ditandatangani memerlukan `linux-omarchy` sebagai satu-satunya kernel anda, dan tidak ditahan daripada kemas kini. |
| TPM 2.0 tiada | Hidupkan **TPM 2.0** (Intel PTT atau AMD fTPM) dalam tetapan UEFI anda. Jika ada tetapan bank PCR, pilih **SHA-256**. |
| IOMMU tidak tersedia | Hidupkan **Intel VT-d** atau **AMD-Vi** dalam tetapan UEFI anda. |
| `iommu.passthrough=0 missing or overridden` | Jalankan `sudo omarchy boot rebuild` dan but semula. |
| Ralat kunci `immutable` semasa pendaftaran | Kunci firmware sedia ada mungkin menghalang pendaftaran. Jika anda menyediakannya dengan kunci baharu, ikuti [arahan untuk firmware anda](#clearing-secure-boot-keys) untuk memasuki Setup Mode. |
| Persediaan terus meminta anda mengosongkan kunci, atau UEFI hanya menawarkan **Audit Mode** | Pada firmware Dell yang terjejas, kosongkan semua kunci Secure Boot dan pilih **Audit Mode** dalam UEFI. Pada firmware XPS 13 DX13260 InsydeH2O (tab _Security_), tetapkan **Secure Boot** kepada **Enabled**, **Select Secure Mode** kepada **Audit Mode**, kemudian di bawah _Expert Key Management_ tetapkan **Custom Mode** kepada **Enabled** dan **Delete all Keys** kepada **YES**, dan terima kod pengesahan yang ditunjukkan semasa but semula. Penguatkuasaan Secure Boot kekal mati selagi firmware berada dalam Audit Mode. But Omarchy dan buka _Persediaan > Keselamatan > Secure Boot_. Pilih **Re-enroll Secure Boot keys** jika ditawarkan, kemudian sahkan **Enable Secure Boot now?** dan ikuti arahan but semula wizard itu. |
| `SecureBoot=0` selepas but semula | Hidupkan **Secure Boot** dalam tetapan UEFI anda. Pada papan ASUS, tetapkan juga **OS Type** kepada **Windows UEFI Mode**. |
| Ralat `extra signature` | Alat lain, seperti `sbctl sign`, telah menandatangani semula fail but Omarchy. Jalankan `sudo omarchy boot secure status` dan gunakan `sudo sbctl remove-file <path>` untuk setiap laluan yang disenaraikan pada baris `sbctl tracking`. Jika ralat itu menamakan kernel, pasang semula dengan `sudo pacman -S linux-omarchy`. Jika ia menamakan pemuat, jalankan `sudo pacman -S systemd-boot-omarchy-signed`. Kemudian jalankan `sudo omarchy boot rebuild`. Jangan gunakan `sbctl sign` pada fail Omarchy. |
| Tetapan semula kilang atau pemulihan snapshot enggan berjalan | [Matikan Secure Boot](#turn-off-secure-boot) dahulu. |
