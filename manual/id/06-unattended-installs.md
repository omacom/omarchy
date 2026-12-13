# Instalasi Tanpa Pengawasan

Bab ini untuk orang yang memasang Omarchy di banyak mesin atau virtual machines (VMs) dan tidak ingin menjawab pertanyaan installer setiap kali. Jika Anda memasang di komputer Anda sendiri, Anda bisa melewatinya.

ISO Omarchy bisa memasang dirinya sendiri tanpa siapa pun di keyboard. Anda memberinya jawaban berupa beberapa berkas di drive kedua yang kecil. Jika installer menemukan drive kedua berlabel `cidata` yang membawa berkas-berkas tersebut, ia menyalinnya, melewatkan wizard penyiapan sepenuhnya, dan reboot ke sistem yang sudah jadi dengan sendirinya. Tidak ada build ISO khusus dan tidak ada entri menu boot tambahan: tanpa drive seperti itu terpasang, tidak ada yang berubah dan Anda mendapatkan wizard normal.

Ini membuat Omarchy sangat cocok sebagai base image untuk lingkungan dev sekali pakai: buat VM di Proxmox atau dengan Packer, boot, ketik kata sandi disk setelah ia restart, lalu SSH masuk. Label `cidata` bukan ciptaan Omarchy. Label itu yang dipakai cloud-init, alat standar untuk mengonfigurasi mesin cloud, untuk drive `NoCloud`-nya, jadi semua perkakas virtualisasi yang umum sudah tahu cara memasang drive seperti itu.

## Berkas konfigurasi

Berkas-berkas itu persis seperti yang ditulis wizard installer itu sendiri, jadi cara termudah untuk mendapatkan set awal adalah menjalankan satu instalasi interaktif (di VM, misalnya) dan menyalin apa yang ditulisnya ke `/root`:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Yes | Disk, hostname, zona waktu, keyboard |
| `user_credentials.json` | Yes | Nama pengguna dan hash kata sandi, serta kata sandi enkripsi disk |
| `authorized_keys` | No | Kunci publik SSH, satu per baris |
| `tailscale_authkey` | No | Kunci auth Tailscale untuk bergabung ke tailnet Anda (jaringan Tailscale pribadi Anda) saat boot pertama |

Beberapa detail untuk mengisinya:

- Buat hash kata sandi untuk `user_credentials.json` dengan `openssl passwd -6 "yourpassword"`.
- Kata sandi enkripsi disk diletakkan di level teratas `user_credentials.json` sebagai `encryption_password`. Di situlah installer membacanya, bukan dari blok `disk_encryption` di `user_configuration.json`. Tanpa itu, kecuali provisioning ditunda, instalasi berhenti sebelum menyentuh disk.
- Nama dan email untuk commit git bukan bagian dari instalasi. Atur setelah mesin menyala, lewat SSH misalnya, dengan `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Karena drive ini menyimpan kata sandi disk, perlakukan drive cidata sebagai rahasia sebagaimana mestinya.

### Instalasi tanpa pemilik

Anda juga bisa meletakkan berkas kosong bernama `defer-provisioning` sebagai pengganti `user_credentials.json`. Itu menjalankan [instalasi persiapan untuk pemilik lain](02-getting-started.md) yang sama seperti yang bisa Anda picu secara interaktif: mesin terpasang tanpa detail pribadi, dan siapa pun yang pertama kali mem-boot-nya memilih keyboard mereka dan membuat pengguna mereka. Itulah mode untuk rig imaging, di mana drive tidak boleh membawa kredensial siapa pun sama sekali.

## Akses SSH

Ketika `authorized_keys` ada, instalasi mengatur kunci-kunci tersebut sebagai `~/.ssh/authorized_keys` milik pengguna, mengaktifkan `sshd` (layanan yang menerima login SSH), dan membuka firewall untuknya. Instalasi Omarchy standar dikirim dengan layanan itu dinonaktifkan dan port ditutup, jadi mesin tanpa pengawasan sebaliknya tidak akan bisa dijangkau. Instalasi hanya menambahkan kunci Anda. Ia tidak melonggarkan pengaturan autentikasi lain dari daemon SSH.

Ketika `tailscale_authkey` ada, mesin justru bergabung ke tailnet Anda saat boot pertama: Tailscale dipasang dari paket bawaan ISO, firewall mengizinkan antarmuka tailnet, dan job latar belakang menjalankan proses bergabung segera setelah mesin benar-benar memiliki jaringan, mencoba lagi hingga berhasil. Gunakan kunci yang bisa dipakai ulang dan sudah diotorisasi sebelumnya agar satu image drive bisa melayani banyak mesin.

## Membuat drive cidata

Sistem berkas apa pun dengan label yang tepat bisa dipakai. ISO kecil adalah cara yang mudah:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Lalu pasang ke VM bersama ISO Omarchy. Berikut contoh Proxmox lengkap:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

Urutan boot mencantumkan disk terlebih dahulu dengan sengaja: disk kosong akan berlanjut ke ISO pada boot pertama, dan sistem yang terpasang akan boot dari disk selamanya setelah itu.

## Kata sandi disk saat boot

Setiap instalasi terenkripsi, jadi instalasi tanpa pengawasan tidak sepenuhnya tanpa pengawasan: seseorang tetap harus mengetik kata sandi disk di setiap boot.

- Mesin yang harus boot tanpa siapa pun di sana bisa mengaktifkan [Login tanpa kata sandi](49-security.md#passwordless-login) setelah boot pertamanya.
- Dengan `defer-provisioning`, boot pertama membuka kuncinya sendiri untuk penyiapan, dan kata sandi yang dipilih di sana membuka kunci drive sejak saat itu.
