# Igranje

Omarchy nije samo za _pRoDUkTiVnOsT_, već je i za zabavu, a što je zabavnije od igranja? Omarchy dolazi s cijelim paketom opcija za igranje — Steam i RetroArch za izvorno i retro igranje, Epic Games Launcher, Battle.net, Lutris i Heroic za trgovine izvan Steama, Moonlight za streaming s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje u oblaku, plus bezvremenski Minecraft.

Zahvaljujući nevjerojatnom radu tvrtke Valve na [sloju kompatibilnosti Proton](https://en.wikipedia.org/wiki/Proton_(software)), sada na Linuxu postoje deseci tisuća modernih igara koje se mogu igrati. A, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo pokreće Arch!

Svi instalacijski programi za igre nalaze se pod _Install > Gaming_ u izborniku Omarchy (`Super + Space`). Ako ikada želite poništiti neku instalaciju, upotrijebite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic nude se samo na x86 računalima.

Dok je igra u fokusu, pokazivač miša sklanja se s puta: sakrije se nakon nekoliko sekundi mirovanja i vrati se kada pomaknete miš. Korisno kada igrate s kontrolerom.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) odabirom _Install > Gaming > Steam_ iz izbornika Omarchy (`Super + Space`).

Nakon što ga instalirate, Steam ćete moći pokrenuti pomoću `Super + Space`.

Imajte na umu da pokretanje Steama može potrajati 10-20 sekundi i da neće prikazati nikakvu vizualnu povratnu informaciju da se učitava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) odabirom _Install > Gaming > Epic Games_ iz izbornika Omarchy (`Super + Space`). To je Epicov vlastiti izvorni pokretač za Linux, još uvijek u pretpregledu, i sam postavlja Proton prvi put kada ga Windows igra zatreba. Igre koje se oslanjaju na anti-cheat, poput Fortnitea, još se ne pokreću na Linuxu.

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) odabirom _Install > Gaming > RetroArch_ iz izbornika Omarchy (`Super + Space`). Dolazi s potpunim skupom jezgri libretro, pa su pokriveni svi klasični sustavi.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim shaderom CRT Royale za taj savršeni retro izgled.

Za početak:

1. Ubacite svoje BIOS datoteke u `~/Games/bios`, a svoje ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch pomoću `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igranje.

Omiljenoj igri možete dati i vlastiti unos u pokretaču aplikacija pomoću _Install > Gaming > RetroArch Game Launcher_, što vam omogućuje odabir jezgre i ROM-a te izravan ulazak u igru iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalirajte web-aplikaciju Xbox Cloud Gaming odabirom _Install > Gaming > Xbox Cloud Gaming_ iz izbornika Omarchy (`Super + Space`). To je "samo" web-aplikacija za tu uslugu, ali se brzo pokreće i odlično radi u 1080p.

Ako već imate Xbox Game Pass, ovo je solidan način za igranje Fortnitea i drugih naslova koje ne možete izvorno pokrenuti na Linuxu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalirajte uslugu za igranje u oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) odabirom _Install > Gaming > NVIDIA GeForce NOW_ iz izbornika Omarchy (`Super + Space`). Još jedan odličan način za igranje naslova koji nisu dostupni izvorno na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalirajte Minecraft odabirom _Install > Gaming > Minecraft_ iz izbornika Omarchy (`Super + Space`).

Kao i kod Steama, imajte na umu da može potrajati dok se nakon prijave ili pokretanja ne pojavi sljedeći zaslon i da tijekom čekanja nećete dobiti nikakvu povratnu informaciju.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontroleri

Instalirajte podršku za Bluetooth Xbox kontrolere odabirom _Install > Gaming > Xbox Controllers_ iz izbornika Omarchy (`Super + Space`). Uparite kontrolere putem Bluetootha (`Super + Ctrl + B`) i radit će u svim vašim igrama. Ovo vam ne treba ako kontroler samo povezujete žicom pomoću USB-C kabela.

## Moonlight (streaming igara s PC-ja)

Instalirajte [Moonlight klijent](https://github.com/moonlight-stream/moonlight-qt) odabirom _Install > Gaming > Moonlight_ iz izbornika Omarchy (`Super + Space`) i možete streamati igre s Windows PC-ja na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su i vaše Omarchy računalo i udaljeno računalo za igranje povezani žicom, iskustvo se ne razlikuje od lokalnog igranja. Podignite razlučivost na izvornu, postavite osvježavanje na 120Hz i maksimalno povećajte bitrate — to je najbolji način za igranje natjecateljskih pucačina poput Fortnitea na Linuxu.

Računalo s Omarchyjem možete pretvoriti i u domaćina pokretanjem `omarchy install service sunshine`, što instalira Sunshine i otvara portove za Moonlight streaming za vaš LAN i Tailscale.

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) odabirom _Install > Gaming > Battle.net_ iz izbornika Omarchy (`Super + Space`). Time dobivate naslove kao što su Diablo, Starcraft i World of Warcraft kao samostalnu instalaciju koja radi pod GE-Protonom — nije potreban Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) odabirom _Install > Gaming > Lutris_ iz izbornika Omarchy (`Super + Space`). Lutris je način za igranje Windows igara iz trgovina kao što su EA i Ubisoft Connect koje nemaju vlastiti instalacijski program naveden iznad.

Instalacija je pomalo nespretna i ponekad izgleda kao da se ništa ne događa — samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) odabirom _Install > Gaming > Heroic Launcher_ iz izbornika Omarchy (`Super + Space`). Heroic je pokretač otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokretati i vašu biblioteku s Epic Gamesa.

Kao i Lutris, može djelovati sporo i nespretno tijekom instaliranja igara. Dajte mu vremena.
