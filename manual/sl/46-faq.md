# Pogosta vprašanja

### Kako preklapljam med postavitvami tipkovnice?

Izberite želene postavitve pod _Nastavitve > Tipkovnica > Vnosi tipkovnice_ v meniju Omarchy, nato pritisnite `Super + I` za kroženje med njimi in `Super + Shift + I` za vrnitev nazaj. Vrstica prikaže vašo trenutno postavitev, ko jih imate več kot eno, nanjo pa lahko tudi kliknete za preklop. Za več informacij glejte [Tipkovnica, miška, sledilna ploščica](34-keyboard-mouse-trackpad.md).

### Kako spremenim obliko zapisa ure na 12-urno?

Z desno tipko kliknite uro v vrstici za kroženje med pogostimi oblikami zapisa, vključno z 12-urnimi. Obliko zapisa lahko nastavite tudi neposredno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

To bo prikazalo nedelja 10:55 AM.

### Kako spremenim svoj časovni pas?

Zaženite _Nastavitve > Regija > Časovni pas_ v meniju Omarchy in izberite s seznama. Če je časovni pas pravilen, a je ura sama zamaknjena, _Posodobitev > Čas_ za vas znova zažene sinhronizacijo časa.

### Kako spremenim svoj DNS, delim svoj Wi-Fi ali preverim hitrost povezave?

Vse to najdete v [omrežju](35-networking.md).

### Kako preverim, kako hiter je moj disk?

_Sprožilec > Preizkus hitrosti > Preizkus hitrosti diska_ meri trenutno hitrost branja in pisanja na vašem pogonu, ali `omarchy disk speedtest` iz terminala.

### Kako dodam tiskalnik?

Tiskanje je nastavljeno in teče takoj po namestitvi, vsak tiskalnik pa dodate sami iz _Nastavitve tiskanja_ v zaganjalniku aplikacij (`Super + Alt + Space`).

Izberite _Dodaj_ in mu dajte trenutek za iskanje: tiskalnik, priključen prek USB, in večino omrežnih tiskalnikov najde namesto vas. Če vašega ni na seznamu, izberite _Omrežni tiskalnik > Internet Printing Protocol (ipp)_ in vnesite njegov naslov — zaslon samega tiskalnika ali njegova spletna stran vam bo povedala, kaj je to, običajno nekaj takega kot `192.168.1.50` s čakalno vrsto `ipp/print`. _Naprej_ nato ponudi gonilnik, pri čemer sodoben tiskalnik najbolje deluje na profilu brez gonilnika _IPP Everywhere_, starejši pa želi gonilnik lastnega modela.

Z desno tipko kliknite tiskalnik in izberite _Nastavi kot privzeto_, da izberete, katerega vaše aplikacije najprej dosežejo, ter _Lastnosti_ za nastavitev velikosti papirja, dvostranskega tiskanja in kakovosti.

Samodejno odkrivanje, pri katerem se tiskalniki v omrežju pojavijo brez dodajanja, je začasno izklopljeno, medtem ko ga preurejajo, zato je prvi korak zgoraj vaš in ne samodejen. Tiskanje v datoteko PDF deluje brez kakršnega koli tiskalnika.

### Kako spremenim, kam se shranjujejo posnetki zaslona ali posnetki snemanja zaslona?

Shranjeni posnetki zaslona privzeto gredo v `~/Pictures/Screenshots`. Za uporabo drugega imenika dodajte to v datoteko pod `~/.config/uwsm/env.d/` (na primer `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Enako lahko storite za posnetke snemanja zaslona z uporabo `OMARCHY_SCREENRECORD_DIR`.

Omasnap samodejno ustvari svoj imenik za posnetke zaslona. Imenik za snemanje zaslona ustvarite sami, nato znova zaženite Omarchy, da bo katera koli od sprememb okolja začela veljati.

### Kako poskrbim, da zvočnika + spletna kamera delujejo na mojem Apple Studio Display?

Mislili bi, da bi moralo vse delovati že ob priključitvi prek USB C, a žal ni tako. Rešitev, za katero sem ugotovil, da zanesljivo deluje, je uporaba [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Potem zvočnika in spletna kamera delujeta kot po maslu.

Ne pozabite, da imate v Omarchy vgrajen nadzor svetlosti za zaslona Apple (tako Studio kot XDR) z običajnima gumboma za svetlost na tipkovnici.

### Kako se znebim vse dodatne programske opreme?

Če ne želite programov, kot so Obsidian ali LibreOffice ali katera koli druga prednameščena zadeva, jo lahko zelo enostavno odstranite.

Zaženite _Odstrani > Paket_, da vidite vsak nameščen paket. Nato lahko s tipko tab izberete kateri koli paket, ki ga želite odstraniti, in s tipko return začnete odstranjevati vse, kar ste izbrali.

Z _Odstrani > Spletna aplikacija_ iz menija Omarchy lahko odstranite tudi katero koli prednameščeno spletno aplikacijo, ki je ne želite.

Ali zaženite _Odstrani > Prednameščeno_, da naenkrat pometete vse prednameščene dodatke — spletne aplikacije, aplikacije TUI in izbirne aplikacije. Bližnjice, ki so jih zagnale, izginejo z njimi, tako da vam ostane čist list vezav, ki jih lahko zapolnite s svojimi v `~/.config/hypr/bindings.lua`.

---

Za napake in pokvarjene dele glejte [razdelek Odpravljanje težav](45-troubleshooting.md).
