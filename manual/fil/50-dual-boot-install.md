# Pag-install ng Dual Boot

Kaya mong i-install ang Omarchy sa iisang partition kasama ng Windows o ng iba pang mga installation.

May LUKS encryption pa rin para sa partition ang paraang ito ng pag-install bilang default, kaya sa aktuwal ay wala itong pagkakaiba sa buong drive at kailangan lang nito ng libreng espasyong available sa disk.

## Paghahanda ng Espasyo sa Windows

Para mag-install kasama ng Windows, i-type ang `disk management` sa start menu at piliin ang opsyon na **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Hanapin ang naaangkop na partition, i-right click ito, at piliin ang **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Ilagay ang halagang gusto mong ibawas sa volume. Tandaan na ito ang magiging laki ng iyong magiging install ng Omarchy kasama ang boot partition.

 ![dual-boot-3](images/dual-boot-3.webp)

Kapag tapos ka na, dapat ay makakita ka ng katulad nito kung saan ang 50GB na bahagi ang pag-iinstallan natin ng Omarchy sa halimbawang ito.

 ![dual-boot-4](images/dual-boot-4.webp)

## Pag-install ng Omarchy

Sa aktuwal ay pareho lang sa normal ang proseso ng pag-install ng Omarchy. Pagkatapos mong piliin ang iyong disk, bibigyan ka ng opsyon na **Free space install**. Piliin ang opsyong iyon para maiwasang mabura ang buong disk.

 ![dual-boot-5](images/dual-boot-5.webp)

Kumpirmahing mukhang maayos ang lahat at hintaying matapos ang pag-install gaya ng normal.
 ![dual-boot-6](images/dual-boot-6.webp)

## Pagdaragdag ng Iba Pang mga Installation sa Bootloader

Kapag natapos mo ang pag-install ng Omarchy, mapapansin mong ang Limine bootloader na ang default ngayon. Gamit ito, maaari ka ring magdagdag ng mga opsyon sa Limine para sa iba mo pang mga installation gaya ng Windows.

Para magdagdag ng iba pang operating system, patakbuhin ang `limine-scan` at sundin ang mga prompt para idagdag ang mga entry na gusto mo sa iyong config ng Limine. Nananatiling nakatago ang boot menu bilang default at sinisimulan nito ang Omarchy pagkalipas ng isang segundo. Para piliin ang Windows o ang ibang entry, pindutin ang anumang key sa sandaling magsimula ang Limine; kapag lumabas ang menu, gamitin ang mga arrow key para pumili ng entry at pindutin ang Enter. Kung magsimula ang Omarchy bago ka makapindot ng key, mag-restart at subukan ulit.

## Bitlocker

Mahalagang tandaan na hindi compatible ang paraang ito ng pag-install sa Bitlocker dahil ine-encrypt nito ang buong drive, hindi lang ang partition. Kung may makita kang error na nagsasabing naka-enable ang Bitlocker, mag-boot sa Windows, pumunta sa **Settings -> Privacy & Security -> Device encryption** at i-off ang Bitlocker. Maaaring tumagal nang kaunti ang pag-decrypt sa drive.

 ![dual-boot-7](images/dual-boot-7.webp)

## Muling Pag-install ng Windows

Kung dumating ang computer na ito na may Windows, nakaimbak sa firmware ang product key nito. Patakbuhin ang `omarchy windows key` para i-print ito, para ma-activate mo ulit ang Windows kung sakaling i-reinstall mo ito sa machine na ito.
