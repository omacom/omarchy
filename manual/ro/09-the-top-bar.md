# Bara superioară

Fâșia de-a lungul părții de sus a ecranului tău este bara superioară. Afișează spațiile tale de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura parte a desktopului care rămâne mereu pe ecran, așa că merită să știi ce fac toate acele mici simboluri.

Bara superioară face parte din shell-ul Omarchy, programul unic care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect ca temă cu toate celelalte și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce conține în mod implicit

Bara superioară are trei secțiuni:

- **Stânga:** sigla Omarchy (care deschide meniul Omarchy) și indicatorii spațiilor de lucru.
- **Centru:** [indicatorii](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și un indicator de actualizare Omarchy.
- **Dreapta:** zona de notificare a sistemului (pictograme de la aplicațiile care rulează), dispunerea tastaturii, agenții, bluetooth, audio, rețeaua, afișajul și alimentarea.

![Partea stângă a barei superioare: sigla Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Partea centrală a barei superioare: indicatorii de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Partea dreaptă a barei superioare: zona de notificare, apoi agenții, bluetooth, audio, afișajul, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre ele apar doar atunci când au ceva de spus:

- Dispunerea tastaturii apare doar dacă ai configurat mai multe dispuneri sau metode de introducere.
- Indicatorul de actualizare apare doar atunci când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta cât timp camera ta web este în uz, cu gamma, contrast și saturație pentru imaginea acesteia.
- Un widget Shure MV7+ apare în dreapta cât timp acel microfon este conectat.

## Folosirea clicurilor

Aproape fiecare widget face ceva la clic stânga, dreapta și de mijloc, iar mai multe răspund la derulare. Aceasta este partea pe care oamenii o ratează: butoanele din dreapta și din mijloc sunt locul în care se ascunde multă treabă bună.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendar | Schimbă ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătare |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătare |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panou audio · derulare: volum de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Comută radioul | — |
| Afișaj | Panoul de afișaj | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Comută procentul bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta albumului | Mijloc: următorul · derulare: anterior/următor |
| Agenți | Panoul Agenți | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Zona de notificare | Treci cu mouse-ul peste ea pentru a dezvălui sertarul | Clic dreapta pe chevron pentru gestionare | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în acel tabel se află pe bara ta superioară din start. Widgetul media (ce se redă acum, cu o piesă și un artist care derulează) și widgetul pentru microfon sunt ambele integrate, dar dezactivate în mod implicit. Adaugă-le dacă le vrei, așa cum este descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Dacă dai clic pe o pictogramă din bara superioară, se deschide un panou, care este o fereastră pop-up adevărată, cu cursoare, liste și navigare de la tastatură, nu un sfat explicativ. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești un simbol de 16 pixeli:

| Tastă rapidă | Panou |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rețea |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Afișaj |
| `Super + Ctrl + P` | Alimentare |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | Ceas mondial |
| `Super + Ctrl + X` | Agenți |
| `Super + Ctrl + 1-9` | Comută al n-lea panou din secțiunea din dreapta |

Bluetooth, Audio, Display și Power se află și în meniul Omarchy, la _Setup > Hardware_, iar Wi-Fi la _Setup > Network_, fiecare atât timp cât pictograma sa se află pe bară.

Panourile nu sunt simple afișaje de informații. Ele sunt locul în care chiar faci lucrul respectiv:

- **Audio** are un cursor pentru volumul principal, un selector de dispozitiv de ieșire și un mixer per aplicație, așa că poți da mai încet acea filă de browser fără să atingi tot restul.
- **Network** caută rețele Wi-Fi, afișează puterea semnalului, se conectează și îți permite să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele, cu conectare/deconectare și nivelurile bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Power** arată nivelul de încărcare, dimensiunea și starea de sănătate ale bateriei tale și câtă baterie a consumat ultima repaus. Consemnează într-un grafic ultimele 24 de ore de nivel al bateriei și de timp cu alimentarea conectată (treci cu mouse-ul peste o oră pentru a vedea cât a consumat), alături de timpul tău cu ecranul pornit. De asemenea, limitează încărcarea pentru a menaja bateria (cu o încărcare unică până la 100% pentru atunci când călătorești) și comută profilurile de alimentare (reține o alegere separată pentru baterie și pentru AC).
- **Display** arată câte un afișaj o dată, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale acestuia. Cu mai multe ecrane, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul pentru a le aranja, dă clic dreapta pe unul pentru a-l roti sau comută întreaga configurație între Extend și Mirror. Vezi [monitoarele](34-monitors.md) pentru mai multe detalii.
- **Clock** deschide o grilă lunară cu numere de săptămâni ISO și navigare între luni.
- **World clock** păstrează câte un rând pentru fiecare oraș, cu vremea lui și cu cum îi merge ziua. Căutarea găsește orașe mici, precum și fusuri orare, așa că Fort Lauderdale este Fort Lauderdale, nu New York. Dacă rândul de sus numește orașul greșit, dă clic pe el și spune unde ești. Alege un loc dintr-un alt fus orar și ceasul sistemului se mută și el acolo, ceea ce este util atunci când călătorești. Treci cu mouse-ul peste un oraș și dă clic pe butonul cu o persoană pentru a spune cine locuiește acolo: nume simple sau identificatori GitHub cu `@` pentru a le aduce și chipurile.

Fiecare panou acceptă atât tastatura, cât și mouse-ul: săgețile navighează, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste zona de notificare, deoarece aceasta nu are un panou propriu. Așa că numărul corespunde pictogramei pe care ai arăta-o cu mouse-ul.

### Tailscale și Dropbox

Încă două widgeturi apar pe bara superioară doar după ce instalezi serviciul corespunzător din _Install > Service_, iar ambele fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o creează din mașinile tale), comută între conturi și alege un nod de ieșire, o mașină prin care traficul tău de internet iese (atât mașinile tale, cât și regiunile Mullvad apar în acea listă).

De asemenea, îți răsfoiește mașinile. Cu una selectată, `s` trimite fișiere către ea prin Taildrop, transferul de fișiere al Tailscale, care este cel mai rapid mod de a muta un fișier pe telefonul tău sau pe un alt laptop. `c` copiază adresa IP a mașinii, `n` numele ei, iar `d` numele ei DNS complet. Pe fiecare rând de mașină există și un buton de trimitere, dacă preferi să dai clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețeaua](36-networking.md) pentru mai multe detalii.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Eliminarea oricăruia dintre servicii îi scoate widgetul înapoi de pe bara superioară.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Ambele se deschid și de la pictogramele lor din bara superioară.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. Asta înseamnă, de obicei, o apăsare lungă pe butonul său de pornire sau Bluetooth, până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Acesta scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi din panou.
3. Găsește dispozitivul sub _AVAILABLE_ și apasă _Pair_.

