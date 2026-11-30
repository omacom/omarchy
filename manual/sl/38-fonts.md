# Pisave

Omarchy privzeto uporablja JetBrainsMono Nerd Font kot terminalsko in sistemsko pisavo, razen pri namestitvi za celinsko Kitajsko (regija `cn`), ki se začne z Maple Mono CN (glejte spodaj).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

To lahko spremenite v meniju _Videz > Pisava_ v meniju Omarchy (`Super + Space`). To povsod nastavi pisavo s fiksno širino: terminal, vrstico in vse drugo, kar jo zahteva.

Druge priljubljene programerske pisave lahko namestite prek _Namesti > Slog > Pisava_ v meniju Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka in Maple Mono CN so le klik stran, v svojih različicah Nerd Font, da glifi v vrstici in terminalu še naprej delujejo. Namestitev ene od njih na to pisavo preklopi tudi celoten sistem, nazaj pa lahko kadar koli preklopite v meniju _Videz > Pisava_.

## Kitajščina, japonščina in korejščina

Kitajščina, japonščina in korejščina imajo številne znake skupne, nekatere pa rišejo različno, zato je lahko isti znak za enega bralca videti pravilen, za drugega pa tuj. Če v meniju _Nastavitev > Regija > Jezik_ izberete enega od teh jezikov ali njegovo metodo vnosa, se nastavijo ustrezne oblike. Če jih želite izbrati sami, v terminalu zaženite `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tajvan) ali `hk` (Hongkong); `omarchy font cjk default` se vrne na sistemsko izbiro, ki so japonske oblike. Besedilo, ki ga spletna stran ali dokument označi s svojim jezikom, in celotno namizje, dokler je v enem od teh jezikov, obdrži oblike tega jezika.

Za terminal, ki prikazuje kitajščino, Maple Mono CN znake Han riše sama, vsakega natančno dve celici širokega, v istem slogu kot svoje latinske črke in ikone. Namestitev za celinsko Kitajsko se začne z njo. Ker Han riše sama, v oblikah celinske Kitajske, zgornja nastavitev oblik in jezik, s katerim stran ali dokument označi svoje besedilo, dosežeta samo nadomestne pisave: povsod, kjer je Maple Mono pisava s fiksno širino, je Han v besedilu s fiksno širino narisan po njeno.
