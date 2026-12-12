# Memasang dan Menghapus Perangkat Lunak

Omarchy dibangun di atas Arch, yang punya kekayaan perangkat lunak yang luar biasa, sudah dikemas dan siap dipasang. Ada dua sumber: repositori resmi Arch, dan Arch User Repository (AUR), tempat komunitas mengemas hampir semua hal lainnya.

Semuanya lewat menu Omarchy (`Super + Space`):

| Yang ingin Anda lakukan | Menu | Terminal |
| --- | --- | --- |
| Memasang paket resmi | _Pasang > Paket_ | `omarchy pkg add [package]` |
| Memasang dari AUR | _Pasang > AUR_ | |
| Menghapus paket | _Hapus > Paket_ | `omarchy pkg drop [package]` |

Setiap entri menu membuka daftar paket dan menyaringnya secara fuzzy saat Anda mengetik. Untuk menghapus aplikasi yang bisa Anda lihat di grid aplikasi, ada cara yang lebih cepat: lihat [menghapus instalasi aplikasi](#uninstalling-an-app). Menghapus paket juga menghapus file konfigurasi seluruh sistem yang dipasangnya dan dependensi apa pun yang terpasang otomatis yang tidak dibutuhkan paket lain mana pun. Pengaturan Anda sendiri untuknya, di direktori home Anda, tetap ada.

Ingat saja bahwa AUR tidak diperiksa oleh tim Arch. Ini seperti RubyGems atau npm. Siapa pun bisa mengunggah.

Menu _Pasang_ juga punya installer satu klik untuk pilihan-pilihan yang umum, disiapkan agar cocok dengan Omarchy: lihat [browser](18-browsers.md), [alat pengembangan](31-development-tools.md), [AI](32-ai.md), [aplikasi dan layanan komersial](22-commercial-apps-services.md), [aplikasi web](19-web-apps.md), dan [gaming](23-gaming.md). Untuk membersihkan perangkat lunak bawaan Omarchy, lihat [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy tidak menyiapkan Flatpak secara bawaan, karena hampir semuanya sudah tersedia sebagai paket Arch atau AUR, dan paket-paket itu tetap mutakhir berkat pembaruan yang sama seperti sistem lainnya. Tapi beberapa aplikasi hanya tersedia sebagai Flatpak, dan menambahkannya cukup dengan satu perintah:

```
omarchy install flatpak
```

Setelah itu, `flatpak install` berfungsi seperti di tempat lain, dan aplikasinya muncul di menu Omarchy dan grid aplikasi di samping semuanya yang lain. Aplikasi-aplikasi itu tidak tersentuh oleh pembaruan Omarchy sendiri, jadi jalankan `flatpak update` sendiri sesekali. NVIDIA GeForce NOW, di bawah _Pasang > Gaming_, hadir sebagai Flatpak dan menyiapkan ini untuk Anda.

## AppImages

AppImage adalah satu file yang merupakan keseluruhan aplikasinya. Tidak ada yang perlu dipasang: jadikan file itu bisa dieksekusi dan jalankan.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Kalau ia mengeluh soal FUSE, jalankan dengan tambahan `--appimage-extract-and-run`, atau pasang bagian yang kurang itu dengan `omarchy pkg add fuse2`.

Ia tidak akan ada di menu Omarchy atau grid aplikasi, dan ia memperbarui dirinya sendiri atau tidak sama sekali. Kalau aplikasi yang sama ada di AUR, itu biasanya jalur yang lebih baik.

## Menghapus instalasi aplikasi

Cara tercepat untuk menghapus aplikasi adalah dari grid aplikasi (`Super + Alt + Space`): klik kanan aplikasinya, atau pilih dan tekan `Delete`. Itu berfungsi baik ia berasal dari paket, Flatpak, maupun salah satu [aplikasi web](19-web-apps.md) Anda.

Sebagian besar yang Anda pasang lewat menu _Pasang_ punya entri yang cocok di bawah _Hapus_, dan _Hapus > Paket_ menangani apa pun sisanya.
