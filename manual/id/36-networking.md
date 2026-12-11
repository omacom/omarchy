# Jaringan

Untuk terhubung ke Wi-Fi, klik ikon jaringan di [bilah atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel tersebut memindai jaringan Wi-Fi, menunjukkan kekuatan sinyal, dan menghubungkan Anda. Ethernet tidak memerlukan apa pun: colokkan saja dan langsung berfungsi.

Jika Anda lebih suka tetap di terminal, `nmtui` memberi Anda kontrol yang sama, dan ada juga grup perintah `omarchy network`, yang dibahas [di bawah](#networking-from-the-terminal). Di balik semuanya adalah NetworkManager, layanan jaringan standar Linux.

## Masuk ke Wi-Fi hotel dan bandara

Hotel, bandara, dan kedai kopi sering mengizinkan Anda bergabung ke Wi-Fi mereka tetapi memblokir internet sampai Anda masuk atau menerima ketentuan mereka di halaman web. Omarchy menyadari ketika sebuah jaringan melakukan hal ini.

1. Hubungkan ke jaringan seperti biasa dari panel jaringan (`Super + Ctrl + N`).
2. Jaringan ditandai _Perlu masuk_, dan panel menampilkan tombol _Masuk ke jaringan_. Klik tombol itu.
3. Halaman masuk jaringan terbuka di jendela mengambang kecil. Masuk atau terima ketentuannya.
4. Jendela tertutup dengan sendirinya begitu Anda online.

Jika Anda menggunakan node keluar [Tailscale](#tailscale), Omarchy menjedanya saat Anda masuk, karena halaman masuk tidak dapat dijangkau melalui tunnel, dan mengaktifkan node keluar yang sama kembali begitu Anda online. Sebuah notifikasi memberi tahu Anda saat Omarchy melakukan kedua hal itu.

Jika panel justru mengatakan _Akses internet terbatas_, jaringan tidak memiliki halaman masuk untuk ditawarkan. Jaringan terhubung, tetapi internet di baliknya tidak merespons.

## Berbagi Wi-Fi Anda

Daripada membacakan kata sandi yang panjang dengan suara keras, jalankan _Pengaturan > Jaringan > QR Code_ di menu Omarchy (`Super + Space`) saat Anda terhubung ke Wi-Fi. Itu menampilkan kode QR di layar yang dapat dipindai kamera ponsel apa pun untuk bergabung. Ini salah satu hal yang akan Anda gunakan lebih sering dari yang Anda kira setelah Anda tahu fitur ini ada.

Jika Anda benar-benar memerlukan kata sandinya sendiri, `omarchy network password <interface>` akan mencetaknya.

## Wi-Fi kantor dan universitas

Untuk eduroam atau Wi-Fi kantor, ikuti petunjuk penyiapan Linux dari institusi Anda. Gunakan profil koneksi yang disediakannya, atau konfigurasikan metode autentikasi, sertifikat tepercaya, dan nama server yang ditentukannya di NetworkManager.

Panel jaringan Omarchy dan perintah Wi-Fi-nya dapat membuat profil PEAP/MSCHAPv2 dari nama pengguna dan frasa sandi. Keduanya membiarkan pengaturan sertifikat server kosong, sehingga komputer Anda tidak dapat memverifikasi bahwa jaringan itu milik institusi Anda.

## Jaringan tersembunyi

Jaringan yang tidak menyiarkan namanya tidak akan ada dalam daftar, jadi Anda bergabung kepadanya berdasarkan nama dari terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata sandi Wi-Fi. NetworkManager menyimpan koneksi itu untuk lain kali.

## IP statis di Ethernet

Ethernet mendapatkan alamatnya secara otomatis. Jika Anda memerlukan alamat tetap, misalnya untuk server atau jaringan tanpa DHCP, atur dari terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` mengembalikan pengalamatan otomatis, dan `omarchy network ethernet status` menunjukkan kecepatan link dan alamat saat ini. Jika Anda mengatur DNS dengan `--dns`, profil kabel mempertahankan pengaturan itu. Untuk mengembalikan DNS otomatis di seluruh sistem, pilih _Pengaturan > Jaringan > DNS > DHCP_.

## Jaringan dari terminal

Semua yang dilakukan panel jaringan memiliki perintah, yang juga digunakan oleh agen Anda:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy network wifi status` | Radio, koneksi, sinyal, pita, dan IP |
| `omarchy network wifi list --rescan` | Jaringan di sekitar (`--known` untuk yang tersimpan) |
| `omarchy network wifi connect <ssid>` | Bergabung ke jaringan |
| `omarchy network wifi disconnect` | Keluar dari jaringan saat ini |
| `omarchy network wifi forget <ssid>` | Menghapus jaringan tersimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antarmuka kabel, kecepatan link, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau otomatis |

Tambahkan `--json` ke sebagian besar perintah tersebut untuk output yang dapat dibaca skrip.

## DNS

Omarchy menggunakan DNS apa pun yang diberikan jaringan Anda melalui DHCP. Anda dapat menimpanya untuk seluruh mesin di _Pengaturan > Jaringan > DNS_, tempat Cloudflare dan Google tersedia dalam satu klik. Pilih _Kustom_ untuk mengetikkan server Anda sendiri.

Dari terminal, `omarchy dns` mencetak penyedia saat ini dan `omarchy dns Cloudflare` mengatur salah satunya.

## Menetapkan pita Wi-Fi

Jika router Anda menempatkan 2.4GHz, 5GHz, dan 6GHz pada nama jaringan yang sama, laptop Anda kadang akan terus melekat pada yang lambat. `omarchy network band` menunjukkan pita yang sedang Anda gunakan, dan `omarchy network band 5` menetapkannya. Gunakan `auto` untuk membiarkannya memilih lagi.

Ini menetapkan pita, bukan access point tertentu, sehingga Anda tetap dapat berpindah antar-AP secara normal.

## Seberapa cepat?

_Pemicu > Uji Kecepatan > Uji Kecepatan Jaringan_ mengukur kecepatan naik dan turun Anda yang sebenarnya dengan sepasang dial. Dari terminal, perintahnya adalah `omarchy network speedtest down` atau `up`. Pengukuran dilakukan terhadap layanan Omarchy sendiri dan hanya menghitung transfer pengujiannya sendiri, sehingga unduhan lain yang berjalan pada saat yang sama dapat memperlambat hasilnya tetapi tidak ditambahkan ke dalamnya. (Ada uji kecepatan disk yang bersebelahan dengannya di menu itu, jika Anda sedang mengukur bottleneck yang lain.)

## Mengganti nama komputer Anda

Nama komputer Anda adalah apa yang dilihat mesin lain di jaringan dan di Tailscale. Anda memilihnya saat penyiapan, dan Anda mengubahnya dengan _Pengaturan > Jaringan > Hostname_ di menu Omarchy, atau `omarchy setup hostname workshop` di terminal.

Sebuah nama dapat menggunakan huruf, angka, dan tanda hubung, hingga 63 karakter, dan tidak dapat diawali atau diakhiri dengan tanda hubung.

## Firewall

Firewall aktif secara default dan memblokir semua lalu lintas masuk, dengan satu pengecualian: port 53317, sehingga berbagi file LocalSend (lihat [GUIs](20-guis.md)) langsung berfungsi sejak awal.

SSH, untuk masuk ke mesin ini dari jarak jauh, nonaktif sampai Anda mengaktifkannya dengan _Pengaturan > Keamanan > SSH > Izinkan Login SSH_, yang memulai layanannya, membuka port 22 dengan pembatasan laju terhadap brute force, dan mengotorisasi sebuah kunci. Docker juga dikunci, sehingga container tidak dapat secara tidak sengaja mengekspos dirinya ke dunia. Lihat [keamanan](49-security.md#the-firewall) untuk cerita lengkapnya.

## Tailscale

[Tailscale](https://tailscale.com/) adalah VPN mesh yang membuat menjangkau semua komputer dan server Anda melalui internet menjadi sederhana dan aman. Instal dengan _Instal > Layanan > Tailscale_.

Itu memberi Anda panel Tailscale di bilah atas, yang menghubungkan dan memutuskan tailnet Anda (nama Tailscale untuk jaringan pribadi mesin-mesin Anda), beralih akun, dan memilih node keluar. Mesin Anda sendiri dan wilayah Mullvad sama-sama muncul dalam daftar itu.

Panel itu juga menelusuri mesin-mesin Anda, dan di situlah Taildrop, fitur pengiriman file Tailscale, berada:

| Tombol | Pada mesin yang dipilih |
| --- | --- |
| `s` | Kirimkan file kepadanya |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS lengkapnya |

Padanan di terminal adalah `omarchy tailscale send <machine> [file...]`. File yang dikirim kepada Anda masuk ke `~/Downloads` secara otomatis, dan notifikasi yang mengumumkan kedatangannya menunggu sampai Anda mengkliknya untuk membukanya atau menutupnya, sehingga file yang muncul saat Anda pergi tetap ada ketika Anda kembali.

Menginstalnya juga menambahkan aplikasi web untuk konsol admin Tailscale.

## VPN lain

Tailscale dan NordVPN memiliki installer di _Instal > Layanan_ (lihat [aplikasi dan layanan komersial](22-commercial-apps-services.md)). Untuk VPN yang diberikan perusahaan atau penyedia Anda sebagai file konfigurasi, Anda menggunakan NetworkManager langsung dari terminal. Panel jaringan tidak mencantumkan koneksi VPN, jadi mengaktifkan dan menonaktifkannya juga dilakukan di sana.

**WireGuard** tidak memerlukan apa pun untuk diinstal. Dengan file `.conf` yang diberikan kepada Anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Koneksi dinamai menurut file tersebut. NetworkManager mengaktifkan koneksi otomatis untuk tunnel yang diimpor. Untuk koneksi yang ingin Anda mulai secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Jaga file konfigurasi asli tetap pribadi karena file itu berisi kunci pribadi Anda.

**OpenVPN** memerlukan plugin NetworkManager terlebih dahulu, yang tidak terinstal sebelumnya:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata sandi jika VPN menginginkannya. `nmtui` juga dapat mengaktifkan dan menonaktifkan kedua jenis itu, di _Aktifkan koneksi_.

## Saat berhenti berfungsi

Sebelum reboot, coba mulai ulang bagian yang bermasalah itu saja: _Perbarui > Perangkat Keras > Wi-Fi_ di menu Omarchy. Lihat [pemecahan masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk memeriksa apakah perangkat keras Wi-Fi dan Bluetooth berfungsi sama sekali, jalankan `omarchy rollcall`. Lihat [apakah semua perangkat keras saya berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
