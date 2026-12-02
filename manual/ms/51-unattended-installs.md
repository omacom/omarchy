# Pemasangan Tanpa Pengawasan

ISO Omarchy boleh memasang dirinya sendiri tanpa sesiapa pun di papan kekunci. Jika program pemasang menemui pemacu kedua berlabel `cidata` yang membawa fail konfigurasinya, ia menyalin fail tersebut keluar, melangkau wizard persediaan sepenuhnya, dan but semula ke dalam sistem yang telah siap dengan sendirinya. Tiada binaan ISO khas, tiada entri menu but tambahan — tanpa pemacu sebegitu dipasang, tiada apa yang berubah dan anda mendapat wizard biasa.

Ini menjadikan Omarchy hebat sebagai imej asas untuk persekitaran pembangunan pakai buang: cipta VM dalam Proxmox atau dengan Packer, butkannya, taip kata laluan cakera sebaik sahaja ia dimulakan semula, SSH masuk. `cidata` ialah label `NoCloud` cloud-init, jadi semua alat virtualisasi biasa sudah tahu cara memasang pemacu sebegitu.

## Fail konfigurasi

Fail-fail tersebut tepat seperti yang ditulis oleh wizard program pemasang itu sendiri, jadi cara paling mudah untuk mendapatkan set permulaan ialah menjalankan satu pemasangan interaktif (dalam VM, contohnya) dan menyalin apa yang ditulisnya ke dalam `/root`:

| Fail | Diperlukan | Tujuan |
|------|----------|---------|
| `user_configuration.json` | Ya | Cakera, nama hos, zon masa, papan kekunci |
| `user_credentials.json` | Ya | Nama pengguna dan cincang kata laluan, serta frasa laluan LUKS |
| `authorized_keys` | Tidak | Kunci awam SSH, satu bagi setiap baris |
| `tailscale_authkey` | Tidak | Kunci pengesahan Tailscale untuk menyertai tailnet anda pada but pertama |

Jana cincang kata laluan untuk `user_credentials.json` dengan `openssl passwd -6 "yourpassword"`.

Nama dan e-mel untuk commit git bukan sebahagian daripada pemasangan. Tetapkannya sebaik sahaja mesin beroperasi, melalui SSH sebagai contoh, dengan `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Anda juga boleh meletakkan fail kosong bernama `defer-provisioning` sebagai ganti `user_credentials.json`. Itu menjalankan [pemasangan sedia-untuk-pemilik-lain](02-getting-started.md) yang sama yang boleh anda cetuskan secara interaktif: mesin dipasang tanpa sebarang butiran peribadi, dan sesiapa yang membutnya dahulu memilih papan kekunci mereka dan mencipta pengguna mereka. Itulah mod untuk rig pengimejan, di mana pemacu tidak sepatutnya membawa kelayakan sesiapa pun langsung.

## Akses SSH

Apabila `authorized_keys` wujud, pemasangan menetapkan kunci tersebut sebagai `~/.ssh/authorized_keys` milik pengguna, mengaktifkan `sshd`, dan membuka firewall untuknya. (Pemasangan Omarchy standard disertakan dengan openssh dengan perkhidmatan dilumpuhkan dan port ditutup, jadi mesin tanpa pengawasan sebaliknya tidak akan dapat dicapai.) Pemasangan hanya menambah kunci anda — ia tidak melonggarkan sebarang tetapan pengesahan lain daemon SSH.

Apabila `tailscale_authkey` wujud, mesin sebaliknya menyertai tailnet anda pada but pertama: Tailscale dipasang daripada pakej terikat ISO, firewall membenarkan antara muka tailnet, dan kerja latar belakang menjalankan penyertaan sebaik sahaja mesin benar-benar mempunyai rangkaian, mencuba semula sehingga berjaya. Gunakan kunci boleh guna semula yang telah diprabenarkan supaya satu imej pemacu boleh melayani banyak mesin.

## Membina pemacu cidata

Sistem fail apa pun dengan label yang betul akan berfungsi. ISO kecil ialah cara yang mudah:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Kemudian pasangkannya pada VM bersama ISO Omarchy. Berikut ialah contoh Proxmox yang lengkap:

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

Susunan but menyenaraikan cakera dahulu dengan sengaja: cakera kosong akan beralih ke ISO pada but pertama, dan sistem yang telah dipasang akan but daripada cakera selama-lamanya selepas itu.

## Dua perkara yang perlu diberi perhatian

Setiap pemasangan disulitkan, jadi pemasangan tanpa pengawasan tidak sepenuhnya tanpa pengawasan — seseorang masih perlu menaip frasa laluan LUKS pada setiap but. Mesin yang mesti but tanpa sesiapa di sana boleh menghidupkan [Log masuk tanpa kata laluan](48-security.md#passwordless-login) selepas but pertamanya. Dengan `defer-provisioning`, but pertama membuka kuncinya sendiri untuk persediaan, dan kata laluan yang dipilih di sana membuka kunci pemacu mulai saat itu.

Frasa laluan diletakkan pada peringkat teratas `user_credentials.json` sebagai `encryption_password` — archinstall membacanya di situ, bukan daripada blok `disk_encryption` dalam `user_configuration.json` — jadi layan pemacu cidata sebagai rahsia sebagaimana ia memang rahsia. Tanpa frasa laluan, melainkan peruntukan ditangguhkan, pemasangan akan berhenti sebelum ia menyentuh cakera.
