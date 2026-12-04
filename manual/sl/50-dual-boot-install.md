# Namestitev z dvojnim zagonom

Omarchy lahko namestite na eno samo particijo poleg sistema Windows ali drugih namestitev.

Ta način namestitve privzeto še vedno vključuje šifriranje LUKS za particijo, zato se dejansko ne razlikuje od namestitve na celoten disk in preprosto zahteva, da je na disku na voljo prost prostor.

## Sprostitev prostora v sistemu Windows

Za namestitev poleg sistema Windows v začetni meni vnesite `disk management` in izberite možnost **Ustvari in formatiraj particije trdega diska**.

 ![dual-boot-1](images/dual-boot-1.webp)

Če Windows uporablja BitLocker, ga najprej [izklopite](#bitlocker). Nato z desno tipko miške kliknite particijo in izberite **Skrči nosilec**.

![dual-boot-2](images/dual-boot-2.webp)

 Vnesite količino, za katero želite skrčiti nosilec. Upoštevajte, da bo to velikost vaše prihodnje namestitve Omarchy, vključno z zagonsko particijo.

 ![dual-boot-3](images/dual-boot-3.webp)

Ko končate, bi morali videti nekaj podobnega, kjer je razdelek s 50 GB v tem primeru prostor, kamor bomo namestili Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Namestitev sistema Omarchy

Postopek namestitve sistema Omarchy je dejansko enak običajnemu. Ko izberete disk, boste dobili možnost **Namestitev v prosti prostor**. Izberite to možnost, da preprečite brisanje celotnega diska.

 ![dual-boot-5](images/dual-boot-5.webp)

Preverite, ali je vse videti v redu, in počakajte, da se namestitev konča kot običajno.
 ![dual-boot-6](images/dual-boot-6.webp)

## Izbira operacijskega sistema ob zagonu

Zaženite `omarchy-boot-backend`, da vidite, kateri zagonski meni imate:

- **`systemd-boot`:** Windows se v meniju prikaže sam od sebe. Če se meni ne prikaže, med zagonom računalnika držite `Space`. Če sistema Windows ni na seznamu, namesto tega v zagonskem meniju računalnika izberite Windows Boot Manager.
- **`limine`:** Zaženite `limine-scan`, da dodate Windows v meni. Takoj ko se Limine zažene, pritisnite katero koli tipko, da odprete meni.

## BitLocker

Namestitveni program se ustavi, če disk še vedno uporablja BitLocker. V sistemu Windows izklopite BitLocker za vsak pogon na tem disku v **Nadzorna plošča > BitLocker Drive Encryption** ali izklopite **Nastavitve > Zasebnost in varnost > Šifriranje naprave**. Počakajte, da se dešifriranje konča, preden skrčite nosilec. Začasna zaustavitev BitLockerja ne zadostuje.

 ![dual-boot-7](images/dual-boot-7.webp)

Če BitLocker pozneje znova vklopite, ga [začasno zaustavite](48-security.md#windows-and-bitlocker), preden nastavite Secure Boot.

## Ponovna namestitev sistema Windows

Če je bil ta računalnik dobavljen s sistemom Windows, je njegov ključ izdelka shranjen v vdelani programski opremi. Zaženite `omarchy windows key`, da ga izpišete, da boste lahko Windows znova aktivirali, če ga boste kdaj znova namestili na ta računalnik.
