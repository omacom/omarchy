# FAQ

Kratki odgovori na pitanja koja ljudi postavljaju u prvim tjednima, s poveznicom na poglavlje u kojem je cijela priča. Ako je nešto pokvareno, a ne nepoznato, pogledajte [Rješavanje problema](50-troubleshooting.md).

## Prvi dan

### Kako otvoriti izbornik ili pokrenuti aplikaciju?

Pritisnite `Super + Space`. Time se otvara izbornik Omarchy, koji je ujedno i pokretač aplikacija: počnite upisivati naziv aplikacije i pritisnite `Enter`. `Super + Alt + Space` prikazuje svaku aplikaciju kao mrežu. Pogledajte [prozori i radni prostori](08-navigation.md).

### Kako zatvoriti prozor?

`Super + W`. Pogledajte [prozori i radni prostori](08-navigation.md) za premještanje, promjenu veličine i ostalo.

### Kako vidjeti sve tipkovničke prečace?

`Super + K` prikazuje sve glavne na zaslonu. Pogledajte [tipkovnički prečaci](10-hotkeys.md) za potpuni pregled.

### Kako instalirati aplikaciju?

Odaberite _Instaliraj > Paket_ u izborniku Omarchy i upišite njezin naziv. Ako je nema ondje, pokušajte _Instaliraj > AUR_. Pogledajte [instaliranje i uklanjanje softvera](17-other-packages.md).

### Kako se riješiti svog dodatnog softvera?

Ako ne želite programe poput Obsidian ili LibreOffice ili bilo što drugo od predinstaliranih stvari, možete ih vrlo lako ukloniti:

- **Jedan po jedan paket:** pokrenite _Ukloni > Paket_ kako biste vidjeli svaki instalirani paket. Odaberite sve koje želite ukloniti tipkom `Tab`, zatim uklonite sve što ste odabrali tipkom `Return`.
- **Web aplikacije:** koristite _Ukloni > Web aplikacija_ kako biste uklonili bilo koju od predinstaliranih web aplikacija koje ne želite.
- **Sve odjednom:** pokrenite _Ukloni > Predinstalirano_ kako biste u jednom potezu uklonili sve predinstalirane dodatke (web aplikacije, TUI-je i neobavezne aplikacije). Tipkovnički prečaci koji su ih pokretali nestaju zajedno s njima, pa vam ostaje čista ploča prečaca koju možete ispuniti svojima pod _Postavke > Tipkovnica > Tipkovnički prečaci_.

### Kako poništiti ažuriranje koje je pošlo po zlu?

Ponovno se pokrenite u snimku koju je Omarchy napravio prije ažuriranja. Pogledajte [snimke sustava](48-system-snapshots.md).

### Kako promijeniti lozinku?

_Ažuriranje > Lozinka_ u izborniku Omarchy mijenja zajedno vašu lozinku za prijavu i lozinku diska. Pogledajte [sigurnost](49-security.md#changing-your-passwords).

### Kako pokrenuti Omarchy pored Windowsa?

Pogledajte [dvostruko pokretanje s Windowsom](04-dual-boot-install.md). Za pokretanje Windowsa unutar Omarchyja umjesto toga pogledajte [Windows VM](24-windows-vm.md).

## Tipkovnica, sat i regija

### Kako se prebacivati između rasporeda tipkovnice?

Odaberite rasporede koje želite pod _Postavke > Tipkovnica > Unosi tipkovnice_ u izborniku Omarchy, zatim pritisnite `Super + I` za kruženje kroz njih, a `Super + Shift + I` za povratak. Gornja traka prikazuje vaš trenutni raspored čim ih imate više od jednog, a možete ga i kliknuti za prebacivanje. Pogledajte [Tipkovnica, miš, dodirna pločica](35-keyboard-mouse-trackpad.md).

### Kako promijeniti format sata na 12-satni?

Desnom tipkom miša kliknite sat u gornjoj traci za kruženje kroz uobičajene formate, uključujući 12-satne. Format možete postaviti i izravno:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

To će prikazati nedjelja 10:55 AM.

### Kako promijeniti vremensku zonu?

Pokrenite _Postavke > Regija > Vremenska zona_ u izborniku Omarchy i odaberite s popisa. Ako je vremenska zona točna, ali je sam sat odlutao, _Ažuriranje > Vrijeme_ ponovno pokreće sinkronizaciju vremena za vas.

## Mreža i diskovi

### Kako promijeniti DNS, podijeliti Wi-Fi ili provjeriti brzinu veze?

DNS se nalazi pod _Postavke > Mreža > DNS_, _Postavke > Mreža > QR Code_ prikazuje kod koji telefon može skenirati za pridruživanje vašoj Wi-Fi mreži, a _Pokreni > Test brzine > Test brzine mreže_ mjeri vašu vezu. Pogledajte [umrežavanje](36-networking.md).

### Kako provjeriti koliko je brz moj disk?

_Pokreni > Test brzine > Test brzine diska_ mjeri trenutnu brzinu čitanja i pisanja na vašem pogonu, ili `omarchy disk speedtest` iz terminala.

## Pisači i zasloni

### Kako dodati pisač?

Ispis je postavljen i radi odmah po instalaciji, ali pisači na mreži ne pojavljuju se sami od sebe, pa svaki dodajete sami:

1. Otvorite _Postavke ispisa_ iz mreže aplikacija (`Super + Alt + Space`).
2. Odaberite _Dodaj_ i pričekajte trenutak da potraži. Pisač priključen putem USB-a i većina mrežnih pisača pronađu se za vas.
3. Ako vaš nije na popisu, odaberite _Mrežni pisač > Internet Printing Protocol (ipp)_ i unesite njegovu adresu. Zaslon samog pisača ili njegova web stranica reći će vam koja je to adresa, obično nešto poput `192.168.1.50` s redom čekanja `ipp/print`.
4. Odaberite _Naprijed_ i odaberite upravljački program. Moderan pisač najbolje radi na profilu _IPP Everywhere_ bez upravljačkog programa, a stariji želi vlastiti upravljački program svog modela.

Desnom tipkom miša kliknite pisač i odaberite _Postavi kao zadano_ kako biste odabrali kojem će se vaše aplikacije prvo obratiti, a _Svojstva_ za postavljanje veličine papira, obostranog ispisa i kvalitete.

Ispis u PDF datoteku radi bez ikakvog pisača.

### Kako natjerati zvučnike + web-kameru da rade na mom Apple Studio Displayu?

Pomislili biste da bi sve trebalo raditi samo priključivanjem USB-C-a, ali nažalost nije tako. Rješenje za koje sam utvrdio da pouzdano radi je korištenje [WJESOG DisplayPort + USB-A => USB-C kabela](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada zvučnici i web-kamera rade savršeno.

Kontrola svjetline za Apple zaslone (i Studio i XDR) ugrađena je, na uobičajenim tipkama tipkovnice za svjetlinu. Pogledajte [monitori](34-monitors.md#apple-displays).

## Datoteke

### Kako promijeniti gdje se spremaju snimke zaslona ili snimanja zaslona?

Spremljene snimke zaslona prema zadanim postavkama idu u `~/Pictures/Screenshots`. Za korištenje drugog direktorija dodajte ovo u datoteku pod `~/.config/uwsm/env.d/` (poput `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Isto možete učiniti i za snimanja zaslona koristeći `OMARCHY_SCREENRECORD_DIR`.

Omasnap, alat za snimke zaslona, automatski stvara svoj direktorij za snimke zaslona. Direktorij za snimanja zaslona stvorite sami, zatim ponovno pokrenite Omarchy kako bi bilo koja od promjena stupila na snagu.
