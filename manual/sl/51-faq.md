# Pogosta vprašanja

Kratki odgovori na vprašanja, ki jih ljudje zastavljajo v prvih tednih, s povezavo do poglavja, ki vsebuje celotno zgodbo. Če je nekaj pokvarjeno in ne neznano, glej [Odpravljanje težav](50-troubleshooting.md).

## Prvi dan

### Kako odprem meni ali zaženem aplikacijo?

Pritisni `Super + Space`. To odpre meni Omarchy, ki je tudi zaganjalnik aplikacij: začni vnašati ime aplikacije in pritisni `Enter`. `Super + Alt + Space` prikaže vsako aplikacijo kot mrežo. Glej [okna in delovni prostori](08-navigation.md).

### Kako zaprem okno?

`Super + W`. Za premikanje, spreminjanje velikosti in ostalo glej [okna in delovni prostori](08-navigation.md).

### Kako vidim vse bližnjice na tipkovnici?

`Super + K` prikaže vse glavne na zaslonu. Za celoten pregled glej [bližnjice na tipkovnici](10-hotkeys.md).

### Kako namestim aplikacijo?

V meniju Omarchy izberi _Install > Package_ in vnesi njeno ime. Če je tam ni, poskusi _Install > AUR_. Glej [nameščanje in odstranjevanje programske opreme](17-other-packages.md).

### Kako se znebim vse dodatne programske opreme?

Če ne želiš programov, kot so Obsidian, LibreOffice ali katera koli druga vnaprej nameščena stvar, jo lahko zelo enostavno odstraniš:

- **En paket naenkrat:** zaženi _Remove > Package_, da vidiš vsak nameščeni paket. S `Tab` izberi vse, ki jih želiš odstraniti, nato z `Return` odstrani vse, kar si izbral.
- **Spletne aplikacije:** uporabi _Remove > Web App_, da odstraniš vse vnaprej nameščene spletne aplikacije, ki jih ne želiš.
- **Vse naenkrat:** zaženi _Remove > Preinstalls_, da v enem zamahu odstraniš vse vnaprej nameščene dodatke (spletne aplikacije, TUI-je in izbirne aplikacije). Bližnjice na tipkovnici, ki so jih zagnale, izginejo skupaj z njimi, tako da ti ostane čista tabla vezav, ki jo lahko zapolniš s svojimi pod _Setup > Keyboard > Keybindings_.

### Kako razveljavim posodobitev, ki je šla narobe?

Znova zaženi sistem v posnetek, ki ga je Omarchy naredil pred posodobitvijo. Glej [posnetki sistema](48-system-snapshots.md).

### Kako spremenim geslo?

_Update > Password_ v meniju Omarchy skupaj spremeni tvoje prijavno geslo in geslo diska. Glej [varnost](49-security.md#changing-your-passwords).

### Kako zaženem Omarchy poleg sistema Windows?

Glej [dvojni zagon z Windows](04-dual-boot-install.md). Če želiš Windows namesto tega zagnati znotraj Omarchy, glej [Windows VM](24-windows-vm.md).

## Tipkovnica, ura in regija

### Kako preklapljam med postavitvami tipkovnice?

Želene postavitve izberi pod _Setup > Keyboard > Layouts_ v meniju Omarchy, nato pritisni `Super + I` za kroženje med njimi in `Super + Shift + I` za nazaj. Zgornja vrstica pokaže tvojo trenutno postavitev, ko jih imaš več kot eno, nanjo pa lahko klikneš tudi za preklop. Glej [Tipkovnica, miška, sledilna ploščica](35-keyboard-mouse-trackpad.md).

### Kako spremenim obliko ure v 12-urno?

Z desno tipko klikni uro v zgornji vrstici, da krožiš med običajnimi oblikami, vključno z 12-urnimi. Obliko lahko nastaviš tudi neposredno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

To bo prikazalo nedelja 10:55 AM.

### Kako spremenim časovni pas?

Zaženi _Setup > Region > Timezone_ v meniju Omarchy in izberi s seznama. Ko potuješ, Omarchy opazi, da je lokalni čas drugačen, in ponudi preklop. Če je časovni pas pravilen, a se je ura sama odmaknila, _Update > Time_ namesto tebe znova zažene sinhronizacijo časa.

## Omrežje in diski

### Kako spremenim DNS, delim Wi-Fi ali preverim hitrost povezave?

DNS je pod _Setup > Network > DNS_, _Setup > Network > QR Code_ prikaže kodo, ki jo lahko telefon skenira, da se pridruži tvojemu Wi-Fi, _Trigger > Speed Test > Network_ pa izmeri tvojo povezavo. Glej [omrežje](36-networking.md).

### Kako preverim, kako hiter je moj disk?

_Trigger > Speed Test > Disk_ izmeri trenutno hitrost branja in pisanja na tvojem disku, ali `omarchy disk speedtest` iz terminala.

## Tiskalniki in zasloni

### Kako dodam tiskalnik?

Tiskanje je nastavljeno in deluje takoj, ampak tiskalniki v omrežju se ne prikažejo sami od sebe, zato vsakega dodaš sam:

1. Odpri _Print Settings_ iz mreže aplikacij (`Super + Alt + Space`).
2. Izberi _Add_ in mu daj trenutek za iskanje. Tiskalnik, priključen prek USB, in večino omrežnih tiskalnikov najde namesto tebe.
3. Če tvojega ni na seznamu, izberi _Network Printer > Internet Printing Protocol (ipp)_ in vnesi njegov naslov. Zaslon tiskalnika ali njegova spletna stran ti bo povedala, kaj to je, običajno nekaj, kot je `192.168.1.50`, s čakalno vrsto `ipp/print`.
4. Izberi _Forward_ in izberi gonilnik. Sodobni tiskalnik najbolje deluje s profilom _IPP Everywhere_, ki ne potrebuje gonilnika, starejši pa želi gonilnik lastnega modela.

Z desno tipko klikni tiskalnik in izberi _Set as Default_, da izbereš, katerega bodo tvoje aplikacije dosegle najprej, in _Properties_, da nastaviš velikost papirja, dvostransko tiskanje in kakovost.

Tiskanje v datoteko PDF deluje povsem brez tiskalnika.

### Kako poskrbim, da zvočniki in spletna kamera delujejo na mojem Apple Studio Display?

Mislil bi si, da bi moralo vse delovati že samo s priklopom USB-C, ampak žal ni tako. Rešitev, za katero sem ugotovil, da zanesljivo deluje, je uporaba [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Potem zvočniki in spletna kamera delujejo kot po maslu.

Nadzor svetlosti za zaslone Apple (tako Studio kot XDR) je vgrajen na običajnih tipkah za svetlost na tipkovnici. Glej [monitorji](34-monitors.md#apple-displays).

## Datoteke

### Kako spremenim, kam se shranjujejo posnetki zaslona ali snemanja zaslona?

Shranjeni posnetki zaslona gredo privzeto v `~/Pictures/Screenshots`. Za uporabo drugega imenika dodaj to v datoteko pod `~/.config/uwsm/env.d/` (na primer `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Enako lahko narediš za snemanje zaslona z uporabo `OMARCHY_SCREENRECORD_DIR`.

Omasnap, orodje za posnetke zaslona, samodejno ustvari svoj imenik za posnetke zaslona. Imenik za snemanje zaslona ustvari sam, nato znova zaženi Omarchy, da sprememba začne veljati.
