# Pag-install ng Dual Boot

Kaya mong i-install ang Omarchy sa isang partition kasama ng Windows o ng iba pang mga installation.

May LUKS encryption pa rin para sa partition ang paraan ng pag-install na ito bilang default kaya sa totoo ay wala itong pinagkaiba sa buong drive at kailangan lamang ng libreng espasyong available sa disk.

## Pagbibigay ng Espasyo sa Windows

Para mag-install kasama ng Windows, i-type ang `disk management` sa start menu at piliin ang opsyon para sa **Gumawa at mag-format ng mga partition ng hard disk**.

 ![dual-boot-1](images/dual-boot-1.webp)

Kung gumagamit ang Windows ng BitLocker, [i-off muna ito](#bitlocker). Pagkatapos ay i-right-click ang partition at piliin ang **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Ilagay ang halagang gusto mong ibawas sa volume. Tandaan na ito ang magiging laki ng iyong magiging Omarchy install kasama ang boot partition.

 ![dual-boot-3](images/dual-boot-3.webp)

Kapag tapos ka na, dapat ay may makikita kang katulad nito kung saan ang 50GB na seksyon ang lugar kung saan namin i-i-install ang Omarchy sa halimbawang ito.

 ![dual-boot-4](images/dual-boot-4.webp)

## Pag-install ng Omarchy

Ang proseso ng pag-install para sa Omarchy ay sa totoo ay katulad lang ng normal. Pagkatapos mong piliin ang iyong disk, bibigyan ka ng opsyon na **Free space install**. Piliin ang opsyong iyon para maiwasang mabura ang buong disk.

 ![dual-boot-5](images/dual-boot-5.webp)

Kumpirmahin na mukhang maayos ang lahat at hintaying matapos ang pag-install tulad ng normal.
 ![dual-boot-6](images/dual-boot-6.webp)

## Pagpili ng iyong OS sa boot

Patakbuhin ang `omarchy-boot-backend` para makita kung aling boot menu ang mayroon ka:

- **`systemd-boot`:** Kusang lumalabas ang Windows sa menu. Kung hindi lumabas ang menu, pindutin nang matagal ang `Space` habang nagsisimula ang computer. Kung hindi nakalista ang Windows, piliin na lang ang Windows Boot Manager mula sa sariling boot menu ng iyong computer.
- **`limine`:** Patakbuhin ang `limine-scan` para idagdag ang Windows sa menu. Pumindot ng kahit anong key sa sandaling magsimula ang Limine para buksan ang menu.

## BitLocker

Humihinto ang installer kung gumagamit pa rin ng BitLocker ang disk. Sa Windows, i-off ang BitLocker para sa bawat drive sa disk na iyon sa **Control Panel > BitLocker Drive Encryption**, o i-off ang **Settings > Privacy & security > Device encryption**. Hintaying matapos itong mag-decrypt bago mo paliitin ang volume. Hindi sapat ang pagsuspinde sa BitLocker.

 ![dual-boot-7](images/dual-boot-7.webp)

Kung i-on mo ulit ang BitLocker sa ibang pagkakataon, [isuspinde ito](48-security.md#windows-and-bitlocker) bago i-set up ang Secure Boot.

## Muling Pag-install ng Windows

Kung dumating ang computer na ito na may Windows, nakaimbak ang product key nito sa firmware. Patakbuhin ang `omarchy windows key` para i-print ito, para ma-activate mo ulit ang Windows kung sakaling i-install mo itong muli sa machine na ito.
