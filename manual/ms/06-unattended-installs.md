# Pemasangan Tanpa Pengawasan

Bab ini untuk orang yang memasang Omarchy pada banyak mesin atau mesin maya (VMs) dan tidak mahu menjawab soalan pemasang setiap kali. Jika anda memasang komputer anda sendiri, anda boleh langkau bab ini.

ISO Omarchy boleh memasang dirinya sendiri tanpa sesiapa di papan kekunci. Anda memberikannya jawapan sebagai beberapa fail pada pemacu kedua yang kecil. Jika pemasang menemui pemacu kedua berlabel `cidata` yang membawa fail tersebut, ia menyalin fail itu keluar, melangkau wizard persediaan sepenuhnya, dan but semula ke dalam sistem yang siap dengan sendirinya. Tiada binaan ISO khas dan tiada entri menu but tambahan: tanpa pemacu seperti itu dipasang, tiada apa-apa berubah dan anda mendapat wizard biasa.

Ini menjadikan Omarchy hebat sebagai imej asas untuk persekitaran pembangunan pakai buang: cipta VM dalam Proxmox atau dengan Packer, butkannya, taip kata laluan cakera sebaik sahaja ia dimulakan semula, SSH masuk. Label `cidata` bukan ciptaan Omarchy. Ia ialah label yang digunakan oleh cloud-init, alat standard untuk mengkonfigurasi mesin awan, untuk pemacu `NoCloud`nya, jadi semua perkakasan virtualisasi yang biasa sudah tahu cara memasang pemacu seperti itu.

## Fail konfigurasi

Fail tersebut betul-betul seperti yang ditulis oleh wizard pemasang sendiri, jadi cara paling mudah untuk mendapatkan set permulaan ialah menjalankan satu pemasangan interaktif (dalam VM, misalnya) dan menyalin apa yang ditulisnya ke dalam `/root`:

| Fail | Diperlukan | Tujuan |
|------|----------|---------|
| `user_configuration.json` | Ya | Cakera, nama hos, zon masa, papan kekunci |
| `user_credentials.json` | Ya | Nama pengguna dan cincang kata laluan, serta kata laluan penyulitan cakera |
| `authorized_keys` | Tidak | Kunci awam SSH, satu setiap baris |
| `tailscale_authkey` | Tidak | Kunci pengesahan Tailscale untuk menyertai tailnet anda (rangkaian Tailscale peribadi anda) semasa but pertama |

Beberapa butiran tentang cara mengisinya:

- Jana cincang kata laluan untuk `user_credentials.json` dengan `openssl passwd -6 "yourpassword"`.
- Kata laluan penyulitan cakera diletakkan pada peringkat teratas `user_credentials.json` sebagai `encryption_password`. Di situlah pemasang membacanya, bukan daripada blok `disk_encryption` dalam `user_configuration.json`. Tanpanya, melainkan peruntukan ditangguhkan, pemasangan akan berhenti sebelum ia menyentuh cakera.
- Nama dan e-mel untuk commit git bukan sebahagian daripada pemasangan. Tetapkannya sebaik sahaja mesin berjalan, melalui SSH sebagai contoh, dengan `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Memandangkan ia memegang kata laluan cakera, layani pemacu cidata sebagai rahsia sebagaimana sepatutnya.

### Memasang dengan belum ada pemilik

Anda juga boleh meletakkan fail kosong bernama `defer-provisioning` sebagai ganti `user_credentials.json`. Itu menjalankan [pemasangan persediaan untuk pemilik lain](02-getting-started.md) yang sama seperti yang anda boleh cetuskan secara interaktif: mesin dipasang tanpa butiran peribadi, dan sesiapa yang membutnya dahulu memilih papan kekunci mereka dan mencipta pengguna mereka. Itulah mod untuk rig pengimejan, di mana pemacu tidak sepatutnya membawa kelayakan sesiapa langsung.

## Akses SSH

Apabila `authorized_keys` hadir, pemasangan menetapkan kunci tersebut sebagai `~/.ssh/authorized_keys` pengguna, mendayakan `sshd` (perkhidmatan yang menerima log masuk SSH), dan membuka tembok api untuknya. Pemasangan Omarchy standard dihantar dengan perkhidmatan itu dinyahdayakan dan port ditutup, jadi mesin tanpa pengawasan sebaliknya tidak akan dapat dicapai. Pemasangan hanya menambah kunci anda. Ia tidak melonggarkan mana-mana tetapan pengesahan lain daemon SSH.

Apabila `tailscale_authkey` hadir, mesin sebaliknya menyertai tailnet anda semasa but pertama: Tailscale dipasang daripada pakej terhimpun ISO, tembok api membenarkan antara muka tailnet, dan kerja latar belakang menjalankan penyertaan sebaik sahaja mesin benar-benar mempunyai rangkaian, mencuba semula sehingga berjaya. Gunakan kunci yang boleh guna semula dan telah diprabenarkan supaya satu imej pemacu boleh melayani banyak mesin.

## Membina pemacu cidata

Mana-mana sistem fail dengan label yang betul akan berfungsi. ISO kecil ialah cara mudah:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Kemudian pasangkannya pada VM bersama-sama ISO Omarchy. Berikut ialah contoh Proxmox penuh:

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

Susunan but menyenaraikan cakera dahulu dengan sengaja: cakera kosong akan beralih kepada ISO pada but pertama, dan sistem yang dipasang akan but daripada cakera untuk selama-lamanya selepas itu.

## Kata laluan cakera semasa but

Setiap pemasangan disulitkan, jadi pemasangan tanpa pengawasan tidak sepenuhnya tanpa pengawasan: seseorang masih perlu menaip kata laluan cakera pada setiap but.

- Mesin yang mesti but tanpa sesiapa di sana boleh menghidupkan [Log masuk tanpa kata laluan](49-security.md#passwordless-login) selepas but pertamanya.
- Dengan `defer-provisioning`, but pertama membuka kuncinya sendiri untuk persediaan, dan kata laluan yang dipilih di sana membuka kunci pemacu mulai saat itu.
