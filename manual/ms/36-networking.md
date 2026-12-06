# Rangkaian

Untuk menggunakan Wi-Fi, klik ikon rangkaian dalam [bar atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu mengimbas rangkaian Wi-Fi, menunjukkan kekuatan isyarat, dan membuat sambungan. Ethernet tidak memerlukan apa-apa langsung: cucuk sahaja dan ia terus berfungsi.

Jika anda lebih suka kekal di terminal, `nmtui` memberikan kawalan yang sama kepada anda, dan terdapat juga kumpulan perintah `omarchy network`, yang diterangkan [di bawah](#networking-from-the-terminal). Di sebalik semua itu ialah NetworkManager, perkhidmatan rangkaian Linux yang standard.

## Log masuk ke Wi-Fi hotel dan lapangan terbang

Hotel, lapangan terbang, dan kedai kopi sering membenarkan anda menyertai Wi-Fi mereka tetapi menyekat internet sehingga anda log masuk atau menerima syarat mereka pada halaman web. Omarchy menyedari apabila sesuatu rangkaian berbuat demikian.

1. Sambung ke rangkaian seperti biasa daripada panel rangkaian (`Super + Ctrl + N`).
2. Rangkaian itu ditandakan _Log masuk diperlukan_, dan panel memaparkan butang _Log masuk ke rangkaian_. Klik butang itu.
3. Halaman log masuk rangkaian itu dibuka dalam tetingkap terapung kecil. Log masuk atau terima syaratnya.
4. Tetingkap itu tertutup dengan sendirinya sebaik sahaja anda dalam talian.

Jika anda menggunakan nod keluar [Tailscale](#tailscale), Omarchy menjedanya semasa anda log masuk, kerana halaman log masuk tidak boleh dicapai melalui terowong itu, dan menghidupkan semula nod keluar yang sama sebaik sahaja anda dalam talian. Pemberitahuan akan memberitahu anda apabila ia melakukan kedua-duanya.

Jika panel sebaliknya menyatakan _Akses internet terhad_, rangkaian itu tiada halaman log masuk untuk ditawarkan. Ia bersambung, tetapi internet di sebaliknya tidak memberi respons.

## Berkongsi Wi-Fi anda

Daripada membaca kata laluan panjang dengan kuat, jalankan _Persediaan > Rangkaian > QR Code_ dalam menu Omarchy (`Super + Space`) semasa anda menggunakan Wi-Fi. Itu meletakkan kod QR pada skrin yang boleh diimbas oleh mana-mana kamera telefon untuk menyertai rangkaian. Ia salah satu perkara yang akan anda gunakan lebih kerap daripada jangkaan anda sebaik sahaja anda tahu ia ada di situ.

Jika anda benar-benar memerlukan kata laluannya sendiri, `omarchy network password <interface>` akan mencetaknya.

## Wi-Fi tempat kerja dan universiti

Untuk eduroam atau Wi-Fi tempat kerja, ikut arahan persediaan Linux institusi anda. Gunakan profil sambungan yang disediakannya, atau konfigurasikan kaedah pengesahan, sijil dipercayai, dan nama pelayan yang ditetapkannya dalam NetworkManager.

Panel rangkaian Omarchy dan perintah Wi-Fi-nya boleh mencipta profil PEAP/MSCHAPv2 daripada nama pengguna dan frasa laluan. Kedua-duanya membiarkan tetapan sijil pelayan kosong, jadi komputer anda tidak dapat mengesahkan rangkaian itu benar-benar milik institusi anda.

## Rangkaian tersembunyi

Rangkaian yang tidak menyiarkan namanya tidak akan muncul dalam senarai, jadi anda menyertainya dengan nama daripada terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata laluan Wi-Fi. NetworkManager menyimpan sambungan itu untuk kali seterusnya.

## IP statik pada Ethernet

Ethernet mendapatkan alamatnya secara automatik. Jika anda memerlukan alamat tetap, contohnya untuk pelayan atau rangkaian tanpa DHCP, tetapkan ia daripada terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` memulihkan pengalamatan automatik, dan `omarchy network ethernet status` menunjukkan kelajuan pautan dan alamat semasa. Jika anda menetapkan DNS dengan `--dns`, profil berwayar akan mengekalkan tetapan itu. Untuk memulihkan DNS automatik di seluruh sistem, pilih _Persediaan > Rangkaian > DNS > DHCP_.

## Rangkaian dari terminal

Semua yang dilakukan oleh panel rangkaian mempunyai perintahnya, yang juga digunakan oleh ejen anda:

| Perintah | Fungsi |
| --- | --- |
| `omarchy network wifi status` | Radio, sambungan, isyarat, jalur, dan IP |
| `omarchy network wifi list --rescan` | Rangkaian berdekatan (`--known` untuk yang disimpan) |
| `omarchy network wifi connect <ssid>` | Sertai rangkaian |
| `omarchy network wifi disconnect` | Tinggalkan rangkaian semasa |
| `omarchy network wifi forget <ssid>` | Padam rangkaian yang disimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antara muka berwayar, kelajuan pautan, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau automatik |

Tambah `--json` pada kebanyakan perintah itu untuk output yang boleh dibaca oleh skrip.

## DNS

Omarchy menggunakan apa sahaja DNS yang diberikan oleh rangkaian anda melalui DHCP. Anda boleh menggantikannya untuk seluruh mesin di bawah _Persediaan > Rangkaian > DNS_, di mana Cloudflare dan Google hanya sejauh satu klik sahaja. Pilih _Tersuai_ untuk menaip pelayan anda sendiri.

Daripada terminal, `omarchy dns` mencetak penyedia semasa dan `omarchy dns Cloudflare` menetapkan satu penyedia.

## Menetapkan jalur Wi-Fi

Jika penghala anda meletakkan 2.4GHz, 5GHz, dan 6GHz pada nama rangkaian yang sama, komputer riba anda kadangkala akan berpaut pada yang perlahan. `omarchy network band` menunjukkan jalur yang sedang anda gunakan, dan `omarchy network band 5` menetapkannya. Gunakan `auto` untuk membiarkannya memilih semula.

Ini menetapkan jalur dan bukannya titik akses tertentu, jadi anda terus dapat merayau antara AP seperti biasa.

## Seberapa pantaskah ia?

_Pencetus > Ujian Kelajuan > Ujian Kelajuan Rangkaian_ mengukur kelajuan naik dan turun sebenar anda dengan sepasang dail. Daripada terminal, perintahnya ialah `omarchy network speedtest down` atau `up`. Ia mengukur terhadap perkhidmatan Omarchy sendiri dan hanya mengira pemindahan ujiannya sendiri, jadi muat turun lain yang berjalan pada masa yang sama boleh memperlahankan keputusannya tetapi tidak ditambah kepadanya. (Terdapat ujian kelajuan cakera bersebelahan dengannya dalam menu itu, jika anda menanda aras kesesakan yang satu lagi itu.)

## Menamakan semula komputer anda

Nama komputer anda ialah apa yang dilihat oleh mesin lain pada rangkaian dan dalam Tailscale. Anda memilihnya semasa persediaan, dan anda menukarnya dengan _Persediaan > Rangkaian > Nama Hos_ dalam menu Omarchy, atau `omarchy setup hostname workshop` dalam terminal.

Sesuatu nama boleh menggunakan huruf, nombor, dan tanda sempang, sehingga 63 aksara, dan tidak boleh bermula atau berakhir dengan tanda sempang.

## Tembok api

Tembok api dihidupkan secara lalai dan menyekat semua trafik masuk, dengan satu pengecualian: port 53317, supaya perkongsian fail LocalSend (lihat [GUIs](20-guis.md)) berfungsi terus tanpa persediaan tambahan.

SSH, untuk log masuk ke mesin ini dari jauh, dimatikan sehingga anda menghidupkannya dengan _Persediaan > Keselamatan > SSHD_, yang memulakan perkhidmatan itu, membuka port 22 dengan had kadar terhadap serangan brute force, dan memberi kebenaran kepada satu kekunci. Docker juga dikunci, supaya kontena tidak boleh terdedah kepada dunia luar secara tidak sengaja. Lihat [keselamatan](49-security.md#the-firewall) untuk cerita penuhnya.

## Tailscale

[Tailscale](https://tailscale.com/) ialah VPN mesh yang memudahkan dan mengamankan capaian kepada semua komputer dan pelayan anda melalui internet. Pasangnya dengan _Pasang > Perkhidmatan > Tailscale_.

Itu memberi anda panel Tailscale dalam bar atas, yang menyambung dan memutuskan tailnet anda (nama Tailscale untuk rangkaian peribadi mesin anda), menukar akaun, dan memilih nod keluar. Mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu.

Panel itu juga melayari mesin anda, dan di situlah Taildrop, penghantaran fail Tailscale, berada:

| Kekunci | Pada mesin yang dipilih |
| --- | --- |
| `s` | Hantar fail kepadanya |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS penuhnya |

Perintah terminal yang setara ialah `omarchy tailscale send <machine> [file...]`. Fail yang dihantar kepada anda tiba di `~/Downloads` secara automatik, dan pemberitahuan yang mengumumkan ketibaannya menunggu sehingga anda mengkliknya untuk membukanya atau mengetepikannya, jadi fail yang tiba semasa anda tiada masih ada apabila anda kembali.

Memasangnya juga menambah aplikasi web untuk konsol pentadbiran Tailscale.

## VPN lain

Tailscale dan NordVPN mempunyai pemasang di bawah _Pasang > Perkhidmatan_ (lihat [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md)). Untuk VPN yang diberikan oleh majikan atau penyedia anda sebagai fail konfigurasi, anda menggunakan NetworkManager secara langsung daripada terminal. Panel rangkaian tidak menyenaraikan sambungan VPN, jadi menghidupkan dan mematikannya juga dilakukan di situ.

**WireGuard** tidak memerlukan apa-apa dipasang. Dengan fail `.conf` yang diberikan kepada anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Sambungan dinamakan sempena fail itu. NetworkManager mendayakan sambungan automatik untuk terowong yang diimport itu. Untuk sambungan yang anda mahu mulakan secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Simpan fail konfigurasi asal sebagai peribadi kerana ia mengandungi kekunci peribadi anda.

**OpenVPN** memerlukan pemalam NetworkManager terlebih dahulu, yang tidak diprapasang:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata laluan jika VPN memerlukannya. `nmtui` juga boleh menghidupkan dan mematikan salah satu jenis itu, di bawah _Aktifkan sambungan_.

## Apabila ia berhenti berfungsi

Sebelum but semula, cuba mulakan semula bahagian yang bermasalah itu secara berasingan: _Kemas Kini > Perkakasan > Wi-Fi_ dalam menu Omarchy. Lihat [penyelesaian masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk menyemak sama ada perkakasan Wi-Fi dan Bluetooth berfungsi sama sekali, jalankan `omarchy rollcall`. Lihat [adakah semua perkakasan saya berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
