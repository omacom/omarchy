# Dvojni zagon z Windows

Omarchy lahko namestite ob Windows (ali drug operacijski sistem) na isti pogon in ob zagonu računalnika izbirate med njima. Omarchy potrebuje le nedodeljen prostor, ki ga ustvarite tako, da skrčite Windows. Stran z Omarchyjem je šifrirana natanko tako kot pri namestitvi na celoten pogon, z LUKS, standardnim šifriranjem diska za Linux.

Celoten postopek ima štiri korake:

1. V Windows izklopite [BitLocker](#bitlocker), če je vklopljen.
2. [Ustvarite prostor](#making-space-on-windows) tako, da skrčite particijo Windows.
3. [Namestite Omarchy](#installing-omarchy) v prosti prostor.
4. Ob zagonu [izberite operacijski sistem](#choosing-your-os-at-boot).

Preden začnete, varnostno kopirajte vse, česar si ne morete privoščiti izgubiti. Spreminjanje velikosti particij je rutinsko opravilo, a je to še vedno operacija na vašem pogonu.

## BitLocker

BitLocker je šifriranje diska v sistemu Windows in namestitveni program za Omarchy se ustavi, če ga disk še vedno uporablja. Zato ga najprej izklopite:

1. V Windows izklopite BitLocker za vsak pogon na tem disku v **Control Panel > BitLocker Drive Encryption** ali izklopite **Settings > Privacy & security > Device encryption**.
2. Počakajte, da se dešifriranje konča, preden skrčite nosilec.

Začasna zaustavitev BitLockerja tukaj ne zadostuje. (Začasna zaustavitev je tisto, kar naredite pred [nastavitvijo varnega zagona](49-security.md#windows-and-bitlocker), kar je drugo opravilo.)

![Nastavitve sistema Windows z izklopljenim šifriranjem naprave](images/dual-boot-7.webp)

## Ustvarjanje prostora v sistemu Windows

1. V meni Start vnesite `disk management` in izberite možnost **Create and format hard disk partitions**.

   ![Iskanje "disk management" v meniju Start sistema Windows](images/dual-boot-1.webp)

2. Z desno tipko miške kliknite particijo Windows in izberite **Shrink Volume**.

   ![Desni klik na particijo C: v upravljanju diskov in izbira možnosti Shrink Volume](images/dual-boot-2.webp)

3. Vnesite količino, za katero želite skrčiti nosilec. To bo velikost vaše prihodnje namestitve sistema Omarchy, vključno z njeno zagonsko particijo.

   ![Pogovorno okno za skrčitev z vnesenimi 51200 MB kot količino skrčitve](images/dual-boot-3.webp)

Ko končate, bi morali videti nekaj takega, pri čemer je razdelek s 50 GB v tem primeru prostor, kamor bo nameščen Omarchy.

![Upravljanje diskov, ki za particijo C: prikazuje 50 GB nedodeljenega prostora](images/dual-boot-4.webp)

## Namestitev sistema Omarchy

Zaženite se s ključka USB z Omarchyjem in pojdite skozi namestitveni program kot v [Namestitev sistema Omarchy](02-getting-started.md). Edina razlika nastopi po izbiri diska: na voljo imate možnost **Free space install**. Izberite jo, da namestitvenemu programu preprečite izbris celotnega diska.

![Namestitveni program z izbrano možnostjo "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Potrdite, da je vse videti v redu, in počakajte, da se namestitev običajno konča.

![Namestitveni program, ki prosi za potrditev namestitve sistema Omarchy v 50 GB prostega prostora](images/dual-boot-6.webp)

## Izbira operacijskega sistema ob zagonu

Način izbire med sistemoma Omarchy in Windows je odvisen od vašega zagonskega nalagalnika, majhnega programa, ki zažene operacijski sistem. Zaženite `omarchy boot backend`, da vidite, katerega imate:

| Kaj izpiše | Kako priti do sistema Windows |
| --- | --- |
| `systemd-boot` | Windows se sam prikaže v zagonskem meniju. Če se meni ne prikaže, med zagonom računalnika držite `Space`. Če sistema Windows ni na seznamu, namesto tega v zagonskem meniju samega računalnika izberite Windows Boot Manager. |
| `limine` | Zaženite `limine-scan`, da dodate Windows v meni. Takoj ko se Limine zažene, pritisnite katero koli tipko, da odprete meni. |

## Ponovni vklop BitLockerja

Če BitLocker pozneje znova vklopite, Windows zaženite iz zagonskega menija samega računalnika in ne iz menija sistema Omarchy. Če ga zaženete iz menija sistema Omarchy, Windows zahteva obnovitveni ključ za BitLocker.

Če pozneje nastavite Secure Boot, pred tem [začasno zaustavite BitLocker](49-security.md#windows-and-bitlocker).

## Ponovna namestitev sistema Windows

Če je bil na tem računalniku ob dobavi nameščen Windows, je njegov ključ izdelka shranjen v vdelani programski opremi. Zaženite `omarchy windows key`, da ga izpišete, in tako boste lahko Windows znova aktivirali, če ga boste kdaj znova namestili na ta računalnik.
