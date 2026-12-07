# Igranje

Omarchy nije samo za _pRoDUcTiVItY_, nego je i za zabavu, a što je zabavnije od igranja? Zahvaljujući nevjerojatnom radu Valvea na [sloju kompatibilnosti Proton](https://en.wikipedia.org/wiki/Proton_(software)), koji omogućuje pokretanje Windows igara na Linuxu, sada ovdje postoji desetke tisuća modernih igara koje se mogu igrati. Oh, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo radi na Archu!

Svaki instalacijski program za igre nalazi se pod _Install > Gaming_ u Omarchy izborniku (`Super + Space`), a _Remove > Gaming_ poništava bilo koji od njih. Kad se instalira, svaki pokrećete upisivanjem njegova imena ondje, kao i svaku drugu aplikaciju.

| Instalacijski program | Čemu služi | Računala |
| --- | --- | --- |
| [Steam](#steam) | Vaša Steam biblioteka, s Windows igrama koje se pokreću kroz Proton | Sva |
| [Epic Games](#epic-games) | Epic Games Launcher, uključujući Fortnite | samo x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | samo x86 |
| [Lutris](#lutris-windows-games) | Windows igre iz trgovina kao što su EA i Ubisoft Connect | samo x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming i vaša Epic biblioteka | samo x86 |
| [RetroArch](#retroarch) | Emulacija klasičnih sustava | Sva |
| [Minecraft](#minecraft) | Minecraft | samo x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming u oblaku od Microsofta | Sva |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming u oblaku od NVIDIA-e | samo x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming s vašeg vlastitog računala za igranje | Sva |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope i GameMode | Sva |
| [Xbox Controllers](#xbox-controllers) | Popravak za bežične kontrolere koji se neće upariti | Sva |

Dok igra ima fokus, pokazivač miša se sklanja s puta: sakrije se nakon nekoliko sekundi mirovanja i vrati se kad pomaknete miš. Korisno kad igrate s kontrolerom.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) pomoću _Install > Gaming > Steam_.

Napomena: Steam se može pokretati 10-20 sekundi i neće pružiti nikakvu vizualnu povratnu informaciju da se učitava.

![Trgovina Steam koja radi na Omarchyju](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) pomoću _Install > Gaming > Epic Games_.

### Fortnite

Fortnite radi na Omarchyju u Epicovoj Linux beti, na Intel i AMD računalima s postavljenim Secure Bootom:

1. Postavite [Secure Boot](49-security.md#secure-boot).
2. Instalirajte Epic Games Launcher, prijavite se i instalirajte Fortnite.
3. Pokrenite Fortnite i slijedite eventualne upite za Easy Anti-Cheat.

Turniri još nisu dostupni u Linux beti. Pogledajte [Epicova česta pitanja o Linux beti](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) pomoću _Install > Gaming > Battle.net_. To vam daje naslove kao što su Diablo, Starcraft i World of Warcraft kao samostalnu instalaciju koja radi pod GE-Protonom (verzijom Protona koju je izradila zajednica), pa Steam, Lutris ili Heroic nisu potrebni.

![StarCraft koji radi kroz Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) pomoću _Install > Gaming > Lutris_. Lutris je način za igranje Windows igara iz trgovina kao što su EA i Ubisoft Connect koje ovdje nemaju vlastiti instalacijski program.

Instalacija je pomalo klimava i ponekad izgleda kao da se ništa ne događa. Samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) pomoću _Install > Gaming > Heroic Launcher_. Heroic je pokretač otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokretati i vašu Epic Games biblioteku.

Kao i Lutris, može se činiti sporim i klimavim tijekom instaliranja igara. Dajte mu vremena.

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) pomoću _Install > Gaming > RetroArch_. Dolazi s punim skupom jezgri libretro (samim emulatorima), pa su pokriveni svi klasični sustavi.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim shaderom CRT Royale za savršen retro izgled. Njegov je izbornik piksel-art zalazak sunca iznad neonske mreže, nacrtan u bojama vaše trenutačne teme, s omotom igre pokraj svake igre nakon što skenirate svoje ROM-ove. Promijenite temu i izbornik će je slijediti sljedeći put kad pokrenete RetroArch.

Za početak:

1. Stavite svoje BIOS datoteke u `~/Games/bios`, a svoje ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch pritiskom na `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igranje.

Svojoj omiljenoj igri možete dati i vlastiti unos u Omarchy izborniku pomoću _Install > Gaming > RetroArch Game Launcher_, što vam omogućuje da odaberete jezgru i ROM i izravno uskočite u igru iz `Super + Space`.

![Arkadna igra koja radi u RetroArchu s CRT filtrom](images/gaming-retroarch.webp)

## Minecraft

Instalirajte Minecraft pomoću _Install > Gaming > Minecraft_.

Kao i Steam, može proći neko vrijeme nakon prijave ili pokretanja dok se ne pojavi sljedeći zaslon i nećete dobiti nikakvu povratnu informaciju dok čekate.

![Pokretač za Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instalirajte web-aplikaciju Xbox Cloud Gaming pomoću _Install > Gaming > Xbox Cloud Gaming_. To je „samo” web-aplikacija za uslugu, ali se brzo pokreće i odlično radi u 1080p.

Gdje je usluga dostupna, Fortnite se besplatno streama s Microsoft računom, a planovi Game Pass sa streamingom u oblaku otvaraju ostatak kataloga.

![Biblioteka Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instalirajte uslugu za igranje u oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) pomoću _Install > Gaming > NVIDIA GeForce NOW_. Još jedan sjajan način za igranje naslova koji nisu izvorno dostupni na Linuxu.

![Biblioteka igara NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streaming igara s računala)

Instalirajte [Moonlight klijent](https://github.com/moonlight-stream/moonlight-qt) pomoću _Install > Gaming > Moonlight_ i možete streamati igre s Windows računala na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su oba računala povezana žično, stream se čini kao lokalni. Postavite izvornu rezoluciju, 120Hz i maksimalni bitrate i možete igrati igre samo za Windows kao što su Valorant ili Call of Duty sa svoje Omarchy radne površine.

Omarchy računalo možete pretvoriti i u host pokretanjem `omarchy install service sunshine`, što instalira Sunshine i otvara portove za Moonlight streaming za vaš LAN i Tailscale.

## Gaming Tools

Instalirajte MangoHud, Gamescope i GameMode odjednom pomoću _Install > Gaming > Gaming Tools_. Koristite ih iz opcija pokretanja igre u Steamu ili drugom pokretaču:

| Opcija pokretanja | Što radi |
| --- | --- |
| `MANGOHUD=1 %command%` | Prikazuje preklapanje s FPS-om i vremenima kadrova |
| `gamemoderun %command%` | Daje igri CPU prioritet |
| `gamescope -f -- %command%` | Pokreće igru preko cijelog zaslona u vlastitom malom kompozitoru, izoliranom od radne površine |

Odjavite se i ponovno prijavite nakon instalacije kako bi GameMode mogao primijeniti svoja povećanja prioriteta.

## Prijenosna računala s dva GPU-a

Neka prijenosna računala za igranje, kao što je ASUS ROG Zephyrus G14, imaju i integrirani GPU koji štedi energiju i namjenski GPU za igre. Na njima Omarchy izbornik ima prekidač pod _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ koristi samo integrirani GPU i drži namjenski isključenim. To je onaj za trajanje baterije.
- _Switch to dGPU_ vraća se u hibridni način rada, u kojem je namjenski GPU dostupan za igre.

Prikazuje se samo onaj u kojem trenutačno niste. Odabir traži potvrdu, a zatim se računalo ponovno pokreće, jer promjena stupa na snagu tek pri svježem pokretanju. Prvi put instalira i alat `supergfxctl` koji obavlja prebacivanje.

Iz terminala `omarchy device gpu hybrid` radi isto. Na računalu s jednim GPU-om taj unos uopće nije u izborniku.

## Xbox Controllers

Xbox kontroleri jednostavno rade. Priključite jedan USB kabelom ili ga uparite putem Bluetootha (`Super + Ctrl + B`).

Ako bežični kontroler nastavi treperiti nakon uparivanja, pokrenite _Install > Gaming > Xbox Controllers_ ako je ondje, zatim zaboravite kontroler i ponovno ga uparite. I druge Bluetooth uređaje možda će trebati ponovno upariti.

Ako ste instalirali drugi kernel ili ste Omarchyjev kernel zadržali od ažuriranja, _Install > Gaming > Xbox Controllers_ dodaje Bluetooth podršku koja radi samo s isključenim [Secure Bootom](49-security.md#secure-boot). Za prebacivanje na potpisani upravljački program vratite se samo na Omarchyjev kernel, pustite ga da se ažurira, zatim pokrenite `omarchy install gaming xbox-controllers`.
