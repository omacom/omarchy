# Keselamatan

Omarchy memandang keselamatan dengan amat serius. Ini dimaksudkan sebagai sistem pengendalian yang boleh anda gunakan untuk melakukan _Real Work_ dalam _Real World_. Di mana kehilangan komputer riba tidak boleh membawa kepada kecemasan keselamatan. Jadi inilah yang kami lakukan:

1. *Penyulitan cakera penuh dihidupkan secara lalai*: Ini langkah paling penting untuk menjamin perlindungan fizikal data anda. Jika komputer anda hilang atau dicuri, data disulitkan sepenuhnya menggunakan LUKS standard (Linux Unified Key Setup). Installer membolehkan anda memilih untuk tidak menggunakannya bagi mesin pakai buang (lihat [Bermula](02-getting-started.md)); pemasangan tanpa penyulitan tidak mempunyai perlindungan ini sama sekali, dan sesiapa yang memegang pemacu boleh membacanya.
2. *Firewall diaktifkan secara lalai*: Semua trafik masuk disekat secara lalai, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); pertanyaan DNS kepada penyelesai komputer itu sendiri di alamat jambatan Docker (172.17.0.1), diterima daripada julat alamat peribadi yang Docker berikan kepada containernya; dan DNS multicast (port 5353), yang membolehkan pencetak dan peranti lain pada rangkaian anda menemui satu sama lain dan juga mengumumkan nama komputer anda di sana. Di samping itu, firewall mengekalkan kebenaran standard UFW untuk ping, mendapatkan alamat daripada router anda (DHCP), dan penemuan UPnP. Malah ssh dimatikan sehingga anda menghidupkannya melalui _Setup > Security > SSHD_, yang membenarkan kunci SSH anda, mematikan log masuk kata laluan, dan hanya selepas itu membuka port 22 (dihadkan kadarnya terhadap brute force). Kami malah mengunci akses Docker menggunakan setup [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menghalang container anda daripada terdedah kepada dunia secara tidak sengaja.
3. *Arch sentiasa mempunyai kemas kini terkini*: Arch, distro asas yang menjadi dasar binaan Omarchy, ialah distribusi rolling. Ini bermakna sebarang kerentanan keselamatan yang ditemui dan ditampal dalam mana-mana pakej akan cepat tersedia untuk dipasang menggunakan `omarchy-update`. Dengan cara itu anda sentiasa menjalankan versi terkini dan paling selamat bagi semuanya.
4. *Omarchy menyelenggara pakej dan mirrornya sendiri*: Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib Arch sendiri (Arch Linux ARM pada mesin ARM, ditambah Asahi ALARM pada Apple Silicon) dan Omarchy Package Repositorynya sendiri secara lalai. Anda boleh memasang perisian terus daripada AUR, tetapi pemasangan asas tidak berbuat demikian — hanya beberapa pemasangan pilihan, seperti pelayar pihak ketiga, yang mengambil daripada AUR.
5. *Cloudflare melindungi kami daripada DDoS*: Infrastruktur distribusi Omarchy — ISO, pakej Omarchy, mirror Arch — dilindungi di sebalik perisai DDoS Cloudflare yang hebat dan dihoskan pada CDN mereka. Ini memberikan ketersediaan yang sangat baik.

## Menukar kata laluan anda

Anda mempunyai dua kata laluan pada pemasangan yang disulitkan: satu yang membuka kunci pemacu semasa boot, dan satu yang anda gunakan untuk log masuk dan `sudo`. Setup menjadikannya sama. _Update > Password_ dalam menu Omarchy menukar kedua-duanya sekali gus, supaya ia kekal sama: ia meminta kata laluan pemacu semasa, kemudian yang baharu, menukar kata laluan pemacu dan kemudian menetapkan kata laluan log masuk anda agar sepadan. Tanpa penyulitan pemacu ia hanya menukar kata laluan log masuk anda. Jika perubahan terganggu, jalankan _Update > Password_ sekali lagi: ia meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan perubahan, dan menetapkan kata laluan log masuk anda kepadanya. Untuk menukar kata laluan pemacu tersulit lain, jalankan `omarchy-drive-password` dalam terminal.

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Remove > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan but semula. Itu memadam setiap akaun pengguna dan semua dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan membersihkan identiti mesin — sambungan rangkaian, kunci hos, dan semuanya. Apa yang muncul semula ialah wizard setup daripada boot pertama, sedia untuk pemilik baharunya memasukkan nama, kata laluan, dan kata laluan penyulitan mereka sendiri.

Ia berfungsi dengan memulihkan snapshot asas yang diambil oleh installer, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy. Dan pada pemacu tanpa penyulitan, reset ialah pemadaman dan bukannya padam selamat, jadi jika data itu sensitif, lakukan pemasangan baharu sebaliknya.

## sudo Tanpa Kata Laluan

Kadangkala anda mahu `sudo` berhenti meminta, paling kerap apabila ejen AI sedang melakukan kerja sistem yang panjang untuk anda. _Setup > Security > Passwordless Sudo_ meminta berapa lama akses dibenarkan: **15 minit**, **1 Jam**, **1 Hari**, atau **Secara Kekal**. Ikon amaran merah muncul di sebelah penunjuk bar menu lain semasa akses aktif. Klik ikon itu atau jalankan arahan itu sekali lagi untuk mematikan akses. Anda juga boleh memberikan bilangan minit anda sendiri (daripada 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses bermasa tamat secara automatik, termasuk serta-merta selepas menyambung semula daripada suspend yang melepasi tarikh akhir. Memulakan semula komputer menamatkannya lebih awal. Akses kekal kekal melalui but semula dan kekal diaktifkan sehingga anda mematikannya.

Mengemas kini atau mengalih keluar pakej settings Omarchy menamatkan sebarang pemberian sementara sebelum sokongan tamat tempohnya berubah. Jika arahan melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum cuba mengaktifkan pemberian lain; ralat tidak bermakna akses tanpa kata laluan tidak aktif.

Fahami ini dengan jelas: semasa ia dihidupkan, apa-apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa-apa sahaja sebagai root tanpa ditanya. Itulah keseluruhan tujuannya, dan itulah juga keseluruhan risikonya.

## Kunci Tandatangan

Kunci awam untuk semua tandatangan ISO dan pakej repo Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` turut mengandungi kunci ini dan akan digunakan untuk melancarkan sebarang kemas kini berpotensi dengan lancar.

Anda boleh menemui tandatangan untuk sebarang keluaran ISO dengan menambahkan `.sig` pada URLnya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
