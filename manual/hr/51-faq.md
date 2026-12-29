# FAQ

Kratki odgovori na pitanja koja ljudi postavljaju u prvim tjednima, s poveznicom na poglavlje u kojem je cijela priča. Ako je nešto pokvareno, a ne nepoznato, pogledajte [Rješavanje problema](50-troubleshooting.md).

## Prvi dan

### Kako otvaram izbornik ili pokrećem aplikaciju?

Pritisnite `Super + Space`. Time se otvara izbornik Omarchy, koji je ujedno i pokretač aplikacija: počnite upisivati naziv aplikacije i pritisnite `Enter`. `Super + Alt + Space` prikazuje sve aplikacije kao mrežu. Pogledajte [prozori i radni prostori](08-navigation.md).

### Kako zatvaram prozor?

`Super + W`. U [prozori i radni prostori](08-navigation.md) pogledajte premještanje, mijenjanje veličine i ostalo.

### Kako mogu vidjeti sve tipkovničke prečace?

`Super + K` prikazuje sve glavne na zaslonu. Pogledajte [tipkovnički prečaci](10-hotkeys.md) za potpuni pregled.

### Kako instaliram aplikaciju?

Odaberite _Instaliraj > Paket_ u izborniku Omarchy i upišite njezin naziv. Ako je ondje nema, pokušajte _Instaliraj > AUR_. Pogledajte [instaliranje i uklanjanje softvera](17-other-packages.md).

### Kako se rješavam svog dodatnog softvera?

Ako ne želite programe poput Obsidian ili LibreOffice ili bilo koji drugi unaprijed instalirani sadržaj, možete ga vrlo jednostavno ukloniti:

- **Jedan paket odjednom:** pokrenite _Ukloni > Paket_ da biste vidjeli svaki instalirani paket. Odaberite bilo koji koji želite ukloniti pomoću `Tab`, zatim uklonite sve što ste odabrali pomoću `Return`.
- **Web-aplikacije:** upotrijebite _Ukloni > Web-aplikacija_ za uklanjanje bilo koje unaprijed instalirane web-aplikacije koju ne želite.
- **Sve odjednom:** pokrenite _Ukloni > Unaprijed instalirano_ da biste u jednom potezu uklonili sve unaprijed instalirane dodatke (web-aplikacije, TUI-je i opcionalne aplikacije). Tipkovnički prečaci koji su ih pokretali nestaju s njima, pa vam ostaje čista ploča prečaca koju možete popuniti svojima pod _Postavke > Tipkovnica > Tipkovnički prečaci_.

### Kako poništavam ažuriranje koje je pošlo po zlu?

Pokrenite sustav natrag u snimku koju je Omarchy napravio prije ažuriranja. Pogledajte [snimke sustava](48-system-snapshots.md).

### Kako mijenjam lozinku?

_Ažuriraj > Lozinka_ u izborniku Omarchy mijenja vašu lozinku za prijavu i lozinku diska zajedno. Pogledajte [sigurnost](49-security.md#changing-your-passwords).

### Kako pokrećem Omarchy uz Windows?

Pogledajte [dvostruko pokretanje s Windowsom](04-dual-boot-install.md). Da biste umjesto toga pokretali Windows unutar Omarchyja, pogledajte [Windows VM](24-windows-vm.md).

## Tipkovnica, sat i regija

### Kako se prebacujem između rasporeda tipkovnice?

Odaberite željene rasporede pod _Postavke > Tipkovnica > Rasporedi_ u izborniku Omarchy, zatim pritisnite `Super + I` za kruženje kroz njih, a `Super + Shift + I` za povratak unatrag. Gornja traka prikazuje vaš trenutačni raspored kad ih imate više od jednog, a možete i kliknuti na nju za prebacivanje. Pogledajte [Tipkovnica, miš, dodirna pločica](35-keyboard-mouse-trackpad.md).

### Kako mijenjam format sata na 12-satni?

Desnom tipkom miša kliknite sat na gornjoj traci za kruženje kroz uobičajene formate, uključujući 12-satne. Format možete postaviti i izravno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Time će se prikazivati Nedjelja 10:55 AM.

### Kako mijenjam vremensku zonu?

Pokrenite _Postavke > Regija > Vremenska zona_ u izborniku Omarchy i odaberite s popisa. Ako je vremenska zona točna, ali je sam sat odlutao, _Ažuriraj > Vrijeme_ ponovno pokreće sinkronizaciju vremena za vas.

## Mreža i diskovi

### Kako mijenjam DNS, dijelim Wi-Fi ili provjeravam brzinu veze?

DNS se nalazi pod _Postavke > Mreža > DNS_, _Postavke > Mreža > QR Code_ prikazuje kod koji telefon može skenirati za spajanje na vaš Wi-Fi, a _Pokreni > Test brzine > Mreža_ mjeri vašu vezu. Pogledajte [umrežavanje](36-networking.md).

### Kako provjeravam koliko je brz moj disk?

_Pokreni > Test brzine > Disk_ mjeri brzinu čitanja i pisanja uživo na vašem disku, ili `omarchy disk speedtest` iz terminala.

## Pisači i zasloni

### Kako dodajem pisač?

Ispis je postavljen i radi odmah po instalaciji, ali pisači na mreži ne pojavljuju se sami od sebe, pa svaki dodajete sami:

1. Otvorite _Postavke ispisa_ iz mreže aplikacija (`Super + Alt + Space`).
2. Odaberite _Dodaj_ i pričekajte trenutak da potraži. Pisač priključen putem USB-a i većina mrežnih pisača pronađu se za vas.
3. Ako vaš nije na popisu, odaberite _Mrežni pisač > Internet Printing Protocol (ipp)_ i unesite njegovu adresu. Zaslon samog pisača ili njegova web-stranica reći će vam koja je to adresa, obično nešto poput `192.168.1.50` s redom `ipp/print`.
4. Odaberite _Naprijed_ i odaberite upravljački program. Moderni pisač najbolje radi na profilu _IPP Everywhere_ bez upravljačkog programa, a stariji želi vlastiti upravljački program modela.

Desnom tipkom miša kliknite pisač i odaberite _Postavi kao zadano_ da biste odabrali kojem će se vaše aplikacije prvo obratiti te _Svojstva_ za postavljanje veličine papira, obostranog ispisa i kvalitete.

Ispis u PDF datoteku radi bez ikakvog pisača.

### Kako natjerati zvučnike + web-kameru da rade na mom Apple Studio Displayju?

Pomislili biste da bi sve trebalo raditi samo priključivanjem USB-C-a, ali nažalost to nije slučaj. Rješenje za koje sam utvrdio da pouzdano radi jest korištenje [kabela WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada zvučnici i web-kamera rade savršeno.

Kontrola svjetline za Appleove zaslone (i Studio i XDR) ugrađena je, na uobičajenim tipkama za svjetlinu tipkovnice. Pogledajte [monitori](34-monitors.md#apple-displays).

## Datoteke

### Kako mijenjam gdje se spremaju snimke zaslona ili snimanja zaslona?

Spremljene snimke zaslona prema zadanim postavkama idu u `~/Pictures/Screenshots`. Za korištenje drugog direktorija dodajte ovo u datoteku pod `~/.config/uwsm/env.d/` (poput `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Isto možete učiniti i za snimanja zaslona pomoću `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat za snimke zaslona, automatski stvara svoj direktorij za snimke zaslona. Direktorij za snimanja zaslona stvorite sami, zatim ponovno pokrenite Omarchy da bi bilo koja promjena stupila na snagu.
