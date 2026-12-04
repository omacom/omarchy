# Igranje

Omarchy nije samo za _pRoDUcTiVItY_, tu je i za zabavu, a što je zabavnije od igranja? Omarchy dolazi s cijelim paketom opcija za igranje — Steam i RetroArch za izvorno i retro igranje, Epic Games Launcher, Battle.net, Lutris i Heroic za trgovine izvan Steama, Moonlight za streaming s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za cloud, plus vječni Minecraft.

Zahvaljujući nevjerojatnom radu tvrtke Valve na [sloju za kompatibilnost Proton](https://en.wikipedia.org/wiki/Proton_(software)), na Linuxu sada postoji više desetaka tisuća modernih igara koje se mogu igrati. Oh, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo pokreće Arch!

Svi instalacijski programi za igre nalaze se pod _Install > Gaming_ u izborniku Omarchy (`Super + Space`). Ako neki od njih ikada poželite poništiti, upotrijebite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic dostupni su samo na x86 računalima.

Dok je igra u fokusu, pokazivač miša makne se s puta: sakrije se nakon nekoliko sekundi mirovanja i vrati se kada pomaknete miš. Praktično kada igrate s kontrolerom.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) odabirom _Install > Gaming > Steam_ u izborniku Omarchy (`Super + Space`).

Nakon što ga instalirate, Steam ćete moći pokrenuti kombinacijom `Super + Space`.

Napominjemo da pokretanje Steama može potrajati 10-20 sekundi i da neće dati nikakvu vizualnu povratnu informaciju da se učitava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) odabirom _Install > Gaming > Epic Games_ u izborniku Omarchy (`Super + Space`).

### Fortnite

Fortnite radi na Omarchyju u Epicovoj Linux beti, na Intel i AMD PC-jima s postavljenim Secure Bootom:

1. Postavite [Secure Boot](48-security.md#secure-boot).
2. Instalirajte Epic Games Launcher, prijavite se i instalirajte Fortnite.
3. Pokrenite Fortnite i slijedite sve upute za Easy Anti-Cheat.

Turniri još nisu dostupni u Linux beti. Pogledajte [Epicova česta pitanja o Linux beti](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) odabirom _Install > Gaming > RetroArch_ u izborniku Omarchy (`Super + Space`). Dolazi s potpunim skupom libretro jezgri, tako da su pokriveni svi klasični sustavi.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim shaderom CRT Royale za savršen retro izgled. Njegov je izbornik zalazak sunca u pixel-art stilu iznad neonske mreže, nacrtan u bojama vaše trenutne teme, s naslovnicama pored svake igre nakon što skenirate svoje ROM-ove. Promijenite temu i izbornik će je slijediti pri sljedećem pokretanju RetroArcha.

Za početak:

1. Ubacite svoje BIOS datoteke u `~/Games/bios`, a ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch kombinacijom `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igranje.

Omiljenoj igri možete dati i vlastiti unos u pokretaču aplikacija uz _Install > Gaming > RetroArch Game Launcher_, koji vam omogućuje odabir jezgre i ROM-a te izravan ulazak u igru kombinacijom `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalirajte web aplikaciju Xbox Cloud Gaming odabirom _Install > Gaming > Xbox Cloud Gaming_ u izborniku Omarchy (`Super + Space`). To je "samo" web aplikacija za uslugu, ali se brzo pokreće i odlično radi u 1080p.

Tamo gdje je usluga dostupna, Fortnite se streama besplatno uz Microsoftov račun, a paketi Game Pass s igranjem u cloudu otvaraju ostatak kataloga.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalirajte uslugu za igranje u cloudu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) odabirom _Install > Gaming > NVIDIA GeForce NOW_ u izborniku Omarchy (`Super + Space`). Još jedan sjajan način za igranje naslova koji nisu izvorno dostupni na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalirajte Minecraft odabirom _Install > Gaming > Minecraft_ u izborniku Omarchy (`Super + Space`).

Kao i kod Steama, napominjemo da nakon prijave ili pokretanja može potrajati dok se sljedeći zaslon ne pojavi i da tijekom čekanja nećete dobiti nikakvu povratnu informaciju.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontroleri

Xbox kontroleri jednostavno rade. Priključite jedan USB kabelom ili ga uparite putem Bluetootha (`Super + Ctrl + B`).

Ako bežični kontroler nastavi treperiti nakon uparivanja, pokrenite _Install > Gaming > Xbox Controllers_ u izborniku Omarchy (`Super + Space`), ako je tamo, zatim zaboravite kontroler i ponovno ga uparite. I druge Bluetooth uređaje možda ćete morati ponovno upariti.

Ako ste instalirali drugi kernel ili ste Omarchyjev kernel zadržali od ažuriranja, _Install > Gaming > Xbox Controllers_ dodaje podršku za Bluetooth za upotrebu s isključenim Secure Bootom. Za prelazak na potpisani upravljački program vratite se samo na Omarchyjev kernel, pustite ga da se ažurira, zatim pokrenite `omarchy install gaming xbox-controllers`.

## Moonlight (streaming igara s PC-ja)

Instalirajte [klijent Moonlight](https://github.com/moonlight-stream/moonlight-qt) odabirom _Install > Gaming > Moonlight_ u izborniku Omarchy (`Super + Space`) i možete streamati igre s Windows PC-ja na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su oba računala spojena žicom, stream se doima kao da je lokalan. Postavite izvornu razlučivost, 120Hz i maksimalnu brzinu prijenosa i s Omarchy radne površine možete igrati igre samo za Windows poput Valorant ili Call of Duty.

Omarchy računalo možete pretvoriti i u host pokretanjem `omarchy install service sunshine`, čime se instalira Sunshine i otvaraju portovi za Moonlight streaming za vaš LAN i Tailscale.

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) odabirom _Install > Gaming > Battle.net_ u izborniku Omarchy (`Super + Space`). Tako dobivate naslove poput Diablo, Starcraft i World of Warcraft kao samostalnu instalaciju koja radi pod GE-Protonom — nije potreban Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) odabirom _Install > Gaming > Lutris_ u izborniku Omarchy (`Super + Space`). Lutris je način za igranje Windows igara iz trgovina poput EA i Ubisoft Connect koje nemaju vlastiti instalacijski program naveden iznad.

Instalacija je pomalo nespretna i ponekad izgleda kao da se ništa ne događa — samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) odabirom _Install > Gaming > Heroic Launcher_ u izborniku Omarchy (`Super + Space`). Heroic je pokretač otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokretati i vašu biblioteku Epic Games.

Kao i Lutris, može djelovati sporo i nespretno tijekom instaliranja igara. Dajte mu vremena.
