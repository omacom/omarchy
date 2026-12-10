# Blagovna znamka

Ohranjevalnik zaslona in zaslon O programu oba prikazujeta logotip Omarchy, izrisan z besedilnimi znaki. Zamenjate ga lahko z logotipom svojega podjetja, lastno umetnino ali nekaj besedami. Oboje spremenite pod _Videz > Blagovna znamka_ v meniju Omarchy (`Super + Space`).

### Ohranjevalnik zaslona

Logotip ohranjevalnika zaslona spremenite pod _Videz > Blagovna znamka > Ohranjevalnik zaslona_. Gre za logotip ASCII, zato lahko besedilo uredite neposredno, lahko pa mu podate tudi sliko png ali svg in Omarchy jo pretvori v ASCII. Izgleda precej kul.

![Ohranjevalnik zaslona, ki animira logotip Omarchy z besedilnimi znaki](images/branding-screensaver.webp)

V tem meniju so trije vnosi:

- **Uredi besedilo** odpre `~/.config/omarchy/branding/screensaver.txt` v vašem urejevalniku. Vtipkajte ali prilepite, kar koli želite: umetnino ASCII, svoje ime, grdo besedo. Shranite in zaprite, ohranjevalnik zaslona pa se takoj zažene, da si ga lahko ogledate.
- **Nastavi iz slike** odpre izbirnik datotek za png ali svg, jo pretvori v ASCII in vam pokaže rezultat. Logotipi z jasno silhueto delujejo veliko bolje kot fotografije.
- **Obnovi privzeto** vrne logotip Omarchy nazaj.

### Zaslon O programu

Iste tri možnosti so pod _Videz > Blagovna znamka > O programu_ za zaslon _O programu_, ki ga dobite iz menija Omarchy, in delujejo enako. Datoteka je `~/.config/omarchy/branding/about.txt`, okno O programu pa se po vsaki spremembi prikaže. Umetnina za zaslon O programu se pretvori v manjšo velikost kot umetnina za ohranjevalnik zaslona, saj se mora prilegati v okno, ne pa zapolniti celotnega zaslona.

Medtem ko je okno odprto, vsakih nekaj sekund čez umetnino potuje pas svetle bele svetlobe. Dobi jo tudi vaša umetnina, če je vsak znak v njej širok en stolpec, kar velja za vse, kar ustvari _Nastavi iz slike_. Umetnina, sestavljena iz emodžijev ali znakov dvojne širine, ostane pri miru, prav tako zaslon, če obdržite lastno konfiguracijo fastfetch. To je namerno, ni napaka.

![Zaslon O programu z logotipom Omarchy ob podrobnostih o strojni in programski opremi](images/branding-about.webp)

### Pretvarjanje slik po svoje

Obe možnosti _Nastavi iz slike_ pravzaprav le kličeta `omarchy transcode ascii`, ki ga lahko zaženete neposredno, če želite nadzor nad pretvorbo:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Sprejme `--width` in `--height` v stolpcih in vrsticah terminala, `--mode` z vrednostjo `braille` (privzeta in veliko bolj fina) ali `block`, odstotek `--threshold` za odločanje, kateri piksli štejejo za del logotipa, in `--invert` za primere, ko je vaš logotip svetel na temnem ozadju. Če pretvorba izpade kot packa, je prag običajno gumb, ki ga je treba zavrteti.

### Besede namesto logotipa

`omarchy ascii` izriše besedilo v Delta Corps Priest 1, pisavi FIGlet, v kateri je izrisan tudi sam napis Omarchy, tako da lahko ohranjevalnik zaslona nekaj pove, namesto da pokaže sliko:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Besedilo sprejme kot argumente, kadar jih ni, pa ga prebere iz cevi. Pisava ima le črke in presledke, brez številk in ločil, zato je vse drugo izpuščeno, ukaz pa vam pove, katere znake je izpustil.
