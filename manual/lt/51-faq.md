# FAQ

Trumpai atsakymai į klausimus, kuriuos žmonės užduoda pirmosiomis savaitėmis, su nuoroda į skyrių, kuriame rasite visą istoriją. Jei kas nors sugedo, o ne tiesiog nežinoma, žr. [Trikčių šalinimas](50-troubleshooting.md).

## Pirmoji diena

### Kaip atidaryti meniu arba paleisti programą?

Paspauskite `Super + Space`. Taip atsidarys Omarchy meniu, kuris kartu veikia ir kaip programų paleidimo priemonė: pradėkite rašyti programos pavadinimą ir paspauskite `Enter`. `Super + Alt + Space` rodo visas programas tinkleliu. Žr. [langai ir darbo sritys](08-navigation.md).

### Kaip uždaryti langą?

`Super + W`. Kaip perkelti, keisti dydį ir visa kita, žr. [langai ir darbo sritys](08-navigation.md).

### Kaip pamatyti visus sparčiuosius klavišus?

`Super + K` ekrane rodo visus pagrindinius. Visą sąrašą žr. [spartieji klavišai](10-hotkeys.md).

### Kaip įdiegti programą?

Omarchy meniu pasirinkite _Įdiegti > Paketas_ ir įrašykite jos pavadinimą. Jei jos ten nėra, pabandykite _Įdiegti > AUR_. Žr. [programinės įrangos diegimas ir šalinimas](17-other-packages.md).

### Kaip atsikratyti visos papildomos programinės įrangos?

Jei nenorite tokių programų kaip Obsidian ar LibreOffice arba bet kurios kitos iš anksto įdiegtos įrangos, galite ją labai lengvai pašalinti:

- **Po vieną paketą:** paleiskite _Šalinti > Paketas_, kad pamatytumėte kiekvieną įdiegtą paketą. `Tab` pasirinkite bet kurį, kurį norite pašalinti, tada `Return` pašalinkite viską, ką pasirinkote.
- **Žiniatinklio programos:** naudodami _Šalinti > Žiniatinklio programa_ pašalinkite bet kurias iš anksto įdiegtas žiniatinklio programas, kurių nenorite.
- **Viską iš karto:** paleiskite _Šalinti > Iš anksto įdiegta įranga_, kad vienu ypu išvalytumėte visus iš anksto įdiegtus priedus (žiniatinklio programas, TUI ir pasirenkamas programas). Juos paleisdavę spartieji klavišai dings kartu su jais, tad jums liks švarus klavišų susiejimų lapas, kurį galėsite užpildyti savais skiltyje _Nustatymai > Klaviatūra > Klavišų susiejimai_.

### Kaip atšaukti nepavykusį atnaujinimą?

Paleiskite iš naujo į momentinę kopiją, kurią Omarchy padarė prieš atnaujinimą. Žr. [sistemos momentinės kopijos](48-system-snapshots.md).

### Kaip pakeisti slaptažodį?

