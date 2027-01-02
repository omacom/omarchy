# Dual Boot kasama ang Windows

Maaari mong i-install ang Omarchy katabi ng Windows (o ng isa pang OS) sa parehong drive, at pumili sa pagitan nila kapag nagsimula ang computer. Kailangan lang ng Omarchy ng hindi pa nakalaang espasyo, na gagawin mo sa pamamagitan ng pagpapaliit sa Windows. Naka-encrypt ang panig ng Omarchy nang eksaktong tulad ng full-drive install, gamit ang LUKS, ang karaniwang disk encryption sa Linux.

Apat na hakbang lang ang buong proseso:

1. I-off ang [BitLocker](#bitlocker) sa Windows, kung naka-on ito.
2. [Gumawa ng espasyo](#making-space-on-windows) sa pamamagitan ng pagpapaliit sa Windows partition.
3. [I-install ang Omarchy](#installing-omarchy) sa bakanteng espasyo.
4. [Piliin ang OS mo](#choosing-your-os-at-boot) sa boot.

I-back up ang anumang hindi mo kayang mawala bago ka magsimula. Karaniwan lang ang pag-resize ng mga partition, pero operasyon pa rin ito sa drive mo.

## BitLocker

Ang BitLocker ang disk encryption ng Windows, at humihinto ang installer ng Omarchy kung ginagamit pa rin ito ng disk. Kaya i-off mo muna ito:

1. Sa Windows, i-off ang BitLocker para sa bawat drive sa disk na iyon sa **Control Panel > BitLocker Drive Encryption**, o i-off ang **Settings > Privacy & security > Device encryption**.
2. Maghintay hanggang matapos itong mag-decrypt bago mo paliitin ang volume.

Hindi sapat dito ang pagsuspinde sa BitLocker. (Ang pagsuspinde ang ginagawa mo bago [mag-set up ng Secure Boot](49-security.md#windows-and-bitlocker), na ibang trabaho.)

![Windows Settings na naka-off ang Device encryption](images/dual-boot-7.webp)

## Paggawa ng Espasyo sa Windows

1. I-type ang `disk management` sa Start menu at piliin ang opsyon para sa **Create and format hard disk partitions**.

   ![Paghahanap sa Windows start menu ng "disk management"](images/dual-boot-1.webp)

2. I-right-click ang Windows partition at piliin ang **Shrink Volume**.

   ![Pag-right-click sa C: partition sa Disk Management at pagpili ng Shrink Volume](images/dual-boot-2.webp)

3. Ilagay ang dami kung gaano mo gustong paliitin ang volume. Ito ang magiging laki ng Omarchy install mo sa hinaharap, kasama ang boot partition nito.

   ![Ang Shrink dialog na may 51200 MB na inilagay bilang dami ng papaliitin](images/dual-boot-3.webp)

Kapag tapos ka na, dapat may makita kang katulad nito, kung saan ang 50GB na seksyon ang pag-i-install-an ng Omarchy sa halimbawang ito.

![Disk Management na nagpapakita ng 50 GB na hindi pa nakalaang espasyo pagkatapos ng C: partition](images/dual-boot-4.webp)

## Pag-install ng Omarchy

I-boot ang Omarchy USB stick at dumaan sa installer tulad ng sa [Pag-install ng Omarchy](02-getting-started.md). Ang tanging pagkakaiba ay darating pagkatapos mong piliin ang disk mo: bibigyan ka ng opsyong **Free space install**. Piliin ito para hindi burahin ng installer ang buong disk.

![Ang installer na napili ang "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Kumpirmahing mukhang maayos ang lahat at maghintay na matapos ang install tulad ng normal.

![Ang installer na humihingi ng kumpirmasyon para i-install ang Omarchy sa 50 GB na bakanteng espasyo](images/dual-boot-6.webp)

## Pagpili ng OS mo sa boot

Depende sa bootloader mo, ang maliit na program na nagsisimula ng operating system, kung paano ka pipili sa pagitan ng Omarchy at Windows. Patakbuhin ang `omarchy boot backend` para makita kung alin ang mayroon ka:

| Ano ang ilalabas nito | Paano makapunta sa Windows |
| --- | --- |
| `systemd-boot` | Lumalabas nang kusa ang Windows sa boot menu. Kung hindi lumabas ang menu, pindutin nang matagal ang `Space` habang nagsisimula ang computer. Kung hindi nakalista ang Windows, piliin sa halip ang Windows Boot Manager mula sa sariling boot menu ng computer mo. |
| `limine` | Patakbuhin ang `limine-scan` para idagdag ang Windows sa menu. Pumindot ng anumang key pagkasimula pa lang ng Limine para buksan ang menu. |

## Pag-on muli ng BitLocker

Kung io-on mo muli ang BitLocker sa ibang pagkakataon, simulan ang Windows mula sa sariling boot menu ng computer mo sa halip na sa menu ng Omarchy. Kapag sinimulan mula sa menu ng Omarchy, hihingin ng Windows ang BitLocker recovery key nito.

At kung magse-set up ka ng Secure Boot pagkatapos, [isuspinde ang BitLocker](49-security.md#windows-and-bitlocker) bago mo gawin iyon.

## Muling pag-install ng Windows

Kung dumating ang computer na ito na may Windows, nakaimbak ang product key nito sa firmware. Patakbuhin ang `omarchy windows key` para i-print ito, para ma-activate mo muli ang Windows kung sakaling i-install mo itong muli sa machine na ito.
