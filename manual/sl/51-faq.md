# Pogosta vprašanja

Kratki odgovori na vprašanja, ki jih ljudje zastavljajo v prvih tednih, s povezavo do poglavja, v katerem je celotna zgodba. Če je nekaj pokvarjeno, ne pa neznano, glejte [Odpravljanje težav](50-troubleshooting.md).

## Prvi dan

### Kako odprem meni ali zaženem aplikacijo?

Pritisnite `Super + Space`. To odpre meni Omarchy, ki je tudi zaganjalnik aplikacij: začnite vnašati ime aplikacije in pritisnite `Enter`. `Super + Alt + Space` prikaže vse aplikacije kot mrežo. Glejte [okna in delovni prostori](08-navigation.md).

### Kako zaprem okno?

`Super + W`. Glejte [okna in delovni prostori](08-navigation.md) za premikanje, spreminjanje velikosti in ostalo.

### Kako si ogledam vse bližnjice na tipkovnici?

`Super + K` prikaže vse glavne na zaslonu. Glejte [bližnjice na tipkovnici](10-hotkeys.md) za celoten pregled.

### Kako namestim aplikacijo?

Izberite _Namesti > Paket_ v meniju Omarchy in vnesite njeno ime. Če je tam ni, poskusite _Namesti > AUR_. Glejte [nameščanje in odstranjevanje programske opreme](17-other-packages.md).

### Kako se znebim vse dodatne programske opreme?

Če ne želite programov, kot sta Obsidian ali LibreOffice, ali katere koli druge vnaprej nameščene stvari, jo lahko zelo enostavno odstranite:

- **En paket naenkrat:** zaženite _Odstrani > Paket_, da si ogledate vsak nameščeni paket. Z `Tab` izberite katerega koli, ki ga želite odstraniti, nato z `Return` odstranite vse, kar ste izbrali.
- **Spletne aplikacije:** uporabite _Odstrani > Spletna aplikacija_, da odstranite katero koli vnaprej nameščeno spletno aplikacijo, ki je ne želite.
- **Vse naenkrat:** zaženite _Odstrani > Vnaprej nameščeno_, da v enem zamahu pometete vse vnaprej nameščene dodatke (spletne aplikacije, TUI-je in izbirne aplikacije). Bližnjice na tipkovnici, ki so jih zagnale, izginejo z njimi, tako da vam ostane čist list vezav, ki ga lahko zapolnite s svojimi pod _Nastavitve > Tipkovnica > Vezave tipk_.

### Kako razveljavim posodobitev, ki je šla narobe?

Znova zaženite sistem v posnetek, ki ga je Omarchy naredil pred posodobitvijo. Glejte [posnetki sistema](48-system-snapshots.md).

### Kako spremenim svoje geslo?