Asta e tot. Dispozitivul urcă la _CONNECTED_, iar de atunci se reconectează singur atunci când este pornit în apropiere. Cât timp este departe, rămâne în panou sub _PAIRED_, unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_ pentru a o lua de la capăt.

Dacă sunetul continuă să iasă din laptop după ce se conectează căștile, alege-le ca ieșire în panoul Audio.

### Alegerea de unde iese sunetul și unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și fiecare loc în care poate merge sunetul: difuzoarele laptopului, căștile, un monitor prin HDMI, un difuzor Bluetooth. Dă clic pe unul pentru a trimite totul acolo, inclusiv ceea ce se redă deja.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet acum, cu un volum propriu, așa că poți da mai încet o filă de browser sau un joc fără să atingi restul. Apare doar cât timp se redă ceva.

Pe tastatură, tastele de volum și de dezactivare a sunetului fac ce te-ai aștepta, iar `Alt` împreună cu volum mai tare sau mai încet se mișcă în trepte mai fine. `Shift + Mute` sare la următoarea ieșire, care este modul rapid de a comuta între difuzoare și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut între reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, acordă încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La fel ca butoanele panoului |
| `omarchy audio output switch` | Sare la următoarea ieșire |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volumul sau `+1` și `-1` pentru trepte fine |
| `omarchy audio input mute` | Dezactivează sau reactivează microfonul |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanarea](50-troubleshooting.md).

