# Jaringan

Untuk tersambung ke Wi-Fi, klik ikon jaringan di [bilah atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu memindai jaringan Wi-Fi, menunjukkan kekuatan sinyal, dan menyambungkan. Ethernet tidak butuh apa-apa sama sekali: colokkan saja dan langsung jalan.

Kalau kamu lebih suka tetap di terminal, `nmtui` memberi kontrol yang sama, dan ada juga grup perintah `omarchy network`, yang dibahas [di bawah](#networking-from-the-terminal). Di balik semuanya ada NetworkManager, layanan jaringan standar Linux.

## Masuk ke Wi-Fi hotel dan bandara

Hotel, bandara, dan kedai kopi sering mengizinkanmu bergabung ke Wi-Fi mereka tetapi memblokir internet sampai kamu masuk atau menyetujui syarat mereka di halaman web. Omarchy menyadari saat jaringan melakukan ini.

1. Sambungkan ke jaringan seperti biasa dari panel jaringan (`Super + Ctrl + N`).
2. Jaringan ditandai _Sign-in required_, dan panel menampilkan tombol _Sign into network_. Klik tombol itu.
3. Halaman masuk jaringan itu terbuka di jendela mengambang kecil. Masuk atau setujui syaratnya.
4. Jendela itu tertutup sendiri setelah kamu online.

Jika kamu menggunakan exit node [Tailscale](#tailscale), Omarchy menjedanya selama kamu masuk, karena halaman masuk tidak bisa dijangkau melalui tunnel, dan menyalakan exit node yang sama kembali setelah kamu online. Notifikasi memberi tahumu saat Omarchy melakukan keduanya.

Jika panel malah menampilkan _Limited internet access_, jaringan itu tidak punya halaman masuk untuk ditawarkan. Jaringan tersambung, tetapi internet di baliknya tidak merespons.

## Membagikan Wi-Fi kamu

Daripada membacakan kata sandi panjang dengan suara keras, jalankan _Setup > Network > QR Code_ di menu Omarchy (`Super + Space`) saat kamu sedang terhubung ke Wi-Fi. Itu menampilkan QR code di layar yang bisa dipindai kamera ponsel apa pun untuk bergabung. Ini salah satu hal yang akan lebih sering kamu pakai daripada yang kamu kira setelah tahu fitur ini ada.

Jika kamu benar-benar membutuhkan kata sandinya sendiri, `omarchy network password <interface>` akan mencetaknya.

## Wi-Fi kantor dan universitas

Untuk eduroam atau Wi-Fi kantor, ikuti petunjuk penyiapan Linux dari institusimu. Gunakan profil koneksi yang disediakannya, atau konfigurasikan metode autentikasi, sertifikat tepercaya, dan nama server yang ditentukannya di NetworkManager.

Panel jaringan Omarchy dan perintah Wi-Fi-nya bisa membuat profil PEAP/MSCHAPv2 dari nama pengguna dan frasa sandi. Keduanya membiarkan pengaturan sertifikat server kosong, jadi komputermu tidak bisa memverifikasi bahwa jaringan itu milik institusimu.

## Jaringan tersembunyi

Jaringan yang tidak menyiarkan namanya tidak akan muncul di daftar, jadi kamu bergabung berdasarkan namanya dari terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata sandi Wi-Fi. NetworkManager menyimpan koneksi itu untuk lain kali.

## IP statis di Ethernet

Ethernet mendapatkan alamatnya secara otomatis. Jika kamu membutuhkan alamat tetap, misalnya untuk server atau jaringan tanpa DHCP, atur dari terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` mengembalikan pengalamatan otomatis, dan `omarchy network ethernet status` menunjukkan kecepatan link dan alamat saat ini. Jika kamu mengatur DNS dengan `--dns`, profil kabel akan mempertahankan pengaturan itu. Untuk mengembalikan DNS otomatis di seluruh sistem, pilih _Setup > Network > DNS > DHCP_.

## Jaringan dari terminal

Semua yang dilakukan panel jaringan punya perintah, yang juga dipakai oleh agent kamu:

| Perintah | Fungsinya |
| --- | --- |
| `omarchy network wifi status` | Radio, koneksi, sinyal, band, dan IP |
| `omarchy network wifi list --rescan` | Jaringan di sekitar (`--known` untuk jaringan tersimpan) |
| `omarchy network wifi connect <ssid>` | Bergabung ke jaringan |
| `omarchy network wifi disconnect` | Keluar dari jaringan saat ini |
| `omarchy network wifi forget <ssid>` | Hapus jaringan tersimpan |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Antarmuka kabel, kecepatan link, dan IP |
| `omarchy network ethernet static`, `dhcp` | Alamat tetap atau otomatis |

Tambahkan `--json` pada sebagian besar perintah itu untuk mendapatkan output yang bisa dibaca script.

## DNS

Omarchy menggunakan DNS apa pun yang diberikan jaringanmu melalui DHCP. Kamu bisa menimpanya untuk seluruh mesin di _Setup > Network > DNS_, tempat Cloudflare dan Google tersedia dalam satu klik. Pilih _Custom_ untuk mengetik servermu sendiri.

Dari terminal, `omarchy dns` mencetak penyedia saat ini dan `omarchy dns Cloudflare` mengaturnya.

## Mengunci band Wi-Fi

Jika routermu menempatkan 2.4GHz, 5GHz, dan 6GHz pada nama jaringan yang sama, laptopmu kadang akan terus menempel pada yang lambat. `omarchy network band` menunjukkan band yang sedang kamu pakai, dan `omarchy network band 5` menguncinya. Gunakan `auto` untuk membiarkannya memilih lagi.

Ini mengunci band, bukan access point tertentu, jadi kamu tetap berpindah antar AP secara normal.

## Seberapa cepat?

_Trigger > Speed Test > Network Speed Test_ mengukur kecepatan unggah dan unduh kamu yang sebenarnya dengan sepasang dial. Dari terminal, perintahnya adalah `omarchy network speedtest down` atau `up`. Pengukuran dilakukan terhadap layanan Omarchy sendiri dan hanya menghitung transfer pengujiannya sendiri, jadi unduhan lain yang berjalan pada saat yang sama bisa memperlambat hasilnya tetapi tidak ditambahkan ke hasil itu. (Ada uji kecepatan disk yang berdampingan dengannya di menu itu, jika kamu sedang mengukur bottleneck yang lain.)

## Mengganti nama komputermu

Nama komputermu adalah nama yang dilihat mesin lain di jaringan dan di Tailscale. Kamu memilihnya selama penyiapan, dan kamu mengubahnya dengan _Setup > Network > Hostname_ di menu Omarchy, atau `omarchy setup hostname workshop` di terminal.

Nama bisa menggunakan huruf, angka, dan tanda hubung, hingga 63 karakter, dan tidak boleh diawali atau diakhiri tanda hubung.

## Firewall

Firewall aktif secara default dan memblokir semua lalu lintas masuk, dengan satu pengecualian: port 53317, agar berbagi file LocalSend (lihat [GUI](20-guis.md)) langsung berfungsi tanpa pengaturan tambahan.

SSH, untuk masuk ke mesin ini dari jarak jauh, nonaktif sampai kamu menyalakannya dengan _Setup > Security > SSHD_, yang memulai layanan itu, membuka port 22 dengan pembatasan laju terhadap brute force, dan mengotorisasi sebuah kunci. Docker juga dikunci, jadi container tidak bisa tanpa sengaja mengekspos dirinya ke dunia. Lihat [keamanan](49-security.md#the-firewall) untuk cerita lengkapnya.

## Tailscale

[Tailscale](https://tailscale.com/) adalah mesh VPN yang membuat semua komputer dan servermu mudah dijangkau melalui internet dengan aman. Pasang dengan _Install > Service > Tailscale_.

Itu memberimu panel Tailscale di bilah atas, yang menyambungkan dan memutuskan tailnet kamu (nama Tailscale untuk jaringan pribadi mesin-mesinmu), mengganti akun, dan memilih exit node. Mesinmu sendiri dan wilayah Mullvad sama-sama muncul di daftar itu.

Panel itu juga menelusuri mesin-mesinmu, dan di situlah Taildrop, fitur pengiriman file Tailscale, berada:

| Tombol | Pada mesin yang dipilih |
| --- | --- |
| `s` | Kirim file ke mesin itu |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS lengkapnya |

Padanan terminalnya adalah `omarchy tailscale send <machine> [file...]`. File yang dikirim kepadamu otomatis masuk ke `~/Downloads`, dan notifikasi yang mengumumkan kedatangannya tetap menunggu sampai kamu mengkliknya untuk membuka atau menutupnya, jadi file yang muncul saat kamu pergi tetap ada saat kamu kembali.

Memasangnya juga menambahkan aplikasi web untuk konsol admin Tailscale.

## VPN lain

Tailscale dan NordVPN punya installer di _Install > Service_ (lihat [aplikasi dan layanan komersial](22-commercial-apps-services.md)). Untuk VPN yang diberikan kantor atau penyediamu sebagai file konfigurasi, kamu menggunakan NetworkManager langsung dari terminal. Panel jaringan tidak menampilkan koneksi VPN, jadi menyalakan dan mematikannya juga dilakukan di sana.

**WireGuard** tidak butuh apa pun dipasang. Dengan file `.conf` yang diberikan kepadamu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Koneksi diberi nama berdasarkan file itu. NetworkManager mengaktifkan koneksi otomatis untuk tunnel yang diimpor. Untuk koneksi yang ingin kamu mulai secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Jaga file konfigurasi asli tetap privat karena file itu berisi kunci privatmu.

**OpenVPN** membutuhkan plugin NetworkManager terlebih dahulu, yang tidak terpasang secara bawaan:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` akan meminta nama pengguna dan kata sandi jika VPN membutuhkannya. `nmtui` juga bisa menyalakan dan mematikan kedua jenis itu, di _Activate a connection_.

## Saat berhenti berfungsi

Sebelum reboot, coba mulai ulang bagian yang bermasalah itu saja: _Update > Hardware > Wi-Fi_ di menu Omarchy. Lihat [pemecahan masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk memeriksa apakah perangkat keras Wi-Fi dan Bluetooth berfungsi sama sekali, jalankan `omarchy rollcall`. Lihat [apakah semua perangkat kerasku berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
