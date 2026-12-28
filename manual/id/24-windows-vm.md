# VM Windows

Ketika ada program Windows yang mutlak harus Anda miliki, seperti Microsoft Office, Anda dapat menjalankan Windows 11 di mesin virtual (VM) langsung di desktop Omarchy Anda. Ini ditujukan untuk aplikasi biasa: tidak ada GPU passthrough, jadi ini tidak cocok untuk gaming atau pengeditan video. Ini tersedia di mesin x86_64 dan aarch64 (menginstal Windows 11 on Arm di aarch64, termasuk Mac Apple Silicon yang menjalankan Omarchy).

## Menginstal

Sebelum memulai, periksa dua hal:

- **Virtualisasi.** Mesin Anda membutuhkan KVM, virtualisasi bawaan Linux, yang didukung oleh sebagian besar mesin. Di x86_64, fitur ini terkadang dimatikan di BIOS; di aarch64, Linux harus boot dengan akses ke hypervisor mode (EL2). Penginstal akan memberi tahu Anda jika KVM tidak tersedia.
- **Ruang disk.** Anda membutuhkan sebesar apa pun yang Anda berikan kepada Windows, ditambah sekitar 10GB untuk image-nya sendiri.

Kemudian:

1. Pilih _Install > Windows_ dari menu Omarchy (`Super + Space`).
2. Jawab berapa banyak RAM, berapa banyak core CPU, dan berapa banyak disk yang akan diserahkan (64GB atau lebih adalah batas bawah yang masuk akal).
3. Pilih nama pengguna dan kata sandi Windows. Biarkan kosong dan Anda akan mendapatkan `docker` / `admin`.
4. Tunggu unduhannya. 10-15 menit adalah waktu yang normal, dan Anda dapat mengikuti kemajuannya di browser di `http://127.0.0.1:8006`. Browser akan meminta nama pengguna dan kata sandi yang sama sebelum membuka konsol.

![Desktop Windows dengan Outlook terbuka, berjalan di dalam jendela di Omarchy](images/windows-vm.webp)

## Menggunakannya

Setelah terinstal, luncurkan _Windows_ dari menu Omarchy (`Super + Space`). Itu akan memulai VM jika belum berjalan dan menghubungkan Anda ke sana dalam layar penuh melalui RDP, protokol remote desktop milik Windows sendiri. Beri waktu 15-30 detik saat cold start.

Sesi ini membawa suara, mikrofon Anda, dan clipboard bersama, jadi menyalin teks antara Linux dan Windows langsung berfungsi. Resolusinya mengikuti jendela Anda, dan Omarchy meneruskan penskalaan tampilan Anda, jadi tampilannya tidak menjadi berantakan dan buram di layar HiDPI.

Ketika Anda menutup jendela, VM akan mati secara otomatis. Jika Anda lebih suka membiarkannya tetap berjalan, misalnya ada sesuatu yang sedang bekerja di dalamnya, luncurkan dengan `omarchy windows vm launch --keep-alive` sebagai gantinya.

Kontrol selebihnya ada pada perintah yang sama:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Berbagi file

Direktori `~/Windows` di direktori home Anda secara otomatis dibagikan dengan VM. Taruh file di sana jika Anda ingin file tersebut dapat diakses oleh Windows. Disk virtual milik VM itu sendiri berada di `~/.windows`.

Windows tidak dapat menjangkau apa pun lainnya di sistem file Anda, jadi Anda aman dari apa pun yang jahat di sisi Windows. Tidak ada apa pun di jaringan Anda yang dapat menjangkau Windows juga: port-portnya hanya menjawab di localhost, dan konsol web di port 8006 meminta nama pengguna dan kata sandi Windows, jadi akun lokal lain tidak dapat mengendalikan VM.

Kedua folder dapat berupa symlink ke direktori milik Anda, yang berguna ketika Anda ingin disk virtual berada di drive yang lebih besar. Penginstal mengukur ruang kosong pada filesystem yang benar-benar menampung `~/.windows`. Pertahankan keduanya sebagai direktori terpisah, dan jangan menaruh yang satu di dalam yang lain: penghapusan akan mengosongkan direktori disk dan mempertahankan direktori bersama, dan Omarchy menolak menghapus apa pun jika tidak dapat membedakan keduanya.

## Lisensi

Versi yang terinstal adalah Windows 11 Pro, belum diaktifkan. Anda akan membutuhkan kunci lisensi Anda sendiri untuk menggunakan fitur-fitur yang dibatasi.

Jika komputer ini dikirim dengan Windows, kunci OEM masih ada di firmware bahkan setelah menginstal Omarchy. Cetak kunci tersebut dengan `omarchy windows key`. Kunci itu terikat pada mesin ini. Kunci itu akan mengaktifkan Windows yang diinstal ulang di perangkat keras ini, tetapi biasanya tidak akan mengaktifkan VM.

## Mengubah atau menghapusnya

Untuk mengubah alokasi sumber daya nanti, jalankan `omarchy windows vm install` di terminal, yang akan menulis ulang konfigurasi VM dari jawaban Anda.

File Docker Compose VM berada di `/var/lib/omarchy/windows/docker-compose.yml` dan dimiliki oleh root, jadi proses yang berjalan sebagai Anda tidak dapat menulis ulangnya. Jika Anda perlu mengeditnya secara manual (misalnya untuk memasang perangkat USB), edit dengan `sudo` dan lihat semua opsinya di [proyek Dockur Windows](https://github.com/dockur/windows).

Untuk membuang semuanya, gunakan _Remove > Windows_ dari menu Omarchy. Itu akan menghapus disk VM di `~/.windows` dan semua yang terinstal di dalam Windows, jadi salin dulu apa pun yang Anda butuhkan keluar dari VM. Folder bersama `~/Windows` Anda akan dibiarkan saja.
