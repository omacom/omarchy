# Rangkaian

Untuk masuk ke Wi-Fi, klik ikon rangkaian di [bar atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu mengimbas rangkaian Wi-Fi, menunjukkan kekuatan isyarat, dan menyambung. Ethernet tak perlukan apa-apa pun: cucuk saja dan terus berfungsi.

Kalau anda lebih suka kekal di terminal, `nmtui` memberi anda kawalan yang sama, dan ada juga kumpulan perintah `omarchy network`, yang diterangkan [di bawah](#networking-from-the-terminal). Di sebalik semua ini ialah NetworkManager, perkhidmatan rangkaian Linux yang standard.

## Log masuk ke Wi-Fi hotel dan lapangan terbang

Hotel, lapangan terbang, dan kedai kopi sering membenarkan anda menyertai Wi-Fi mereka tetapi menyekat internet sehingga anda log masuk atau menerima syarat mereka di halaman web. Omarchy mengesan apabila rangkaian berbuat begitu.

1. Sambung ke rangkaian seperti biasa dari panel rangkaian (`Super + Ctrl + N`).
2. Rangkaian itu ditanda _Log masuk diperlukan_, dan panel menunjukkan butang _Log masuk ke rangkaian_. Klik butang itu.
3. Halaman log masuk rangkaian itu dibuka dalam tetingkap terapung kecil. Log masuk atau terima syaratnya.
4. Tetingkap itu tertutup sendiri sebaik sahaja anda dalam talian.

Jika anda menggunakan nod keluar [Tailscale](#tailscale), Omarchy menjedanya semasa anda log masuk, kerana halaman log masuk tak boleh dicapai melalui terowong itu, dan menghidupkan semula nod keluar yang sama sebaik sahaja anda dalam talian. Pemberitahuan akan memaklumkan anda apabila kedua-duanya berlaku.

Jika panel sebaliknya memaparkan _Akses internet terhad_, rangkaian itu tidak ada halaman log masuk untuk ditawarkan. Rangkaian tersambung, tetapi internet di sebaliknya tak memberi respons.

## Berkongsi Wi-Fi anda

Daripada membacakan kata laluan yang panjang dengan kuat, jalankan _Setup > Network > QR Code_ dalam menu Omarchy (`Super + Space`) semasa anda berada di Wi-Fi. Itu meletakkan kod QR pada skrin yang boleh diimbas oleh mana-mana kamera telefon untuk menyertai rangkaian. Ia salah satu benda yang akan anda gunakan lebih kerap daripada jangkaan anda sebaik sahaja anda tahu ia ada di situ.

Jika anda benar-benar memerlukan kata laluan itu sendiri, `omarchy network password <interface>` akan mencetaknya.

## Wi-Fi tempat kerja dan universiti

Untuk eduroam atau Wi-Fi tempat kerja, ikut arahan persediaan Linux daripada institusi anda. Gunakan profil sambungan yang disediakan, atau konfigurasikan kaedah pengesahan, sijil dipercayai, dan nama pelayan yang dinyatakan dalam NetworkManager.

Panel rangkaian Omarchy dan perintah Wi-Fi-nya boleh mencipta profil PEAP/MSCHAPv2 daripada nama pengguna dan frasa laluan. Kedua-duanya membiarkan tetapan sijil pelayan kosong, jadi komputer anda tak boleh mengesahkan rangkaian itu milik institusi anda.

## Rangkaian tersembunyi

Rangkaian yang tak menyiarkan namanya tidak akan muncul dalam senarai, jadi anda menyertainya menggunakan nama dari terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata laluan Wi-Fi. NetworkManager menyimpan sambungan itu untuk kali seterusnya.

## IP statik pada Ethernet

Ethernet mendapat alamatnya secara automatik. Jika anda memerlukan alamat tetap, contohnya untuk pelayan atau rangkaian tanpa DHCP, tetapkannya dari terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` memulihkan pengalamatan automatik, dan `omarchy network ethernet status` menunjukkan kelajuan pautan dan alamat semasa. Jika anda menetapkan DNS dengan `--dns`, profil berwayar akan mengekalkan tetapan itu. Untuk memulihkan DNS automatik merentas sistem, pilih _Setup > Network > DNS > DHCP_.

## Rangkaian dari terminal

Semua yang panel rangkaian lakukan ada perintahnya, dan inilah juga yang digunakan oleh ejen anda:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy network wifi status` | Radio, sambungan, isyarat, jalur, dan IP |
| `omarchy network wifi list --rescan` | Rangkaian berdekatan (`--known` untuk rangkaian yang disimpan) |
| `omarchy network wifi connect <ssid>` | Sertai rangkaian |
| `omarchy network wifi disconnect` | Tinggalkan rangkaian semasa |
| `omarchy network wifi forget <ssid>` | Padam rangkaian yang disimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antara muka berwayar, kelajuan pautan, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau automatik |

Tambahkan `--json` pada kebanyakan perintah itu untuk output yang boleh dibaca oleh skrip.

## DNS

Omarchy menggunakan apa sahaja DNS yang rangkaian anda berikan melalui DHCP. Anda boleh menggantikannya untuk seluruh mesin di bawah _Setup > Network > DNS_, di mana Cloudflare dan Google hanya satu klik sahaja. Pilih _Custom_ untuk menaip pelayan anda sendiri.

Dari terminal, `omarchy dns` mencetak pembekal semasa dan `omarchy dns Cloudflare` menetapkan pembekal.

## Menetapkan jalur Wi-Fi

Jika penghala anda meletakkan 2.4GHz, 5GHz, dan 6GHz pada nama rangkaian yang sama, komputer riba anda kadangkala akan berpegang pada jalur yang perlahan. `omarchy network band` menunjukkan jalur yang anda gunakan, dan `omarchy network band 5` menetapkannya. Gunakan `auto` untuk membiarkannya memilih semula.

Ini menetapkan jalur dan bukan titik capaian tertentu, jadi anda terus boleh merayau antara AP seperti biasa.

## Berapa lajunya?

_Trigger > Speed Test > Network Speed Test_ mengukur kelajuan naik dan turun sebenar anda dengan sepasang dail. Dari terminal, perintahnya ialah `omarchy network speedtest down` atau `up`. Ia mengukur terhadap perkhidmatan Omarchy sendiri dan hanya mengira pemindahan ujiannya sendiri, jadi muat turun lain yang berjalan pada masa yang sama boleh memperlahankan keputusannya tetapi tidak ditambah kepadanya. (Ada ujian kelajuan cakera bersebelahan dengannya dalam menu itu, jika anda menanda aras kesesakan yang satu lagi.)

## Menamakan semula komputer anda

Nama komputer anda ialah apa yang mesin lain lihat pada rangkaian dan dalam Tailscale. Anda memilihnya semasa persediaan, dan anda menukarnya dengan _Setup > Network > Hostname_ dalam menu Omarchy, atau `omarchy setup hostname workshop` di terminal.

Nama boleh menggunakan huruf, nombor, dan sempang, sehingga 63 aksara, dan tak boleh bermula atau berakhir dengan sempang.

## Firewall

Firewall dihidupkan secara lalai dan menyekat semua trafik masuk, dengan satu pengecualian: port 53317, supaya perkongsian fail LocalSend (lihat [GUI](20-guis.md)) berfungsi terus tanpa persediaan tambahan.

SSH, untuk log masuk ke mesin ini dari jauh, dimatikan sehingga anda menghidupkannya dengan _Setup > Security > SSH > Allow SSH Logins_, yang memulakan perkhidmatan itu, membuka port 22 dengan had kadar terhadap serangan brute force, dan membenarkan kunci. Docker juga dikunci, supaya kontena tak boleh mendedahkan diri kepada dunia secara tidak sengaja. Lihat [keselamatan](49-security.md#the-firewall) untuk cerita penuhnya.

## Tailscale

[Tailscale](https://tailscale.com/) ialah VPN mesh yang memudahkan dan mengamankan capaian ke semua komputer dan pelayan anda melalui internet. Pasangnya dengan _Install > Service > Tailscale_.

Itu memberi anda panel Tailscale di bar atas, yang menyambung dan memutuskan tailnet anda (nama Tailscale untuk rangkaian peribadi mesin anda), menukar akaun, dan memilih nod keluar. Mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu.

Panel itu juga menyemak imbas mesin anda, dan di situlah Taildrop, penghantaran fail Tailscale, berada:

| Kekunci | Pada mesin yang dipilih |
| --- | --- |
| `s` | Hantar fail kepadanya |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS penuhnya |

Setara terminalnya ialah `omarchy tailscale send <machine> [file...]`. Fail yang dihantar kepada anda tiba di `~/Downloads` secara automatik, dan pemberitahuan yang mengumumkan ketibaannya menunggu sehingga anda mengklik untuk membukanya atau menutupnya, jadi fail yang muncul semasa anda tiada masih ada apabila anda kembali.

Memasangnya juga menambah aplikasi web untuk konsol pentadbir Tailscale.

### Mencapai tailnet lain

Tailscale berada pada satu tailnet pada satu masa, jadi mencapai mesin kerja dari tailnet rumah anda bermaksud bertukar ke sana ke mari. Jambatan menyelamatkan anda daripada itu. Pilih sambungan lain dalam panel Tailscale dan tekan `b` (atau butang jambatannya), log masuk kepadanya dalam pelayar, dan mesinnya menjawab melalui ssh di `<machine>.<tailnet>.local` semasa Tailscale kekal di tempatnya:

```
ssh server.example.com.local
```

Itu merangkumi semua yang melalui ssh, seperti git, rsync, scp, dan terminal jauh. Laman webnya dibuka dalam Chromium, Chrome, dan Brave menggunakan namanya sendiri, seperti `https://server.example.com` atau nama `ts.net` mesin itu, sebaik sahaja pelayar dimulakan semula selepas penjambatan, yang Omarchy tawarkan untuk lakukan untuk anda. Semasa jambatan tidak aktif, laman itu bersambung secara terus, jadi laman itu masih dibuka apabila Tailscale sendiri berada pada tailnet itu. Jambatan itu muncul dalam tailnet lain sebagai mesinnya sendiri, dinamakan sempena mesin ini dengan `-bridge` di hujungnya, dan ia bermula semula pada setiap log masuk sehingga anda menekan `b` sekali lagi. Itu mengeluarkannya, yang meninggalkannya dalam senarai mesin tailnet lain sebagai luar talian sehingga seseorang menyingkirkannya dalam konsol pentadbir. Mesinnya juga muncul di bawah Machines dalam panel, menggunakan nama yang ssh gunakan untuk mencapainya, dan Taildrop berfungsi dengan peranti anda sendiri di sana dalam kedua-dua arah: hantar fail kepada mereka dari panel, dan apa yang mereka hantar kepada jambatan tiba di `~/Downloads` seperti yang lain. Setara terminalnya ialah `omarchy tailscale bridge add|remove|list`.

## VPN lain

Tailscale dan NordVPN mempunyai pemasang di bawah _Install > Service_ (lihat [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md)). Untuk VPN yang majikan atau pembekal anda berikan sebagai fail konfigurasi, anda menggunakan NetworkManager secara terus dari terminal. Panel rangkaian tidak menyenaraikan sambungan VPN, jadi menghidupkan dan mematikannya juga berlaku di sana.

**WireGuard** tidak memerlukan apa-apa dipasang. Dengan fail `.conf` yang diberikan kepada anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Sambungan dinamakan sempena fail itu. NetworkManager mendayakan sambungan automatik untuk terowong yang diimport. Untuk sambungan yang anda mahu mulakan secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Simpan fail konfigurasi asal secara peribadi kerana ia mengandungi kunci peribadi anda.

**OpenVPN** memerlukan plugin NetworkManager terlebih dahulu, yang tidak diprapasang:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata laluan jika VPN memerlukannya. `nmtui` juga boleh menghidupkan dan mematikan mana-mana jenis, di bawah _Activate a connection_.

## Apabila ia berhenti berfungsi

Sebelum but semula, cuba mulakan semula bahagian yang bermasalah itu sendiri: _Update > Hardware > Wi-Fi_ dalam menu Omarchy. Lihat [penyelesaian masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk memeriksa sama ada perkakasan Wi-Fi dan Bluetooth berfungsi langsung, jalankan `omarchy rollcall`. Lihat [adakah semua perkakasan saya berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
