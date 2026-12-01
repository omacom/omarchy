# Igranje

Omarchy nije samo za _pRoDUcTiVItY_, nego je i za zabavu, a što je zabavnije od igranja? Omarchy dolazi s cijelim paketom opcija za igranje — Steam i RetroArch za nativno i retro igranje, Epic Games Launcher, Battle.net, Lutris i Heroic za trgovine izvan Steama, Moonlight za streaming s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje u oblaku te vječni Minecraft.

Zahvaljujući nevjerojatnom radu tvrtke Valve na [sloju kompatibilnosti proton](https://en.wikipedia.org/wiki/Proton_(software)), sada na Linuxu možete igrati desetke tisuća modernih igara. O, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo pokreće Arch!

Svi instalacijski programi za igranje nalaze se pod _Instaliraj > Igranje_ u izborniku Omarchy (`Super + Space`). Ako ikada želite poništiti neku instalaciju, upotrijebite _Ukloni > Igranje_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic nude se samo na x86 uređajima.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) odabirom _Instaliraj > Igranje > Steam_ u izborniku Omarchy (`Super + Space`).

Nakon što ga instalirate, Steam ćete moći pokrenuti pomoću `Super + Space`.

Imajte na umu da pokretanje Steama može potrajati 10-20 sekundi i da neće pružiti nikakvu vizualnu povratnu informaciju da se učitava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) odabirom _Instaliraj > Igranje > Epic Games_ u izborniku Omarchy (`Super + Space`). To je Epicov vlastiti nativni pokretač za Linux, još uvijek u pretpregledu, i sam postavlja Proton prvi put kada ga Windows igra zatreba. Igre koje se oslanjaju na anti-cheat, poput Fortnitea, još se ne mogu pokretati na Linuxu.

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) odabirom _Instaliraj > Igranje > RetroArch_ u izborniku Omarchy (`Super + Space`). Dolazi s punim skupom jezgri libretro, pa su pokriveni svi klasični sustavi.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim shaderom CRT Royale za savršen retro izgled.

Za početak:

1. Ubacite svoje BIOS datoteke u `~/Games/bios`, a ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch pomoću `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igranje.

Omiljenoj igri možete dati i vlastiti unos u pokretaču aplikacija pomoću _Instaliraj > Igranje > RetroArch Game Launcher_, što vam omogućuje da odaberete jezgru i ROM te uskočite izravno u igru pomoću `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalirajte web-aplikaciju Xbox Cloud Gaming odabirom _Instaliraj > Igranje > Xbox Cloud Gaming_ u izborniku Omarchy (`Super + Space`). To je „samo” web-aplikacija za tu uslugu, ali se brzo pokreće i odlično radi u razlučivosti 1080p.

Ako već imate Xbox Game Pass, ovo je solidan način za igranje Fortnitea i drugih naslova koje ne možete nativno pokrenuti na Linuxu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalirajte uslugu za igranje u oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) odabirom _Instaliraj > Igranje > NVIDIA GeForce NOW_ u izborniku Omarchy (`Super + Space`). Još jedan odličan način za igranje naslova koji nisu dostupni nativno na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalirajte Minecraft odabirom _Instaliraj > Igranje > Minecraft_ u izborniku Omarchy (`Super + Space`).

Kao i kod Steama, imajte na umu da nakon prijave ili pokretanja može potrajati neko vrijeme dok se pojavi sljedeći zaslon i da tijekom čekanja nećete dobiti nikakvu povratnu informaciju.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontroleri

Instalirajte podršku za Bluetooth Xbox kontrolere odabirom _Instaliraj > Igranje > Xbox kontroleri_ u izborniku Omarchy (`Super + Space`). Uparite kontrolere putem Bluetootha (`Super + Ctrl + B`) i radit će u svim vašim igrama. Ovo vam ne treba ako kontroler samo povezujete žicom pomoću USB-C kabela.

## Moonlight (streaming igara s PC-ja)

Instalirajte [Moonlight klijent](https://github.com/moonlight-stream/moonlight-qt) odabirom _Instaliraj > Igranje > Moonlight_ u izborniku Omarchy (`Super + Space`) i možete streamati igre s Windows PC-ja na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su i vaš Omarchy uređaj i udaljeno računalo za igranje povezani žicom, iskustvo se ne razlikuje od lokalnog igranja. Podignite razlučivost na nativnu, postavite osvježavanje na 120Hz i maksimalno povećajte bitrate — ovo je najbolji način za igranje kompetitivnih pucačina poput Fortnitea na Linuxu.

Omarchy uređaj možete pretvoriti i u domaćina pokretanjem `omarchy install service sunshine`, što instalira Sunshine i otvara portove za Moonlight streaming za vaš LAN i Tailscale.

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) odabirom _Instaliraj > Igranje > Battle.net_ u izborniku Omarchy (`Super + Space`). To vam daje naslove poput Diablo, Starcraft i World of Warcraft kao samostalnu instalaciju koja radi pod GE-Proton — nije potreban Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) odabirom _Instaliraj > Igranje > Lutris_ u izborniku Omarchy (`Super + Space`). Lutris je način za igranje Windows igara iz trgovina poput EA i Ubisoft Connect koje nemaju vlastiti instalacijski program naveden gore.

Instalacija je pomalo klimava i ponekad izgleda kao da se ništa ne događa — samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) odabirom _Instaliraj > Igranje > Heroic Launcher_ u izborniku Omarchy (`Super + Space`). Heroic je pokretač otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokretati i vašu biblioteku igara s Epic Gamesa.

Kao i Lutris, može se činiti sporim i klimavim tijekom instaliranja igara. Dajte mu vremena.
