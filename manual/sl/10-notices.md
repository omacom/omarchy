# Obvestila

Obvestila pristanejo v zgornjem desnem kotu zaslona v fokusu. Z obvestili prek bližnjic lahko tudi hitro dostopate do datuma in ure, stanja baterije in trenutnega vremena.

## Obvestila

Obvestila iz iste aplikacije ali spletnega mesta se zložijo v komplet, tako da zgovoren kanal v Slacku ne odrine vaše napake pri gradnji z zaslona. Pomaknite kazalec nad komplet, da ga razgrnete; medtem ko berete, se pod vaš kazalec ne prikrade nič novega. Kliknite kartico, da skočite tja, od koder je prišla, z desnim klikom, srednjim klikom ali klikom na ✕ pa jo zavrnite.

Kartice ponujajo tisto, kar prinašajo: _Kopiraj kodo_ za potrditvene kode (ki se ne shranijo v [zgodovino odložišča](08-unified-clipboard-history.md) in se po minuti počistijo), poleg tega pa še vse gumbe, ki jih zagotovi aplikacija. Povezave v besedilu obvestila se odprejo ob kliku.

`Super + ,` zavrne najnovejše obvestilo ali odpre tisto, na kar kaže, kadar to ponuja, `Super + Alt + ,` zavrne samo zadnje, `Super + Shift + ,` zavrne vsa, `Super + Shift + Alt + ,` pa odpre zgodovino. Če jih želite uporabljati brez miške, pritisnite `Super + Ctrl + ,`. Izbrano je najnovejše obvestilo, njegovi gumbi pa so oštevilčeni: pritisnite številko, da uporabite enega, `Enter`, da kliknete obvestilo, `↑` in `↓`, da se premikate med obvestili, `Delete`, da eno zavrnete, in `Esc`, da tipkovnico vrnete. Po nekaj sekundah nedejavnosti se sprosti tudi samo.

Utišanje obvestil jih zadrži, razen Omarchyjevih lastnih potrditev, nujnih opozoril in potrditvenih kod, ki ste jih pravkar zahtevali. Obvestila se na enak način zadržijo, kadar je okno na tem zaslonu v celozaslonskem načinu, tako da igra ali videoposnetek ni prekinjen. Zadnjih nekaj jih, zadržanih ali ne, vrnete na zaslon s `Super + Shift + Alt + ,`. Zgodovina se hrani en dan.

## Obvestila prek bližnjic

### Datum in ura

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Vreme

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokacija se zazna iz vašega naslova IP, kar je običajno dovolj blizu, ne pa vedno. Pripnete jo lahko z `omarchy weather location --set Malibu`, natančno pa jo določite z dodanimi koordinatami: `omarchy weather location --set Malibu 34.0259,-118.7798`. Zaženite `omarchy weather location` samostojno, da vidite, kje meni, da ste, in `--clear`, da se vrnete na samodejno zaznavanje.

Enote sledijo državi pripetega kraja, kadar je shranjena, z izbiro predloga pri iskanju pa se njegova država shrani za vas. Iz CLI podajte dvočrkovno kodo: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ohrani Melbourne v °C v seji `en_US`, tudi kadar wttr.in ni na voljo. Brez shranjene države enote sledijo državi, ki jo javi wttr.in, nato pa področnim nastavitvam seje.

### Baterija

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
