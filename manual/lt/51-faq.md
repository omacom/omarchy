# DUK

Trumpi atsakymai į klausimus, kuriuos žmonės užduoda pirmosiomis savaitėmis, su nuoroda į skyrių, kuriame viskas išdėstyta išsamiai. Jei kažkas sugedo, o ne tiesiog nežinote, žr. [Trikčių šalinimas](50-troubleshooting.md).

## Pirmoji diena

### Kaip atidaryti meniu arba paleisti programą?

Paspauskite `Super + Space`. Tai atidaro Omarchy meniu, kuris kartu yra ir programų paleidimo priemonė: pradėkite rašyti programos pavadinimą ir paspauskite `Enter`. `Super + Alt + Space` parodo visas programas tinkleliu. Žr. [langai ir darbo sritys](08-navigation.md).

### Kaip uždaryti langą?

`Super + W`. Kaip perkelti, keisti dydį ir visa kita, žr. [langai ir darbo sritys](08-navigation.md).

### Kaip pamatyti visus sparčiuosius klavišus?

`Super + K` parodo visus pagrindinius sparčiuosius klavišus ekrane. Visą sąrašą žr. [spartieji klavišai](10-hotkeys.md).

### Kaip įdiegti programą?

Omarchy meniu pasirinkite _Įdiegti > Paketas_ ir įrašykite jos pavadinimą. Jei jos ten nėra, pabandykite _Įdiegti > AUR_. Žr. [programinės įrangos diegimas ir šalinimas](17-other-packages.md).

### Kaip atsikratyti visos papildomos programinės įrangos?

Jei nenorite tokių programų kaip Obsidian ar LibreOffice arba bet kurios kitos iš anksto įdiegtos programinės įrangos, galite ją labai lengvai pašalinti:

- **Po vieną paketą:** paleiskite _Pašalinti > Paketas_, kad pamatytumėte kiekvieną įdiegtą paketą. Klavišu `Tab` pasirinkite bet kurį paketą, kurį norite pašalinti, tada klavišu `Return` pašalinkite viską, ką pasirinkote.
- **Žiniatinklio programos:** naudokite _Pašalinti > Žiniatinklio programa_, kad pašalintumėte bet kurią iš anksto įdiegtą žiniatinklio programą, kurios nenorite.
- **Viską iš karto:** paleiskite _Pašalinti > Iš anksto įdiegta programinė įranga_, kad vienu kartu išvalytumėte visus iš anksto įdiegtus priedus (žiniatinklio programas, TUI ir pasirenkamas programas). Juos paleisdavę spartieji klavišai dings kartu su jais, tad liksite su švariu susiejimų rinkiniu, kurį galėsite užpildyti savaisiais skiltyje _Nustatymai > Klaviatūra > Klavišų susiejimai_.

### Kaip atšaukti nepavykusį atnaujinimą?

Paleiskite kompiuterį iš momentinės kopijos, kurią Omarchy sukūrė prieš atnaujinimą. Žr. [sistemos momentinės kopijos](48-system-snapshots.md).

### Kaip pakeisti slaptažodį?

