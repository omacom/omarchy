# Pag-install ng Dual Boot

Maaari mong i-install ang Omarchy sa isang partition kasama ng Windows o ng iba pang mga installation.

Ine-encrypt pa rin ng paraang ito ng pag-install ang partition gamit ang LUKS, kaya sa totoo lang wala itong pinagkaiba sa pag-install sa buong drive at kailangan lang na may libreng espasyo sa disk.

## Paglalaan ng Espasyo sa Windows

Para mag-install kasama ng Windows, i-type ang `disk management` sa start menu at piliin ang opsyon para sa **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Kung gumagamit ang Windows ng BitLocker, [i-off muna ito](#bitlocker). Pagkatapos, i-right-click ang partition at piliin ang **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Ilagay ang dami na gusto mong ibawas sa volume. Tandaan na ito ang magiging laki ng iyong magiging pag-install ng Omarchy kasama ang boot partition.

 ![dual-boot-3](images/dual-boot-3.webp)

Kapag tapos ka na, dapat ay makakita ka ng ganito kung saan ang 50GB na seksyon ang pag-i-install-an natin ng Omarchy sa halimbawang ito.

 ![dual-boot-4](images/dual-boot-4.webp)

## Pag-install ng Omarchy

Ang proseso ng pag-install ng Omarchy ay halos kapareho ng normal. Pagkatapos mong piliin ang iyong disk, bibigyan ka ng opsyon na **Free space install**. Piliin ang opsyong iyon para maiwasang mabura ang buong disk.

 ![dual-boot-5](images/dual-boot-5.webp)

Kumpirmahin na maayos ang lahat at hintaying matapos ang pag-install gaya ng normal.
 ![dual-boot-6](images/dual-boot-6.webp)

## Pagpili ng iyong OS sa boot

Patakbuhin ang `omarchy-boot-backend` para makita kung anong boot menu ang mayroon ka:

- **`systemd-boot`:** Kusa nang lumalabas ang Windows sa menu. Kung hindi lumalabas ang menu, pindutin nang matagal ang `Space` habang nagbubukas ang computer. Kung hindi nakalista ang Windows, piliin ang Windows Boot Manager mula sa sariling boot menu ng iyong computer.
- **`limine`:** Patakbuhin ang `limine-scan` para idagdag ang Windows sa menu. Pindutin ang anumang key agad sa sandaling magsimula ang Limine para buksan ang menu.

## BitLocker

Humihinto ang installer kung gumagamit pa rin ang disk ng BitLocker. Sa Windows, i-off ang BitLocker para sa bawat drive sa disk na iyon sa **Control Panel > BitLocker Drive Encryption**, o i-off ang **Settings > Privacy & security > Device encryption**. Maghintay hanggang matapos itong mag-decrypt bago mo paliitin ang volume. Hindi sapat ang pagsuspende ng BitLocker.

 ![dual-boot-7](images/dual-boot-7.webp)

Kung i-on mo ulit ang BitLocker sa ibang pagkakataon, simulan ang Windows mula sa sariling boot menu ng iyong computer sa halip na mula sa Omarchy. Kapag sinimulan mula sa menu ng Omarchy, hihingin ng Windows ang BitLocker recovery key nito. At [isuspende ang BitLocker](48-security.md#windows-and-bitlocker) bago i-setup ang Secure Boot.

## Pag-install Ulit ng Windows

Kung ipinadala ang computer na ito na may Windows, nakaimbak ang product key nito sa firmware. Patakbuhin ang `omarchy windows key` para i-print ito, para ma-activate mo ulit ang Windows kung sakaling i-install mo ito ulit sa machine na ito.
