# Memasang dan Membuang Perisian

Omarchy dibina berasaskan Arch, yang mempunyai kekayaan perisian yang menakjubkan yang dibungkus dan sedia untuk dipasang. Ada dua sumber: repositori rasmi Arch, dan Arch User Repository (AUR), tempat komuniti membungkus hampir semua benda lain.

Semuanya melalui menu Omarchy (`Super + Space`):

| Anda mahu | Menu | Terminal |
| --- | --- | --- |
| Memasang pakej rasmi | _Install > Package_ | `omarchy pkg add [package]` |
| Memasang dari AUR | _Install > AUR_ | |
| Membuang pakej | _Remove > Package_ | `omarchy pkg drop [package]` |

Setiap entri menu membuka senarai pakej dan menapisnya secara fuzzy semasa anda menaip. Untuk membuang aplikasi yang boleh anda lihat dalam grid aplikasi, ada cara yang lebih pantas: lihat [menyahpasang aplikasi](#uninstalling-an-app). Membuang pakej juga membuang fail konfigurasi seluruh sistem yang dipasangnya dan mana-mana kebergantungan yang dipasang secara automatik yang tidak diperlukan oleh pakej lain. Tetapan anda sendiri untuknya, dalam direktori home anda, kekal.

Cuma ingat bahawa AUR tidak disemak oleh pasukan Arch. Ia seperti RubyGems atau npm. Sesiapa sahaja boleh memuat naik.

Menu _Install_ juga mempunyai pemasang satu klik untuk pilihan yang lazim, disediakan agar sesuai dengan Omarchy: lihat [pelayar](18-browsers.md), [alatan pembangunan](31-development-tools.md), [AI](32-ai.md), [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md), [aplikasi web](19-web-apps.md), dan [permainan](23-gaming.md). Untuk membersihkan perisian yang disertakan bersama Omarchy, lihat [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy tidak menyediakan Flatpak secara lalai, kerana hampir semuanya sudah tersedia sebagai pakej Arch atau AUR, dan pakej-pakej itu dikekalkan terkini oleh kemas kini yang sama seperti seluruh sistem. Tetapi sesetengah aplikasi hanya datang sebagai Flatpak, dan menambahnya hanya memerlukan satu arahan:

```
omarchy install flatpak
```

Selepas itu, `flatpak install` berfungsi seperti di tempat lain, dan aplikasi tersebut muncul dalam menu Omarchy dan grid aplikasi di samping semua yang lain. Ia tidak disentuh oleh kemas kini Omarchy sendiri, jadi jalankan `flatpak update` sendiri dari semasa ke semasa. NVIDIA GeForce NOW, di bawah _Install > Gaming_, datang sebagai Flatpak dan menyediakannya untuk anda.

## AppImages

AppImage ialah satu fail tunggal yang merupakan keseluruhan aplikasi. Tiada apa yang perlu dipasang: jadikannya boleh laksana dan jalankannya.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jika ia mengadu tentang FUSE, jalankannya dengan `--appimage-extract-and-run` ditambah, atau pasang bahagian yang tiada itu dengan `omarchy pkg add fuse2`.

Ia tidak akan berada dalam menu Omarchy atau grid aplikasi, dan ia mengemas kini dirinya sendiri atau tidak sama sekali. Jika aplikasi yang sama ada dalam AUR, itu biasanya laluan yang lebih baik.

## Menyahpasang aplikasi

Cara terpantas untuk membuang aplikasi ialah dari grid aplikasi (`Super + Alt + Space`): klik kanan aplikasi tersebut, atau pilihnya dan tekan `Delete`. Itu berfungsi sama ada ia datang dari pakej, Flatpak, atau merupakan salah satu [aplikasi web](19-web-apps.md) anda.

Kebanyakan daripada apa yang anda pasang melalui menu _Install_ mempunyai entri yang sepadan di bawah _Remove_, dan _Remove > Package_ mengendalikan apa-apa lagi yang lain.
