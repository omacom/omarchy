# Obvestila

Obvestila pristanejo v zgornjem desnem kotu zaslona v fokusu. Z bližnjicami za obvestila lahko tudi hitro dostopate do datuma in časa, stanja baterije in trenutnega vremena.

## Obvestila

Obvestila iste aplikacije ali spletnega mesta se zložijo v komplet, tako da klepetav kanal Slack ne potisne vašega neuspelega gradnje z zaslona. Nad kompletom podržite kazalec, da ga razprete; medtem ko berete, pod vaš kazalec ne zdrsne nič novega. Kliknite kartico, da skočite tja, od koder je prišla, z desnim klikom, srednjim klikom ali s pritiskom na ✕ pa jo zaprete.

Kartice ponujajo, kar prinašajo: _Kopiraj kodo_ za potrditvene kode (ki se ne shranijo v [zgodovino odložišča](08-unified-clipboard-history.md) in se po minuti izbrišejo) ter vse gumbe, ki jih zagotovi aplikacija. Povezave v besedilu obvestila se odprejo ob kliku.

`Super + ,` zapre najnovejše obvestilo ali odpre tisto, na kar kaže, kadar to ponuja, `Super + Alt + ,` zapre samo zadnje, `Super + Shift + ,` zapre vsa, `Super + Shift + Alt + ,` pa odpre zgodovino. Če jih želite uporabiti brez miške, pritisnite `Super + Ctrl + ,`. Izbrano je najnovejše obvestilo, njegovi gumbi pa so oštevilčeni: pritisnite številko, da uporabite enega od njih, `Enter`, da kliknete obvestilo, `↑` in `↓`, da se premikate med obvestili, `Delete`, da zaprete eno od njih, in `Esc`, da tipkovnico vrnete nazaj. Po nekaj sekundah nedejavnosti se tudi samo od sebe sprosti.

Utišanje obvestil jih zadrži, razen lastnih potrditev sistema Omarchy, nujnih opozoril in potrditvenih kod, ki ste jih pred trenutkom zahtevali. Zadnjih nekaj jih vrnete na zaslon, ne glede na to, ali so bila zadržana ali ne, z `Super + Shift + Alt + ,`. Zgodovina se hrani en dan.

## Obvestila na bližnjice

### Datum in čas

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Vreme

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokacija se določi iz vašega naslova IP, kar je običajno dovolj natančno, vendar ne vedno. Lahko jo pripnete z `omarchy weather location --set Malibu` ali ste povsem natančni z dodajanjem koordinat: `omarchy weather location --set Malibu 34.0259,-118.7798`. Zaženite `omarchy weather location` samostojno, da vidite, kje meni, da ste, in `--clear`, da se vrnete na samodejno zaznavanje.

Kadar je shranjen pripet kraj, enote sledijo državi tega kraja, z izbiro predloga iskanja pa se njegova država shrani namesto vas. Iz CLI podajte dvopismensko kodo: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` ohrani Melbourne v °C v seji `en_US`, tudi kadar wttr.in ni na voljo. Brez shranjene države enote sledijo državi, ki jo sporoči wttr.in, nato pa jeziku seje.

### Baterija

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
