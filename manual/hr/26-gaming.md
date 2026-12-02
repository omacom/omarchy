# Igranje

Omarchy nije samo za _pRoDUcTiVItY_, nego i za zabavu, a što je zabavnije od igranja? Omarchy dolazi s cijelim paketom opcija za igranje — Steam i RetroArch za izvorno i retro igranje, Epic Games Launcher, Battle.net, Lutris i Heroic za trgovine izvan Steama, Moonlight za streaming s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje u oblaku, plus bezvremenski Minecraft.

Zahvaljujući nevjerojatnom radu Valvea na [Proton sloju za kompatibilnost](https://en.wikipedia.org/wiki/Proton_(software)), na Linuxu sada postoje deseci tisuća modernih igara koje se mogu igrati. Oh, i jeste li znali da [Steam Deck](https://store.steampowered.com/steamdeck/) zapravo pokreće Arch!

Svi instalacijski programi za igranje nalaze se pod _Instaliraj > Igranje_ u izborniku Omarchy (`Super + Space`). Ako ikad poželite poništiti neku instalaciju, upotrijebite _Ukloni > Igranje_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic nude se samo na x86 računalima.

## Steam

Instalirajte [Steam](https://store.steampowered.com/) odabirom _Instaliraj > Igranje > Steam_ u izborniku Omarchy (`Super + Space`).

Nakon što ga instalirate, Steam ćete moći pokrenuti s `Super + Space`.

Imajte na umu da Steam može trebati 10-20 sekundi da se pokrene i da neće dati nikakvu vizualnu povratnu informaciju da se učitava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalirajte [Epic Games Launcher](https://launcher.epicgames.com/) odabirom _Instaliraj > Igranje > Epic Games Launcher_ u izborniku Omarchy (`Super + Space`). To je Epicov vlastiti izvorni launcher za Linux, još uvijek u pretpregledu, i sam postavlja Proton prvi put kad ga neka Windows igra zatreba. Igre koje se oslanjaju na anti-cheat, poput Fortnitea, još ne rade na Linuxu.

## RetroArch

Instalirajte [RetroArch](https://www.retroarch.com/) odabirom _Instaliraj > Igranje > RetroArch_ u izborniku Omarchy (`Super + Space`). Dolazi s punim skupom libretro jezgri, tako da su svi klasični sustavi pokriveni.

RetroArch je u potpunosti unaprijed konfiguriran s prekrasnim CRT Royale shaderom za onaj savršeni retro izgled.

Za početak:

1. Ubacite svoje BIOS datoteke u `~/Games/bios`, a svoje ROM-ove u `~/Games/roms`.
2. Pokrenite RetroArch s `Super + Space` i upisivanjem `retro`.
3. Skenirajte direktorij `~/Games/roms` i spremni ste za igru.

Omiljenoj igri možete dati i vlastiti unos u pokretaču aplikacija s _Instaliraj > Igranje > RetroArch Game Launcher_, što vam omogućuje da odaberete jezgru i ROM i uskočite ravno u igru iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalirajte web aplikaciju Xbox Cloud Gaming odabirom _Instaliraj > Igranje > Xbox Cloud Gaming_ u izborniku Omarchy (`Super + Space`). To je "samo" web aplikacija za tu uslugu, ali se brzo pokreće i odlično radi u 1080p.

Ako već imate Xbox Game Pass, ovo je solidan način da igrate Fortnite i druge naslove koje ne možete izvorno pokrenuti na Linuxu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalirajte uslugu za igranje u oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) odabirom _Instaliraj > Igranje > NVIDIA GeForce NOW_ u izborniku Omarchy (`Super + Space`). Još jedan odličan način da igrate naslove koji nisu izvorno dostupni na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalirajte Minecraft odabirom _Instaliraj > Igranje > Minecraft_ u izborniku Omarchy (`Super + Space`).

Kao i kod Steama, imajte na umu da može potrajati dok se nakon prijave ili pokretanja ne pojavi sljedeći zaslon i da dok čekate nećete dobiti nikakvu povratnu informaciju.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontroleri

Instalirajte podršku za Bluetooth Xbox kontrolere odabirom _Instaliraj > Igranje > Xbox Controllers_ u izborniku Omarchy (`Super + Space`). Uparite kontrolere putem Bluetootha (`Super + Ctrl + B`) i radit će u svim vašim igrama. Ovo vam ne treba ako kontroler samo spajate žično USB-C kabelom.

## Moonlight (streaming igara s PC-ja)

Instalirajte [Moonlight klijent](https://github.com/moonlight-stream/moonlight-qt) odabirom _Instaliraj > Igranje > Moonlight_ u izborniku Omarchy (`Super + Space`) i moći ćete streamati igre s Windows PC-ja na kojem radi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ako su i vaše Omarchy računalo i udaljeni PC za igranje spojeni žično, iskustvo se ne razlikuje od igranja lokalno. Podignite rezoluciju na izvornu, postavite osvježavanje na 120Hz i maksimalno povećajte bitrate — ovo je najbolji način da na Linuxu igrate kompetitivne pucačine poput Fortnitea.

Omarchy računalo možete pretvoriti i u host pokretanjem `omarchy install service sunshine`, što instalira Sunshine i otvara portove za Moonlight streaming za vaš LAN i Tailscale.

## Battle.net

Instalirajte [Battle.net](https://eu.shop.battle.net/en-us) odabirom _Instaliraj > Igranje > Battle.net_ u izborniku Omarchy (`Super + Space`). To vam daje naslove poput Diabla, Starcrafta i World of Warcrafta kao samostalnu instalaciju koja radi pod GE-Protonom — nije potreban Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows igre)

Instalirajte [Lutris](https://lutris.net/) odabirom _Instaliraj > Igranje > Lutris_ u izborniku Omarchy (`Super + Space`). Lutris je način da igrate Windows igre iz trgovina poput EA i Ubisoft Connect koje nemaju vlastiti instalacijski program naveden gore.

Instalacija je pomalo klimava i ponekad izgleda kao da se ništa ne događa — samo budite strpljivi, radi u pozadini.

## Heroic Launcher

Instalirajte [Heroic Launcher](https://heroicgameslauncher.com/) odabirom _Instaliraj > Igranje > Heroic Launcher_ u izborniku Omarchy (`Super + Space`). Heroic je launcher otvorenog koda za igre s GOG-a i Amazon Prime Gaminga, a može pokrenuti i vašu Epic Games biblioteku.

Kao i Lutris, može se činiti spor i klimav dok instalira igre. Dajte mu vremena.
