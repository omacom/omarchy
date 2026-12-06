# Windows VM

Apabila ada program Windows yang benar-benar mesti anda gunakan, seperti Microsoft Office, anda boleh menjalankan Windows 11 dalam mesin maya (VM) terus pada desktop Omarchy anda. Ia ditujukan untuk aplikasi biasa: tiada GPU passthrough, jadi ia tidak sesuai untuk permainan atau penyuntingan video. Ia hanya tersedia pada mesin x86_64.

## Pemasangan

Sebelum anda bermula, semak dua perkara:

- **Virtualisasi.** Mesin anda memerlukan KVM, virtualisasi terbina dalam Linux, yang disokong oleh kebanyakan mesin. Ia kadangkala dimatikan dalam BIOS, dan pemasang akan memberitahu anda jika itu keadaannya.
- **Ruang cakera.** Anda memerlukan sebanyak mana yang anda berikan kepada Windows, ditambah kira-kira 10GB untuk imej itu sendiri.

Kemudian:

1. Pilih _Install > Windows_ daripada menu Omarchy (`Super + Space`).
2. Jawab berapa banyak RAM, berapa banyak teras CPU, dan berapa banyak cakera yang hendak diserahkan (64GB atau lebih ialah had minimum yang munasabah).
3. Pilih nama pengguna dan kata laluan Windows. Biarkan kosong dan anda akan mendapat `docker` / `admin`.
4. Tunggu muat turun selesai. 10-15 minit adalah normal, dan anda boleh mengikuti kemajuannya dalam pelayar di `http://127.0.0.1:8006`. Pelayar meminta nama pengguna dan kata laluan yang sama sebelum membuka konsol.

![Desktop Windows dengan Outlook terbuka, berjalan dalam tetingkap pada Omarchy](images/windows-vm.webp)

## Menggunakannya

Setelah dipasang, lancarkan _Windows_ daripada menu Omarchy (`Super + Space`). Itu akan memulakan VM jika ia belum berjalan dan menyambungkan anda kepadanya dalam skrin penuh melalui RDP, protokol desktop jauh Windows sendiri. Berikan masa 15-30 saat apabila ia dimulakan dari keadaan mati.

Sesi ini membawa bunyi, mikrofon anda, dan papan keratan berkongsi, jadi menyalin teks antara Linux dan Windows berfungsi begitu sahaja. Resolusi mengikut tetingkap anda, dan Omarchy menyalurkan penskalaan paparan anda melaluinya, jadi ia tidak menjadi kabur teruk pada skrin HiDPI.

Apabila anda menutup tetingkap, VM akan dimatikan secara automatik. Jika anda lebih suka membiarkannya berjalan, contohnya anda ada sesuatu yang sedang berfungsi di dalamnya, lancarkannya dengan `omarchy windows vm launch --keep-alive` sebaliknya.

Kawalan selebihnya berada pada arahan yang sama:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Berkongsi fail

Direktori `~/Windows` dalam direktori utama anda dikongsi secara automatik dengan VM. Letakkan fail di sana jika anda mahu fail tersebut boleh diakses oleh Windows. Cakera maya milik VM itu sendiri berada dalam `~/.windows`.

Windows tidak boleh mencapai apa-apa lagi pada sistem fail anda, jadi anda selamat daripada apa-apa yang berbahaya di pihak Windows. Tiada apa-apa pada rangkaian anda yang boleh mencapai Windows juga: port-portnya hanya menjawab pada localhost, dan konsol web pada port 8006 meminta nama pengguna dan kata laluan Windows, jadi akaun tempatan lain tidak boleh mengendalikan VM.

Kedua-dua folder boleh menjadi symlink kepada direktori milik anda, yang berguna apabila anda mahu cakera maya berada pada pemacu yang lebih besar. Pemasang mengukur ruang kosong pada sistem fail yang sebenarnya menempatkan `~/.windows`. Kekalkan kedua-duanya sebagai direktori berasingan, dan jangan letakkan satu di dalam yang lain: pembuangan akan mengosongkan direktori cakera dan mengekalkan direktori yang dikongsi, dan Omarchy enggan membuang apa-apa jika ia tidak dapat membezakan kedua-duanya.

## Pelesenan

Versi yang dipasang ialah Windows 11 Pro, belum diaktifkan. Anda memerlukan kunci lesen anda sendiri untuk menggunakan ciri-ciri yang dikawal.

Jika komputer ini disertakan dengan Windows, kunci OEM masih berada dalam firmware walaupun selepas Omarchy dipasang. Cetaknya dengan `omarchy windows key`. Kunci itu terikat pada mesin ini. Ia akan mengaktifkan Windows yang dipasang semula pada perkakasan ini, tetapi biasanya ia tidak akan mengaktifkan VM.

## Menukar atau membuangnya

Untuk menukar peruntukan sumber kemudian, jalankan `omarchy windows vm install` dalam terminal, yang akan menulis semula konfigurasi VM berdasarkan jawapan anda.

Fail Docker Compose VM berada di `/var/lib/omarchy/windows/docker-compose.yml` dan dimiliki oleh root, jadi proses yang berjalan sebagai anda tidak boleh menulis semulanya. Jika anda perlu menyuntingnya secara manual (contohnya untuk melekapkan peranti USB), suntingnya dengan `sudo` dan lihat semua pilihan pada [projek Dockur Windows](https://github.com/dockur/windows).

Untuk membuang semuanya, gunakan _Remove > Windows_ daripada menu Omarchy. Itu akan memadam cakera VM dalam `~/.windows` dan semua yang dipasang di dalam Windows, jadi salin keluar apa-apa yang anda perlukan daripada VM terlebih dahulu. Folder `~/Windows` anda yang dikongsi akan dibiarkan sahaja.
