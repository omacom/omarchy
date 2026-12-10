# Dual Boot kasama ang Windows

Maaari mong i-install ang Omarchy katabi ng Windows (o ng isa pang OS) sa parehong drive, at pumili sa pagitan ng mga ito kapag nagsimula ang computer. Kailangan lang ng Omarchy ng hindi pa nakalaang espasyo, na gagawin mo sa pamamagitan ng pagpapaliit sa Windows. Naka-encrypt ang panig ng Omarchy nang eksaktong tulad ng isang full-drive install, gamit ang LUKS, ang karaniwang disk encryption ng Linux.

Apat na hakbang lang ang buong proseso:

1. I-off ang [BitLocker](#bitlocker) sa Windows, kung naka-on ito.
2. [Maglaan ng espasyo](#making-space-on-windows) sa pamamagitan ng pagpapaliit sa partition ng Windows.
3. [I-install ang Omarchy](#installing-omarchy) sa libreng espasyo.
4. [Piliin ang iyong OS](#choosing-your-os-at-boot) sa boot.

I-back up ang anumang hindi mo kayang mawala bago ka magsimula. Karaniwan lang ang pagpapalit ng laki ng mga partition, pero operasyon pa rin ito sa iyong drive.

## BitLocker

Ang BitLocker ay ang disk encryption ng Windows, at titigil ang installer ng Omarchy kung ginagamit pa rin ito ng disk. Kaya i-off muna ito:

1. Sa Windows, i-off ang BitLocker para sa bawat drive sa disk na iyon sa **Control Panel > BitLocker Drive Encryption**, o i-off ang **Settings > Privacy & security > Device encryption**.
2. Hintayin hanggang matapos ang pag-decrypt bago mo paliitin ang volume.

Hindi sapat dito ang pagsuspinde sa BitLocker. (Ang pagsuspinde ay ang ginagawa mo bago [mag-set up ng Secure Boot](49-security.md#windows-and-bitlocker), na ibang trabaho.)

![Windows Settings na naka-off ang Device encryption](images/dual-boot-7.webp)

## Paglalaan ng Espasyo sa Windows

1. I-type ang `disk management` sa Start menu at piliin ang opsyon para sa **Create and format hard disk partitions**.

![Hinahanap ang "disk management" sa Windows start menu](images/dual-boot-1.webp)

2. I-right-click ang partition ng Windows at piliin ang **Shrink Volume**.

![Ini-right-click ang C: partition sa Disk Management at pinipili ang Shrink Volume](images/dual-boot-2.webp)

3. Ilagay ang halagang gusto mong ipaliit sa volume. Ito ang magiging laki ng iyong magiging install ng Omarchy, kasama ang boot partition nito.

![Ang Shrink dialog na may inilagay na 51200 MB bilang halagang ipapaliit](images/dual-boot-3.webp)

Kapag tapos ka na, dapat ay makakita ka ng ganito, kung saan ang 50GB na seksyon ang paglalagyan ng Omarchy sa halimbawang ito.

![Disk Management na nagpapakita ng 50 GB na hindi pa nakalaang espasyo pagkatapos ng C: partition](images/dual-boot-4.webp)

## Pag-install ng Omarchy

I-boot ang Omarchy USB stick at dumaan sa installer tulad ng sa [Pag-install ng Omarchy](02-getting-started.md). Darating ang tanging pagkakaiba pagkatapos mong piliin ang iyong disk: bibigyan ka ng opsyong **Free space install**. Piliin ito para hindi burahin ng installer ang buong disk.

![Ang installer na nakapili ang "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Kumpirmahing mukhang maayos ang lahat at hintaying matapos ang install tulad ng karaniwan.

![Tinatanong ng installer na kumpirmahin ang pag-install ng Omarchy sa 50 GB na libreng espasyo](images/dual-boot-6.webp)

## Pagpili ng iyong OS sa boot

Nakadepende sa iyong bootloader, ang maliit na program na nagsisimula sa operating system, kung paano ka pipili sa pagitan ng Omarchy at Windows. Patakbuhin ang `omarchy boot backend` para makita kung alin ang mayroon ka:

| Ipi-print nito | Paano makarating sa Windows |
| --- | --- |
| `systemd-boot` | Kusang lalabas ang Windows sa boot menu. Kung hindi lumabas ang menu, pindutin nang matagal ang `Space` habang nagsisimula ang computer. Kung hindi nakalista ang Windows, piliin na lang ang Windows Boot Manager mula sa sariling boot menu ng iyong computer. |
| `limine` | Patakbuhin ang `limine-scan` para idagdag ang Windows sa menu. Pindutin ang anumang key sa sandaling magsimula ang Limine para buksan ang menu. |

## Pag-on ulit sa BitLocker

Kung i-on mo ulit ang BitLocker sa ibang pagkakataon, simulan ang Windows mula sa sariling boot menu ng iyong computer sa halip na mula sa menu ng Omarchy. Kapag sinimulan mula sa menu ng Omarchy, hihingin ng Windows ang BitLocker recovery key nito.

At kung magse-set up ka ng Secure Boot pagkatapos, [isuspinde ang BitLocker](49-security.md#windows-and-bitlocker) bago mo gawin iyon.

## Muling Pag-install ng Windows

Kung dumating ang computer na ito na may Windows, nakaimbak ang product key nito sa firmware. Patakbuhin ang `omarchy windows key` para i-print ito, para ma-activate mo ulit ang Windows kung sakaling muli mo itong i-install sa machine na ito.
