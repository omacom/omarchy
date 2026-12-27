# DUK

Trumpi atsakymai į klausimus, kuriuos žmonės užduoda pirmosiomis savaitėmis, su nuoroda į skyrių, kuriame pateikiama visa istorija. Jei kas nors sugedo, o ne tiesiog nežinote, žr. [Trikčių šalinimas](50-troubleshooting.md).

## Pirmoji diena

### Kaip atidaryti meniu arba paleisti programą?

Paspauskite `Super + Space`. Taip atidaromas Omarchy meniu, kuris kartu yra ir programų paleidimo priemonė: pradėkite rašyti programos pavadinimą ir paspauskite `Enter`. `Super + Alt + Space` visas programas parodo tinkleliu. Žr. [langai ir darbo sritys](08-navigation.md).

### Kaip uždaryti langą?

`Super + W`. Kaip perkelti, keisti dydį ir visa kita, žr. [langai ir darbo sritys](08-navigation.md).

### Kaip pamatyti visus sparčiuosius klavišus?

`Super + K` ekrane parodo visus pagrindinius. Visą sąrašą žr. [spartieji klavišai](10-hotkeys.md).

### Kaip įdiegti programą?

Omarchy meniu pasirinkite _Įdiegti > Paketas_ ir įveskite jos pavadinimą. Jei jos ten nėra, pabandykite _Įdiegti > AUR_. Žr. [programinės įrangos diegimas ir šalinimas](17-other-packages.md).

### Kaip atsikratyti visos papildomos programinės įrangos?

Jei nenorite tokių programų kaip Obsidian ar LibreOffice ar jokios kitos iš anksto įdiegtos programinės įrangos, galite ją labai lengvai pašalinti:

- **Po vieną paketą:** paleiskite _Pašalinti > Paketas_, kad pamatytumėte kiekvieną įdiegtą paketą. Klavišu `Tab` pasirinkite visus, kuriuos norite pašalinti, tada klavišu `Return` pašalinkite viską, ką pasirinkote.
- **Žiniatinklio programos:** naudodami _Pašalinti > Žiniatinklio programa_ pašalinkite visas iš anksto įdiegtas žiniatinklio programas, kurių nenorite.
- **Viską iš karto:** paleiskite _Pašalinti > Iš anksto įdiegtos programos_, kad vienu ypu išvalytumėte visus iš anksto įdiegtus priedus (žiniatinklio programas, TUI ir pasirenkamas programas). Spartieji klavišai, kuriais jos buvo paleidžiamos, dings kartu su jomis, tad jums liks švarus susiejimų rinkinys, kurį galėsite užpildyti savais skiltyje _Sąranka > Klaviatūra > Klavišų susiejimai_.

### Kaip atšaukti nepavykusį atnaujinimą?

Paleiskite sistemą iš momentinės kopijos, kurią Omarchy padarė prieš atnaujinimą. Žr. [sistemos momentinės kopijos](48-system-snapshots.md).

### Kaip pakeisti slaptažodį?

