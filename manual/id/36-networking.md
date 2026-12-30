# Jaringan

Untuk terhubung ke Wi-Fi, klik ikon jaringan di [bilah atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu memindai jaringan Wi-Fi, menunjukkan kekuatan sinyal, dan menghubungkan. Ethernet tidak perlu apa pun sama sekali: colokkan dan langsung berfungsi.

Jika Anda lebih suka tetap di terminal, `nmtui` memberi Anda kontrol yang sama, dan ada juga grup perintah `omarchy network`, dibahas [di bawah](#networking-from-the-terminal). Di balik semua itu adalah NetworkManager, layanan jaringan Linux standar.

## Masuk ke Wi-Fi hotel dan bandara

Hotel, bandara, dan kedai kopi sering mengizinkan Anda bergabung dengan Wi-Fi mereka tetapi memblokir internet sampai Anda masuk atau menerima ketentuan mereka di halaman web. Omarchy memperhatikan ketika jaringan melakukan ini.

1. Terhubung ke jaringan seperti biasa dari panel jaringan (`Super + Ctrl + N`).
2. Jaringan ditandai _Sign-in required_, dan panel menunjukkan tombol _Sign into network_. Klik tombol itu.
3. Halaman masuk jaringan terbuka di jendela mengambang kecil. Masuk atau terima ketentuannya.
4. Jendela tertutup dengan sendirinya setelah Anda online.

Jika Anda menggunakan node keluar [Tailscale](#tailscale), Omarchy menjedanya saat Anda masuk, karena halaman masuk tidak dapat dijangkau melalui tunnel, dan mengaktifkan kembali node keluar yang sama setelah Anda online. Notifikasi memberi tahu Anda saat Omarchy melakukan keduanya.

Jika panel malah menunjukkan _Limited internet access_, jaringan tidak memiliki halaman masuk untuk ditawarkan. Jaringan terhubung, tetapi internet di baliknya tidak merespons.

## Berbagi Wi-Fi Anda

Alih-alih membacakan kata sandi panjang dengan suara keras, jalankan _Setup > Network > QR Code_ di menu Omarchy (`Super + Space`) saat Anda terhubung ke Wi-Fi. Itu menampilkan QR code di layar yang dapat dipindai kamera ponsel apa pun untuk bergabung. Ini adalah salah satu hal yang akan Anda gunakan lebih sering dari yang Anda kira setelah Anda tahu itu ada.

Jika Anda benar-benar membutuhkan kata sandinya sendiri, `omarchy network password <interface>` mencetaknya.

## Wi-Fi kantor dan universitas

Untuk eduroam atau Wi-Fi kantor, ikuti petunjuk penyiapan Linux dari institusi Anda. Gunakan profil koneksi yang disediakannya, atau konfigurasikan metode autentikasi, sertifikat tepercaya, dan nama server yang ditentukannya di NetworkManager.

Panel jaringan Omarchy dan perintah Wi-Fi-nya dapat membuat profil PEAP/MSCHAPv2 dari nama pengguna dan frasa sandi. Keduanya membiarkan pengaturan sertifikat server kosong, sehingga komputer Anda tidak dapat memverifikasi bahwa jaringan itu milik institusi Anda.

## Jaringan tersembunyi

Jaringan yang tidak menyiarkan namanya tidak akan ada dalam daftar, jadi Anda bergabung dengannya berdasarkan nama dari terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata sandi Wi-Fi. NetworkManager menyimpan koneksi untuk lain kali.

## IP statis di Ethernet

Ethernet mendapatkan alamatnya secara otomatis. Jika Anda membutuhkan alamat tetap, misalnya untuk server atau jaringan tanpa DHCP, atur dari terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` mengembalikan pengalamatan otomatis, dan `omarchy network ethernet status` menunjukkan kecepatan link dan alamat saat ini. Jika Anda mengatur DNS dengan `--dns`, profil kabel mempertahankan pengaturan itu. Untuk mengembalikan DNS otomatis di seluruh sistem, pilih _Setup > Network > DNS > DHCP_.

## Jaringan dari terminal

Semua yang dilakukan panel jaringan memiliki perintah, yang juga digunakan agen Anda:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy network wifi status` | Radio, koneksi, sinyal, band, dan IP |
| `omarchy network wifi list --rescan` | Jaringan terdekat (`--known` untuk yang tersimpan) |
| `omarchy network wifi connect <ssid>` | Bergabung dengan jaringan |
| `omarchy network wifi disconnect` | Meninggalkan jaringan saat ini |
| `omarchy network wifi forget <ssid>` | Menghapus jaringan yang tersimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antarmuka kabel, kecepatan link, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau otomatis |

Tambahkan `--json` ke sebagian besar perintah tersebut untuk output yang dapat dibaca skrip.

## DNS

Omarchy menggunakan DNS apa pun yang diberikan jaringan Anda melalui DHCP. Anda dapat menggantinya untuk seluruh mesin di bawah _Setup > Network > DNS_, tempat Cloudflare dan Google hanya berjarak satu klik. Pilih _Custom_ untuk mengetikkan server Anda sendiri.

Dari terminal, `omarchy dns` mencetak penyedia saat ini dan `omarchy dns Cloudflare` mengaturnya.

## Mematok band Wi-Fi

Jika router Anda menempatkan 2.4GHz, 5GHz, dan 6GHz pada nama jaringan yang sama, laptop Anda terkadang akan bertahan pada yang lambat. `omarchy network band` menunjukkan band mana yang Anda gunakan, dan `omarchy network band 5` mematoknya. Gunakan `auto` untuk membiarkannya memilih lagi.

Ini mematok band, bukan access point tertentu, sehingga Anda tetap dapat berpindah antar AP secara normal.

## Seberapa cepat ini?

_Trigger > Speed Test > Network_ mengukur kecepatan unduh dan unggah Anda yang sebenarnya dengan sepasang dial. Dari terminal, perintahnya adalah `omarchy network speedtest down` atau `up`. Ini mengukur terhadap layanan Omarchy sendiri dan hanya menghitung transfer pengujiannya sendiri, sehingga unduhan lain yang berjalan pada saat yang sama dapat memperlambat hasilnya tetapi tidak ditambahkan ke dalamnya. (Ada uji kecepatan disk yang bersebelahan dengannya di menu itu, jika Anda sedang mengukur bottleneck yang lain.)

## Mengganti nama komputer Anda

Nama komputer Anda adalah apa yang dilihat mesin lain di jaringan dan di Tailscale. Anda memilihnya selama penyiapan, dan Anda mengubahnya dengan _Setup > Network > Hostname_ di menu Omarchy, atau `omarchy setup hostname workshop` di terminal.

Nama dapat menggunakan huruf, angka, dan tanda hubung, hingga 63 karakter, dan tidak boleh diawali atau diakhiri dengan tanda hubung.

## Firewall

Firewall aktif secara default dan memblokir semua lalu lintas masuk, dengan satu pengecualian: port 53317, sehingga berbagi file LocalSend (lihat [GUI](20-guis.md)) berfungsi langsung tanpa penyiapan tambahan.

SSH, untuk masuk ke mesin ini dari jarak jauh, nonaktif hingga Anda mengaktifkannya dengan _Setup > Security > SSH > Allow Logins_, yang memulai layanan, membuka port 22 dengan pembatasan laju terhadap brute force, dan mengotorisasi sebuah kunci. Docker juga dikunci, sehingga container tidak dapat secara tidak sengaja mengekspos dirinya ke dunia. Lihat [keamanan](49-security.md#the-firewall) untuk cerita lengkapnya.

## Tailscale

[Tailscale](https://tailscale.com/) adalah mesh VPN yang membuat menjangkau semua komputer dan server Anda melalui internet menjadi sederhana dan aman. Instal dengan _Install > Service > Tailscale_.

Itu memberi Anda panel Tailscale di bilah atas, yang menghubungkan dan memutuskan tailnet Anda (nama Tailscale untuk jaringan pribadi mesin-mesin Anda), beralih akun, dan memilih node keluar. Mesin Anda sendiri dan wilayah Mullvad keduanya muncul dalam daftar itu.

Panel juga menelusuri mesin Anda, dan di situlah Taildrop, pengiriman file Tailscale, berada:

| Tombol | Pada mesin yang dipilih |
| --- | --- |
| `s` | Kirim file kepadanya |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS lengkapnya |

Setara terminalnya adalah `omarchy tailscale send <machine> [file...]`. File yang dikirim kepada Anda mendarat di `~/Downloads` secara otomatis, dan notifikasi yang mengumumkan kedatangan menunggu hingga Anda mengkliknya untuk membuka atau menutupnya, sehingga file yang muncul saat Anda pergi masih ada ketika Anda kembali.

Menginstalnya juga menambahkan aplikasi web untuk konsol admin Tailscale.

### Menjangkau tailnet lain

Tailscale berada di satu tailnet pada satu waktu, sehingga menjangkau mesin kantor dari tailnet rumah Anda berarti beralih bolak-balik. Sebuah bridge menghemat Anda dari itu. Pilih koneksi lain di panel Tailscale dan tekan `b` (atau tombol bridge-nya), masuk ke koneksi itu di browser, dan mesin-mesinnya menjawab melalui ssh di `<machine>.<tailnet>.local` saat Tailscale tetap di tempatnya:

```
ssh server.example.com.local
```

Itu mencakup semua yang melalui ssh, seperti git, rsync, scp, dan terminal jarak jauh. Remote Git seperti `https://server.example.com/app.git` juga berfungsi, pada port standar. Situs webnya terbuka di Chromium, Chrome, dan Brave dengan namanya sendiri, seperti `https://server.example.com` atau nama `ts.net` mesin, setelah browser dimulai ulang setelah bridging, yang Omarchy tawarkan untuk dilakukan untuk Anda. Saat bridge tidak aktif, situs-situs itu terhubung langsung, sehingga tetap terbuka ketika Tailscale sendiri berada di tailnet itu. Bridge muncul di tailnet lain sebagai mesin tersendiri, dinamai menurut mesin ini dengan `-bridge` di akhirnya, dan dimulai lagi pada setiap login hingga Anda menekan `b` sekali lagi. Itu mengeluarkannya, yang meninggalkannya dalam daftar mesin tailnet lain sebagai offline hingga seseorang menghapusnya di konsol admin. Mesin-mesinnya juga muncul di bawah Machines di panel, dengan nama yang dijangkau ssh untuk mereka, dan Taildrop berfungsi dengan perangkat Anda sendiri di sana dalam dua arah: kirim file kepada mereka dari panel, dan apa yang mereka kirim ke bridge mendarat di `~/Downloads` seperti yang lainnya. Setara terminalnya adalah `omarchy tailscale bridge add|remove|list`.

## VPN lain

Tailscale dan NordVPN memiliki penginstal di bawah _Install > Service_ (lihat [aplikasi dan layanan komersial](22-commercial-apps-services.md)). Untuk VPN yang diberikan perusahaan atau penyedia Anda sebagai file konfigurasi, Anda menggunakan NetworkManager langsung dari terminal. Panel jaringan tidak mencantumkan koneksi VPN, jadi mengaktifkan dan menonaktifkannya juga terjadi di sana.

**WireGuard** tidak perlu menginstal apa pun. Dengan file `.conf` yang diberikan kepada Anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Koneksi dinamai menurut filenya. NetworkManager mengaktifkan koneksi otomatis untuk tunnel yang diimpor. Untuk koneksi yang ingin Anda mulai secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Jaga file konfigurasi asli tetap pribadi karena berisi kunci pribadi Anda.

**OpenVPN** membutuhkan plugin NetworkManager terlebih dahulu, yang tidak terinstal sebelumnya:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata sandi jika VPN membutuhkannya. `nmtui` juga dapat mengaktifkan atau menonaktifkan kedua jenis itu, di bawah _Activate a connection_.

## Saat berhenti berfungsi

Sebelum reboot, coba mulai ulang bagian yang bermasalah saja: _Update > Hardware > Wi-Fi_ di menu Omarchy. Lihat [pemecahan masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk memeriksa apakah perangkat keras Wi-Fi dan Bluetooth berfungsi sama sekali, jalankan `omarchy rollcall`. Lihat [apakah semua perangkat keras saya berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
