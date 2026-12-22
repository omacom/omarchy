# FAQ

Kratki odgovori na vprašanja, ki jih ljudje zastavljajo v prvih tednih, s povezavo do poglavja, v katerem je celotna zgodba. Če je nekaj pokvarjeno in ne neznano, glejte [Odpravljanje težav](50-troubleshooting.md).

## Prvi dan

### Kako odprem meni ali zaženem aplikacijo?

Pritisnite `Super + Space`. To odpre meni Omarchy, ki je tudi zaganjalnik aplikacij: začnite tipkati ime aplikacije in pritisnite `Enter`. `Super + Alt + Space` prikaže vse aplikacije v mreži. Glejte [okna in delovni prostori](08-navigation.md).

### Kako zaprem okno?

`Super + W`. Za premikanje, spreminjanje velikosti in vse ostalo glejte [okna in delovni prostori](08-navigation.md).

### Kako vidim vse bližnjice na tipkovnici?

`Super + K` prikaže vse glavne na zaslonu. Za celoten pregled glejte [bližnjice na tipkovnici](10-hotkeys.md).

### Kako namestim aplikacijo?

V meniju Omarchy izberite _Namesti > Paket_ in vnesite njeno ime. Če je tam ni, poskusite _Namesti > AUR_. Glejte [nameščanje in odstranjevanje programske opreme](17-other-packages.md).

### Kako se znebim vse dodatne programske opreme?

Če nočete programov, kot sta Obsidian ali LibreOffice, ali katere koli druge prednameščene stvari, jo lahko zelo enostavno odstranite:

- **En paket naenkrat:** zaženite _Odstrani > Paket_, da vidite vsak nameščeni paket. S `Tab` izberite vse, ki jih želite odstraniti, nato z `Return` odstranite vse izbrane.
- **Spletne aplikacije:** z _Odstrani > Spletna aplikacija_ odstranite vse prednameščene spletne aplikacije, ki jih nočete.
- **Vse naenkrat:** zaženite _Odstrani > Prednameščeno_, da v enem zamahu pometete vse prednameščene dodatke (spletne aplikacije, TUI-je in izbirne aplikacije). Bližnjice na tipkovnici, ki so jih zaganale, izginejo z njimi, tako da vam ostane čist list vezav, ki ga lahko zapolnite s svojimi pod _Nastavitve > Tipkovnica > Vezave tipk_.

### Kako razveljavim posodobitev, ki je šla narobe?

Znova zaženite sistem v posnetek, ki ga je Omarchy naredil pred posodobitvijo. Glejte [posnetki sistema](48-system-snapshots.md).

### Kako spremenim svoje geslo?

_Posodobi > Geslo_ v meniju Omarchy skupaj spremeni vaše prijavno geslo in geslo diska. Glejte [varnost](49-security.md#changing-your-passwords).

### Kako poganjam Omarchy poleg Windows?

Glejte [dvojni zagon z Windows](04-dual-boot-install.md). Če želite Windows namesto tega poganjati znotraj Omarchy, glejte [Windows VM](24-windows-vm.md).

## Tipkovnica, ura in regija

### Kako preklapljam med postavitvami tipkovnice?

V meniju Omarchy pod _Nastavitve > Tipkovnica > Vnosi s tipkovnico_ izberite želene postavitve, nato pritisnite `Super + I` za kroženje med njimi in `Super + Shift + I` za nazaj. Zgornja vrstica prikazuje vašo trenutno postavitev, ko jih imate več kot eno, preklopite pa lahko tudi s klikom nanjo. Glejte [Tipkovnica, miška, sledilna ploščica](35-keyboard-mouse-trackpad.md).

### Kako spremenim obliko ure na 12-urno?

Z desnim klikom na uro v zgornji vrstici krožite med običajnimi oblikami, vključno z 12-urnimi. Obliko lahko nastavite tudi neposredno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

To bo prikazalo nedelja 10:55 AM.

### Kako spremenim svoj časovni pas?

V meniju Omarchy zaženite _Nastavitve > Regija > Časovni pas_ in izberite s seznama. Če je časovni pas pravi, a je ura sama zašla, _Posodobi > Čas_ za vas znova zažene sinhronizacijo časa.

## Omrežje in diski

### Kako spremenim svoj DNS, delim svoj Wi-Fi ali preverim hitrost svoje povezave?

DNS je pod _Nastavitve > Omrežje > DNS_, _Nastavitve > Omrežje > Koda QR_ prikaže kodo, ki jo lahko telefon skenira, da se pridruži vašemu Wi-Fi, _Sproži > Test hitrosti > Test hitrosti omrežja_ pa izmeri vašo povezavo. Glejte [omrežje](36-networking.md).

### Kako preverim, kako hiter je moj disk?

_Sproži > Test hitrosti > Test hitrosti diska_ izmeri trenutno hitrost branja in pisanja na vašem pogonu ali `omarchy disk speedtest` iz terminala.

## Tiskalniki in zasloni

### Kako dodam tiskalnik?

Tiskanje je nastavljeno in deluje takoj po namestitvi, a tiskalniki v omrežju se ne pojavijo sami od sebe, zato vsakega dodate sami:

1. Iz mreže aplikacij (`Super + Alt + Space`) odprite _Nastavitve tiskanja_.
2. Izberite _Dodaj_ in mu dajte trenutek, da poišče. Tiskalnik, priklopljen prek USB, in večino omrežnih tiskalnikov najde namesto vas.
3. Če vašega ni na seznamu, izberite _Omrežni tiskalnik > Internet Printing Protocol (ipp)_ in vnesite njegov naslov. Zaslon tiskalnika ali njegova spletna stran vam bo povedala, kaj to je, običajno nekaj, kot je `192.168.1.50`, s čakalno vrsto `ipp/print`.
4. Izberite _Naprej_ in izberite gonilnik. Sodobni tiskalnik najbolje deluje s profilom _IPP Everywhere_ brez gonilnika, starejši pa želi gonilnik lastnega modela.

Z desnim klikom na tiskalnik in izbiro _Nastavi kot privzeto_ izberete, po katerem bodo aplikacije segle najprej, z _Lastnosti_ pa nastavite velikost papirja, obojestransko tiskanje in kakovost.

Tiskanje v datoteko PDF deluje povsem brez kakršnega koli tiskalnika.

### Kako spravim zvočnike + spletno kamero na mojem Apple Studio Display do delovanja?

Mislili bi si, da mora vse delovati že ob priklopu prek USB-C, a žal ni tako. Rešitev, ki sem jo našel za zanesljivo delovanje, je uporaba [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Nato zvočniki in spletna kamera delujejo kot po maslu.

Nadzor svetlosti za zaslone Apple (tako Studio kot XDR) je vgrajen, na običajnih tipkah za svetlost na tipkovnici. Glejte [monitorji](34-monitors.md#apple-displays).

## Datoteke

### Kako spremenim, kam se shranjujejo posnetki zaslona ali snemanja zaslona?

Shranjeni posnetki zaslona privzeto gredo v `~/Pictures/Screenshots`. Za uporabo drugega imenika dodajte to v datoteko pod `~/.config/uwsm/env.d/` (kot je `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Enako lahko storite za snemanja zaslona z uporabo `OMARCHY_SCREENRECORD_DIR`.

Omasnap, orodje za posnetke zaslona, samodejno ustvari svoj imenik za posnetke zaslona. Imenik za snemanje zaslona ustvarite sami, nato za uveljavitev katere koli spremembe znova zaženite Omarchy.
