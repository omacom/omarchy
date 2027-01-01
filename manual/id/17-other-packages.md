# Menginstal dan Menghapus Perangkat Lunak

Omarchy dibangun di atas Arch, yang memiliki kekayaan perangkat lunak luar biasa yang sudah dikemas dan siap diinstal. Ada dua sumber: repositori resmi Arch, dan Arch User Repository (AUR), tempat komunitas mengemas hampir semua hal lainnya.

Semuanya melalui menu Omarchy (`Super + Space`):

| Yang ingin Anda lakukan | Menu | Terminal |
| --- | --- | --- |
| Menginstal paket resmi | _Install > Package_ | `omarchy pkg add [package]` |
| Menginstal dari AUR | _Install > AUR_ | |
| Menghapus paket | _Remove > Package_ | `omarchy pkg drop [package]` |

Setiap entri menu membuka daftar paket dan menyaringnya secara fuzzy saat Anda mengetik. Untuk menghapus aplikasi yang dapat Anda lihat di kisi aplikasi, ada cara yang lebih cepat: lihat [menghapus instalan aplikasi](#uninstalling-an-app). Menghapus sebuah paket juga menghapus file konfigurasi seluruh sistem yang diinstalnya dan semua dependensi yang terinstal otomatis dan tidak lagi dibutuhkan paket lain. Pengaturan Anda sendiri untuk paket itu, di direktori home Anda, tetap ada.

Ingat saja bahwa AUR tidak diperiksa oleh tim Arch. AUR seperti RubyGems atau npm. Siapa pun bisa mengunggah.

Menu _Install_ juga memiliki penginstal sekali klik untuk pilihan-pilihan yang umum, yang disiapkan agar sesuai dengan Omarchy: lihat [browser](18-browsers.md), [alat pengembangan](31-development-tools.md), [AI](32-ai.md), [aplikasi dan layanan komersial](22-commercial-apps-services.md), [aplikasi web](19-web-apps.md), dan [gaming](23-gaming.md). Untuk membersihkan perangkat lunak bawaan Omarchy, lihat [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy tidak menyiapkan Flatpak sejak awal, karena hampir semuanya sudah tersedia sebagai paket Arch atau AUR, dan paket-paket itu tetap mutakhir melalui pembaruan yang sama seperti bagian sistem lainnya. Namun beberapa aplikasi hanya tersedia sebagai Flatpak, dan menambahkannya hanya perlu satu perintah:

```
omarchy install flatpak
```

Setelah itu, `flatpak install` berfungsi seperti di tempat lain, dan aplikasi-aplikasi itu muncul di menu Omarchy dan kisi aplikasi di samping semua hal lainnya. Aplikasi-aplikasi itu tidak disentuh oleh pembaruan Omarchy sendiri, jadi jalankan `flatpak update` sendiri sesekali. NVIDIA GeForce NOW, di bawah _Install > Gaming_, tersedia sebagai Flatpak dan menyiapkan ini untuk Anda.

## AppImages

AppImage adalah satu file yang merupakan keseluruhan aplikasi. Tidak ada yang perlu diinstal: buat file itu dapat dieksekusi dan jalankan.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jika muncul keluhan tentang FUSE, jalankan dengan tambahan `--appimage-extract-and-run`, atau instal bagian yang hilang dengan `omarchy pkg add fuse2`.

Aplikasi itu tidak akan ada di menu Omarchy atau kisi aplikasi, dan aplikasi itu memperbarui dirinya sendiri atau tidak sama sekali. Jika aplikasi yang sama ada di AUR, itu biasanya jalur yang lebih baik.

## Menghapus Instalan Aplikasi

Cara tercepat untuk menghapus aplikasi adalah dari kisi aplikasi (`Super + Alt + Space`): klik kanan aplikasi tersebut, atau pilih aplikasi itu dan tekan `Delete`. Cara itu berfungsi baik aplikasi tersebut berasal dari sebuah paket, sebuah Flatpak, maupun salah satu [aplikasi web](19-web-apps.md) Anda.

Sebagian besar yang Anda instal melalui menu _Install_ memiliki entri yang sesuai di bawah _Remove_, dan _Remove > Package_ menangani apa pun lainnya. Menghapus instalan aplikasi akan meminta kata sandi Anda dan memberi tahu Anda ketika aplikasi itu sudah hilang.
