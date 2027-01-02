# Pisave

Omarchy uporablja eno samo neproporcionalno pisavo za vse: terminal, zgornjo vrstico in vse drugo, kar jo potrebuje. Privzeto je to JetBrainsMono Nerd Font, razen pri namestitvi v poenostavljeni kitajščini, ki se začne z Maple Mono CN (glej spodaj).

![Neovim, ki prikazuje kodo Ruby v pisavi JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Spremenite jo pod _Videz > Pisava_ v meniju Omarchy (`Super + Space`).

Na seznamu so tudi druge priljubljene programerske pisave: Cascadia Mono (kot CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (kot BitstromWera), Iosevka in Maple Mono CN. Izberite eno, ki je še nimate, in Omarchy jo bo prenesel, preden preklopi nanjo. Na voljo so v različicah Nerd Font, ki dodajo ikonske glife, na katere se zanašata zgornja vrstica in terminal.

## Kitajščina, japonščina in korejščina

Kitajščina, japonščina in korejščina si delijo številne znake, vendar nekatere med njimi rišejo drugače, zato je lahko isti znak enemu bralcu videti pravilen, drugemu pa tuj. Če pod _Nastavitev > Regija > Jezik_ izberete enega od teh jezikov ali njegovo metodo vnosa, se ustrezne oblike nastavijo namesto vas.

Če jih želite izbrati sami, v terminalu zaženite `omarchy font cjk` z enim od teh:

| Argument | Oblike |
| --- | --- |
| `jp` | Japonske |
| `kr` | Korejske |
| `sc` | Poenostavljena kitajščina |
| `tc` | Tradicionalna kitajščina (Tajvan) |
| `hk` | Tradicionalna kitajščina (Hongkong) |
| `default` | Sistemska izbira, ki je japonske oblike |

Dve stvari obdržita svoje oblike, ne glede na to, kaj nastavite: besedilo, ki ga spletna stran ali dokument označi s svojim jezikom, in celotno namizje, dokler je njegov jezik eden od teh treh.

Za terminal, ki prikazuje kitajščino, uporabite Maple Mono CN. Znake Han riše sama, vsakega natančno dve celici široko, v istem slogu kot svoje latinske črke in ikone. Omarchy, nameščen v poenostavljeni kitajščini, se začne z njo, kasnejša zamenjava jezika pa pisave ne spremeni.

Maple Mono CN znake Han vedno riše v oblikah celinske Kitajske. Kjer koli je torej vaša neproporcionalna pisava, je neproporcionalno besedilo Han videti po njeno, in tega ne spremeni niti zgornja nastavitev oblik niti jezikovna oznaka same strani. Ti dosežeta samo druge pisave.
