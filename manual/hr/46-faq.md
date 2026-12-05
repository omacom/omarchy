# Česta pitanja

### Kako se prebacujem između rasporeda tipkovnice?

Odaberite rasporede koje želite pod _Postavljanje > Keyboard > Keyboard Inputs_ u izborniku Omarchy, zatim pritisnite `Super + I` za kruženje kroz njih, a `Super + Shift + I` za povratak. Traka prikazuje vaš trenutni raspored kad ih imate više od jednog, a možete i kliknuti na nju za prebacivanje. Više pogledajte u [Tipkovnica, miš, trackpad](34-keyboard-mouse-trackpad.md).

### Kako mogu promijeniti format sata na 12-satni?

Kliknite desnom tipkom na sat na traci za kruženje kroz uobičajene formate, uključujući i one 12-satne. Format možete postaviti i izravno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Prikazat će se nedjelja 10:55 AM.

### Kako mogu promijeniti vremensku zonu?

Pokrenite _Postavljanje > Regija > Vremenska zona_ u izborniku Omarchy i odaberite s popisa. Ako je vremenska zona točna, ali je sam sat odlutao, _Ažuriranje > Vrijeme_ ponovno pokreće sinkronizaciju vremena umjesto vas.

### Kako mogu promijeniti DNS, podijeliti Wi-Fi ili provjeriti brzinu veze?

Sve se to nalazi u [umrežavanju](35-networking.md).

### Kako mogu provjeriti koliko je brz moj disk?

_Pokretanje > Test brzine > Test brzine diska_ mjeri brzinu čitanja i pisanja na vašem disku uživo, ili `omarchy disk speedtest` iz terminala.

### Kako mogu dodati pisač?

Ispis je postavljen i radi odmah po instalaciji, a svaki pisač dodajete sami iz _Postavke ispisa_ u pokretaču aplikacija (`Super + Alt + Space`).

Odaberite _Dodaj_ i pričekajte trenutak da potraži: pisač priključen putem USB-a i većina mrežnih pisača pronađu se umjesto vas. Ako vaš nije na popisu, odaberite _Mrežni pisač > Internet Printing Protocol (ipp)_ i unesite njegovu adresu — zaslon samog pisača ili njegova web-stranica reći će vam koja je to adresa, obično nešto poput `192.168.1.50` s redom `ipp/print`. _Dalje_ zatim nudi upravljački program, pri čemu moderni pisač najbolje radi na profilu _IPP Everywhere_ bez upravljačkog programa, a stariji želi vlastiti upravljački program modela.

Kliknite pisač desnom tipkom i odaberite _Postavi kao zadano_ kako biste odabrali onaj kojem vaše aplikacije prvo pristupaju, a _Svojstva_ za postavljanje veličine papira, obostranog ispisa i kvalitete.

Automatsko otkrivanje, pri kojem se pisači na mreži pojavljuju bez dodavanja, privremeno je isključeno dok se prerađuje, zbog čega je prvi korak gore na vama, a ne automatski. Ispis u PDF datoteku radi uopće bez ikakvog pisača.

### Kako mogu promijeniti gdje se spremaju snimke zaslona ili snimanja zaslona?

Spremljene snimke zaslona prema zadanim postavkama idu u `~/Pictures/Screenshots`. Za korištenje drugog direktorija dodajte ovo u datoteku pod `~/.config/uwsm/env.d/` (poput `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Isto možete učiniti i za snimanja zaslona korištenjem `OMARCHY_SCREENRECORD_DIR`.

Omasnap automatski stvara svoj direktorij za snimke zaslona. Direktorij za snimanje zaslona stvorite sami, zatim ponovno pokrenite Omarchy kako bi bilo koja promjena okruženja stupila na snagu.

### Kako mogu natjerati zvučnike + web-kameru da rade na mom Apple Studio Display?

Pomislili biste da bi sve trebalo raditi samo priključivanjem USB C, ali nažalost to nije slučaj. Rješenje za koje sam utvrdio da pouzdano radi jest korištenje [WJESOG DisplayPort + USB-A => USB-C kabela](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada zvučnici i web-kamera rade bez greške.

Ne zaboravite da u Omarchy imate ugrađenu kontrolu svjetline za Apple zaslone (i Studio i XDR) pomoću uobičajenih tipki za svjetlinu na tipkovnici.

### Kako se mogu riješiti svog tog dodatnog softvera?

Ako ne želite programe poput Obsidian ili LibreOffice ili bilo što drugo predinstalirano, možete ih vrlo jednostavno ukloniti.

Pokrenite _Uklanjanje > Paket_ kako biste vidjeli svaki instalirani paket. Zatim tipkom tab možete odabrati svaki paket koji želite ukloniti, a tipkom return započeti uklanjanje svega što ste odabrali.

A iz izbornika Omarchy možete koristiti _Uklanjanje > Web aplikacija_ za uklanjanje svih predinstaliranih web aplikacija koje ne želite.

Ili pokrenite _Uklanjanje > Predinstalirano_ kako biste jednim potezom počistili sve predinstalirane dodatke — web aplikacije, TUIs i opcionalne aplikacije. Prečaci koji su ih pokretali nestaju zajedno s njima, pa vam ostaje čist list tipkovnih prečaca koji možete popuniti vlastitima u `~/.config/hypr/bindings.lua`.

---

Za pogreške i pokvarene dijelove pogledajte [odjeljak Rješavanje problema](45-troubleshooting.md).