_Atnaujinti > Slaptažodis_ Omarchy meniu pakeičia jūsų prisijungimo slaptažodį ir disko slaptažodį kartu. Žr. [sauga](49-security.md#changing-your-passwords).

### Kaip paleisti Omarchy šalia Windows?

Žr. [dvigubas paleidimas su Windows](04-dual-boot-install.md). Norėdami vietoj to paleisti Windows Omarchy viduje, žr. [Windows VM](24-windows-vm.md).

## Klaviatūra, laikrodis ir regionas

### Kaip perjungti klaviatūros išdėstymus?

Omarchy meniu skiltyje _Nustatymai > Klaviatūra > Išdėstymai_ pasirinkite norimus išdėstymus, tada paspauskite `Super + I`, kad perjungtumėte juos ratu, ir `Super + Shift + I`, kad grįžtumėte atgal. Viršutinė juosta rodo dabartinį išdėstymą, kai turite daugiau nei vieną, ir galite jį spustelėti, kad taip pat perjungtumėte. Žr. [Klaviatūra, pelė, jutiklinis kilimėlis](35-keyboard-mouse-trackpad.md).

### Kaip pakeisti laikrodžio formatą į 12 valandų?

Dešiniuoju pelės mygtuku spustelėkite laikrodį viršutinėje juostoje, kad perjungtumėte įprastus formatus, įskaitant 12 valandų formatus. Formatą taip pat galite nustatyti tiesiogiai:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bus rodoma: sekmadienis 10:55 AM.

### Kaip pakeisti laiko juostą?

Omarchy meniu paleiskite _Nustatymai > Regionas > Laiko juosta_ ir pasirinkite iš sąrašo. Kai keliaujate, Omarchy pastebi, kad vietos laikas skiriasi, ir pasiūlo perjungti. Jei laiko juosta teisinga, bet pats laikrodis nukrypo, _Atnaujinti > Laikas_ už jus iš naujo paleidžia laiko sinchronizavimą.

## Tinklas ir diskai

### Kaip pakeisti DNS, bendrinti Wi-Fi arba patikrinti ryšio greitį?

DNS rasite skiltyje _Nustatymai > Tinklas > DNS_, _Nustatymai > Tinklas > QR kodas_ rodo kodą, kurį telefonas gali nuskaityti, kad prisijungtų prie jūsų Wi-Fi, o _Paleidiklis > Greičio testas > Tinklas_ matuoja jūsų ryšį. Žr. [tinklas](36-networking.md).

### Kaip patikrinti, kaip greitas mano diskas?

_Paleidiklis > Greičio testas > Diskas_ matuoja tiesioginį skaitymo ir rašymo greitį jūsų diske arba terminale `omarchy disk speedtest`.

## Spausdintuvai ir ekranai

### Kaip pridėti spausdintuvą?

Spausdinimas yra nustatytas ir veikia iš karto, bet tinkle esantys spausdintuvai patys neatsiranda, todėl kiekvieną pridedate patys:

1. Atidarykite _Spausdinimo nustatymai_ iš programų tinklelio (`Super + Alt + Space`).
2. Pasirinkite _Pridėti_ ir duokite jam akimirką paieškoti. Per USB prijungtas spausdintuvas ir dauguma tinklo spausdintuvų bus rasti už jus.
3. Jei jūsų spausdintuvo sąraše nėra, pasirinkite _Tinklo spausdintuvas > Internet Printing Protocol (ipp)_ ir įveskite jo adresą. Spausdintuvo ekranas arba jo tinklalapis pasakys, koks jis yra, paprastai kažkas panašaus į `192.168.1.50` su eile `ipp/print`.
4. Pasirinkite _Pirmyn_ ir pasirinkite tvarkyklę. Modernus spausdintuvas geriausiai veikia su betvarkykliu _IPP Everywhere_ profiliu, o senesnis nori modelio savos tvarkyklės.

Dešiniuoju pelės mygtuku spustelėkite spausdintuvą ir pasirinkite _Nustatyti kaip numatytąjį_, kad pasirinktumėte, kurį jūsų programos pasiekia pirmiausia, ir _Ypatybės_, kad nustatytumėte popieriaus dydį, dvipusį spausdinimą ir kokybę.

Spausdinimas į PDF failą veikia be jokio spausdintuvo.

### Kaip priversti garsiakalbius + internetinę kamerą veikti mano Apple Studio Display?

Galvotumėte, kad viskas turėtų veikti tiesiog prijungus USB-C, bet, deja, taip nėra. Sprendimas, kurį radau, kad tai veiktų patikimai, yra naudoti [WJESOG DisplayPort + USB-A => USB-C kabelį](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada garsiakalbiai ir internetinė kamera veikia puikiai.

Apple ekranų (tiek Studio, tiek XDR) ryškumo valdymas yra integruotas, įprastais klaviatūros ryškumo klavišais. Žr. [ekranai](34-monitors.md#apple-displays).

## Failai

### Kaip pakeisti, kur išsaugomos ekrano kopijos arba ekrano įrašai?

Išsaugotos ekrano kopijos pagal numatytuosius nustatymus patenka į `~/Pictures/Screenshots`. Norėdami naudoti kitą katalogą, pridėkite tai į failą skiltyje `~/.config/uwsm/env.d/` (pavyzdžiui, `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Tą patį galite padaryti ekrano įrašams naudodami `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekrano kopijų įrankis, savo ekrano kopijų katalogą sukuria automatiškai. Ekrano įrašų katalogą sukurkite patys, tada iš naujo paleiskite Omarchy, kad bet kuris pakeitimas įsigaliotų.
