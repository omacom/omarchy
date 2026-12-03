# Keselamatan

Omarchy memandang keselamatan dengan amat serius. Sistem pengendalian ini bertujuan untuk digunakan bagi melakukan _Real Work_ dalam _Real World_. Di mana kehilangan komputer riba tidak boleh membawa kepada kecemasan keselamatan. Jadi inilah yang kami lakukan:

1. *Penyulitan cakera penuh sentiasa dihidupkan*: Ini langkah paling penting untuk menjamin perlindungan fizikal data anda. Jika komputer anda hilang atau dicuri, data tersebut disulitkan sepenuhnya menggunakan LUKS standard (Linux Unified Key Setup).
2. *Tembok api dihidupkan secara lalai*: Semua trafik masuk disekat secara lalai, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); pertanyaan DNS ke penyelesai komputer itu sendiri di alamat jambatan Docker (172.17.0.1), diterima daripada julat alamat peribadi yang diberikan oleh Docker kepada kontena-kontenanya; dan DNS multicast (port 5353), yang membolehkan pencetak dan peranti lain pada rangkaian anda saling menemui antara satu sama lain dan juga mengumumkan nama komputer anda di sana. Selain itu, tembok api ini mengekalkan kebenaran standard UFW untuk ping, mendapatkan alamat daripada penghala anda (DHCP), dan penemuan UPnP. Malah ssh dimatikan sehingga anda menghidupkannya melalui _Setup > Security > SSHD_, yang membenarkan kunci SSH anda, mematikan log masuk menggunakan kata laluan, dan hanya selepas itu membuka port 22 (dihadkan kadar bagi menentang serangan brute force). Kami malah mengunci akses Docker menggunakan persediaan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menghalang kontena anda daripada terdedah kepada dunia secara tidak sengaja.
3. *Arch sentiasa mempunyai kemas kini terkini*: Arch, distro asas yang menjadi dasar binaan Omarchy, ialah pengedaran bergulir. Ini bermakna sebarang kerentanan keselamatan yang ditemui dan ditampal dalam mana-mana pakej akan segera tersedia untuk dipasang menggunakan `omarchy-update`. Dengan cara itu anda sentiasa menjalankan versi terkini dan paling selamat bagi segala-galanya.
4. *Omarchy menyelenggara pakej dan cerminnya sendiri*: Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib Arch sendiri (Arch Linux ARM pada mesin ARM) dan Repositori Pakej Omarchy miliknya sendiri secara lalai. Anda boleh memasang perisian terus daripada AUR, tetapi pemasangan asas tidak berbuat demikian — hanya beberapa pemasangan pilihan, seperti pelayar pihak ketiga, yang mengambil daripada AUR.
5. *Cloudflare melindungi kami daripada DDoS*: Infrastruktur pengedaran Omarchy — ISO, pakej Omarchy, cermin Arch — dilindungi di sebalik perisai DDoS Cloudflare yang kukuh dan dihoskan pada CDN mereka. Ini memberikan ketersediaan yang sangat baik.

## Menukar kata laluan anda

Anda mempunyai dua kata laluan pada pemasangan yang disulitkan: satu yang membuka kunci pemacu semasa but, dan satu lagi yang anda gunakan untuk log masuk dan `sudo`. Persediaan menjadikannya sama. _Update > Password_ dalam menu Omarchy menukar kedua-duanya sekali gus, supaya ia kekal sama: ia meminta kata laluan pemacu semasa, kemudian kata laluan baharu, menukar kata laluan pemacu dan kemudian menetapkan kata laluan log masuk anda agar sepadan. Tanpa penyulitan pemacu, ia hanya menukar kata laluan log masuk anda. Jika pertukaran terganggu, jalankan _Update > Password_ sekali lagi: ia meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan pertukaran, dan menetapkan kata laluan log masuk anda kepadanya. Untuk menukar kata laluan pemacu tersulit yang lain, jalankan `omarchy-drive-password` dalam terminal.

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Remove > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan but semula. Itu memadamkan setiap akaun pengguna dan segala-galanya dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan membersihkan identiti mesin — sambungan rangkaian, kunci hos, dan segala-galanya. Apa yang muncul semula ialah wizard persediaan daripada but pertama, sedia untuk pemilik baharunya memasukkan nama dan kata laluan mereka sendiri, yang juga membuka kunci pemacu jika ia disulitkan.

Ia berfungsi dengan memulihkan syot kilat garis asas yang diambil oleh pemasang, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy. Dan pada pemacu yang dipasang tanpa penyulitan, seperti yang dibenarkan oleh pemasang lama, tetapan semula adalah pemadaman dan bukannya pemadaman selamat, jadi jika data itu sensitif, lakukan pemasangan baharu sebaliknya.

## Sudo tanpa kata laluan

