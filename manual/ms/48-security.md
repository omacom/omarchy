# Keselamatan

Omarchy memandang keselamatan dengan amat serius. Ini bertujuan menjadi sistem pengendalian yang boleh anda gunakan untuk melakukan _Kerja Sebenar_ di _Dunia Sebenar_. Di mana kehilangan komputer riba tidak boleh menyebabkan kecemasan keselamatan. Jadi inilah yang kami lakukan:

1. *Penyulitan cakera penuh sentiasa dihidupkan*: Ini langkah paling penting untuk menjamin perlindungan fizikal data anda. Jika komputer anda hilang atau dicuri, data tersebut disulitkan sepenuhnya menggunakan LUKS (Linux Unified Key Setup) standard.
2. *Tembok api didayakan secara lalai*: Semua trafik masuk disekat secara lalai, dengan beberapa pengecualian: port 53317 untuk [LocalSend](https://localsend.org/); pertanyaan DNS kepada penyelesai komputer itu sendiri pada alamat jambatan Docker (172.17.0.1), yang diterima daripada julat alamat peribadi yang diberikan oleh Docker kepada bekasnya; dan DNS multicast (port 5353), yang membolehkan pencetak dan peranti lain pada rangkaian anda saling mencari dan juga mengumumkan nama komputer anda di sana. Selain itu, tembok api mengekalkan kebenaran standard UFW untuk ping, mendapatkan alamat daripada penghala anda (DHCP), dan penemuan UPnP. Malah ssh dimatikan sehingga anda menghidupkannya melalui _Setup > Security > SSHD_, yang membenarkan kunci SSH anda, mematikan log masuk kata laluan, dan hanya selepas itu membuka port 22 (kadar dihadkan terhadap brute force). Kami malah mengunci akses Docker menggunakan persediaan [ufw-docker](https://github.com/chaifeng/ufw-docker) untuk menghalang bekas anda daripada terdedah kepada dunia secara tidak sengaja.
3. *Arch sentiasa mempunyai kemas kini terkini*: Arch, distro asas yang menjadi dasar binaan Omarchy, ialah pengedaran bergulir. Ini bermakna sebarang kelemahan keselamatan yang ditemui dan ditampal dalam mana-mana pakej akan segera tersedia untuk dipasang menggunakan `omarchy-update`. Dengan cara itu anda sentiasa menjalankan versi terkini dan paling selamat bagi segala-galanya.
4. *Omarchy menyelenggara pakej dan cerminnya sendiri*: Omarchy hanya bergantung pada pakej daripada repositori core/extra/multilib Arch sendiri (Arch Linux ARM pada mesin ARM) dan Omarchy Package Repository miliknya sendiri secara lalai. Anda boleh memasang perisian terus daripada AUR, tetapi pemasangan asas tidak berbuat demikian — hanya beberapa pemasangan pilihan, seperti pelayar pihak ketiga, yang mengambil daripada AUR.
5. *Cloudflare melindungi kami daripada DDoS*: Infrastruktur pengedaran Omarchy — ISO, pakej Omarchy, cermin Arch — dilindungi di sebalik perisai DDoS Cloudflare yang kukuh dan dihoskan pada CDN mereka. Ini memberikan ketersediaan yang sangat baik.

## Menukar kata laluan anda

Anda mempunyai dua kata laluan pada pemasangan yang disulitkan: kata laluan yang membuka kunci pemacu semasa but, dan kata laluan yang anda gunakan untuk log masuk dan `sudo`. Persediaan menjadikannya sama. _Update > Password_ dalam menu Omarchy menukar kedua-duanya sekali gus, supaya ia kekal sama: ia meminta kata laluan pemacu semasa, kemudian kata laluan baharu, menukar kata laluan pemacu dan kemudian menetapkan kata laluan log masuk anda supaya sepadan. Tanpa penyulitan pemacu, ia hanya menukar kata laluan log masuk anda. Jika penukaran terganggu, jalankan _Update > Password_ sekali lagi: ia akan meminta kata laluan yang membuka kunci pemacu sekarang, menyelesaikan penukaran, dan menetapkan kata laluan log masuk anda kepadanya. Untuk menukar kata laluan pemacu disulitkan yang lain, jalankan `omarchy-drive-password` dalam terminal.

## Menyerahkan mesin yang telah anda gunakan

Jika anda menyerahkan mesin anda kepada orang lain, anda tidak perlu memasangnya semula. Jalankan _Remove > Factory Reset_ dalam menu Omarchy, taip `reset` untuk mengesahkan, masukkan kata laluan penyulitan pemacu anda jika diminta, dan but semula. Itu akan memadamkan setiap akaun pengguna dan segala-galanya dalam `/home`, membuang semua pakej dan perubahan sistem yang anda buat sejak pemasangan, dan mengosongkan identiti mesin — sambungan rangkaian, kunci hos, dan segala-galanya. Apa yang muncul semula ialah wizard persediaan daripada but pertama, bersedia untuk pemilik baharunya memasukkan nama mereka sendiri dan kata laluan, yang juga membuka kunci pemacu jika ia disulitkan.

Ia berfungsi dengan memulihkan snapshot garis dasar yang diambil oleh pemasang, jadi ia hanya tersedia pada mesin yang dipasang daripada ISO Omarchy. Dan pada pemacu yang dipasang tanpa penyulitan, seperti yang dibenarkan oleh pemasang lama, tetapan semula adalah pemadaman dan bukannya pemadaman selamat, jadi jika datanya sensitif, lakukan pemasangan baharu sebaliknya.

## sudo tanpa kata laluan

Kadangkala anda mahu `sudo` berhenti meminta, paling kerap apabila ejen AI melakukan kerja sistem yang panjang untuk anda. _Setup > Security > Passwordless Sudo_ bertanya berapa lama akses dibenarkan: **15 minit**, **1 Jam**, **1 Hari**, atau **Secara Kekal**. Ikon amaran merah muncul di sebelah penunjuk bar menu lain semasa akses aktif. Klik ikon tersebut atau jalankan arahan itu sekali lagi untuk mematikan akses. Anda juga boleh memberikan bilangan minit anda sendiri (dari 1 hingga 1440) dengan `omarchy-sudo-passwordless 30`, atau gunakan `omarchy-sudo-passwordless permanent`.

Akses bermasa tamat tempoh secara automatik, termasuk serta-merta selepas disambung semula daripada penangguhan yang telah melepasi tarikh akhir. Memulakan semula komputer menamatkannya lebih awal. Akses kekal kekal selepas but semula dan kekal didayakan sehingga anda melumpuhkannya.

Mengemas kini atau mengalih keluar pakej tetapan Omarchy menamatkan sebarang pemberian sementara sebelum sokongan tamat tempohnya berubah. Jika arahan tersebut melaporkan ralat kebenaran atau pembersihan, selesaikannya sebelum cuba mendayakan pemberian lain; ralat tidak bermakna akses tanpa kata laluan tidak aktif.

Fahami perkara ini dengan jelas: semasa ia dihidupkan, apa-apa sahaja yang berjalan sebagai pengguna anda boleh melakukan apa sahaja sebagai root tanpa diminta. Itulah tujuannya, dan itulah juga risikonya.

## Log masuk tanpa kata laluan

Sesetengah mesin perlu dimulakan tanpa sesiapa di sana untuk menaip kata laluan cakera: mesin jauh, pelayan rumah, atau mesin yang telah anda serahkan kepada ejen. _Setup > Security > Passwordless Login_ meletakkan kunci yang membuka kunci cakera ke dalam imej but, supaya mesin but terus ke desktop anda, untuk **But seterusnya**, **3 but seterusnya**, atau **Sentiasa**. Bangun daripada tidur juga berhenti meminta kata laluan anda. Jalankannya sekali lagi untuk mematikannya, yang akan mengalih keluar kunci daripada cakera.

Semasa ia dihidupkan, penyulitan tidak lagi melindungi mesin daripada seseorang yang mengambilnya: kunci tersebut bergerak bersamanya. Hidupkannya hanya selama yang anda perlukan.

## Kunci Tandatangan

Kunci awam untuk semua tandatangan ISO dan pakej repo Omarchy ialah `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sahkan di openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakej `omarchy/omarchy-keyring` turut mengandungi kunci ini dan akan digunakan untuk melancarkan sebarang kemas kini yang berpotensi dengan lancar.

Anda boleh mencari tandatangan untuk sebarang keluaran ISO dengan menambahkan `.sig` pada URL-nya, seperti `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` atau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
