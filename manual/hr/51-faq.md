# Česta pitanja

Kratki odgovori na pitanja koja ljudi postavljaju u prvim tjednima, s poveznicom na poglavlje koje donosi cijelu priču. Ako nešto ne radi, a ne samo da vam nije jasno, pogledajte [Rješavanje problema](50-troubleshooting.md).

## Prvi dan

### Kako mogu otvoriti izbornik ili pokrenuti aplikaciju?

Pritisnite `Super + Space`. Time se otvara izbornik Omarchy, koji služi i kao pokretač aplikacija: počnite upisivati naziv aplikacije i pritisnite `Enter`. `Super + Alt + Space` prikazuje sve aplikacije u mreži. Pogledajte [prozore i radne prostore](08-navigation.md).

### Kako mogu zatvoriti prozor?

`Super + W`. Pogledajte [prozore i radne prostore](08-navigation.md) za premještanje, promjenu veličine i ostalo.

### Kako mogu vidjeti sve tipkovničke prečace?

`Super + K` prikazuje sve glavne prečace na zaslonu. Cijeli popis potražite u poglavlju [tipkovnički prečaci](10-hotkeys.md).

### Kako mogu instalirati aplikaciju?

Odaberite _Instaliraj > Paket_ u izborniku Omarchy i upišite njezin naziv. Ako je ondje nema, pokušajte s _Instaliraj > AUR_. Pogledajte [instaliranje i uklanjanje softvera](17-other-packages.md).

### Kako se mogu riješiti svog dodatnog softvera?

Ako ne želite programe poput Obsidian ili LibreOffice ni bilo koji drugi unaprijed instalirani softver, vrlo ga lako možete ukloniti:

- **Jedan po jedan paket:** pokrenite _Ukloni > Paket_ da biste vidjeli svaki instalirani paket. Odaberite svaki koji želite ukloniti pomoću tipke `Tab`, a zatim sve odabrano uklonite tipkom `Return`.
- **Web aplikacije:** koristite _Ukloni > Web aplikacija_ da biste uklonili bilo koju unaprijed instaliranu web aplikaciju koju ne želite.
- **Sve odjednom:** pokrenite _Ukloni > Unaprijed instalirano_ da biste jednim potezom počistili sve unaprijed instalirane dodatke (web aplikacije, TUI-je i opcionalne aplikacije). Tipkovnički prečaci koji su ih pokretali nestaju zajedno s njima, pa vam ostaje čist popis veza koje možete ispuniti vlastitima pod _Postavke > Tipkovnica > Tipkovničke veze_.

### Kako mogu poništiti ažuriranje koje je pošlo po zlu?

Ponovno se pokrenite u snimku koju je Omarchy napravio prije ažuriranja. Pogledajte [snimke sustava](48-system-snapshots.md).

### Kako mogu promijeniti lozinku?

