# Gaming

Omarchy nije samo za _pRoDuKtIvNoSt_, nego i za zabavu, a što je zabavnije od gaminga? Omarchy dolazi s cijelim paketom opcija za gaming — Steam i RetroArch za izvorno i retro igranje, Epic Games Launcher, Battle.net, Lutris i Heroic za trgovine izvan Steama, Moonlight za streaming s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za cloud, plus vječni Minecraft.

Zahvaljujući nevjerojatnom radu Valvea na [sloju za kompatibilnost Proton](https://en.wikipedia.org/wiki/Proton_(software)), sada na Linuxu možete igrati desetke tisuća modernih igara. Oh, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo pokreće Arch!

Svi programi za instalaciju gaminga nalaze se pod _Install > Gaming_ u Omarchy izborniku (`Super + Space`). Ako neki od njih ikada poželite poništiti, upotrijebite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic nude se samo na x86 računalima.

Dok je igra u fokusu, pokazivač miša makne se s puta: sakrije se nakon nekoliko sekundi mirovanja i vrati se kad pomaknete miš. Zgodno kad igrate s kontrolerom.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) odabirom _Install > Gaming > Steam_ iz Omarchy izbornika (`Super + Space`).

Nakon što ga instalirate, Steam ćete moći pokrenuti sa `Super + Space`.

Napomena: Steamu može trebati 10-20 sekundi da se pokrene i neće dati nikakvu vizualnu povratnu informaciju da se učitava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) odabirom _Install > Gaming > Epic Games_ iz Omarchy izbornika (`Super + Space`).

### Fortnite

Fortnite na Omarchyju radi u Epicovoj Linux beti, na Intel i AMD PC-jima s postavljenim Secure Bootom:

1. Postavite [Secure Boot](48-security.md#secure-boot).
2. Instalirajte Epic Games Launcher, prijavite se i instalirajte Fortnite.
3. Pokrenite Fortnite i slijedite sve upite za Easy Anti-Cheat.

Turniri još nisu dostupni u Linux beti. Pogledajte [FAQ o Epicovoj Linux beti](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) odabirom _Install > Gaming > RetroArch_ iz Omarchy izbornika (`Super + Space`). Dolazi s punim skupom jezgri libretro, pa su pokriveni svi klasični sustavi.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim shaderom CRT Royale za savršen retro izgled. Njegov je izbornik pixel-art zalazak sunca nad neonskom mrežom, nacrtan u bojama vaše trenutačne teme, s omotom igre pokraj svake igre nakon što skenirate svoje ROM-ove. Promijenite temu i izbornik će je slijediti pri sljedećem pokretanju RetroArcha.

Za početak:

1. Stavite svoje BIOS datoteke u `~/Games/bios`, a svoje ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch sa `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igranje.

Omiljenoj igri možete dati i vlastiti unos u pokretaču aplikacija pomoću _Install > Gaming > RetroArch Game Launcher_, koji vam omogućuje da odaberete jezgru i ROM i uskočite ravno u igru iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalirajte web-aplikaciju Xbox Cloud Gaming odabirom _Install > Gaming > Xbox Cloud Gaming_ iz Omarchy izbornika (`Super + Space`). To je "samo" web-aplikacija za tu uslugu, ali se brzo pokreće i odlično radi u 1080p.

Gdje je usluga dostupna, Fortnite se besplatno streama s Microsoft računom, a planovi Game Pass s igranjem u cloudu otvaraju ostatak kataloga.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalirajte uslugu za gaming u cloudu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) odabirom _Install > Gaming > NVIDIA GeForce NOW_ iz Omarchy izbornika (`Super + Space`). Još jedan odličan način za igranje naslova koji nisu izvorno dostupni na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalirajte Minecraft odabirom _Install > Gaming > Minecraft_ iz Omarchy izbornika (`Super + Space`).

Kao i kod Steama, imajte na umu da nakon prijave ili pokretanja može potrajati dok se ne pojavi sljedeći zaslon i da tijekom čekanja nećete dobiti nikakvu povratnu informaciju.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontroleri

Xbox kontroleri jednostavno rade. Priključite jedan USB kabelom ili ga uparite putem Bluetootha (`Super + Ctrl + B`).

Ako bežični kontroler nakon uparivanja nastavi treperiti, pokrenite _Install > Gaming > Xbox Controllers_ iz Omarchy izbornika (`Super + Space`) ako je tamo, zatim zaboravite kontroler i ponovno ga uparite. I druge Bluetooth uređaje možda ćete morati ponovno upariti.

Ako ste instalirali drugi kernel ili ste Omarchyjev kernel zadržali od ažuriranja, _Install > Gaming > Xbox Controllers_ dodaje Bluetooth podršku za korištenje s isključenim Secure Bootom. Da biste se prebacili na potpisani upravljački program, vratite se samo na Omarchyjev kernel, pustite ga da se ažurira, zatim pokrenite `omarchy install gaming xbox-controllers`.

## Alati za gaming

Instalirajte MangoHud, Gamescope i GameMode odjednom odabirom _Install > Gaming > Gaming Tools_ iz Omarchy izbornika (`Super + Space`). Koristite ih iz opcija pokretanja igre u Steamu ili drugom pokretaču: `MANGOHUD=1 %command%` prikazuje preklapanje s FPS-om i vremenima kadrova, `gamemoderun %command%` daje igri prioritet CPU-a, a `gamescope -f -- %command%` pokreće je u vlastitom mikrokompozitoru. Nakon instalacije odjavite se i ponovno prijavite kako bi GameMode mogao primijeniti svoja povećanja prioriteta.

## Moonlight (streamanje igara s PC-ja)

Instalirajte [Moonlight klijent](https://github.com/moonlight-stream/moonlight-qt) odabirom _Install > Gaming > Moonlight_ iz Omarchy izbornika (`Super + Space`) i možete streamati igre s Windows PC-ja na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su oba stroja povezana žično, stream se doima kao lokalan. Postavite izvornu rezoluciju, 120Hz i maksimalnu brzinu prijenosa i možete igrati igre samo za Windows poput Valoranta ili Call of Dutyja sa svoje Omarchy radne površine.

Omarchy stroj možete pretvoriti i u domaćina pokretanjem `omarchy install service sunshine`, čime se instalira Sunshine i otvaraju portovi za Moonlight streaming za vaš LAN i Tailscale.

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) odabirom _Install > Gaming > Battle.net_ iz Omarchy izbornika (`Super + Space`). Time dobivate naslove poput Diabla, Starcrafta i World of Warcrafta kao samostalnu instalaciju koja radi pod GE-Protonom — bez potrebe za Steamom, Lutrisom ili Heroicom.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) odabirom _Install > Gaming > Lutris_ iz Omarchy izbornika (`Super + Space`). Lutris je način za igranje Windows igara iz trgovina poput EA i Ubisoft Connect koje nemaju vlastiti program za instalaciju gore.

Instalacija je pomalo nespretna i povremeno izgleda kao da se ništa ne događa — samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) odabirom _Install > Gaming > Heroic Launcher_ iz Omarchy izbornika (`Super + Space`). Heroic je pokretač otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokretati i vašu biblioteku Epic Games.

Kao i Lutris, i on se tijekom instaliranja igara može doimati sporim i nespretnim. Dajte mu vremena.
