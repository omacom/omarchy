# Bara superioară

Fâșia de-a lungul părții de sus a ecranului tău este bara superioară. Ea îți arată spațiile de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura parte a desktopului care rămâne mereu pe ecran, așa că merită să știi ce fac toate acele mici glife.

Bara superioară face parte din shell-ul Omarchy, singurul program care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce este pe ea în mod implicit

Bara superioară are trei secțiuni:

- **Stânga:** sigla Omarchy (care deschide meniul Omarchy) și indicatorii spațiilor de lucru.
- **Centru:** [indicatorii](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** tava de sistem (pictograme de la aplicațiile care rulează), dispunerea tastaturii, agenții, bluetooth, audio, rețeaua, ecranul și alimentarea.

![Partea stângă a barei superioare: sigla Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Partea centrală a barei superioare: indicatorii de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Partea dreaptă a barei superioare: tava, apoi agenții, bluetooth, audio, ecranul, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre ele apar doar atunci când au ceva de spus:

- Dispunerea tastaturii apare doar dacă ai configurat mai mult de o dispunere sau o metodă de introducere.
- Insigna de actualizare apare doar atunci când așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta cât timp camera ta web este în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta cât timp acel microfon este conectat.

## Clicurile

Aproape fiecare widget face ceva la clic stânga, dreapta și mijloc, iar mai multe răspund la derulare. Asta e partea pe care oamenii o ratează: pe butoanele din dreapta și din mijloc se ascunde multă treabă bună.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Comută la acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendar | Schimbă ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul cu ceasuri mondiale | Reîmprospătează | Mijloc: reîmprospătare |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătare |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează sunetul microfonului | — | Mijloc: panou audio · derulare: volum de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Comută radioul | — |
| Ecran | Panoul de ecran | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Comută afișarea procentului bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următor |
| Agenți | Panoul Agenți | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Tavă | Treci cursorul peste pentru a dezvălui sertarul | Clic dreapta pe chevron pentru a-l gestiona | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în tabelul acela se află pe bara ta superioară din cutie. Widgetul media (ce se redă acum, cu o piesă și un artist care se derulează) și widgetul pentru microfon sunt amândouă încorporate, dar dezactivate în mod implicit. Adaugă-le dacă le vrei, așa cum este descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Dacă dai clic pe o pictogramă din bara superioară, se deschide un panou, care este o fereastră pop-up adevărată, cu glisoare, liste și navigare de la tastatură, nu un tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

| Tastă rapidă | Panou |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rețea |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ecran |
| `Super + Ctrl + P` | Alimentare |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | Ceas mondial |
| `Super + Ctrl + X` | Agenți |
| `Super + Ctrl + 1-9` | Comută al n-lea panou din secțiunea din dreapta |

Bluetooth, Audio, Display și Power se află și în meniul Omarchy sub _Setup > Hardware_, iar Wi-Fi sub _Setup > Network_, fiecare atâta timp cât pictograma lui este pe bară.

Panourile nu sunt simple afișaje. În ele faci efectiv lucrul respectiv:

- **Audio** are un glisor principal pentru volum, un selector de dispozitiv de ieșire și un mixer pentru fiecare aplicație, așa că poți da mai încet acea singură filă de browser fără să atingi tot restul.
- **Network** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele, cu conectare/deconectare și niveluri ale bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Power** arată încărcarea bateriei tale, dimensiunea și starea ei de sănătate și câtă baterie a consumat ultima suspendare. Reprezintă grafic ultimele 24 de ore de nivel al bateriei și de timp petrecut la alimentare (treci cursorul peste o oră ca să vezi cât a consumat) alături de timpul tău cu ecranul pornit. De asemenea, limitează încărcarea ca să protejeze bateria (cu o încărcare unică până la 100% pentru când călătorești) și schimbă profilele de alimentare (reține o alegere separată pentru baterie și pentru AC).
- **Display** arată câte un ecran pe rând, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale acestuia. Cu mai multe ecrane, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, dă clic dreapta pe unul ca să îl rotești sau schimbă întreaga configurație între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe detalii.
- **Clock** deschide o grilă lunară cu numere de săptămână ISO și navigare între luni.
- **World clock** păstrează câte un rând pentru fiecare oraș, cu vremea lui și cu cum decurge ziua acolo. Căutarea găsește și localități, nu doar fusuri orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, dă clic pe el și spune unde te afli. Alege un loc dintr-un alt fus orar și ceasul sistemului se mută și el acolo, ceea ce este util când călătorești. Treci cursorul peste un oraș și dă clic pe butonul cu persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` ca să le aduci și chipurile.

Fiecare panou acceptă și tastatura, nu doar mouse-ul: săgețile mută, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, deoarece ea nu are un panou propriu. Așa că numărul corespunde pictogramei pe care ai arăta-o cu degetul.

### Tailscale și Dropbox

Încă două widgeturi apar pe bara superioară doar după ce instalezi serviciul corespunzător din _Install > Service_, iar amândouă fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), comută între conturi și alege un nod de ieșire, o mașină prin care iese traficul tău de internet (în lista aceea apar atât mașinile tale, cât și regiuni Mullvad).

El îți răsfoiește și mașinile. Cu una selectată, `s` trimite fișiere către ea prin Taildrop, transferul de fișiere al Tailscale, care este cel mai rapid mod de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază adresa IP a mașinii, `n` numele ei, iar `d` numele ei DNS complet. Pe fiecare rând de mașină există și un buton de trimitere, dacă preferi să dai clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețea](36-networking.md) pentru mai multe detalii.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Dacă elimini oricare dintre servicii, widgetul lui dispare de pe bara superioară.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și de ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Amândouă se deschid și de la pictogramele lor din bara superioară.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. De obicei, asta înseamnă o apăsare lungă pe butonul lui de pornire sau Bluetooth până când clipește o lumină.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. El scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi din panou.
3. Găsește dispozitivul sub _AVAILABLE_ și apasă _Pair_.

Asta e tot. Dispozitivul urcă la _CONNECTED_, iar de atunci se reconectează singur atunci când este pornit prin apropiere. Cât timp este plecat, rămâne în panou sub _PAIRED_, de unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce se conectează căștile, alege-le ca ieșire în panoul Audio.

### Alegerea de unde iese sunetul și unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și fiecare loc în care poate merge sunetul: difuzoarele laptopului, căștile, un monitor prin HDMI, un difuzor Bluetooth. Dă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja. AirPods cu anulare a zgomotului își arată aici și bateria și trei moduri de ascultare: _Noiseless_ blochează lumea de afară, _Adaptive_ se adaptează la ea, iar _Transparent_ o lasă să intre.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet chiar acum, cu un volum propriu, așa că poți da mai încet o filă de browser sau un joc fără să atingi restul. Apare doar cât timp se redă ceva.

Pe tastatură, tastele de volum și de dezactivare a sunetului fac ce te-ai aștepta, iar `Alt` împreună cu volum mai tare sau mai încet se mișcă în pași mai fini. `Shift + Mute` sare la ieșirea următoare, care este modul rapid de a comuta între difuzoare și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut între reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, acordă încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Același lucru ca butoanele din panou |
| `omarchy audio output switch` | Sare la ieșirea următoare |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volumul sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau activează sunetul microfonului |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanare](50-troubleshooting.md).

## Indicatori

Micul grup din centru este widgetul de indicatori. Acestea sunt glife de stare pentru modurile pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) aflat în așteptare, o înregistrare activă a ecranului și rămâi treaz, plus avertismente roșii cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este pornită. Ele se aprind atunci când modul este activ și, în rest, nu stau în cale. Treci cursorul chiar lângă ele, acolo unde ar sta cele inactive, iar acelea apar estompat, așa că poți da clic pe unul ca să îl pornești fără să îi știi tasta rapidă. Dacă dai clic pe unul activ, îl oprești la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate la [comutatoare](16-toggles-idle-screensaver.md).

Dacă preferi ca ele să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Iar dacă te interesează doar unele dintre ele, listează-le pe cele pe care le vrei în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatori, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Dă dublu clic stânga pe același spațiu gol ca să parcurgi ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să îl reordonezi sau să îl arunci în altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc acolo unde va ateriza.

Mijlocul barei este o cutie: tot ce se află în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. Cât timp tragi un widget, cutia apare ca un contur sau ca o linie de-a lungul barei atunci când este goală, iar poți plasa în ea sau lângă ea. Atunci când o plasare ar ateriza în cutie, cutia crește ca să primească widgetul.

Un widget pe care îl vrei prin preajmă, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l peste tavă, iar sertarul se deschide ca să îl primească. El stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este deschis. Trage-l înapoi pe bară ca să îl pui la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ are poziția, iar _Background_ alege cum este desenată bara: _Opaque_, _Glassy_ (transparentă, cu ce se află în spatele ei estompat) sau _Clear_.

Aceleași lucruri au comenzi, ceea ce vrei pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` afișează fiecare widget pe care îl știe shell-ul, împreună cu id-ul lui, iar apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ascunderea barei

`Super + Shift + Space` ascunde bara și o aduce înapoi. Panourile și tastele rapide continuă să funcționeze, doar că îți recuperezi pixelii. Se află și în meniu, sub _Appearance > Menu Bar > Hide_.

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

Fiecare widget este o intrare într-una dintre cele cinci matrice de dispunere, iar setările lui stau inline pe acea intrare. Nu există un fișier de setări separat și niciun sub-obiect `config`. `format`, `formatAlt` (la ce trece clicul dreapta ciclic) și `verticalFormat` ale ceasului trăiesc toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este cutia din mijlocul barei: tot ce se află în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a cutiei, iar așa rămâne ceasul exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și ele sunt centrate împreună; lasă-l gol și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită învățată pe de rost: **odată ce ai propriul tău `shell.json`, el este cel care contează**. Până când nu personalizezi nimic, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, el îți aparține. Omarchy nu își combină valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare de Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune la loc dispunerea livrată ori de câte ori vrei să o iei de la zero.

Același fișier păstrează și timpii tăi de inactivitate la nivelul superior, în afara cheii `bar`. Vezi [inactivitate](16-toggles-idle-screensaver.md#idle).
