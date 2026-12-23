# Jaringan

Untuk terhubung ke Wi-Fi, klik ikon jaringan di [bilah atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu memindai jaringan Wi-Fi, menunjukkan kekuatan sinyal, dan menghubungkan. Ethernet tidak butuh apa pun sama sekali: colokkan dan langsung berfungsi.

Jika Anda lebih suka tetap di terminal, `nmtui` memberi Anda kontrol yang sama, dan ada juga grup perintah `omarchy network`, yang dibahas [di bawah](#networking-from-the-terminal). Di balik semua itu ada NetworkManager, layanan jaringan Linux standar.

## Masuk ke Wi-Fi hotel dan bandara

Hotel, bandara, dan kedai kopi sering mengizinkan Anda bergabung ke Wi-Fi mereka tetapi memblokir internet sampai Anda masuk atau menerima ketentuan mereka di sebuah halaman web. Omarchy menyadari saat sebuah jaringan melakukan ini.

1. Hubungkan ke jaringan seperti biasa dari panel jaringan (`Super + Ctrl + N`).
2. Jaringan ditandai _Sign-in required_, dan panel menampilkan tombol _Sign into network_. Klik tombol itu.
3. Halaman masuk jaringan terbuka di jendela mengambang kecil. Masuk atau terima ketentuannya.
4. Jendela menutup sendiri setelah Anda online.

Jika Anda menggunakan exit node [Tailscale](#tailscale), Omarchy menjedanya saat Anda masuk, karena halaman masuk tidak dapat dijangkau melalui tunnel, dan mengaktifkan kembali exit node yang sama setelah Anda online. Sebuah notifikasi memberi tahu Anda saat Omarchy melakukan keduanya.

Jika panel malah menyatakan _Limited internet access_, jaringan tidak memiliki halaman masuk untuk ditawarkan. Jaringan terhubung, tetapi internet di baliknya tidak merespons.

## Berbagi Wi-Fi Anda

Daripada membacakan kata sandi yang panjang dengan suara keras, jalankan _Setup > Network > QR Code_ di menu Omarchy (`Super + Space`) saat Anda terhubung ke Wi-Fi. Itu menampilkan QR code di layar yang dapat dipindai kamera ponsel apa pun untuk bergabung. Ini salah satu hal yang akan Anda gunakan lebih sering dari yang Anda duga setelah tahu fitur itu ada.

Jika Anda benar-benar membutuhkan kata sandinya sendiri, `omarchy network password <interface>` akan mencetaknya.

## Wi-Fi kantor dan universitas

Untuk eduroam atau Wi-Fi kantor, ikuti petunjuk penyiapan Linux dari institusi Anda. Gunakan profil koneksi yang disediakannya, atau konfigurasikan metode autentikasi, sertifikat tepercaya, dan nama server yang ditentukannya di NetworkManager.

Panel jaringan Omarchy dan perintah Wi-Fi-nya dapat membuat profil PEAP/MSCHAPv2 dari nama pengguna dan frasa sandi. Keduanya membiarkan pengaturan sertifikat server kosong, sehingga komputer Anda tidak dapat memverifikasi bahwa jaringan itu milik institusi Anda.

## Jaringan tersembunyi

Jaringan yang tidak menyiarkan namanya tidak akan ada di daftar, jadi Anda bergabung dengannya berdasarkan nama dari terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata sandi Wi-Fi. NetworkManager menyimpan koneksi untuk lain kali.

## IP statis di Ethernet

Ethernet mendapatkan alamatnya secara otomatis. Jika Anda membutuhkan alamat tetap, misalnya untuk server atau jaringan tanpa DHCP, atur dari terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` memulihkan pengalamatan otomatis, dan `omarchy network ethernet status` menunjukkan kecepatan link dan alamat saat ini. Jika Anda mengatur DNS dengan `--dns`, profil kabel mempertahankan pengaturan itu. Untuk memulihkan DNS otomatis di seluruh sistem, pilih _Setup > Network > DNS > DHCP_.

## Jaringan dari terminal

Semua yang dilakukan panel jaringan memiliki perintah, yang juga digunakan oleh agen Anda:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy network wifi status` | Radio, koneksi, sinyal, band, dan IP |
| `omarchy network wifi list --rescan` | Jaringan di sekitar (`--known` untuk yang tersimpan) |
| `omarchy network wifi connect <ssid>` | Bergabung ke sebuah jaringan |
| `omarchy network wifi disconnect` | Meninggalkan jaringan saat ini |
| `omarchy network wifi forget <ssid>` | Menghapus jaringan yang tersimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antarmuka kabel, kecepatan link, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau otomatis |

Tambahkan `--json` ke sebagian besar perintah tersebut untuk output yang dapat dibaca skrip.

## DNS

Omarchy menggunakan DNS apa pun yang diberikan jaringan Anda melalui DHCP. Anda dapat mengabaikannya untuk seluruh mesin di _Setup > Network > DNS_, di mana Cloudflare dan Google hanya sejauh satu klik. Pilih _Custom_ untuk mengetikkan server Anda sendiri.

Dari terminal, `omarchy dns` mencetak penyedia saat ini dan `omarchy dns Cloudflare` mengatur salah satunya.

## Menetapkan band Wi-Fi

Jika router Anda menempatkan 2.4GHz, 5GHz, dan 6GHz pada nama jaringan yang sama, laptop Anda kadang akan bertahan pada yang lambat. `omarchy network band` menunjukkan Anda berada di band mana, dan `omarchy network band 5` menetapkannya. Gunakan `auto` untuk membiarkannya memilih lagi.

Ini menetapkan band, bukan access point tertentu, jadi Anda tetap berpindah antar-AP secara normal.

## Seberapa cepat?

_Trigger > Speed Test > Network Speed Test_ mengukur kecepatan naik dan turun Anda yang sebenarnya dengan sepasang dial. Dari terminal, perintahnya adalah `omarchy network speedtest down` atau `up`. Pengukuran dilakukan terhadap layanan Omarchy sendiri dan hanya menghitung transfer pengujiannya sendiri, jadi unduhan lain yang berjalan pada saat yang sama dapat memperlambat hasilnya tetapi tidak ditambahkan ke dalamnya. (Ada tes kecepatan disk yang bersebelahan dengannya di menu itu, jika Anda mengukur bottleneck yang lain.)

## Mengganti nama komputer Anda

Nama komputer Anda adalah apa yang dilihat mesin lain di jaringan dan di Tailscale. Anda memilihnya selama penyiapan, dan Anda mengubahnya dengan _Setup > Network > Hostname_ di menu Omarchy, atau `omarchy setup hostname workshop` di terminal.

Sebuah nama dapat menggunakan huruf, angka, dan tanda hubung, hingga 63 karakter, dan tidak dapat diawali atau diakhiri dengan tanda hubung.

## Firewall

Firewall aktif secara default dan memblokir semua lalu lintas masuk, dengan satu pengecualian: port 53317, agar berbagi file LocalSend (lihat [GUIs](20-guis.md)) berfungsi langsung. 

SSH, untuk masuk ke mesin ini dari jarak jauh, nonaktif sampai Anda mengaktifkannya dengan _Setup > Security > SSH > Allow SSH Logins_, yang memulai layanan, membuka port 22 dengan pembatasan kecepatan terhadap brute force, dan mengotorisasi sebuah kunci. Docker juga dikunci, sehingga container tidak dapat secara tidak sengaja mengekspos dirinya ke dunia. Lihat [security](49-security.md#the-firewall) untuk cerita lengkapnya.

## Tailscale

[Tailscale](https://tailscale.com/) adalah VPN mesh yang membuat menjangkau semua komputer dan server Anda melalui internet menjadi sederhana dan aman. Instal dengan _Install > Service > Tailscale_.

Itu memberi Anda panel Tailscale di bilah atas, yang menghubungkan dan memutuskan tailnet Anda (nama Tailscale untuk jaringan pribadi mesin-mesin Anda), beralih akun, dan memilih exit node. Mesin Anda sendiri dan wilayah Mullvad sama-sama muncul di daftar itu.

Panel itu juga menelusuri mesin-mesin Anda, dan di sanalah Taildrop, fitur pengiriman file Tailscale, berada:

| Tombol | Pada mesin yang dipilih |
| --- | --- |
| `s` | Mengirimkan file kepadanya |
| `c` | Menyalin IP-nya |
| `n` | Menyalin namanya |
| `d` | Menyalin nama DNS lengkapnya |

Padanan di terminal adalah `omarchy tailscale send <machine> [file...]`. File yang dikirim kepada Anda masuk ke `~/Downloads` secara otomatis, dan notifikasi yang mengumumkan kedatangan menunggu sampai Anda mengkliknya untuk membuka atau menutupnya, jadi file yang muncul saat Anda pergi tetap ada saat Anda kembali.

Menginstalnya juga menambahkan aplikasi web untuk konsol admin Tailscale.

### Menjangkau tailnet lain

Tailscale berada di satu tailnet pada satu waktu, jadi menjangkau mesin kantor dari tailnet rumah Anda berarti beralih bolak-balik. Sebuah bridge menghemat Anda dari itu. Pilih koneksi lain di panel Tailscale dan tekan `b` (atau tombol bridge-nya), masuk ke koneksi itu di browser, dan mesin-mesinnya merespons melalui ssh di `<machine>.<tailnet>.local` sementara Tailscale tetap di tempatnya:

```
ssh server.example.com.local
```

Itu mencakup semua yang melalui ssh, seperti git, rsync, scp, dan terminal jarak jauh. Remote Git seperti `https://server.example.com/app.git` juga berfungsi, pada port standar. Situs webnya terbuka di Chromium, Chrome, dan Brave dengan namanya sendiri, seperti `https://server.example.com` atau nama `ts.net` mesin tersebut, setelah browser dimulai ulang setelah bridging, yang Omarchy tawarkan untuk melakukan untuk Anda. Saat bridge mati, situs-situs itu terhubung secara langsung, jadi situs itu tetap terbuka saat Tailscale sendiri berada di tailnet itu. Bridge muncul di tailnet lain sebagai mesin tersendiri, dinamai menurut mesin ini dengan `-bridge` di akhirnya, dan dimulai lagi di setiap login sampai Anda menekan `b` sekali lagi. Itu mengeluarkannya, yang meninggalkannya di daftar mesin tailnet lain sebagai offline sampai seseorang menghapusnya di konsol admin. Mesin-mesinnya juga muncul di bawah Machines di panel, dengan nama yang digunakan ssh untuk menjangkaunya, dan Taildrop berfungsi dengan perangkat Anda sendiri di sana dua arah: kirimkan file kepada mereka dari panel, dan apa yang mereka kirimkan ke bridge masuk ke `~/Downloads` seperti yang lain. Padanan di terminal adalah `omarchy tailscale bridge add|remove|list`.

## VPN lain

Tailscale dan NordVPN memiliki penginstal di _Install > Service_ (lihat [commercial apps and services](22-commercial-apps-services.md)). Untuk VPN yang diberikan atasan atau penyedia Anda sebagai file konfigurasi, Anda menggunakan NetworkManager langsung dari terminal. Panel jaringan tidak mencantumkan koneksi VPN, jadi mengaktifkan dan menonaktifkannya juga terjadi di sana.

**WireGuard** tidak membutuhkan apa pun untuk diinstal. Dengan file `.conf` yang diberikan kepada Anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Koneksi dinamai menurut file. NetworkManager mengaktifkan koneksi otomatis untuk tunnel yang diimpor. Untuk koneksi yang ingin Anda mulai secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Simpan file konfigurasi asli secara pribadi karena berisi kunci pribadi Anda.

**OpenVPN** membutuhkan plugin NetworkManager terlebih dahulu, yang tidak terinstal sebelumnya:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata sandi jika VPN membutuhkannya. `nmtui` dapat mengaktifkan atau menonaktifkan kedua jenis itu juga, di bawah _Activate a connection_.

## Saat berhenti berfungsi

Sebelum memulai ulang, coba mulai ulang bagian yang bermasalah itu sendiri: _Update > Hardware > Wi-Fi_ di menu Omarchy. Lihat [troubleshooting](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk memeriksa apakah perangkat keras Wi-Fi dan Bluetooth berfungsi sama sekali, jalankan `omarchy rollcall`. Lihat [is all my hardware working?](50-troubleshooting.md#is-all-my-hardware-working).
