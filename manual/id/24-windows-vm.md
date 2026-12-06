# VM Windows

Saat ada program Windows yang benar-benar harus kamu pakai, seperti Microsoft Office, kamu bisa menjalankan Windows 11 di mesin virtual (VM) langsung di desktop Omarchy kamu. Ini ditujukan untuk aplikasi biasa: tidak ada GPU passthrough, jadi tidak cocok untuk gaming atau editing video. Ini hanya tersedia di mesin x86_64.

## Menginstal

Sebelum kamu mulai, periksa dua hal:

- **Virtualisasi.** Mesinmu membutuhkan KVM, virtualisasi bawaan Linux, yang didukung sebagian besar mesin. Ini kadang dimatikan di BIOS, dan installer akan memberi tahumu jika begitu.
- **Ruang disk.** Kamu membutuhkan sebesar apa pun yang kamu berikan ke Windows, plus sekitar 10GB untuk image itu sendiri.

Lalu:

1. Pilih _Install > Windows_ dari menu Omarchy (`Super + Space`).
2. Jawab berapa banyak RAM, berapa banyak core CPU, dan berapa banyak disk yang akan diserahkan (64GB atau lebih adalah batas bawah yang masuk akal).
3. Pilih nama pengguna dan kata sandi Windows. Biarkan kosong dan kamu akan mendapatkan `docker` / `admin`.
4. Tunggu unduhannya selesai. 10-15 menit adalah waktu yang normal, dan kamu bisa mengikuti kemajuannya di browser di `http://127.0.0.1:8006`. Browser meminta nama pengguna dan kata sandi yang sama sebelum membuka konsol.

![Desktop Windows dengan Outlook terbuka, berjalan dalam jendela di Omarchy](images/windows-vm.webp)

## Menggunakannya

Setelah terinstal, jalankan _Windows_ dari menu Omarchy (`Super + Space`). Itu akan memulai VM jika belum berjalan dan menghubungkanmu ke VM tersebut dalam layar penuh lewat RDP, protokol remote desktop bawaan Windows. Beri waktu 15-30 detik saat cold start.

Sesi ini membawa suara, mikrofonmu, dan clipboard bersama, jadi menyalin teks antara Linux dan Windows langsung bekerja. Resolusinya mengikuti jendelamu, dan Omarchy meneruskan penskalaan layarmu, jadi tampilannya tidak buram berantakan di layar HiDPI.

Saat kamu menutup jendela, VM akan mati secara otomatis. Kalau kamu lebih suka membiarkannya tetap berjalan, misalnya ada sesuatu yang sedang bekerja di dalamnya, jalankan saja dengan `omarchy windows vm launch --keep-alive`.

Kontrol selebihnya ada di perintah yang sama:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Berbagi file

Direktori `~/Windows` di direktori home kamu secara otomatis dibagikan dengan VM. Taruh file di sana jika kamu ingin file itu dapat diakses oleh Windows. Disk virtual VM itu sendiri berada di `~/.windows`.

Windows tidak dapat menjangkau apa pun selain itu di sistem file kamu, jadi kamu aman dari apa pun yang jahat di sisi Windows. Tidak ada apa pun di jaringanmu yang dapat menjangkau Windows juga: port-nya hanya menjawab di localhost, dan konsol web di port 8006 meminta nama pengguna dan kata sandi Windows, jadi akun lokal lain tidak dapat mengendalikan VM.

Kedua folder bisa berupa symlink ke direktori milikmu, yang berguna saat kamu ingin disk virtual berada di drive yang lebih besar. Installer mengukur ruang kosong di filesystem yang benar-benar menampung `~/.windows`. Jaga kedua folder itu sebagai direktori terpisah, dan jangan taruh satu di dalam yang lain: penghapusan mengosongkan direktori disk dan mempertahankan direktori bersama, dan Omarchy menolak menghapus apa pun jika tidak dapat membedakan keduanya.

## Lisensi

Versi yang terinstal adalah Windows 11 Pro, belum diaktivasi. Kamu akan membutuhkan kunci lisensi sendiri untuk menggunakan fitur yang terkunci.

Jika komputer ini dikirim dengan Windows, kunci OEM masih berada di firmware bahkan setelah menginstal Omarchy. Tampilkan dengan `omarchy windows key`. Kunci itu terikat ke mesin ini. Kunci itu akan mengaktivasi Windows yang diinstal ulang di hardware ini, tetapi biasanya tidak akan mengaktivasi VM.

## Mengubah atau menghapusnya

Untuk mengubah alokasi sumber daya nanti, jalankan `omarchy windows vm install` di terminal, yang menulis ulang konfigurasi VM dari jawabanmu.

File Docker Compose VM berada di `/var/lib/omarchy/windows/docker-compose.yml` dan dimiliki oleh root, jadi proses yang berjalan sebagai kamu tidak dapat menulis ulangnya. Jika kamu perlu mengeditnya secara manual (misalnya untuk mount perangkat USB), edit dengan `sudo` dan lihat semua opsinya di [proyek Dockur Windows](https://github.com/dockur/windows).

Untuk menyingkirkan semuanya, gunakan _Remove > Windows_ dari menu Omarchy. Itu menghapus disk VM di `~/.windows` dan semua yang terinstal di dalam Windows, jadi salin dulu apa pun yang kamu butuhkan keluar dari VM. Folder `~/Windows` bersama milikmu dibiarkan saja.
