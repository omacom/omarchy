# Igranje

Omarchy nije samo za _pRoDUcTiVItY_, nego i za zabavu, a što je zabavnije od igranja? Omarchy dolazi s cijelim paketom opcija za igranje — Steam i RetroArch za nativno i retro igranje, Epic Games Launcher, Battle.net, Lutris i Heroic za trgovine izvan Steama, Moonlight za streaming s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje u oblaku, plus uvijek popularni Minecraft.

Zahvaljujući nevjerojatnom radu tvrtke Valve na [sloju kompatibilnosti Proton](https://en.wikipedia.org/wiki/Proton_(software)), sada postoje deseci tisuća modernih igara koje se mogu igrati na Linuxu. Oh, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo radi na Archu!

Svi programi za instalaciju igara nalaze se pod _Install > Gaming_ u izborniku Omarchyja (`Super + Space`). Ako ikada želite poništiti neku instalaciju, upotrijebite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic nude se samo na x86 strojevima.

Dok je igra u fokusu, pokazivač miša sklanja se s puta: sakrije se nakon nekoliko sekundi mirovanja i vrati se kad pomaknete miš. Korisno kad igrate s kontrolerom.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) odabirom _Install > Gaming > Steam_ u izborniku Omarchyja (`Super + Space`).

Nakon što ga instalirate, Steam ćete moći pokrenuti pomoću `Super + Space`.

Imajte na umu da pokretanje Steama može potrajati 10-20 sekundi i da neće pružiti nikakvu vizualnu povratnu informaciju da se učitava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) odabirom _Install > Gaming > Epic Games_ u izborniku Omarchyja (`Super + Space`). Ovo je Epicov vlastiti nativni pokretač za Linux, još uvijek u pretpregledu, i sam postavlja Proton prvi put kad ga neka Windows igra zatreba. Igre koje se oslanjaju na anti-cheat, poput Fortnitea, još ne rade na Linuxu.

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) odabirom _Install > Gaming > RetroArch_ u izborniku Omarchyja (`Super + Space`). Dolazi s punim skupom libretro jezgri, tako da su svi klasični sustavi pokriveni.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim shaderom CRT Royale za onaj savršeni retro izgled. Njegov je izbornik zalazak sunca u pixel-art stilu iznad neonske mreže, nacrtan u bojama vaše trenutne teme, s box artom pokraj svake igre nakon što skenirate svoje ROM-ove. Promijenite temu i izbornik će je slijediti sljedeći put kad pokrenete RetroArch.

Za početak:

1. Ubacite svoje BIOS datoteke u `~/Games/bios`, a svoje ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch pomoću `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igru.

Svojoj omiljenoj igri možete dati i vlastiti unos u pokretaču aplikacija pomoću _Install > Gaming > RetroArch Game Launcher_, što vam omogućuje da odaberete jezgru i ROM te da ravno uskočite u igru iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalirajte web-aplikaciju Xbox Cloud Gaming odabirom _Install > Gaming > Xbox Cloud Gaming_ u izborniku Omarchyja (`Super + Space`). To je "samo" web-aplikacija za tu uslugu, ali se brzo pokreće i odlično radi u 1080p.

Ako već imate Xbox Game Pass, ovo je dobar način za igranje Fortnitea i drugih naslova koje ne možete nativno pokrenuti na Linuxu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalirajte uslugu za igranje u oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) odabirom _Install > Gaming > NVIDIA GeForce NOW_ u izborniku Omarchyja (`Super + Space`). Još jedan izvrstan način za igranje naslova koji nisu dostupni nativno na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalirajte Minecraft odabirom _Install > Gaming > Minecraft_ u izborniku Omarchyja (`Super + Space`).

Kao i kod Steama, imajte na umu da može potrajati neko vrijeme nakon prijave ili pokretanja dok se ne pojavi sljedeći zaslon i da tijekom čekanja nećete dobiti nikakvu povratnu informaciju.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontroleri

Instalirajte podršku za Bluetooth Xbox kontrolere odabirom _Install > Gaming > Xbox Controllers_ u izborniku Omarchyja (`Super + Space`). Uparite kontrolere putem Bluetootha (`Super + Ctrl + B`) i radit će u svim vašim igrama. Ovo vam ne treba ako kontroler samo spajate žično pomoću USB-C kabela.

## Moonlight (streaming igara s PC-ja)

Instalirajte [Moonlight klijent](https://github.com/moonlight-stream/moonlight-qt) odabirom _Install > Gaming > Moonlight_ u izborniku Omarchyja (`Super + Space`) i možete streamati igre s Windows PC-ja na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su i vaš Omarchy stroj i udaljeni PC za igranje spojeni žično, doživljaj se ne razlikuje od lokalnog igranja. Podignite rezoluciju na nativnu, postavite osvježavanje na 120Hz i maksimalno povećajte bitrate — ovo je najbolji način za igranje kompetitivnih pucačina poput Fortnitea na Linuxu.

Omarchy stroj možete pretvoriti i u host pokretanjem `omarchy install service sunshine`, što instalira Sunshine i otvara Moonlightove portove za streaming za vaš LAN i Tailscale.

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) odabirom _Install > Gaming > Battle.net_ u izborniku Omarchyja (`Super + Space`). To vam daje naslove poput Diabla, Starcrafta i World of Warcrafta kao samostalnu instalaciju koja radi pod GE-Protonom — bez potrebe za Steamom, Lutrisom ili Heroicom.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) odabirom _Install > Gaming > Lutris_ u izborniku Omarchyja (`Super + Space`). Lutris je način za igranje Windows igara iz trgovina poput EA i Ubisoft Connect koje gore nemaju vlastiti program za instalaciju.

Instalacija je pomalo klimava i povremeno izgleda kao da se ništa ne događa — samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) odabirom _Install > Gaming > Heroic Launcher_ u izborniku Omarchyja (`Super + Space`). Heroic je pokretač otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokrenuti i vašu biblioteku igara s Epic Gamesa.

Kao i Lutris, može se činiti sporim i klimavim tijekom instaliranja igara. Dajte mu vremena.
