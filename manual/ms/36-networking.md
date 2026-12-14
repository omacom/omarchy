# Rangkaian

Untuk menyambung ke Wi-Fi, klik ikon rangkaian di [bar atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu mengimbas rangkaian Wi-Fi, menunjukkan kekuatan isyarat, dan membuat sambungan. Ethernet tidak perlukan apa-apa langsung: cucuk sahaja dan ia berfungsi.

Jika anda lebih suka kekal di terminal, `nmtui` memberi anda kawalan yang sama, dan terdapat juga kumpulan arahan `omarchy network`, yang diterangkan [di bawah](#networking-from-the-terminal). Di sebalik semua ini ialah NetworkManager, perkhidmatan rangkaian Linux standard.

## Log masuk ke Wi-Fi hotel dan lapangan terbang

Hotel, lapangan terbang, dan kedai kopi sering membenarkan anda menyertai Wi-Fi mereka tetapi menyekat internet sehingga anda telah log masuk atau menerima syarat mereka pada halaman web. Omarchy menyedari apabila rangkaian berbuat demikian.

1. Sambung ke rangkaian seperti biasa dari panel rangkaian (`Super + Ctrl + N`).
2. Rangkaian itu ditandakan _Log masuk diperlukan_, dan panel menunjukkan butang _Log masuk ke rangkaian_. Klik butang itu.
3. Halaman log masuk rangkaian itu dibuka dalam tetingkap terapung kecil. Log masuk atau terima syaratnya.
4. Tetingkap itu tertutup dengan sendiri sebaik sahaja anda dalam talian.

Jika anda menggunakan nod keluar [Tailscale](#tailscale), Omarchy menjedanya semasa anda log masuk, kerana halaman log masuk tidak dapat dicapai melalui terowong itu, dan menghidupkan semula nod keluar yang sama sebaik sahaja anda dalam talian. Pemberitahuan akan memaklumkan anda apabila ia melakukan kedua-duanya.

Jika panel sebaliknya memaparkan _Akses internet terhad_, rangkaian itu tiada halaman log masuk untuk ditawarkan. Ia telah disambungkan, tetapi internet di sebaliknya tidak memberi maklum balas.

## Berkongsi Wi-Fi anda

Daripada membacakan kata laluan yang panjang dengan kuat, jalankan _Setup > Network > QR Code_ dalam menu Omarchy (`Super + Space`) semasa anda berada di Wi-Fi. Itu akan memaparkan kod QR pada skrin yang boleh diimbas oleh mana-mana kamera telefon untuk menyertainya. Ia salah satu perkara yang akan anda gunakan lebih kerap daripada yang anda jangkakan setelah anda tahu ia ada di situ.

Jika anda benar-benar memerlukan kata laluan itu sendiri, `omarchy network password <interface>` akan mencetaknya.

## Wi-Fi tempat kerja dan universiti

Untuk eduroam atau Wi-Fi tempat kerja, ikut arahan persediaan Linux institusi anda. Gunakan profil sambungan yang disediakan, atau konfigurasikan kaedah pengesahan, sijil dipercayai, dan nama pelayan yang dinyatakan dalam NetworkManager.

Panel rangkaian Omarchy dan arahan Wi-Fi-nya boleh mencipta profil PEAP/MSCHAPv2 daripada nama pengguna dan frasa laluan. Kedua-duanya membiarkan tetapan sijil pelayan kosong, jadi komputer anda tidak dapat mengesahkan rangkaian itu milik institusi anda.

## Rangkaian tersembunyi

Rangkaian yang tidak menyiarkan namanya tidak akan muncul dalam senarai, jadi anda menyertainya menggunakan nama dari terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata laluan Wi-Fi. NetworkManager menyimpan sambungan itu untuk kali berikutnya.

## IP statik pada Ethernet

Ethernet memperoleh alamatnya secara automatik. Jika anda memerlukan alamat tetap, contohnya untuk pelayan atau rangkaian tanpa DHCP, tetapkannya dari terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` memulihkan pengalamatan automatik, dan `omarchy network ethernet status` menunjukkan kelajuan pautan dan alamat semasa. Jika anda menetapkan DNS dengan `--dns`, profil berwayar akan mengekalkan tetapan itu. Untuk memulihkan DNS automatik di seluruh sistem, pilih _Setup > Network > DNS > DHCP_.

## Rangkaian dari terminal

Semua yang dilakukan oleh panel rangkaian mempunyai arahan, yang juga digunakan oleh ejen anda:

| Arahan | Fungsinya |
| --- | --- |
| `omarchy network wifi status` | Radio, sambungan, isyarat, jalur, dan IP |
| `omarchy network wifi list --rescan` | Rangkaian berdekatan (`--known` untuk rangkaian yang disimpan) |
| `omarchy network wifi connect <ssid>` | Sertai rangkaian |
| `omarchy network wifi disconnect` | Tinggalkan rangkaian semasa |
| `omarchy network wifi forget <ssid>` | Padam rangkaian yang disimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antara muka berwayar, kelajuan pautan, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau automatik |

Tambahkan `--json` pada kebanyakannya untuk output yang boleh dibaca oleh skrip.

## DNS

Omarchy menggunakan apa sahaja DNS yang diberikan oleh rangkaian anda melalui DHCP. Anda boleh membatalkannya untuk seluruh mesin di bawah _Setup > Network > DNS_, di mana Cloudflare dan Google hanya satu klik sahaja. Pilih _Custom_ untuk menaip pelayan anda sendiri.

Dari terminal, `omarchy dns` mencetak pembekal semasa dan `omarchy dns Cloudflare` menetapkan salah satu.

## Menetapkan jalur Wi-Fi

Jika router anda meletakkan 2.4GHz, 5GHz, dan 6GHz pada nama rangkaian yang sama, komputer riba anda kadangkala akan berpaut pada yang perlahan. `omarchy network band` menunjukkan jalur yang anda gunakan, dan `omarchy network band 5` menetapkannya. Gunakan `auto` untuk membiarkannya memilih semula.

Ini menetapkan jalur dan bukannya titik akses tertentu, jadi anda terus merayau antara AP seperti biasa.

## Seberapa pantas?

_Trigger > Speed Test > Network Speed Test_ mengukur kelajuan naik dan turun sebenar anda dengan sepasang dail. Dari terminal, arahannya ialah `omarchy network speedtest down` atau `up`. Ia mengukur terhadap perkhidmatan Omarchy sendiri dan hanya mengira pemindahan ujiannya sendiri, jadi muat turun lain yang berjalan pada masa yang sama boleh memperlahankan keputusannya tetapi tidak ditambahkan kepadanya. (Terdapat ujian kelajuan cakera bersebelahan dengannya dalam menu itu, jika anda menanda aras kesesakan yang satu lagi.)

## Menamakan semula komputer anda

Nama komputer anda ialah apa yang dilihat oleh mesin lain pada rangkaian dan dalam Tailscale. Anda memilihnya semasa persediaan, dan anda menukarnya dengan _Setup > Network > Hostname_ dalam menu Omarchy, atau `omarchy setup hostname workshop` di terminal.

Nama boleh menggunakan huruf, nombor, dan tanda sempang, sehingga 63 aksara, dan tidak boleh bermula atau berakhir dengan tanda sempang.

## Tembok api

Tembok api dihidupkan secara lalai dan menyekat semua trafik masuk, dengan satu pengecualian: port 53317, supaya perkongsian fail LocalSend (lihat [GUI](20-guis.md)) berfungsi terus tanpa persediaan.

SSH, untuk log masuk ke mesin ini dari jauh, dimatikan sehingga anda menghidupkannya dengan _Setup > Security > SSH > Allow SSH Logins_, yang memulakan perkhidmatan itu, membuka port 22 dengan had kadar terhadap serangan brute force, dan membenarkan kunci. Docker juga dikunci, supaya kontena tidak boleh secara tidak sengaja mendedahkan diri mereka kepada dunia. Lihat [keselamatan](49-security.md#the-firewall) untuk cerita penuhnya.

## Tailscale

[Tailscale](https://tailscale.com/) ialah VPN mesh yang memudahkan dan mengamankan capaian ke semua komputer dan pelayan anda melalui internet. Pasangkannya dengan _Install > Service > Tailscale_.

Itu memberi anda panel Tailscale di bar atas, yang menyambung dan memutuskan tailnet anda (nama Tailscale untuk rangkaian peribadi mesin anda), menukar akaun, dan memilih nod keluar. Mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu.

Panel itu juga menyemak imbas mesin anda, dan di situlah Taildrop, penghantaran fail Tailscale, berada:

| Kekunci | Pada mesin yang dipilih |
| --- | --- |
| `s` | Hantar fail kepadanya |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS penuhnya |

Setara di terminal ialah `omarchy tailscale send <machine> [file...]`. Fail yang dihantar kepada anda akan masuk ke `~/Downloads` secara automatik, dan pemberitahuan yang mengumumkan ketibaannya menunggu sehingga anda mengkliknya untuk membukanya atau menutupnya, jadi fail yang muncul semasa anda tiada masih ada apabila anda kembali.

Memasangnya juga menambah aplikasi web untuk konsol pentadbir Tailscale.

## VPN lain

Tailscale dan NordVPN mempunyai pemasang di bawah _Install > Service_ (lihat [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md)). Untuk VPN yang diberikan oleh majikan atau pembekal anda sebagai fail konfigurasi, anda menggunakan NetworkManager terus dari terminal. Panel rangkaian tidak menyenaraikan sambungan VPN, jadi menghidupkan dan mematikannya juga dilakukan di situ.

**WireGuard** tidak memerlukan apa-apa dipasang. Dengan fail `.conf` yang diberikan kepada anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Sambungan itu dinamakan sempena fail tersebut. NetworkManager mendayakan sambungan automatik untuk terowong yang diimport. Untuk sambungan yang anda mahu mulakan secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Simpan fail konfigurasi asal secara peribadi kerana ia mengandungi kunci peribadi anda.

**OpenVPN** memerlukan pemalam NetworkManager terlebih dahulu, yang tidak diprapasang:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata laluan jika VPN memerlukannya. `nmtui` juga boleh menghidupkan dan mematikan kedua-dua jenis, di bawah _Activate a connection_.

## Apabila ia berhenti berfungsi

Sebelum but semula, cuba mulakan semula bahagian yang bermasalah itu secara berasingan: _Update > Hardware > Wi-Fi_ dalam menu Omarchy. Lihat [penyelesaian masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk menyemak sama ada perkakasan Wi-Fi dan Bluetooth berfungsi langsung, jalankan `omarchy rollcall`. Lihat [adakah semua perkakasan saya berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