_Atnaujinti > Slaptažodis_ Omarchy meniu vienu metu pakeičia prisijungimo slaptažodį ir disko slaptažodį. Žr. [saugumas](49-security.md#changing-your-passwords).

### Kaip naudoti Omarchy greta Windows?

Žr. [dviguba įkrova su Windows](04-dual-boot-install.md). Jei vietoj to norite paleisti Windows sistemoje Omarchy, žr. [Windows VM](24-windows-vm.md).

## Klaviatūra, laikrodis ir regionas

### Kaip perjungti klaviatūros išdėstymus?

Omarchy meniu skiltyje _Nustatymai > Klaviatūra > Klaviatūros įvestys_ pasirinkite norimus išdėstymus, tada paspauskite `Super + I`, kad pereitumėte per juos iš eilės, ir `Super + Shift + I`, kad grįžtumėte atgal. Kai turite daugiau nei vieną išdėstymą, viršutinėje juostoje rodomas dabartinis išdėstymas, o spustelėję ją taip pat galite perjungti. Žr. [Klaviatūra, pelė, jutiklinis kilimėlis](35-keyboard-mouse-trackpad.md).

### Kaip pakeisti laikrodžio formatą į 12 valandų?

Dešiniuoju pelės mygtuku spustelėkite laikrodį viršutinėje juostoje, kad pereitumėte per įprastus formatus, įskaitant 12 valandų formatus. Formatą galite nustatyti ir tiesiogiai:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tai parodys Sekmadienis 10:55 AM.

### Kaip pakeisti laiko juostą?

Omarchy meniu paleiskite _Nustatymai > Regionas > Laiko juosta_ ir pasirinkite iš sąrašo. Jei laiko juosta teisinga, bet pats laikrodis nukrypo, _Atnaujinti > Laikas_ iš naujo paleis laiko sinchronizavimą už jus.

## Tinklas ir diskai

### Kaip pakeisti DNS, bendrinti Wi-Fi arba patikrinti ryšio greitį?

DNS yra skiltyje _Nustatymai > Tinklas > DNS_, _Nustatymai > Tinklas > QR Code_ parodo kodą, kurį telefonas gali nuskaityti ir prisijungti prie jūsų Wi-Fi, o _Aktyvinti > Greičio testas > Tinklo greičio testas_ pamatuoja jūsų ryšį. Žr. [tinklas](36-networking.md).

### Kaip patikrinti, koks greitas mano diskas?

_Aktyvinti > Greičio testas > Disko greičio testas_ matuoja tiesioginį skaitymo ir rašymo greitį jūsų diske, arba terminale paleiskite `omarchy disk speedtest`.

## Spausdintuvai ir ekranai

### Kaip pridėti spausdintuvą?

Spausdinimas yra nustatytas ir veikia iš karto, bet tinkle esantys spausdintuvai patys neatsiranda, tad kiekvieną pridedate patys:

1. Iš programų tinklelio (`Super + Alt + Space`) atidarykite _Spausdinimo nustatymai_.
2. Pasirinkite _Pridėti_ ir skirkite akimirką paieškai. Per USB prijungtas spausdintuvas ir dauguma tinklo spausdintuvų bus rasti už jus.
3. Jei jūsiškio sąraše nėra, pasirinkite _Tinklo spausdintuvas > Internet Printing Protocol (ipp)_ ir įveskite jo adresą. Spausdintuvo ekranas arba jo tinklalapis pasakys, koks jis yra, paprastai maždaug toks kaip `192.168.1.50` su eile `ipp/print`.
4. Pasirinkite _Pirmyn_ ir pasirinkite tvarkyklę. Šiuolaikiniam spausdintuvui geriausiai tinka be tvarkyklių veikiantis _IPP Everywhere_ profilis, o senesniam reikia jo modelio tvarkyklės.

Dešiniuoju pelės mygtuku spustelėkite spausdintuvą ir pasirinkite _Nustatyti kaip numatytąjį_, kad parinktumėte, kurį jūsų programos pasieks pirmiausia, ir _Ypatybės_, kad nustatytumėte popieriaus dydį, dvipusį spausdinimą ir kokybę.

Spausdinimas į PDF failą veikia be jokio spausdintuvo.

### Kaip priversti veikti garsiakalbius + internetinę kamerą mano Apple Studio Display?

Galėtumėte pagalvoti, kad viskas turėtų veikti tiesiog prijungus USB-C, bet, deja, taip nėra. Sprendimas, kurį radau, kad viskas veiktų patikimai, yra naudoti [WJESOG DisplayPort + USB-A => USB-C kabelį](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada garsiakalbiai ir internetinė kamera veikia kaip iš pypkės.

Apple ekranų (tiek Studio, tiek XDR) ryškumo valdymas yra integruotas, įprastais klaviatūros ryškumo klavišais. Žr. [monitoriai](34-monitors.md#apple-displays).

## Failai

### Kaip pakeisti, kur įrašomos ekrano nuotraukos arba ekrano įrašai?

Įrašytos ekrano nuotraukos pagal numatytuosius nustatymus keliauja į `~/Pictures/Screenshots`. Kad naudotumėte kitą katalogą, įtraukite tai į failą kataloge `~/.config/uwsm/env.d/` (pvz., `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Tą patį galite padaryti ekrano įrašams, naudodami `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekrano nuotraukų įrankis, savo ekrano nuotraukų katalogą sukuria automatiškai. Ekrano įrašų katalogą sukurkite patys, tada paleiskite Omarchy iš naujo, kad bet kuris pakeitimas įsigaliotų.