_Ažuriraj > Lozinka_ u izborniku Omarchy mijenja vašu lozinku za prijavu i lozinku diska zajedno. Pogledajte [sigurnost](49-security.md#changing-your-passwords).

### Kako mogu pokretati Omarchy uz Windows?

Pogledajte [dvostruko pokretanje uz Windows](04-dual-boot-install.md). Ako umjesto toga želite pokretati Windows unutar Omarchy, pogledajte [Windows VM](24-windows-vm.md).

## Tipkovnica, sat i regija

### Kako mogu prebacivati između rasporeda tipkovnice?

Odaberite željene rasporede pod _Postavke > Tipkovnica > Rasporedi_ u izborniku Omarchy, zatim pritisnite `Super + I` za kruženje kroz njih, a `Super + Shift + I` za povratak. Gornja traka prikazuje vaš trenutni raspored kad ih imate više od jednog, a možete ga i kliknuti za prebacivanje. Pogledajte [Tipkovnica, miš, trackpad](35-keyboard-mouse-trackpad.md).

### Kako mogu promijeniti format sata na 12-satni?

Desnom tipkom miša kliknite sat na gornjoj traci za kruženje kroz uobičajene formate, uključujući 12-satne. Format možete postaviti i izravno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Time će se prikazati nedjelja 10:55 AM.

### Kako mogu promijeniti vremensku zonu?

Pokrenite _Postavke > Regija > Vremenska zona_ u izborniku Omarchy i odaberite s popisa. Kad putujete, Omarchy primjećuje da je lokalno vrijeme drukčije i nudi prebacivanje. Ako je vremenska zona točna, ali je sam sat odlutao, _Ažuriraj > Vrijeme_ ponovno pokreće sinkronizaciju vremena za vas.

## Mreža i diskovi

### Kako mogu promijeniti DNS, podijeliti Wi-Fi ili provjeriti brzinu veze?

DNS se nalazi pod _Postavke > Mreža > DNS_, _Postavke > Mreža > QR Code_ prikazuje kod koji telefon može skenirati za spajanje na vaš Wi-Fi, a _Pokreni > Test brzine > Mreža_ mjeri vašu vezu. Pogledajte [umrežavanje](36-networking.md).

### Kako mogu provjeriti koliko je brz moj disk?

_Pokreni > Test brzine > Disk_ mjeri brzinu čitanja i pisanja na vašem disku u stvarnom vremenu, ili upotrijebite `omarchy disk speedtest` iz terminala.

## Pisači i zasloni

### Kako mogu dodati pisač?

Ispis je postavljen i radi odmah po instalaciji, ali pisači na mreži ne pojavljuju se sami od sebe, pa svaki dodajete ručno:

1. Otvorite _Postavke ispisa_ iz mreže aplikacija (`Super + Alt + Space`).
2. Odaberite _Dodaj_ i pričekajte trenutak da potraži. Pisač priključen putem USB-a i većina mrežnih pisača pronaći će se automatski.
3. Ako vašeg nema na popisu, odaberite _Mrežni pisač > Internet Printing Protocol (ipp)_ i unesite njegovu adresu. Zaslon samog pisača ili njegova web-stranica reći će vam koja je to adresa, obično nešto poput `192.168.1.50` s redom čekanja `ipp/print`.
4. Odaberite _Naprijed_ i odaberite upravljački program. Moderan pisač najbolje radi na profilu _IPP Everywhere_ bez upravljačkog programa, a stariji želi vlastiti upravljački program modela.

Desnom tipkom miša kliknite pisač i odaberite _Postavi kao zadano_ da biste odabrali koji će vaše aplikacije prvo koristiti, a _Svojstva_ za postavljanje veličine papira, obostranog ispisa i kvalitete.

Ispis u PDF datoteku radi i bez ikakvog pisača.

### Kako mogu natjerati zvučnike + web-kameru na Apple Studio Display da rade?

Pomislili biste da bi sve trebalo raditi samo priključivanjem USB-C, ali nažalost nije tako. Rješenje za koje sam utvrdio da pouzdano radi jest korištenje [WJESOG DisplayPort + USB-A => USB-C kabela](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada zvučnici i web-kamera rade kao podmazani.

Kontrola svjetline za Apple zaslone (i Studio i XDR) ugrađena je i nalazi se na uobičajenim tipkama za svjetlinu na tipkovnici. Pogledajte [monitore](34-monitors.md#apple-displays).

## Datoteke

### Kako mogu promijeniti mjesto spremanja snimki zaslona ili snimanja zaslona?

Spremljene snimke zaslona prema zadanim postavkama idu u `~/Pictures/Screenshots`. Za korištenje drugog direktorija dodajte ovo u datoteku pod `~/.config/uwsm/env.d/` (poput `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Isto možete učiniti za snimanja zaslona koristeći `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat za snimke zaslona, automatski stvara svoj direktorij za snimke zaslona. Direktorij za snimanja zaslona stvorite sami, zatim ponovno pokrenite Omarchy da bi bilo koja promjena stupila na snagu.
