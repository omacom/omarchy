# Instalasi Tanpa Pengawasan

ISO Omarchy dapat menginstal dirinya sendiri tanpa ada siapa pun di depan keyboard. Jika installer menemukan drive kedua berlabel `cidata` yang membawa file konfigurasinya, installer menyalin file tersebut, melewati wizard penyiapan sepenuhnya, dan reboot ke sistem yang sudah selesai dengan sendirinya. Tidak perlu build ISO khusus, tidak ada entri menu boot tambahan — tanpa drive seperti itu terpasang, tidak ada yang berubah dan kamu mendapatkan wizard normal.

Ini membuat Omarchy bagus sebagai image dasar untuk lingkungan dev sekali pakai: buat VM di Proxmox atau dengan Packer, boot mesinnya, ketik kata sandi disk setelah mesin restart, lalu SSH masuk. `cidata` adalah label cloud-init `NoCloud`, jadi semua tool virtualisasi yang umum sudah tahu cara memasang drive seperti itu.

## File konfigurasi

File-file ini persis seperti yang ditulis oleh wizard installer itu sendiri, jadi cara termudah untuk mendapatkan set awal adalah menjalankan satu instalasi interaktif (di VM, misalnya) dan menyalin apa yang ditulisnya ke `/root`:

| File | Wajib | Tujuan |
|------|----------|---------|
| `user_configuration.json` | Ya | Disk, hostname, zona waktu, keyboard |
| `user_credentials.json` | Ya | Nama pengguna dan hash kata sandi, serta frasa sandi LUKS |
| `authorized_keys` | Tidak | Kunci publik SSH, satu per baris |
| `tailscale_authkey` | Tidak | Kunci autentikasi Tailscale untuk bergabung ke tailnet kamu saat boot pertama |

Buat hash kata sandi untuk `user_credentials.json` dengan `openssl passwd -6 "yourpassword"`.

Nama dan email untuk commit git bukan bagian dari instalasi. Atur keduanya setelah mesin menyala, lewat SSH misalnya, dengan `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Kamu juga bisa meletakkan file kosong bernama `defer-provisioning` sebagai pengganti `user_credentials.json`. Cara itu menjalankan [instalasi persiapan untuk pemilik lain](02-getting-started.md) yang sama seperti yang bisa kamu picu secara interaktif: mesin terinstal tanpa detail pribadi apa pun, dan siapa pun yang pertama kali mem-boot-nya memilih keyboard dan membuat penggunanya sendiri. Itulah mode untuk rig imaging, di mana drive tersebut sama sekali tidak boleh membawa kredensial siapa pun.

## Akses SSH

Saat `authorized_keys` ada, instalasi menyiapkan kunci-kunci tersebut sebagai `~/.ssh/authorized_keys` milik pengguna, mengaktifkan `sshd`, dan membuka firewall untuknya. (Instalasi Omarchy standar menyertakan openssh dengan layanannya dinonaktifkan dan port-nya ditutup, jadi mesin tanpa pengawasan sebaliknya tidak akan bisa dijangkau.) Instalasi hanya menambahkan kuncimu — instalasi tidak melonggarkan pengaturan autentikasi daemon SSH lainnya.

Saat `tailscale_authkey` ada, mesin sebagai gantinya bergabung ke tailnet kamu saat boot pertama: Tailscale diinstal dari paket bawaan ISO, firewall mengizinkan antarmuka tailnet, dan sebuah job di latar belakang menjalankan proses bergabung segera setelah mesin benar-benar memiliki jaringan, dengan percobaan ulang sampai berhasil. Gunakan kunci yang bisa dipakai ulang dan sudah diautorisasi sebelumnya agar satu image drive bisa melayani banyak mesin.

## Membuat drive cidata

Sistem file apa pun dengan label yang tepat bisa digunakan. ISO kecil adalah cara yang mudah:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Lalu pasang ISO tersebut ke VM bersama ISO Omarchy. Berikut contoh Proxmox yang lengkap:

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

Urutan boot mencantumkan disk terlebih dahulu dengan sengaja: disk yang kosong akan beralih ke ISO pada boot pertama, dan sistem yang terinstal akan boot dari disk untuk seterusnya.

## Dua hal yang perlu diperhatikan

Setiap instalasi terenkripsi, jadi instalasi tanpa pengawasan tidak sepenuhnya tanpa pengawasan — seseorang tetap harus mengetik frasa sandi LUKS pada setiap boot. Mesin yang harus boot tanpa ada siapa pun di sana bisa mengaktifkan [Login tanpa kata sandi](48-security.md#passwordless-login) setelah boot pertamanya. Dengan `defer-provisioning`, boot pertama membuka kuncinya sendiri untuk penyiapan, dan kata sandi yang dipilih di sana akan membuka kunci drive mulai saat itu seterusnya.

Frasa sandi ditempatkan di tingkat atas `user_credentials.json` sebagai `encryption_password` — archinstall membacanya dari sana, bukan dari blok `disk_encryption` di `user_configuration.json` — jadi perlakukan drive cidata itu sebagai rahasia, karena memang demikian. Tanpa frasa sandi, kecuali penyediaan ditunda, instalasi akan berhenti sebelum menyentuh disk.
