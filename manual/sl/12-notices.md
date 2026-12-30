# Obvestila in prikazi

Obvestila aplikacij in samega sistema Omarchy pristanejo v zgornjem desnem kotu zaslona v fokusu, razen če jih vaša tema postavi drugam. Prikazi so obvestila, ki jih zahtevate z bližnjico: datum in čas, stanje baterije in trenutno vreme.

## Obvestila

Obvestila iste aplikacije ali spletnega mesta se zložijo v komplet, tako da klepetav kanal na Slacku ne potisne vašega neuspelega gradbenega opravila z zaslona. Nad kompletom zadržite kazalec, da ga razpnete; medtem ko berete, pod vaš kazalec ne zdrsne nič novega. Kliknite kartico, da skočite tja, od koder je prišla. Za opustitev kliknite z desno tipko, kliknite s srednjo tipko ali pritisnite ✕.

Kartice ponujajo, kar prinašajo: _Kopiraj kodo_ za potrditvene kode (te se ne hranijo v [zgodovini odložišča](11-unified-clipboard-history.md) in se po minuti izbrišejo) ter vse gumbe, ki jih zagotovi aplikacija. Povezave v besedilu obvestila se odprejo ob kliku.

### Bližnjice za obvestila

| Bližnjica | Funkcija |
| --- | --- |
| `Super + ,` | Opustite najnovejše obvestilo ali odprite, na kar kaže, kadar to ponuja |
| `Super + Alt + ,` | Opustite samo zadnje |
| `Super + Shift + ,` | Opustite vsa |
| `Super + Shift + Alt + ,` | Odprite zgodovino |
| `Super + Ctrl + ,` | Upravljajte obvestila s tipkovnico |
| `Super + Ctrl + Alt + ,` | Utišajte obvestila ali prenehajte z utišanjem |

`Super + Ctrl + ,` vam omogoča uporabo obvestil brez miške. Najnovejše obvestilo je izbrano, njegovi gumbi pa so oštevilčeni: pritisnite številko, da uporabite enega, `Return`, da kliknete obvestilo, `↑` in `↓`, da se premikate med obvestili, `Delete`, da eno opustite, in `Esc`, da tipkovnico vrnete. Po nekaj sekundah nedejavnosti se tudi samo sprosti.

### Utišanje obvestil

`Super + Ctrl + Alt + ,` utiša obvestila (ne moti). Medtem ko je vklopljeno, se nič ne prikaže, v zgornji vrstici pa sedi prečrtan zvonec, ki vas opominja, zakaj je namizje utihnilo. Na voljo je tudi pod _Sprožilec > Preklop_ v meniju Omarchy, skupaj z drugimi [preklopi](16-toggles-idle-screensaver.md).

Tri vrste sporočil vseeno prodrejo skozi: lastne potrditve sistema Omarchy za nekaj, kar ste pravkar storili ("Tema spremenjena", "Posnetek zaslona shranjen"), kritična opozorila, poslana iz ukazne vrstice, in potrditvene kode. Aplikacije za klepet, ki vse označijo kot kritično, da se na silo postavijo pred vas, se ne štejejo.

Obvestila se na enak način zadržijo, medtem ko je okno na tem zaslonu v celozaslonskem načinu, tako da igra ali videoposnetek ni prekinjen.

Vendar se nič ne izgubi. Zadnjih nekaj jih, zadržanih ali ne, vrnete na zaslon s `Super + Shift + Alt + ,`. Zgodovina se hrani en dan.

## Prikazi na bližnjico

### Datum in čas

`Super + Ctrl + Alt + T`

![Prikaz z dnevom, časom, datumom in številko tedna](images/notice-datetime.webp)

### Vreme

`Super + Ctrl + Alt + W`

![Vremenski prikaz s trenutno temperaturo, vetrom, vlažnostjo in tridnevno napovedjo](images/notice-weather.webp)

Lokacija se zazna na podlagi vašega naslova IP, kar je običajno dovolj blizu, vendar ne vedno. Določite jo lahko natančneje z `omarchy weather location --set Malibu` ali pa bodite povsem natančni z dodajanjem koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Zaženite `omarchy weather location` samostojno, da vidite, kje meni, da ste, in `--clear`, da se vrnete na samodejno zaznavanje.

Enote (°C ali °F) sledijo državi pripetega kraja, kadar je ta shranjena, izbira predloga iskanja pa njegovo državo shrani namesto vas. Iz terminala podajte dvočrkovno kodo države: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ohrani Melbourne v °C, tudi ko je vaš sistemski jezik ameriška angleščina. Brez shranjene države enote sledijo državi, ki jo sporoči vremenska storitev, nato pa jeziku in oblikam vašega sistema.

### Baterija

`Super + Ctrl + Alt + B`

![Prikaz z odstotkom baterije, časom do polne napolnjenosti in porabo energije](images/notice-battery.webp)
