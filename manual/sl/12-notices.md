# Obvestila in prikazi

Obvestila aplikacij in samega sistema Omarchy pristanejo v zgornjem desnem kotu zaslona v fokusu. Prikazi so obvestila, ki jih prikličete z bližnjico: datum in čas, stanje baterije in trenutno vreme.

## Obvestila

Obvestila iste aplikacije ali spletnega mesta se zložijo v komplet, tako da klepetav kanal na Slacku ne potisne obvestila o neuspeli gradnji z zaslona. Z miško se ustavite nad kompletom, da se razpre; med branjem pod vaš kazalec ne zdrsne nič novega. Kliknite kartico, da skočite tja, od koder je prišla. Za opustitev kliknite z desno tipko, s srednjo tipko ali zadajte ✕.

Kartice ponudijo, kar nosijo: _Copy code_ za verifikacijske kode (te se ne hranijo v [zgodovini odložišča](11-unified-clipboard-history.md) in se po minuti izbrišejo) ter vse gumbe, ki jih zagotovi aplikacija. Povezave v besedilu obvestila se ob kliku odprejo.

### Bližnjice za obvestila

| Bližnjica | Funkcija |
| --- | --- |
| `Super + ,` | Opusti najnovejše obvestilo ali odpri, kamor kaže, kadar to ponuja |
| `Super + Alt + ,` | Opusti samo zadnje |
| `Super + Shift + ,` | Opusti vsa |
| `Super + Shift + Alt + ,` | Odpri zgodovino |
| `Super + Ctrl + ,` | Upravljaj obvestila s tipkovnico |
| `Super + Ctrl + Alt + ,` | Utišaj obvestila ali prenehaj z utišanjem |

`Super + Ctrl + ,` vam omogoča uporabo obvestil brez miške. Izbrano je najnovejše obvestilo, njegovi gumbi pa so oštevilčeni: pritisnite številko, da uporabite gumb, `Return` za klik obvestila, `↑` in `↓` za premikanje med obvestili, `Delete` za opustitev enega in `Esc`, da tipkovnico vrnete. Po nekaj sekundah nedejavnosti se tudi samo sprosti.

### Utišanje obvestil

`Super + Ctrl + Alt + ,` utiša obvestila (ne moti). Medtem ko je vklopljeno, se nič ne pojavi, v zgornji vrstici pa sedi prečrtan zvonec, ki vas opominja, zakaj je namizje utihnilo. Na voljo je tudi pod _Trigger > Toggle_ v meniju Omarchy, skupaj z drugimi [preklopi](16-toggles-idle-screensaver.md).

Tri vrste sporočil vseeno pridejo skozi: lastna potrdila sistema Omarchy za nekaj, kar ste pravkar storili ("Theme changed", "Screenshot saved"), kritična opozorila, poslana iz ukazne vrstice, in verifikacijske kode. Aplikacije za klepet, ki vse označijo kot kritično, da se na silo postavijo pred vas, se ne štejejo.

Obvestila se na enak način zadržijo, kadar je okno na tem zaslonu čez cel zaslon, tako da igra ali videoposnetek ni prekinjena.

Nič pa se ne izgubi. Zadnjih nekaj jih lahko vrnete na zaslon, zadržanih ali ne, s `Super + Shift + Alt + ,`. Zgodovina se hrani en dan.

## Prikazi na bližnjico

### Datum in čas

`Super + Ctrl + Alt + T`

![Prikaz z dnevom, časom, datumom in številko tedna](images/notice-datetime.webp)

### Vreme

`Super + Ctrl + Alt + W`

![Vremenski prikaz s trenutno temperaturo, vetrom, vlažnostjo in tridnevno napovedjo](images/notice-weather.webp)

Lokacija se zazna iz vašega naslova IP, kar je običajno dovolj blizu, ne pa vedno. Lahko jo natančneje določite z `omarchy weather location --set Malibu` ali ji boste povsem natančni z dodanimi koordinatami: `omarchy weather location --set Malibu 34.0259,-118.7798`. Zaženite `omarchy weather location` samostojno, da vidite, kje meni, da ste, in `--clear` za vrnitev na samodejno zaznavanje.

Enote (°C ali °F) sledijo državi pripetega kraja, kadar je ta shranjen, in izbira predloga pri iskanju njegovo državo shrani za vas. Iz terminala podajte dvočrkovno kodo države: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ohrani Melbourne v °C tudi, kadar je jezik vašega sistema ameriška angleščina. Brez shranjene države enote sledijo državi, ki jo sporoči vremenska storitev, nato pa jeziku in oblikam zapisa vašega sistema.

### Baterija

`Super + Ctrl + Alt + B`

![Prikaz z odstotkom baterije, časom do polne napolnjenosti in porabo energije](images/notice-battery.webp)
