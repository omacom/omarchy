# Windows VM

Apabila ada program Windows yang anda memang benar-benar perlukan, seperti Microsoft Office, anda boleh menjalankan Windows 11 dalam mesin maya (VM) terus pada desktop Omarchy anda. Ia ditujukan untuk aplikasi biasa: tiada GPU passthrough, jadi ia tidak sesuai untuk permainan atau penyuntingan video. Ia tersedia pada mesin x86_64 dan aarch64 (memasang Windows 11 on Arm pada aarch64, termasuk Mac Apple Silicon yang menjalankan Omarchy).

## Memasang

Sebelum anda bermula, semak dua perkara:

- **Virtualisasi.** Mesin anda memerlukan KVM, virtualisasi yang terbina dalam Linux, yang disokong oleh kebanyakan mesin. Pada x86_64 ia kadangkala dimatikan dalam BIOS; pada aarch64 Linux mesti but dengan akses kepada mod hypervisor (EL2). Pemasang akan memberitahu anda jika KVM tidak tersedia.
- **Ruang cakera.** Anda memerlukan seberapa banyak yang anda berikan kepada Windows, campur kira-kira 10GB untuk imej itu sendiri.

Kemudian:

1. Pilih _Install > Windows_ daripada menu Omarchy (`Super + Space`).
2. Jawab berapa banyak RAM, berapa banyak teras CPU, dan berapa banyak cakera untuk diserahkan (64GB atau lebih ialah had minimum yang munasabah).
3. Pilih nama pengguna dan kata laluan Windows. Biarkan kedua-duanya kosong dan anda akan mendapat `docker` / `admin`.
4. Tunggu muat turun selesai. 10-15 minit adalah normal, dan anda boleh mengikuti kemajuannya dalam pelayar di `http://127.0.0.1:8006`. Pelayar akan meminta nama pengguna dan kata laluan yang sama sebelum membuka konsol.

![Desktop Windows dengan Outlook dibuka, berjalan dalam tetingkap pada Omarchy](images/windows-vm.webp)

## Menggunakannya

Setelah dipasang, lancarkan _Windows_ daripada menu Omarchy (`Super + Space`). Itu akan memulakan VM jika ia belum berjalan dan menyambungkan anda kepadanya dalam skrin penuh melalui RDP, protokol desktop jauh Windows sendiri. Berikan ia 15-30 saat pada permulaan sejuk.

Sesi itu membawa bunyi, mikrofon anda, dan papan keratan yang dikongsi, jadi menyalin teks antara Linux dan Windows memang berfungsi begitu sahaja. Resolusi mengikut tetingkap anda, dan Omarchy menyalurkan penskalaan paparan anda melaluinya, jadi ia tidak menjadi kabur teruk pada skrin HiDPI.

Apabila anda menutup tetingkap, VM akan dimatikan secara automatik. Jika anda lebih suka membiarkannya berjalan, katakan anda ada sesuatu yang sedang berjalan di dalamnya, lancarkannya dengan `omarchy windows vm launch --keep-alive` sebaliknya.

Kawalan lain semuanya pada arahan yang sama:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Berkongsi fail

Direktori `~/Windows` dalam direktori utama anda dikongsi secara automatik dengan VM. Letakkan fail di sana jika anda mahu fail itu boleh diakses oleh Windows. Cakera maya VM itu sendiri berada dalam `~/.windows`.

Windows tidak dapat mencapai apa-apa lagi pada sistem fail anda, jadi anda selamat daripada apa-apa yang jahat di pihak Windows. Tiada apa pada rangkaian anda yang dapat mencapai Windows juga: portnya hanya menjawab pada localhost, dan konsol web pada port 8006 meminta nama pengguna dan kata laluan Windows, jadi akaun tempatan lain tidak dapat mengendalikan VM.

Kedua-dua folder boleh menjadi symlink kepada direktori yang anda miliki, yang berguna apabila anda mahu cakera maya pada pemacu yang lebih besar. Pemasang mengukur ruang kosong pada sistem fail yang sebenarnya menempatkan `~/.windows`. Kekalkan kedua-duanya sebagai direktori berasingan, dan jangan letakkan satu di dalam yang lain: penyingkiran akan mengosongkan direktori cakera dan mengekalkan yang dikongsi, dan Omarchy enggan menyingkirkan apa-apa jika ia tidak dapat membezakan kedua-duanya.

## Pelesenan

Versi yang dipasang ialah Windows 11 Pro, tidak diaktifkan. Anda memerlukan kunci lesen anda sendiri untuk menggunakan ciri berpagar.

Jika komputer ini disertakan dengan Windows, kunci OEM masih ada dalam firmware walaupun selepas memasang Omarchy. Paparkannya dengan `omarchy windows key`. Kunci itu terikat pada mesin ini. Ia akan mengaktifkan Windows yang dipasang semula pada perkakasan ini, tetapi biasanya ia tidak akan mengaktifkan VM.

## Menukar atau menyingkirkannya

Untuk menukar peruntukan sumber kemudian, jalankan `omarchy windows vm install` dalam terminal, yang menulis semula konfigurasi VM berdasarkan jawapan anda.

Fail Docker Compose VM berada di `/var/lib/omarchy/windows/docker-compose.yml` dan dimiliki oleh root, jadi proses yang berjalan sebagai anda tidak dapat menulis semulanya. Jika anda perlu menyuntingnya secara manual (contohnya untuk melekapkan peranti USB), suntingnya dengan `sudo` dan lihat semua pilihan di [projek Dockur Windows](https://github.com/dockur/windows).

Untuk menyingkirkan semuanya, gunakan _Remove > Windows_ daripada menu Omarchy. Itu akan memadam cakera VM dalam `~/.windows` dan semua yang dipasang di dalam Windows, jadi salin apa-apa yang anda perlukan keluar dari VM terlebih dahulu. Folder kongsi `~/Windows` anda dibiarkan begitu sahaja.
