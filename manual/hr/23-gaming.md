# Igranje

Omarchy nije samo za _pRoDUcTiVItY_, nego i za zabavu, a što je zabavnije od igranja? Zahvaljujući nevjerojatnom radu tvrtke Valve na [sloju za kompatibilnost Proton](https://en.wikipedia.org/wiki/Proton_(software)), koji omogućuje pokretanje igara za Windows na Linuxu, ovdje sada postoji na desetke tisuća modernih igara koje se mogu igrati. Oh, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo pokreće Arch!

Svaki instalacijski program za igre nalazi se pod _Install > Gaming_ u izborniku Omarchy (`Super + Space`), a _Remove > Gaming_ poništava bilo koji od njih. Nakon instalacije svaki pokrećete upisivanjem njegova imena ondje, kao i svaku drugu aplikaciju.

| Instalacijski program | Čemu služi | Računala |
| --- | --- | --- |
| [Steam](#steam) | Vaša biblioteka Steam, s igrama za Windows koje rade putem Protona | Sve |
| [Epic Games](#epic-games) | Epic Games Launcher, uključujući Fortnite | samo x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | samo x86 |
| [Lutris](#lutris-windows-games) | Igre za Windows iz trgovina poput EA i Ubisoft Connect | samo x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming i vaša biblioteka Epic | samo x86 |
| [RetroArch](#retroarch) | Emulacija klasičnih sustava | Sve |
| [Minecraft](#minecraft) | Minecraft | samo x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Strimanje u oblaku od Microsofta | Sve |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Strimanje u oblaku od tvrtke NVIDIA | samo x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Strimanje s vlastitog računala za igre | Sve |
| [Xbox Controllers](#xbox-controllers) | Popravak za bežične kontrolere koji se neće upariti | Sve |

Dok je igra u fokusu, pokazivač miša sklanja se s puta: sakrije se nakon nekoliko sekundi mirovanja i vrati se kad pomaknete miš. Zgodno kad igrate s kontrolerom.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) pomoću _Install > Gaming > Steam_.

Imajte na umu da Steam-u može trebati 10-20 sekundi za pokretanje i da neće pružiti nikakvu vizualnu povratnu informaciju da se učitava.

![Trgovina Steam pokrenuta na Omarchyju](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) pomoću _Install > Gaming > Epic Games_.

### Fortnite

Fortnite radi na Omarchyju u Epicovoj beta verziji za Linux, na računalima s Intel i AMD procesorima uz postavljen Secure Boot:

1. Postavite [Secure Boot](49-security.md#secure-boot).
2. Instalirajte Epic Games Launcher, prijavite se i instalirajte Fortnite.
3. Pokrenite Fortnite i slijedite sve upite Easy Anti-Cheat.

Turniri još nisu dostupni u beta verziji za Linux. Pogledajte [Epicova česta pitanja o beta verziji za Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) pomoću _Install > Gaming > Battle.net_. Tako dobivate naslove poput Diablo, Starcraft i World of Warcraft kao samostalnu instalaciju koja radi pod GE-Proton (verzija Protona koju izrađuje zajednica), pa vam ne trebaju Steam, Lutris ni Heroic.

![StarCraft pokrenut putem Battle.net](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Instalirajte [Lutris](https://lutris.net/) pomoću _Install > Gaming > Lutris_. Lutris je način za igranje igara za Windows iz trgovina poput EA i Ubisoft Connect koje ovdje nemaju vlastiti instalacijski program.

Instalacija je pomalo nespretna i ponekad izgleda kao da se ništa ne događa. Samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) pomoću _Install > Gaming > Heroic Launcher_. Heroic je pokretač otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokretati i vašu biblioteku Epic Games.

Poput Lutrisa, može djelovati sporo i nespretno tijekom instaliranja igara. Dajte mu vremena.

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) pomoću _Install > Gaming > RetroArch_. Dolazi s kompletnim skupom jezgri libretro (samim emulatorima), pa su pokriveni svi klasični sustavi.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim shaderom CRT Royale za taj savršeni retro izgled. Njegov je izbornik piksel-art zalazak sunca iznad neonske mreže, nacrtan u bojama vaše trenutačne teme, s naslovnicama uz svaku igru nakon što skenirate svoje ROM-ove. Promijenite temu i izbornik će je slijediti sljedeći put kad pokrenete RetroArch.

Za početak:

1. Stavite svoje BIOS datoteke u `~/Games/bios`, a svoje ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch pritiskom na `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igranje.

Omiljenoj igri možete dati i vlastiti unos u izborniku Omarchy pomoću _Install > Gaming > RetroArch Game Launcher_, koji vam omogućuje da odaberete jezgru i ROM te uskočite izravno u igru iz `Super + Space`.

![Arkadna igra pokrenuta u RetroArch s CRT filtrom](images/gaming-retroarch.webp)

## Minecraft

Instalirajte Minecraft pomoću _Install > Gaming > Minecraft_.

Poput Steama, može potrajati dok se nakon prijave ili pokretanja ne pojavi sljedeći zaslon i nećete dobiti nikakvu povratnu informaciju dok čekate.

![Pokretač Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instalirajte web-aplikaciju Xbox Cloud Gaming pomoću _Install > Gaming > Xbox Cloud Gaming_. To je „samo” web-aplikacija za tu uslugu, ali se brzo pokreće i odlično radi u 1080p.

Gdje je usluga dostupna, Fortnite se besplatno strimuje uz Microsoft račun, a planovi Game Pass s igranjem u oblaku otvaraju ostatak kataloga.

![Biblioteka Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instalirajte uslugu za igranje u oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) pomoću _Install > Gaming > NVIDIA GeForce NOW_. Još jedan odličan način za igranje naslova koji nisu izvorno dostupni na Linuxu.

![Biblioteka igara NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (strimanje igara s računala)

Instalirajte [klijent Moonlight](https://github.com/moonlight-stream/moonlight-qt) pomoću _Install > Gaming > Moonlight_ i možete strimati igre s Windows računala na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su oba računala spojena žicom, strimanje djeluje kao da je lokalno. Postavite izvornu rezoluciju, 120Hz i maksimalnu brzinu prijenosa i možete igrati igre samo za Windows poput Valorant ili Call of Duty sa svoje radne površine Omarchy.

Računalo s Omarchyjem možete pretvoriti i u domaćina pokretanjem `omarchy install service sunshine`, što instalira Sunshine i otvara priključke za strimanje Moonlight za vaš LAN i Tailscale.

## Prijenosna računala s dva GPU-a

Neka prijenosna računala za igre, poput ASUS ROG Zephyrus G14, imaju i integrirani GPU koji štedi energiju i namjenski GPU za igre. Na njima izbornik Omarchy ima prekidač pod _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ koristi samo integrirani GPU, a namjenski drži isključenim. Taj je za trajanje baterije.
- _Switch to dGPU_ vraća na hibridni način rada, u kojem je namjenski GPU dostupan za igre.

Prikazuje se samo onaj način u kojem trenutačno niste. Odabir od vas traži potvrdu, a zatim se ponovno pokreće, jer promjena stupa na snagu tek pri svježem pokretanju. Prvi put instalira i alat `supergfxctl` koji obavlja prebacivanje.

Iz terminala, `omarchy device gpu hybrid` čini isto. Na računalu s jednim GPU-om taj unos uopće nije u izborniku.

## Xbox Controllers

Xbox kontroleri jednostavno rade. Priključite jedan USB kabelom ili ga uparite putem Bluetootha (`Super + Ctrl + B`).

Ako bežični kontroler nastavi treperiti nakon uparivanja, pokrenite _Install > Gaming > Xbox Controllers_ ako je ondje, zatim zaboravite kontroler i ponovno ga uparite. Možda ćete morati ponovno upariti i druge Bluetooth uređaje.

Ako ste instalirali drugu jezgru ili ste jezgru Omarchyja zadržali od ažuriranja, _Install > Gaming > Xbox Controllers_ dodaje podršku za Bluetooth koja radi samo kad je [Secure Boot](49-security.md#secure-boot) isključen. Da biste se prebacili na potpisani upravljački program, vratite se samo na jezgru Omarchyja, pustite je da se ažurira, a zatim pokrenite `omarchy install gaming xbox-controllers`.
