# Jaringan

Untuk terhubung ke Wi-Fi, klik ikon jaringan di [bilah atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu memindai jaringan Wi-Fi, menampilkan kekuatan sinyal, dan menghubungkan Anda. Ethernet tidak perlu apa pun sama sekali: colokkan saja dan langsung berfungsi.

Jika Anda lebih suka tetap di terminal, `nmtui` memberi Anda kontrol yang sama, dan ada juga grup perintah `omarchy network`, yang dibahas [di bawah](#networking-from-the-terminal). Di balik semua itu ada NetworkManager, layanan jaringan standar Linux.

## Masuk ke Wi-Fi hotel dan bandara

Hotel, bandara, dan kedai kopi sering mengizinkan Anda bergabung ke Wi-Fi mereka tetapi memblokir internet sampai Anda masuk atau menyetujui ketentuan mereka di halaman web. Omarchy menyadari ketika sebuah jaringan melakukan hal ini.

1. Hubungkan ke jaringan seperti biasa dari panel jaringan (`Super + Ctrl + N`).
2. Jaringan ditandai _Perlu masuk_, dan panel menampilkan tombol _Masuk ke jaringan_. Klik tombol itu.
3. Halaman masuk jaringan terbuka di jendela mengambang kecil. Masuk atau setujui ketentuannya.
4. Jendela tertutup dengan sendirinya setelah Anda online.

Jika Anda menggunakan exit node [Tailscale](#tailscale), Omarchy menjedanya selama Anda masuk, karena halaman masuk tidak dapat dijangkau melalui tunnel, dan mengaktifkan kembali exit node yang sama setelah Anda online. Sebuah notifikasi memberi tahu Anda ketika Omarchy melakukan kedua hal itu.

Jika panel justru mengatakan _Akses internet terbatas_, jaringan tidak memiliki halaman masuk untuk ditawarkan. Jaringan terhubung, tetapi internet di baliknya tidak merespons.

## Membagikan Wi-Fi Anda

Daripada membacakan kata sandi yang panjang dengan suara keras, jalankan _Pengaturan > Jaringan > QR Code_ di menu Omarchy (`Super + Space`) saat Anda terhubung ke Wi-Fi. Itu menempatkan QR code di layar yang dapat dipindai kamera ponsel apa pun untuk bergabung. Ini salah satu hal yang akan lebih sering Anda gunakan daripada yang Anda kira setelah Anda tahu fitur itu ada.

Jika Anda benar-benar membutuhkan kata sandinya sendiri, `omarchy network password <interface>` mencetaknya.

## Wi-Fi kantor dan universitas

Untuk eduroam atau Wi-Fi kantor, ikuti petunjuk pengaturan Linux dari institusi Anda. Gunakan profil koneksi yang disediakannya, atau konfigurasikan metode autentikasi, sertifikat tepercaya, dan nama server yang ditentukannya di NetworkManager.

Panel jaringan Omarchy dan perintah Wi-Fi-nya dapat membuat profil PEAP/MSCHAPv2 dari nama pengguna dan frasa sandi. Keduanya membiarkan pengaturan sertifikat server kosong, sehingga komputer Anda tidak dapat memverifikasi bahwa jaringan itu milik institusi Anda.

## Jaringan tersembunyi

Jaringan yang tidak menyiarkan namanya tidak akan ada di daftar, jadi Anda bergabung dengannya berdasarkan nama dari terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata sandi Wi-Fi. NetworkManager menyimpan koneksi itu untuk lain kali.

## IP statis di Ethernet

Ethernet mendapatkan alamatnya secara otomatis. Jika Anda membutuhkan alamat tetap, misalnya untuk server atau jaringan tanpa DHCP, atur dari terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` memulihkan pengalamatan otomatis, dan `omarchy network ethernet status` menunjukkan kecepatan link dan alamat saat ini. Jika Anda mengatur DNS dengan `--dns`, profil kabel mempertahankan pengaturan itu. Untuk memulihkan DNS otomatis di seluruh sistem, pilih _Pengaturan > Jaringan > DNS > DHCP_.

## Jaringan dari terminal

Semua yang dilakukan panel jaringan memiliki perintah, yang juga digunakan agen Anda:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy network wifi status` | Radio, koneksi, sinyal, band, dan IP |
| `omarchy network wifi list --rescan` | Jaringan di sekitar (`--known` untuk jaringan tersimpan) |
| `omarchy network wifi connect <ssid>` | Bergabung ke jaringan |
| `omarchy network wifi disconnect` | Keluar dari jaringan saat ini |
| `omarchy network wifi forget <ssid>` | Menghapus jaringan tersimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antarmuka kabel, kecepatan link, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau otomatis |

Tambahkan `--json` ke sebagian besar perintah tersebut untuk output yang dapat dibaca skrip.

## DNS

Omarchy menggunakan DNS apa pun yang diberikan jaringan Anda melalui DHCP. Anda dapat mengabaikan hal itu untuk seluruh mesin di _Pengaturan > Jaringan > DNS_, tempat Cloudflare dan Google hanya sejauh satu klik. Pilih _Kustom_ untuk mengetikkan server Anda sendiri.

Dari terminal, `omarchy dns` mencetak penyedia saat ini dan `omarchy dns Cloudflare` mengaturnya.

## Mengunci band Wi-Fi

Jika router Anda menempatkan 2.4GHz, 5GHz, dan 6GHz pada nama jaringan yang sama, laptop Anda kadang akan bertahan pada yang lambat. `omarchy network band` menunjukkan band yang sedang Anda gunakan, dan `omarchy network band 5` menguncinya. Gunakan `auto` untuk membiarkannya memilih lagi.

Ini mengunci band, bukan access point tertentu, jadi Anda tetap berpindah antar-AP secara normal.

## Seberapa cepat ini?

_Pemicu > Tes Kecepatan > Tes Kecepatan Jaringan_ mengukur kecepatan naik dan turun Anda yang sebenarnya dengan sepasang penunjuk. Dari terminal, perintahnya adalah `omarchy network speedtest down` atau `up`. Pengukuran dilakukan terhadap layanan Omarchy sendiri dan hanya menghitung transfer tesnya sendiri, jadi unduhan lain yang berjalan pada saat yang sama dapat memperlambat hasilnya tetapi tidak ditambahkan ke dalamnya. (Ada tes kecepatan disk yang berada di sebelahnya di menu itu, jika Anda menguji hambatan yang lain.)

## Mengganti nama komputer Anda

Nama komputer Anda adalah yang dilihat mesin lain di jaringan dan di Tailscale. Anda memilihnya selama pengaturan, dan Anda mengubahnya dengan _Pengaturan > Jaringan > Hostname_ di menu Omarchy, atau `omarchy setup hostname workshop` di terminal.

Sebuah nama dapat menggunakan huruf, angka, dan tanda hubung, hingga 63 karakter, dan tidak dapat dimulai atau diakhiri dengan tanda hubung.

## Firewall

Firewall aktif secara default dan memblokir semua lalu lintas masuk, dengan satu pengecualian: port 53317, agar berbagi file LocalSend (lihat [GUI](20-guis.md)) berfungsi langsung.

SSH, untuk masuk ke mesin ini dari jauh, nonaktif sampai Anda mengaktifkannya dengan _Pengaturan > Keamanan > SSH > Izinkan Login SSH_, yang memulai layanan, membuka port 22 dengan batas laju terhadap serangan brute force, dan mengotorisasi sebuah kunci. Docker juga dikunci, sehingga container tidak dapat secara tidak sengaja mengekspos dirinya ke dunia. Lihat [keamanan](49-security.md#the-firewall) untuk cerita lengkapnya.

## Tailscale

[Tailscale](https://tailscale.com/) adalah mesh VPN yang membuat menjangkau semua komputer dan server Anda melalui internet menjadi sederhana dan aman. Instal dengan _Instal > Layanan > Tailscale_.

Itu memberi Anda panel Tailscale di bilah atas, yang menghubungkan dan memutuskan tailnet Anda (nama Tailscale untuk jaringan privat mesin-mesin Anda), beralih akun, dan memilih exit node. Mesin Anda sendiri dan wilayah Mullvad keduanya muncul di daftar itu.

Panel itu juga menelusuri mesin-mesin Anda, dan di sanalah Taildrop, fitur pengiriman file Tailscale, berada:

| Tombol | Pada mesin yang dipilih |
| --- | --- |
| `s` | Kirimkan file kepadanya |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS lengkapnya |

Padanan terminalnya adalah `omarchy tailscale send <machine> [file...]`. File yang dikirim kepada Anda masuk ke `~/Downloads` secara otomatis, dan notifikasi yang mengumumkan kedatangannya menunggu sampai Anda mengklik untuk membukanya atau menutupnya, sehingga file yang muncul saat Anda pergi tetap ada ketika Anda kembali.

Menginstalnya juga menambahkan aplikasi web untuk konsol admin Tailscale.

### Menjangkau tailnet lain

Tailscale berada di satu tailnet pada satu waktu, jadi menjangkau mesin kantor dari tailnet rumah Anda berarti beralih bolak-balik. Sebuah bridge menghemat Anda dari hal itu. Pilih koneksi lain di panel Tailscale dan tekan `b` (atau tombol bridge-nya), masuk ke koneksi itu di browser, dan mesin-mesinnya menjawab melalui ssh di `<machine>.<tailnet>.local` sementara Tailscale tetap di tempatnya:

```
ssh server.example.com.local
```

Itu mencakup semua yang melalui ssh, seperti git, rsync, scp, dan terminal jarak jauh. Situs webnya terbuka di Chromium, Chrome, dan Brave dengan namanya sendiri, seperti `https://server.example.com` atau nama `ts.net` mesin itu, setelah browser dimulai ulang setelah bridging, yang ditawarkan Omarchy untuk dilakukan untuk Anda. Saat bridge mati, situs-situs tersebut terhubung langsung, jadi situs itu tetap terbuka ketika Tailscale sendiri berada di tailnet itu. Bridge muncul di tailnet lain sebagai mesin tersendiri, dinamai menurut mesin ini dengan `-bridge` di akhir, dan bridge mulai lagi setiap kali login sampai Anda menekan `b` sekali lagi. Itu mengeluarkannya, yang meninggalkannya di daftar mesin tailnet lain sebagai offline sampai seseorang menghapusnya di konsol admin. Mesin-mesinnya juga muncul di bawah Mesin di panel, dengan nama yang digunakan ssh untuk menjangkaunya, dan Taildrop berfungsi dengan perangkat Anda sendiri di sana dua arah: kirimkan file kepada mereka dari panel, dan apa yang mereka kirim ke bridge masuk ke `~/Downloads` seperti yang lain. Padanan terminalnya adalah `omarchy tailscale bridge add|remove|list`.

## VPN lain

Tailscale dan NordVPN memiliki penginstal di _Instal > Layanan_ (lihat [aplikasi dan layanan komersial](22-commercial-apps-services.md)). Untuk VPN yang diberikan perusahaan atau penyedia Anda sebagai file konfigurasi, Anda menggunakan NetworkManager langsung dari terminal. Panel jaringan tidak mencantumkan koneksi VPN, jadi mengaktifkan dan menonaktifkannya juga terjadi di sana.

**WireGuard** tidak memerlukan apa pun untuk diinstal. Dengan file `.conf` yang diberikan kepada Anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Koneksi dinamai menurut file tersebut. NetworkManager mengaktifkan koneksi otomatis untuk tunnel yang diimpor. Untuk koneksi yang ingin Anda mulai secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Simpan file konfigurasi asli secara privat karena file itu berisi kunci privat Anda.

**OpenVPN** memerlukan plugin NetworkManager terlebih dahulu, yang tidak terinstal sebelumnya:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata sandi jika VPN membutuhkannya. `nmtui` juga dapat mengaktifkan atau menonaktifkan kedua jenis tersebut, di _Aktifkan koneksi_.

## Saat berhenti berfungsi

Sebelum reboot, coba mulai ulang bagian yang bermasalah saja: _Perbarui > Perangkat Keras > Wi-Fi_ di menu Omarchy. Lihat [pemecahan masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk memeriksa apakah perangkat keras Wi-Fi dan Bluetooth berfungsi sama sekali, jalankan `omarchy rollcall`. Lihat [apakah semua perangkat keras saya berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
