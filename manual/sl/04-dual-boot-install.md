# Dvojni zagon z Windows

Omarchy lahko namestite ob Windows (ali drug OS) na isti pogon in ob zagonu računalnika izbirate med njima. Omarchy potrebuje le nedodeljen prostor, ki ga ustvarite tako, da skrčite Windows. Stran z Omarchy je šifrirana natanko tako kot namestitev na celoten pogon, z LUKS, standardnim šifriranjem diska za Linux.

Celoten postopek ima štiri korake:

1. V Windows izklopite [BitLocker](#bitlocker), če je vklopljen.
2. [Ustvarite prostor](#making-space-on-windows) tako, da skrčite particijo Windows.
3. [Namestite Omarchy](#installing-omarchy) v prosti prostor.
4. [Izberite svoj OS](#choosing-your-os-at-boot) ob zagonu.

Preden začnete, naredite varnostno kopijo vsega, česar si ne morete privoščiti izgubiti. Spreminjanje velikosti particij je rutinsko, a je še vedno kirurški poseg v vaš pogon.

## BitLocker

BitLocker je šifriranje diska v Windows in namestitveni program Omarchy se ustavi, če ga disk še vedno uporablja. Zato ga najprej izklopite:

1. V Windows izklopite BitLocker za vsak pogon na tem disku v **Control Panel > BitLocker Drive Encryption** ali izklopite **Settings > Privacy & security > Device encryption**.
2. Počakajte, da se dešifriranje konča, preden skrčite nosilec.

Začasna zaustavitev BitLocker tu ni dovolj. (Začasno ga zaustavite pred [nastavitvijo Secure Boot](49-security.md#windows-and-bitlocker), kar je drugo opravilo.)

![Nastavitve Windows z izklopljenim šifriranjem naprave](images/dual-boot-7.webp)

## Ustvarjanje prostora v Windows

1. V meni Start vnesite `disk management` in izberite možnost **Create and format hard disk partitions**.

![Iskanje disk management v meniju Start Windows](images/dual-boot-1.webp)

2. Z desno tipko miške kliknite particijo Windows in izberite **Shrink Volume**.

![Desni klik na particijo C: v Disk Management in izbira Shrink Volume](images/dual-boot-2.webp)

3. Vnesite količino, za katero želite skrčiti nosilec. To bo velikost vaše prihodnje namestitve Omarchy, vključno z njeno zagonsko particijo.

![Pogovorno okno Shrink s 51200 MB, vnesenimi kot količina za krčenje](images/dual-boot-3.webp)

Ko končate, bi morali videti nekaj podobnega, kjer je razdelek s 50 GB v tem primeru prostor, kamor bo nameščen Omarchy.

![Disk Management prikazuje 50 GB nedodeljenega prostora za particijo C:](images/dual-boot-4.webp)

## Namestitev Omarchy

Zaženite ključek USB z Omarchy in pojdite skozi namestitveni program kot v [Namestitev Omarchy](02-getting-started.md). Edina razlika pride, ko izberete svoj disk: na voljo dobite možnost **Free space install**. Izberite jo, da namestitveni program ne bo izbrisal celotnega diska.

![Namestitveni program z izbrano možnostjo "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Potrdite, da je vse videti v redu, in počakajte, da se namestitev konča kot običajno.

![Namestitveni program prosi za potrditev namestitve Omarchy v 50 GB prostega prostora](images/dual-boot-6.webp)

## Izbira OS ob zagonu

Kako izbirate med Omarchy in Windows, je odvisno od vašega zagonskega nalagalnika, majhnega programa, ki zažene operacijski sistem. Zaženite `omarchy boot backend`, da vidite, katerega imate:

| Kar izpiše | Kako priti do Windows |
| --- | --- |
| `systemd-boot` | Windows se v zagonskem meniju prikaže sam. Če se meni ne prikaže, med zagonom računalnika držite `Space`. Če Windows ni na seznamu, namesto tega v zagonskem meniju vašega računalnika izberite Windows Boot Manager. |
| `limine` | Zaženite `limine-scan`, da dodate Windows v meni. Takoj ko se Limine zažene, pritisnite katero koli tipko, da odprete meni. |

## Ponovni vklop BitLocker

Če BitLocker pozneje znova vklopite, Windows zaženite iz zagonskega menija vašega računalnika namesto iz menija Omarchy. Če ga zaženete iz menija Omarchy, Windows zahteva svoj obnovitveni ključ za BitLocker.

Če nato nastavite Secure Boot, pred tem [začasno zaustavite BitLocker](49-security.md#windows-and-bitlocker).

## Ponovna namestitev Windows

Če je bil ta računalnik dobavljen z Windows, je njegov ključ izdelka shranjen v vdelani programski opremi. Zaženite `omarchy windows key`, da ga izpišete, da boste lahko Windows znova aktivirali, če ga boste kdaj na tem računalniku znova namestili.
