# Namestitev z dvojnim zagonom

Omarchy lahko namestite na eno samo particijo poleg sistema Windows ali drugih namestitev.

Ta način namestitve particijo še vedno šifrira z LUKS, zato se dejansko ne razlikuje od namestitve na celoten disk, preprosto pa zahteva, da je na disku na voljo prosti prostor.

## Ustvarjanje prostora v sistemu Windows

Če želite namestitev poleg sistema Windows, v začetni meni vnesite `disk management` in izberite možnost **Ustvarjanje in formatiranje particij trdega diska**.

 ![dual-boot-1](images/dual-boot-1.webp)

Če Windows uporablja BitLocker, [ga najprej izklopite](#bitlocker). Nato z desno tipko miške kliknite particijo in izberite **Skrči nosilec**.

![dual-boot-2](images/dual-boot-2.webp)

 Vnesite količino, za katero želite skrčiti nosilec. Upoštevajte, da bo to velikost vaše prihodnje namestitve sistema Omarchy, vključno z zagonsko particijo.

 ![dual-boot-3](images/dual-boot-3.webp)

Ko končate, bi morali videti nekaj podobnega temu, kjer je razdelek s 50 GB v tem primeru prostor, kamor bomo namestili Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Namestitev sistema Omarchy

Postopek namestitve sistema Omarchy je dejansko enak kot običajno. Ko izberete disk, boste dobili možnost **Namestitev na prosti prostor**. Izberite to možnost, da preprečite izbris celotnega diska.

 ![dual-boot-5](images/dual-boot-5.webp)

Potrdite, da je vse videti v redu, in počakajte, da se namestitev konča kot običajno.
 ![dual-boot-6](images/dual-boot-6.webp)

## Izbira operacijskega sistema ob zagonu

Zaženite `omarchy-boot-backend`, da vidite, kateri zagonski meni imate:

- **`systemd-boot`:** Windows se v meniju prikaže sam. Če se meni ne prikaže, med zagonom računalnika držite `Space`. Če Windows ni na seznamu, namesto tega v zagonskem meniju svojega računalnika izberite Windows Boot Manager.
- **`limine`:** Zaženite `limine-scan`, da dodate Windows v meni. Takoj ko se Limine zažene, pritisnite katero koli tipko, da odprete meni.

## BitLocker

Namestitveni program se ustavi, če disk še vedno uporablja BitLocker. V sistemu Windows izklopite BitLocker za vsak pogon na tem disku v **Nadzorna plošča > Šifriranje pogona BitLocker** ali izklopite **Nastavitve > Zasebnost in varnost > Šifriranje naprave**. Preden skrčite nosilec, počakajte, da se dešifriranje konča. Začasna zaustavitev BitLockerja ni dovolj.

 ![dual-boot-7](images/dual-boot-7.webp)

Če BitLocker pozneje znova vklopite, Windows zaženite iz zagonskega menija svojega računalnika namesto iz zagonskega menija sistema Omarchy. Če ga zaženete iz zagonskega menija sistema Omarchy, Windows zahteva svoj obnovitveni ključ za BitLocker. Pred nastavitvijo Secure Boot pa [začasno zaustavite BitLocker](48-security.md#windows-and-bitlocker).

## Ponovna namestitev sistema Windows

Če je bil ta računalnik dobavljen s sistemom Windows, je njegov ključ izdelka shranjen v vdelani programski opremi. Zaženite `omarchy windows key`, da ga izpišete, tako da lahko Windows znova aktivirate, če ga boste kdaj znova namestili na ta računalnik.