_Atnaujinti > Slaptažodis_ Omarchy meniu kartu pakeičia jūsų prisijungimo slaptažodį ir disko slaptažodį. Žr. [sauga](49-security.md#changing-your-passwords).

### Kaip naudoti Omarchy greta Windows?

Žr. [dvigubas paleidimas su Windows](04-dual-boot-install.md). Jei vietoj to norite paleisti Windows Omarchy viduje, žr. [Windows VM](24-windows-vm.md).

## Klaviatūra, laikrodis ir regionas

### Kaip perjungti klaviatūros išdėstymus?

Omarchy meniu skiltyje _Sąranka > Klaviatūra > Išdėstymai_ pasirinkite norimus išdėstymus, tada spauskite `Super + I`, kad juos perjungtumėte paeiliui, ir `Super + Shift + I`, kad grįžtumėte atgal. Viršutinė juosta rodo dabartinį išdėstymą, kai turite daugiau nei vieną, ir taip pat galite jį spustelėti, kad perjungtumėte. Žr. [Klaviatūra, pelė, jutiklinis kilimėlis](35-keyboard-mouse-trackpad.md).

### Kaip pakeisti laikrodžio formatą į 12 valandų?

Dešiniuoju pelės mygtuku spustelėkite laikrodį viršutinėje juostoje, kad perjungtumėte įprastus formatus, įskaitant 12 valandų. Formatą taip pat galite nustatyti tiesiogiai:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Tai parodys sekmadienis 10:55 AM.

### Kaip pakeisti laiko juostą?

Omarchy meniu paleiskite _Sąranka > Regionas > Laiko juosta_ ir pasirinkite iš sąrašo. Jei laiko juosta teisinga, bet pats laikrodis nukrypo, _Atnaujinti > Laikas_ už jus iš naujo paleis laiko sinchronizavimą.

## Tinklas ir diskai

### Kaip pakeisti DNS, bendrinti Wi-Fi arba patikrinti ryšio spartą?

DNS yra skiltyje _Sąranka > Tinklas > DNS_, _Sąranka > Tinklas > QR Code_ rodo kodą, kurį telefonas gali nuskaityti, kad prisijungtų prie jūsų Wi-Fi, o _Paleidiklis > Spartos testas > Tinklas_ matuoja jūsų ryšį. Žr. [tinklas](36-networking.md).

### Kaip patikrinti, kokia mano disko sparta?

_Paleidiklis > Spartos testas > Diskas_ matuoja tiesioginę skaitymo ir rašymo spartą jūsų diske arba `omarchy disk speedtest` iš terminalo.

## Spausdintuvai ir ekranai

### Kaip pridėti spausdintuvą?

Spausdinimas yra nustatytas ir veikia iš karto, bet tinkle esantys spausdintuvai patys neatsiranda, tad kiekvieną pridedate patys:

1. Atidarykite _Spausdinimo nustatymai_ iš programų tinklelio (`Super + Alt + Space`).
2. Pasirinkite _Pridėti_ ir skirkite akimirką paieškai. Per USB prijungtas spausdintuvas ir dauguma tinklo spausdintuvų bus rasti už jus.
3. Jei jūsiškio sąraše nėra, pasirinkite _Tinklo spausdintuvas > Internet Printing Protocol (ipp)_ ir įveskite jo adresą. Spausdintuvo ekranas arba jo tinklalapis pasakys, koks jis yra, paprastai kažkas panašaus į `192.168.1.50` su eile `ipp/print`.
4. Pasirinkite _Pirmyn_ ir pasirinkite tvarkyklę. Šiuolaikiniam spausdintuvui geriausiai tinka be tvarkyklės veikiantis _IPP Everywhere_ profilis, o senesniam reikia paties modelio tvarkyklės.

Dešiniuoju pelės mygtuku spustelėkite spausdintuvą ir pasirinkite _Nustatyti kaip numatytąjį_, kad pasirinktumėte, kurį jūsų programos pasieks pirmiausia, ir _Ypatybės_, kad nustatytumėte popieriaus dydį, dvipusį spausdinimą ir kokybę.

Spausdinimas į PDF failą veikia be jokio spausdintuvo.

### Kaip priversti veikti garsiakalbius + internetinę kamerą mano Apple Studio Display ekrane?

Galėtumėte pamanyti, kad viskas turėtų veikti tiesiog prijungus USB-C, bet, deja, taip nėra. Sprendimas, kurį radau, kad tai veiktų patikimai, yra naudoti [WJESOG DisplayPort + USB-A => USB-C kabelį](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada garsiakalbiai ir internetinė kamera veikia puikiai.

Ryškumo valdymas Apple ekranams (tiek Studio, tiek XDR) yra įmontuotas, įprastais klaviatūros ryškumo klavišais. Žr. [monitoriai](34-monitors.md#apple-displays).

## Failai

### Kaip pakeisti, kur išsaugomos ekrano nuotraukos arba ekrano įrašai?

Išsaugotos ekrano nuotraukos pagal numatytuosius nustatymus patenka į `~/Pictures/Screenshots`. Norėdami naudoti kitą katalogą, pridėkite tai į failą, esantį `~/.config/uwsm/env.d/` (pvz., `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Tą patį galite padaryti ekrano įrašams, naudodami `OMARCHY_SCREENRECORD_DIR`.

Omasnap, ekrano nuotraukų įrankis, savo ekrano nuotraukų katalogą sukuria automatiškai. Ekrano įrašų katalogą sukurkite patys, tada iš naujo paleiskite Omarchy, kad bet kuris pakeitimas įsigaliotų.
