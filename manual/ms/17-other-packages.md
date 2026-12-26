# Memasang dan Membuang Perisian

Omarchy dibina di atas Arch, yang mempunyai kekayaan perisian yang menakjubkan yang telah dibungkus dan sedia untuk dipasang. Terdapat dua sumber: repositori rasmi Arch, dan Arch User Repository (AUR), tempat komuniti membungkus hampir segala-galanya yang lain.

Semuanya melalui menu Omarchy (`Super + Space`):

| Anda mahu | Menu | Terminal |
| --- | --- | --- |
| Pasang pakej rasmi | _Pasang > Pakej_ | `omarchy pkg add [package]` |
| Pasang dari AUR | _Pasang > AUR_ | |
| Buang pakej | _Buang > Pakej_ | `omarchy pkg drop [package]` |

Setiap entri menu membuka senarai pakej dan menapisnya secara kabur semasa anda menaip. Untuk membuang aplikasi yang anda boleh lihat dalam grid aplikasi, ada cara yang lebih pantas: lihat [menyahpasang aplikasi](#uninstalling-an-app). Membuang pakej juga membuang fail konfigurasi seluruh sistem yang dipasangnya dan sebarang kebergantungan yang dipasang secara automatik yang tidak diperlukan oleh mana-mana pakej lain. Tetapan anda sendiri untuknya, dalam direktori home anda, kekal.

Perlu diingat bahawa AUR tidak disemak oleh pasukan Arch. Ia seperti RubyGems atau npm. Sesiapa sahaja boleh memuat naik.

Menu _Pasang_ juga mempunyai pemasang satu klik untuk pilihan yang biasa, disediakan agar sesuai dengan Omarchy: lihat [pelayar](18-browsers.md), [alat pembangunan](31-development-tools.md), [AI](32-ai.md), [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md), [aplikasi web](19-web-apps.md), dan [permainan](23-gaming.md). Untuk membersihkan perisian yang disertakan bersama Omarchy, lihat [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy tidak menyediakan Flatpak secara lalai, kerana hampir semuanya sudah tersedia sebagai pakej Arch atau AUR, dan pakej tersebut dikekalkan terkini melalui kemas kini yang sama seperti seluruh sistem yang lain. Tetapi sesetengah aplikasi hanya tersedia sebagai Flatpak, dan menambahnya hanya memerlukan satu arahan:

```
omarchy install flatpak
```

Selepas itu, `flatpak install` berfungsi seperti di mana-mana tempat lain, dan aplikasi tersebut muncul dalam menu Omarchy dan grid aplikasi di sebelah segala-galanya yang lain. Ia tidak disentuh oleh kemas kini Omarchy sendiri, jadi jalankan `flatpak update` sendiri sekali-sekala. NVIDIA GeForce NOW, di bawah _Pasang > Permainan_, tersedia sebagai Flatpak dan menyediakannya untuk anda.

## AppImages

AppImage ialah satu fail tunggal yang merupakan keseluruhan aplikasi. Tiada apa yang perlu dipasang: jadikannya boleh laksana dan jalankannya.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jika ia mengadu tentang FUSE, jalankannya dengan `--appimage-extract-and-run` ditambah, atau pasang bahagian yang tiada itu dengan `omarchy pkg add fuse2`.

Ia tidak akan berada dalam menu Omarchy atau grid aplikasi, dan ia mengemas kini dirinya sendiri atau tidak sama sekali. Jika aplikasi yang sama ada dalam AUR, itu biasanya laluan yang lebih baik.

## Menyahpasang aplikasi

Cara terpantas untuk membuang aplikasi ialah dari grid aplikasi (`Super + Alt + Space`): klik kanan aplikasi tersebut, atau pilihnya dan tekan `Delete`. Itu berfungsi sama ada ia berasal daripada pakej, Flatpak, atau merupakan salah satu [aplikasi web](19-web-apps.md) anda.

Kebanyakan yang anda pasang melalui menu _Pasang_ mempunyai entri yang sepadan di bawah _Buang_, dan _Buang > Pakej_ mengendalikan apa-apa yang lain. Menyahpasang aplikasi akan meminta kata laluan anda dan memberitahu anda apabila ia sudah tiada.
