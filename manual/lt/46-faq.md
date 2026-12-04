# DUK

### Kaip perjungti klaviatūros išdėstymus?

Pasirinkite norimus išdėstymus Omarchy meniu skiltyje _Sąranka > Klaviatūra > Klaviatūros įvestys_, tada spauskite `Super + I`, kad juos perjungtumėte vienas po kito, o `Super + Shift + I` — kad grįžtumėte atgal. Kai turite daugiau nei vieną, juostoje rodomas dabartinis išdėstymas, ir jį taip pat galite perjungti spustelėdami. Daugiau žr. [Klaviatūra, pelė, jutiklinis kilimėlis](34-keyboard-mouse-trackpad.md).

### Kaip pakeisti laikrodžio formatą į 12 valandų?

Dešiniuoju pelės mygtuku spustelėkite laikrodį juostoje, kad perjungtumėte įprastus formatus, įskaitant 12 valandų formatus. Formatą taip pat galite nustatyti tiesiogiai:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Bus rodoma Sekmadienis 10:55 AM.

### Kaip pakeisti laiko juostą?

Paleiskite Omarchy meniu _Sąranka > Regionas > Laiko juosta_ ir pasirinkite iš sąrašo. Jei laiko juosta teisinga, bet pats laikrodis nuslydo, _Atnaujinimas > Laikas_ už jus iš naujo paleis laiko sinchronizavimą.

### Kaip pakeisti DNS, bendrinti Wi-Fi ar patikrinti ryšio greitį?

Visa tai yra skiltyje [Tinklas](35-networking.md).

### Kaip patikrinti, koks greitas mano diskas?

_Paleidiklis > Greičio testas > Disko greičio testas_ matuoja tiesioginį jūsų disko skaitymo ir rašymo greitį, arba terminale paleiskite `omarchy disk speedtest`.

### Kaip pridėti spausdintuvą?

Spausdinimas jau nustatytas ir veikia iš karto, o kiekvieną spausdintuvą pridedate patys iš _Spausdinimo nustatymai_ programų paleidyklėje (`Super + Alt + Space`).

Pasirinkite _Pridėti_ ir duokite akimirką paieškai: per USB prijungtas spausdintuvas ir dauguma tinklo spausdintuvų randami už jus. Jei jūsų nėra sąraše, pasirinkite _Tinklo spausdintuvas > Internet Printing Protocol (ipp)_ ir įveskite jo adresą — spausdintuvo ekranas arba jo tinklalapis pasakys, koks jis yra, paprastai maždaug `192.168.1.50` su eile `ipp/print`. Tada _Pirmyn_ pasiūlys tvarkyklę, kur šiuolaikiniam spausdintuvui geriausiai tinka be tvarkyklės veikiantis _IPP Everywhere_ profilis, o senesniam reikia paties modelio tvarkyklės.

Dešiniuoju pelės mygtuku spustelėkite spausdintuvą ir pasirinkite _Nustatyti kaip numatytąjį_, kad pasirinktumėte, kurį programos pasiektų pirmiausia, ir _Ypatybės_, kad nustatytumėte popieriaus dydį, dvipusį spausdinimą ir kokybę.

Automatinis aptikimas, kai tinklo spausdintuvai atsiranda jų nepridėjus, laikinai išjungtas, kol jis pertvarkomas, todėl pirmąjį veiksmą aukščiau atliekate jūs, o ne automatiškai. Spausdinti į PDF failą galima apskritai be jokio spausdintuvo.

### Kaip pakeisti, kur išsaugomos ekrano kopijos ar ekrano įrašai?

Išsaugotos ekrano kopijos pagal numatytuosius nustatymus patenka į `~/Pictures/Screenshots`. Norėdami naudoti kitą katalogą, įtraukite tai į failą kataloge `~/.config/uwsm/env.d/` (pvz., `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Tą patį galite padaryti ekrano įrašams, naudodami `OMARCHY_SCREENRECORD_DIR`.

Omasnap automatiškai sukuria savo ekrano kopijų katalogą. Ekrano įrašų katalogą sukurkite patys, tada iš naujo paleiskite Omarchy, kad bet kuris iš šių aplinkos pakeitimų įsigaliotų.

### Kaip priversti veikti garsiakalbius + internetinę kamerą mano Apple Studio Display?

Galėtumėte pagalvoti, kad viskas turi veikti tiesiog prijungus USB C, bet, deja, tai ne tas atvejis. Sprendimas, kurį radau, kad tai veiktų patikimai, yra naudoti [WJESOG DisplayPort + USB-A => USB-C kabelį](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Tada garsiakalbiai ir internetinė kamera veikia kaip iš pypkės.

Atminkite, kad Omarchy turite integruotą Apple ekranų (tiek Studio, tiek XDR) ryškumo valdymą įprastais klaviatūros ryškumo mygtukais.

### Kaip atsikratyti visos papildomos programinės įrangos?

Jei nenorite programų, tokių kaip Obsidian ar LibreOffice, ar bet kurios kitos iš anksto įdiegtos medžiagos, galite ją labai lengvai pašalinti.

Paleiskite _Pašalinti > Paketas_, kad pamatytumėte kiekvieną įdiegtą paketą. Tada mygtuku tab galite pasirinkti bet kurį paketą, kurį norite pašalinti, ir mygtuku return pradėti šalinti viską, ką pasirinkote.

Ir galite naudoti Omarchy meniu _Pašalinti > Žiniatinklio programėlė_, kad pašalintumėte visas iš anksto įdiegtas žiniatinklio programėles, kurių nenorite.

Arba paleiskite _Pašalinti > Iš anksto įdiegti_, kad vienu ypu iššluotumėte visus iš anksto įdiegtus priedus — žiniatinklio programėles, TUI ir pasirenkamas programas. Jas paleidę spartieji klavišai dingsta kartu su jomis, todėl liekate su švariu susiejimų lapu, kurį galite užpildyti savaisiais faile `~/.config/hypr/bindings.lua`.

---

Dėl klaidų ir neveikiančių dalykų žr. [Trikčių šalinimo skyrių](45-troubleshooting.md).
