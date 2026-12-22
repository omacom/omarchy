# Pisave

Omarchy povsod uporablja eno samo enoširinsko pisavo: v terminalu, v zgornji vrstici in povsod drugje, kjer je potrebna. Privzeto je to JetBrainsMono Nerd Font, razen pri namestitvi v poenostavljeni kitajščini, ki se začne z Maple Mono CN (glejte spodaj).

![Neovim, ki prikazuje kodo Ruby v pisavi JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Spremenite jo v meniju Omarchy pod _Appearance > Font_ (`Super + Space`).

Druge priljubljene programske pisave namestite prek _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka in Maple Mono CN so vse oddaljene le en klik. Na voljo so v različicah Nerd Font, ki dodajo ikonske glife, na katere se zanašata zgornja vrstica in terminal. Namestitev ene od njih tudi preklopi celoten sistem nanjo, nazaj pa lahko kadar koli preklopite pod _Appearance > Font_.

## Kitajščina, japonščina in korejščina

Kitajščina, japonščina in korejščina imajo številne znake skupne, nekatere pa rišejo drugače, zato je lahko isti znak za enega bralca videti pravilen, za drugega pa tuj. Če pod _Setup > Region > Language_ izberete enega od teh jezikov ali njegovo metodo vnosa, se za vas nastavijo ustrezne oblike.

Če jih želite izbrati sami, v terminalu zaženite `omarchy font cjk` z enim od teh:

| Argument | Oblike |
| --- | --- |
| `jp` | Japonske |
| `kr` | Korejske |
| `sc` | Poenostavljena kitajščina |
| `tc` | Tradicionalna kitajščina (Tajvan) |
| `hk` | Tradicionalna kitajščina (Hongkong) |
| `default` | Izbira sistema, ki je japonske oblike |

Dve stvari obdržita svoje oblike, ne glede na to, kaj nastavite: besedilo, ki ga spletna stran ali dokument označi s svojim jezikom, in celotno namizje, dokler je njegov jezik eden od teh treh.

Za terminal, ki prikazuje kitajščino, uporabite Maple Mono CN. Sama riše znake Han, vsakega natančno dve celici širokega, v istem slogu kot svoje latinske črke in ikone. Omarchy, nameščen v poenostavljeni kitajščini, se začne z njo, kasnejša zamenjava jezika pa pisave ne spremeni.

Maple Mono CN vedno riše znake Han v oblikah celinske Kitajske. Kjer koli je torej vaša enoširinska pisava, je enoširinsko besedilo Han videti po njeno, in tega ne spremeni niti zgornja nastavitev oblik niti lastna jezikovna oznaka strani. Ti dosežeta le druge pisave.
