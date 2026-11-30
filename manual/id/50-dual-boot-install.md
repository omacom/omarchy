# Instalasi Dual Boot

Kamu bisa menginstal Omarchy ke satu partisi di samping Windows atau instalasi lain.

Metode instalasi ini tetap dilengkapi enkripsi LUKS untuk partisi secara default, jadi pada dasarnya tidak berbeda dengan instalasi satu drive penuh dan hanya memerlukan ruang kosong yang tersedia di disk.

## Membuat Ruang di Windows

Untuk menginstal di samping Windows, ketik `disk management` di menu Start dan pilih opsi **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Temukan partisi yang sesuai, klik kanan, dan pilih **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Masukkan jumlah ruang yang ingin kamu kecilkan dari volume tersebut. Perlu diingat bahwa jumlah ini akan menjadi ukuran instalasi Omarchy kamu di masa mendatang, termasuk partisi boot-nya.

 ![dual-boot-3](images/dual-boot-3.webp)

Setelah selesai, kamu akan melihat tampilan seperti ini, di mana bagian 50GB adalah tempat kami akan menginstal Omarchy dalam contoh ini.

 ![dual-boot-4](images/dual-boot-4.webp)

## Menginstal Omarchy

Proses instalasi Omarchy pada dasarnya sama seperti biasanya. Setelah kamu memilih disk, kamu akan diberikan opsi **Free space install**. Pilih opsi tersebut untuk mencegah penghapusan seluruh disk.

 ![dual-boot-5](images/dual-boot-5.webp)

Konfirmasikan bahwa semuanya sudah benar dan tunggu hingga instalasi selesai seperti biasanya.
 ![dual-boot-6](images/dual-boot-6.webp)

## Menambahkan Instalasi Lain ke Bootloader

Setelah instalasi Omarchy selesai, kamu akan melihat bahwa bootloader Limine sekarang menjadi default. Dengan ini, kamu juga bisa menambahkan opsi ke Limine untuk instalasi lain kamu, seperti Windows.

Untuk menambahkan sistem operasi lain, jalankan `limine-scan` dan ikuti petunjuknya untuk menambahkan entri yang kamu inginkan ke konfigurasi Limine kamu. Menu boot tetap tersembunyi secara default dan memulai Omarchy setelah satu detik. Untuk memilih Windows atau entri lain, tekan tombol apa saja segera setelah Limine dimulai; saat menu muncul, gunakan tombol panah untuk memilih entri dan tekan Enter. Jika Omarchy dimulai sebelum kamu menekan tombol, mulai ulang dan coba lagi.

## Bitlocker

Penting untuk dicatat bahwa metode instalasi ini tidak kompatibel dengan Bitlocker karena Bitlocker mengenkripsi seluruh drive, bukan hanya partisinya. Jika kamu menemui error yang menyatakan bahwa Bitlocker aktif, boot ke Windows, buka **Settings -> Privacy & Security -> Device encryption** dan nonaktifkan Bitlocker. Proses dekripsi drive mungkin memerlukan waktu.

 ![dual-boot-7](images/dual-boot-7.webp)

## Menginstal Ulang Windows

Jika komputer ini dikirim dengan Windows, kunci produknya tersimpan di firmware. Jalankan `omarchy windows key` untuk mencetaknya, agar kamu bisa mengaktifkan Windows lagi jika suatu saat kamu menginstal ulangnya di mesin ini.
