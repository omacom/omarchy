# Pisave

Omarchy uporablja eno enoširinsko pisavo za vse: terminal, zgornjo vrstico in vse drugo, kar tako pisavo zahteva. Privzeto je to JetBrainsMono Nerd Font, razen pri namestitvi v poenostavljeni kitajščini, ki se začne z Maple Mono CN (glej spodaj).

![Neovim, ki prikazuje kodo Ruby v pisavi JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Spremenite jo pod _Videz > Pisava_ v meniju Omarchy (`Super + Space`).

Druge priljubljene programerske pisave namestite prek _Videz > Pisava > Namesti_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka in Maple Mono CN so oddaljene le en klik. Na voljo so v različicah Nerd Font, ki dodajo glife ikon, na katere se zanašata zgornja vrstica in terminal. Namestitev ene od njih nanjo preklopi tudi celoten sistem, nazaj pa lahko kadar koli preklopite pod _Videz > Pisava_.

## Kitajščina, japonščina in korejščina

Kitajščina, japonščina in korejščina si delijo številne znake, vendar nekatere rišejo različno, zato je isti znak enemu bralcu videti pravilen, drugemu pa tuj. Če pod _Nastavitev > Regija > Jezik_ izberete enega od teh jezikov ali njegov način vnosa, se ustrezne oblike nastavijo namesto vas.

Če jih želite izbrati sami, v terminalu zaženite `omarchy font cjk` z enim od teh argumentov:

| Argument | Oblike |
| --- | --- |
| `jp` | Japonske |
| `kr` | Korejske |
| `sc` | Poenostavljena kitajščina |
| `tc` | Tradicionalna kitajščina (Tajvan) |
| `hk` | Tradicionalna kitajščina (Hongkong) |
| `default` | Sistemska izbira, ki je japonske oblike |

Dve stvari obdržita lastne oblike, ne glede na vašo nastavitev: besedilo, ki ga spletna stran ali dokument označi z lastnim jezikom, in celotno namizje, dokler je njegov jezik eden od teh treh.

Za terminal, ki prikazuje kitajščino, uporabite Maple Mono CN. Znake Han riše sama, vsakega natančno dve celici širokega, v istem slogu kot svoje latinske črke in ikone. Omarchy, nameščen v poenostavljeni kitajščini, se začne z njo, poznejša zamenjava jezika pa pisave ne spremeni.

Maple Mono CN znake Han vedno riše v oblikah celinske Kitajske. Kjer koli je torej vaša enoširinska pisava, je enoširinsko besedilo Han videti po njeno in tega ne spremeni niti zgornja nastavitev oblik niti jezikovna oznaka same strani. Ti vplivata samo na druge pisave.