## Indicatori

Micul grup din centru este widgetul de indicatori. Acestea sunt simboluri de stare pentru modurile pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) aflat în așteptare, o înregistrare a ecranului activă și menținerea trează, plus avertismente roșii cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este activată. Ele se aprind atunci când modul este activ și, în rest, stau deoparte. Treci cu mouse-ul chiar lângă ele, acolo unde ar sta cele inactive, iar acelea apar estompat, așa că poți da clic pe unul pentru a-l porni fără să-i știi tasta rapidă. Dacă dai clic pe unul activ, îl oprești la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate în [comutatoare](16-toggles-idle-screensaver.md).

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pentru intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Iar dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai multe widgeturi de indicatori, așa că secțiuni diferite pot afișa subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare pentru a muta lucrurile. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre o altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic urmat de menținere pornește aceeași tragere.
- **Schimbă-i fundalul.** Dă dublu clic stânga pe același spațiu gol pentru a parcurge ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget pentru a-l reordona sau pentru a-l arunca în altă secțiune. Celelalte widgeturi se dau la o parte pentru a face loc acolo unde va ajunge.

Mijlocul barei este o casetă: tot ce se află în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. Cât timp tragi un widget, caseta apare ca un contur sau, atunci când este goală, ca o linie de-a curmezișul barei, iar poți plasa widgetul în ea sau lângă ea. Când o plasare ar ajunge în casetă, caseta se mărește pentru a primi widgetul.

Un widget pe care îl vrei la îndemână, dar nu mereu la vedere, poate merge în sertarul zonei de notificare: trage-l peste zona de notificare, iar sertarul se deschide pentru a-l primi. El stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul său este afișat. Trage-l înapoi pe bară pentru a-l pune la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ are poziția, iar _Background_ alege modul în care este desenată bara: _Opaque_, _Glassy_ (transparentă, cu ceea ce este în spatele ei estompat) sau _Clear_.

Aceleași lucruri au comenzi, ceea ce este ceea ce îți dorești pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pentru a adăuga sau elimina complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` tipărește fiecare widget pe care shell-ul îl cunoaște, împreună cu id-ul său, iar apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ascunderea barei

`Super + Shift + Space` ascunde bara și o aduce înapoi. Panourile și tastele rapide continuă să funcționeze, doar că recuperezi pixelii. Se află și în meniu, la _Appearance > Menu Bar > Hide_.

## Fișierul de configurare

Totul este stocat în `~/.config/omarchy/shell.json`, sub cheia `bar`. Iată o versiune prescurtată:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Fiecare widget este o intrare într-una dintre cele cinci matrice de dispunere, iar setările sale stau inline în acea intrare. Nu există un fișier separat de setări și niciun subobiect `config`. `format`, `formatAlt` (la ce trece clicul dreapta în mod ciclic) și `verticalFormat` ale ceasului se află toate chiar acolo, în `{ "id": "omarchy.clock" }`.

`center` este caseta din mijlocul barei: tot ce se află în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a casetei, motiv pentru care ceasul rămâne exact în centru chiar și atunci când vremea și indicatorul de actualizare vin și pleacă. Pune mai multe widgeturi în `center` și vor fi centrate împreună; las-o goală și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită învățată: **odată ce ai propriul tău `shell.json`, acela este cel care contează**. Până personalizezi ceva, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, îți aparține. Omarchy nu își combină valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare de Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` repune oricând dispunerea livrată, atunci când vrei să o iei de la zero.

Același fișier păstrează și timpii tăi de inactivitate la nivelul superior, în afara cheii `bar`. Vezi [inactivitatea](16-toggles-idle-screensaver.md#idle).