Kadangkala anda mahu `sudo` berhenti bertanya, selalunya apabila ejen AI sedang melakukan kerja sistem yang panjang untuk anda. _Setup > Security > Passwordless Sudo_ bertanya berapa lama akses dibenarkan: **15 minit**, **1 Jam**, **1 Hari**, atau **Secara Kekal**. Ikon amaran merah muncul di sebelah penunjuk bar menu yang lain semasa akses aktif. Klik ikon tersebut atau jalankan arahan itu sekali lagi untuk mematikan akses. Anda juga boleh memberikan bilangan minit anda sendiri (daripada 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses bermasa tamat tempoh secara automatik, termasuk serta-merta selepas menyambung semula daripada penangguhan yang melepasi tarikh akhir. Memulakan semula komputer menamatkannya lebih awal. Akses kekal kekal selepas but semula dan kekal dihidupkan sehingga anda mematikannya.

Mengemas kini atau mengalih keluar pakej tetapan Omarchy menamatkan sebarang pemberian sementara sebelum sokongan tamat tempohnya berubah. Jika arahan melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum cuba menghidupkan pemberian lain; ralat tidak bermakna akses tanpa kata laluan tidak aktif.

Fahami perkara ini dengan jelas: semasa ia dihidupkan, apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa sahaja sebagai root tanpa ditanya. Itulah tujuannya, dan itulah juga risikonya.

## Log masuk tanpa kata laluan

Sesetengah mesin perlu dimulakan tanpa sesiapa di sana untuk menaip kata laluan cakera: mesin jauh, pelayan rumah, atau mesin yang telah anda serahkan kepada ejen. _Setup > Security > Passwordless Login_ meletakkan kunci yang membuka kunci cakera ke dalam imej but, supaya mesin but terus ke desktop anda, untuk **But seterusnya**, **3 but seterusnya**, atau **Sentiasa**. Bangun daripada tidur juga berhenti meminta kata laluan anda. Jalankannya sekali lagi untuk mematikannya, yang mengalih keluar kunci daripada cakera.

Semasa ia dihidupkan, penyulitan itu tidak lagi melindungi mesin daripada seseorang yang mengambilnya: kunci itu bergerak bersamanya. Hidupkannya hanya selama yang anda perlukan.

## Secure Boot

Omarchy menawarkan UEFI Secure Boot secara pilihan pada x86_64 dengan pemuat but dan kernel yang ditandatangani oleh Omarchy. Anda tidak menjana, menyimpan, atau memutar kunci tandatangan kernel pada mesin anda: Omarchy menandatangani pemuat but dan kernel secara berpusat, dan `omarchy-boot-secure` mendaftarkan Root CA awam Omarchy bersama kunci Microsoft.

Sebelum menghidupkan Secure Boot, sahkan mesin anda memenuhi keperluan ini:

- **Perisian tegar UEFI x86_64** dengan **TPM 2.0** dan **IOMMU perkakasan** (Intel VT-d atau AMD-Vi) dihidupkan dalam tetapan UEFI. BIOS/but legasi, Mac Intel dan T2, Steam Deck, HP ZBook Ultra G3a 16, dan ARM (`aarch64`) tidak disokong pada masa ini.
- **`systemd-boot` aktif:** semak dengan `omarchy-boot-backend`. Jika mesin anda menggunakan Limine, tukar dahulu dengan _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), yang memerlukan dua but yang berjaya untuk selesai, dan sahkan `Switch: active` dengan `omarchy-boot-switch status`. Pertukaran mengalih keluar syot kilat Limine dan boleh menggugurkan entri OS lain daripada menu but.
- **Tiada modul DKMS aktif:** di bawah penguncian kernel, modul DKMS tidak bertandatangan yang dibina secara setempat tidak boleh dimuatkan. Alih keluar sebarang pakej `*-dkms` dan pokok sisa di bawah `/var/lib/dkms`, atau tukar kepada pakej pemacu Omarchy prabina (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (atau kunci `sbctl` sedia ada):** perisian tegar anda mesti membenarkan anda membersihkan kunci Secure Boot ke dalam Setup Mode supaya `omarchy-boot-secure` boleh mendaftarkan Root CA Omarchy. Komputer riba yang perisian tegarnya menyembunyikan pengurusan kunci Secure Boot (seperti kebanyakan model Razer Blade) tidak boleh mendaftarkan CA tersuai sehingga Omarchy menghantar shim yang ditandatangani oleh Microsoft.
- **Kompromi hibernasi:** penguncian kernel menyekat penyambungan semula imej hibernasi yang tidak disahkan, jadi hibernasi tidak tersedia semasa Secure Boot dihidupkan.

### Menghidupkan Secure Boot

1. Jalankan `omarchy update` dan but semula jika kernel baharu telah dipasang.

2. Pasang alat persediaan dan semak mesin anda sebelum menyentuh tetapan UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Jika anda melakukan dwi-but Windows dengan **BitLocker**, tangguhkan BitLocker dalam Windows PowerShell yang dinaikkan keistimewaannya **sebelum** menukar sebarang kunci atau tetapan Secure Boot (termasuk kemas kini kunci User Mode), dan sediakan kunci pemulihan BitLocker 48 digit anda:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Masuk ke UEFI Setup Mode (langkah BIOS sekali sahaja).** Langkau langkah ini jika anda sudah menguruskan kunci dengan `sbctl` dalam User Mode atau jika Root CA Omarchy sudah didaftarkan. Sandarkan sebarang kunci tersuai yang anda mahu simpan, but semula ke tetapan UEFI dengan `systemctl reboot --firmware-setup`, dan kosongkan **semua** kunci Secure Boot (jangan pilih _Restore Factory Keys_, _Reset All Keys_ Dell, atau _Reset BIOS Defaults_):

   | Firmware / Vendor | Where to enter Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (kekalkan _Enforce Secure Boot_ dihidupkan). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Kekalkan _Custom Mode_ dihidupkan dan elakkan _Reset All Keys_. Pada desktop Dell XPS dengan GPU diskret (seperti XPS 8950/8960), tukar monitor kepada output paparan bersepadu jika POST menjadi kosong selepas memadamkan kunci. |
   | **ThinkPad / Lenovo** | Gunakan pilihan khusus model di bawah _Security > Secure Boot_ yang mengosongkan **semua** kunci Secure Boot. Mengosongkan hanya `PK` boleh menyebabkan `KEK` dan `db` tidak boleh diubah. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ or _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (or _Delete all Secure Boot variables_). |

5. But semula ke dalam Omarchy dan hidupkan Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. But semula. Kebanyakan papan menghidupkan Secure Boot secara automatik selepas pendaftaran; jika papan anda membiarkannya dimatikan, buka tetapan UEFI dan tetapkan **Secure Boot** kepada **Enabled**. Selepas but semula ke dalam Omarchy, sahkan kesemua 14 semakan lulus:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Jika anda melakukan dwi-but Windows, but Windows melalui menu but perisian tegar anda untuk mengesahkan ia bermula dengan bersih. Jika BitLocker ditangguhkan dalam langkah 3, sahkan `Confirm-SecureBootUEFI` mengembalikan `True` dalam PowerShell yang dinaikkan keistimewaannya dan sambung semula BitLocker supaya ia dimeterai semula terhadap pangkalan data Secure Boot yang dikemas kini:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Jangan sekali-kali jalankan `sbctl sign` pada kernel Omarchy atau `systemd-boot` — kedua-duanya tiba telah ditandatangani terlebih dahulu oleh Omarchy, dan `omarchy-boot-secure` menolak salinan yang ditandatangani semula secara setempat.

### Mematikan Secure Boot

1. Jika anda melakukan dwi-but Windows dengan BitLocker, tangguhkan BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) sebelum menukar tetapan UEFI Secure Boot atau memulihkan kunci kilang.
2. But semula ke tetapan perisian tegar UEFI dan tetapkan **Secure Boot** kepada **Disabled**.
3. But semula ke dalam Omarchy dan jalankan:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` menolak semasa perisian tegar masih melaporkan Secure Boot dihidupkan supaya anda tidak boleh menyebabkan mesin anda tidak boleh but secara tidak sengaja. Setelah dimatikan, anda boleh memilih untuk memulihkan kunci kilang dalam BIOS dan kemudian but Windows untuk menyambung semula BitLocker.

### Penyelesaian masalah

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Alih keluar pakej `*-dkms` yang disenaraikan dan direktori sisa di bawah `/var/lib/dkms`, atau tukar kepada pakej bertandatangan prabina seperti `linux-omarchy-nvidia-open` atau `linux-omarchy-nvidia-580xx`, kemudian jalankan semula `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` or `db-...`:** Hanya `PK` telah dikosongkan. Gunakan pilihan perisian tegar yang mengosongkan **semua** kunci Secure Boot, but semula, dan cuba semula `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Nyahjejak laluan yang dilaporkan dengan `sudo sbctl remove-file <path>`, pasang semula `linux-omarchy` atau `systemd-boot-omarchy-signed`, jalankan `sudo omarchy-boot-rebuild`, dan cuba semula.
- **`Omarchy Secure Boot is enabled` during factory reset or old snapshot restore:** Matikan Secure Boot dalam perisian tegar dan jalankan `sudo omarchy-boot-secure disable` terlebih dahulu.

## Kunci Tandatangan

Kunci awam untuk semua tandatangan ISO dan pakej repositori Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` turut mengandungi kunci ini dan akan digunakan untuk melancarkan sebarang kemas kini berpotensi dengan lancar.

Anda boleh mendapatkan tandatangan untuk sebarang keluaran ISO dengan menambahkan `.sig` pada URLnya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
