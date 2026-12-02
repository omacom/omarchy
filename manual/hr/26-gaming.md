# Igranje

Omarchy nije samo za _pRoDUcTiVItY_, nego i za zabavu, a što je zabavnije od igranja? Omarchy dolazi s cijelim paketom opcija za igranje — Steam i RetroArch za nativno i retro igranje, Epic Games Launcher, Battle.net, Lutris i Heroic za trgovine izvan Steama, Moonlight za streaming s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje u oblaku, plus bezvremenski Minecraft.

Zahvaljujući nevjerojatnom radu Valvea na [sloju kompatibilnosti Proton](https://en.wikipedia.org/wiki/Proton_(software)), sada na Linuxu možete igrati desetke tisuća modernih igara. Oh, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo pokreće Arch!

Svi instalacijski programi za igranje nalaze se pod _Install > Gaming_ u Omarchy izborniku (`Super + Space`). Ako neki ikada želite poništiti, upotrijebite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic nude se samo na x86 računalima.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) odabirom _Install > Gaming > Steam_ iz Omarchy izbornika (`Super + Space`).

Nakon što ga instalirate, moći ćete pokrenuti Steam s `Super + Space`.

Imajte na umu da Steamu može trebati 10-20 sekundi da se pokrene i da neće dati nikakvu vizualnu povratnu informaciju da se učitava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) odabirom _Install > Gaming > Epic Games_ iz Omarchy izbornika (`Super + Space`). To je Epicov vlastiti nativni launcher za Linux, još uvijek u pretpregledu, i sam postavlja Proton prvi put kad Windows igri zatreba. Igre koje se oslanjaju na anti-cheat, poput Fortnitea, još ne rade na Linuxu.

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) odabirom _Install > Gaming > RetroArch_ iz Omarchy izbornika (`Super + Space`). Dolazi s punim skupom libretro jezgri, pa su pokriveni svi klasični sustavi.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim CRT Royale shaderom za taj savršeni retro izgled.

Za početak:

1. Ubacite svoje BIOS datoteke u `~/Games/bios`, a svoje ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch s `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igru.

Omiljenoj igri možete dati i vlastiti unos u pokretaču aplikacija pomoću _Install > Gaming > RetroArch Game Launcher_, koji vam omogućuje da odaberete jezgru i ROM i uskočite ravno u igru iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalirajte web-aplikaciju Xbox Cloud Gaming odabirom _Install > Gaming > Xbox Cloud Gaming_ iz Omarchy izbornika (`Super + Space`). To je "samo" web-aplikacija za uslugu, ali se brzo pokreće i odlično radi u 1080p.

Ako već imate Xbox Game Pass, ovo je solidan način da igrate Fortnite i druge naslove koje ne možete nativno pokrenuti na Linuxu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalirajte uslugu za igranje u oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) odabirom _Install > Gaming > NVIDIA GeForce NOW_ iz Omarchy izbornika (`Super + Space`). Još jedan sjajan način da igrate naslove koji nisu dostupni nativno na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalirajte Minecraft odabirom _Install > Gaming > Minecraft_ iz Omarchy izbornika (`Super + Space`).

Kao i kod Steama, imajte na umu da nakon prijave ili pokretanja može potrajati dok se ne pojavi sljedeći zaslon i da dok čekate nećete dobiti nikakvu povratnu informaciju.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontroleri

Instalirajte podršku za Bluetooth Xbox kontrolere odabirom _Install > Gaming > Xbox Controllers_ iz Omarchy izbornika (`Super + Space`). Uparite kontrolere putem Bluetootha (`Super + Ctrl + B`) i radit će u svim vašim igrama. Ovo vam ne treba ako kontroler samo spajate žično USB-C kabelom.

## Moonlight (streaming igara s PC-ja)

Instalirajte [Moonlight klijent](https://github.com/moonlight-stream/moonlight-qt) odabirom _Install > Gaming > Moonlight_ iz Omarchy izbornika (`Super + Space`) i možete streamati igre s Windows PC-ja na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su i vaše Omarchy računalo i udaljeno računalo za igranje spojeni žično, iskustvo se ne razlikuje od lokalnog igranja. Podignite rezoluciju na nativnu, postavite osvježavanje na 120Hz i maksimalno povećajte bitrate — ovo je najbolji način da na Linuxu igrate kompetitivne pucačine poput Fortnitea.

Omarchy računalo možete pretvoriti i u host pokretanjem `omarchy install service sunshine`, što instalira Sunshine i otvara Moonlight portove za streaming za vaš LAN i Tailscale.

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) odabirom _Install > Gaming > Battle.net_ iz Omarchy izbornika (`Super + Space`). Ovo vam daje naslove poput Diabla, Starcrafta i World of Warcrafta kao samostalnu instalaciju koja radi pod GE-Protonom — nije potreban Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) odabirom _Install > Gaming > Lutris_ iz Omarchy izbornika (`Super + Space`). Lutris je način da igrate Windows igre iz trgovina poput EA i Ubisoft Connect koje gore nemaju vlastiti instalacijski program.

Instalacija je pomalo nespretna i ponekad izgleda kao da se ništa ne događa — samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) odabirom _Install > Gaming > Heroic Launcher_ iz Omarchy izbornika (`Super + Space`). Heroic je launcher otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokretati i vašu Epic Games biblioteku.

Kao i Lutris, može djelovati sporo i nespretno tijekom instaliranja igara. Dajte mu vremena.