_Posodobi > Geslo_ v meniju Omarchy skupaj spremeni vaše geslo za prijavo in geslo za disk. Glejte [varnost](49-security.md#changing-your-passwords).

### Kako zaženem Omarchy poleg Windows?

Glejte [dvojni zagon z Windows](04-dual-boot-install.md). Če želite Windows namesto tega zagnati znotraj Omarchyja, glejte [Windows VM](24-windows-vm.md).

## Tipkovnica, ura in regija

### Kako preklapljam med postavitvami tipkovnice?

Izberite postavitve, ki jih želite, pod _Nastavitve > Tipkovnica > Postavitve_ v meniju Omarchy, nato pritisnite `Super + I` za kroženje med njimi in `Super + Shift + I` za nazaj. Zgornja vrstica prikazuje vašo trenutno postavitev, ko jih imate več kot eno, nanjo pa lahko tudi kliknete za preklop. Glejte [Tipkovnica, miška, sledilna ploščica](35-keyboard-mouse-trackpad.md).

### Kako spremenim format ure na 12-urni?

Z desno tipko miške kliknite uro v zgornji vrstici, da krožite med običajnimi formati, vključno z 12-urnimi. Format lahko nastavite tudi neposredno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

To bo prikazalo nedelja 10:55 AM.

### Kako spremenim svoj časovni pas?

Zaženite _Nastavitve > Regija > Časovni pas_ v meniju Omarchy in izberite s seznama. Če je časovni pas pravilen, a je ura sama zamaknjena, _Posodobi > Čas_ znova zažene sinhronizacijo časa za vas.

## Omrežje in diski

### Kako spremenim svoj DNS, delim svoj Wi-Fi ali preverim hitrost svoje povezave?

DNS je pod _Nastavitve > Omrežje > DNS_, _Nastavitve > Omrežje > Koda QR_ prikaže kodo, ki jo lahko telefon skenira, da se pridruži vašemu Wi-Fi-ju, _Sproži > Preizkus hitrosti > Omrežje_ pa izmeri vašo povezavo. Glejte [omrežje](36-networking.md).

### Kako preverim, kako hiter je moj disk?

_Sproži > Preizkus hitrosti > Disk_ izmeri hitrost branja in pisanja v živo na vašem pogonu ali `omarchy disk speedtest` iz terminala.

## Tiskalniki in zasloni

### Kako dodam tiskalnik?

Tiskanje je nastavljeno in deluje takoj po namestitvi, vendar se tiskalniki v omrežju ne pojavijo sami od sebe, zato vsakega dodate sami:

1. Odprite _Nastavitve tiskanja_ iz mreže aplikacij (`Super + Alt + Space`).
2. Izberite _Dodaj_ in mu dajte trenutek za iskanje. Tiskalnik, priključen prek USB-ja, in večina omrežnih tiskalnikov bo najdenih namesto vas.
3. Če vašega ni na seznamu, izberite _Omrežni tiskalnik > Internet Printing Protocol (ipp)_ in vnesite njegov naslov. Zaslon tiskalnika ali njegova spletna stran vam bo povedala, kaj to je, običajno nekaj takega kot `192.168.1.50` s čakalno vrsto `ipp/print`.
4. Izberite _Naprej_ in izberite gonilnik. Sodobni tiskalnik najbolje deluje na profilu _IPP Everywhere_ brez gonilnika, starejši pa želi lastni gonilnik modela.

Z desno tipko miške kliknite tiskalnik in izberite _Nastavi kot privzeto_, da izberete, po katerem bodo vaše aplikacije najprej segle, ter _Lastnosti_, da nastavite velikost papirja, dvostransko tiskanje in kakovost.

Tiskanje v datoteko PDF deluje brez kakršnega koli tiskalnika.

### Kako dosežem, da zvočniki + spletna kamera delujejo na mojem Apple Studio Displayju?

Pomislili bi, da bi moralo vse delovati že samo s priklopom USB-C, a žal ni tako. Rešitev, za katero sem ugotovil, da deluje zanesljivo, je uporaba [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tedaj zvočniki in spletna kamera delujejo kot po maslu.

Nadzor svetlosti za zaslone Apple (tako Studio kot XDR) je vgrajen, na običajnih tipkah za svetlost na tipkovnici. Glejte [monitorji](34-monitors.md#apple-displays).

## Datoteke

### Kako spremenim, kam se shranjujejo posnetki zaslona ali snemanja zaslona?

Shranjeni posnetki zaslona privzeto gredo v `~/Pictures/Screenshots`. Za uporabo drugega imenika dodajte to v datoteko pod `~/.config/uwsm/env.d/` (na primer `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Enako lahko naredite za snemanja zaslona z uporabo `OMARCHY_SCREENRECORD_DIR`.

Omasnap, orodje za posnetke zaslona, samodejno ustvari svoj imenik za posnetke zaslona. Imenik za snemanje zaslona ustvarite sami, nato znova zaženite Omarchy, da katera koli od sprememb začne veljati.
