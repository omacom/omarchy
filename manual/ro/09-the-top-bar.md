# Bara de sus

Fâșia de-a lungul părții de sus a ecranului este bara de sus. Ea arată spațiile tale de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura parte a desktopului care rămâne mereu pe ecran, așa că merită să știi ce fac toate acele glife mici.

Bara de sus face parte din shell-ul Omarchy, singurul program care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce este pe ea în mod implicit

Bara de sus are trei secțiuni:

- **Stânga:** sigla Omarchy (care deschide meniul Omarchy) și indicatorii spațiilor de lucru.
- **Centru:** [indicatorii](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** zona de notificare a sistemului (pictograme de la aplicațiile care rulează), aspectul tastaturii, agenții, bluetooth, audio, rețeaua, afișajul și alimentarea.

![Partea stângă a barei de sus: sigla Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Partea centrală a barei de sus: indicatorii de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Partea dreaptă a barei de sus: zona de notificare, apoi agenții, bluetooth, audio, afișajul, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre ele apar doar atunci când au ceva de spus:

- Aspectul tastaturii apare doar dacă ai configurat mai mult de un aspect sau o metodă de introducere.
- Insigna de actualizare apare doar atunci când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta cât timp camera ta web este în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta cât timp acel microfon este conectat.

## Ce se întâmplă când dai clic

Aproape fiecare widget face ceva la clic stânga, dreapta și mijlociu, iar câteva reacționează la derulare. Aceasta este partea pe care oamenii o ratează: pe butoanele din dreapta și din mijloc se ascunde mare parte din ce e bun.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendar | Parcurge ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătează |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătează |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panou audio · derulare: volum de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Comută radioul | — |
| Afișaj | Panoul de afișaj | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Comută procentul bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următor |
| Agenți | Panoul agenților | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Zona de notificare | Treci cu mouse-ul pentru a dezvălui sertarul | Clic dreapta pe chevron pentru a gestiona | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în acel tabel se află pe bara ta de sus din start. Widgetul media (ce se redă acum, cu o piesă și un artist care defilează) și widgetul pentru microfon sunt ambele integrate, dar dezactivate în mod implicit. Adaugă-le dacă le vrei, așa cum este descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Dacă dai clic pe o pictogramă din bara de sus, se deschide un panou, care este o fereastră pop-up ca lumea, cu glisoare, liste și navigare cu tastatura, nu un tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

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

Panourile nu sunt simple afișaje. Acolo faci efectiv lucrul respectiv:

- **Audio** are un glisor principal pentru volum, un selector al dispozitivului de ieșire și un mixer per aplicație, așa că poți da mai încet acea filă de browser fără să atingi tot restul.
- **Rețea** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** listează dispozitivele tale cu conectare/deconectare și niveluri ale bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Alimentare** arată încărcarea, dimensiunea și starea de sănătate a bateriei tale și câtă baterie a consumat ultima suspendare. Reprezintă grafic ultimele 24 de ore ale nivelului bateriei și ale timpului petrecut la alimentare (treci cu mouse-ul peste o oră ca să vezi ce a consumat) alături de timpul cu ecranul pornit. Limitează și încărcarea pentru a menaja bateria (cu o încărcare unică până la 100% pentru atunci când călătorești) și schimbă profilurile de alimentare (reține o alegere separată pentru baterie și AC).
- **Afișaj** arată câte un ecran o dată, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata lui de reîmprospătare. Cu mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, dă clic dreapta pe unul ca să îl rotești sau comută întregul ansamblu între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe.
- **Ceasul** deschide o grilă lunară cu numere de săptămâni ISO și trecere de la o lună la alta.
- **Ceasul mondial** păstrează câte un rând per oraș, cu vremea lui și cum îi merge ziua. Căutarea găsește și orașe și orășele, nu doar fusuri orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, dă clic pe el și spune unde te afli. Alege un loc dintr-un alt fus orar și ceasul sistemului se mută și el acolo, ceea ce este la îndemână când călătorești. Treci cu mouse-ul peste un oraș și dă clic pe butonul cu persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` pentru a le aduce și fețele.

Fiecare panou acceptă și tastatura, nu doar mouse-ul: săgețile mișcă, `Return` activează, `Tab` trece la panoul vecin și `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste zona de notificare, pentru că ea nu are un panou propriu. Așa că numărul se potrivește cu pictograma spre care ai arăta.

### Tailscale și Dropbox

Încă două widgeturi apar pe bara de sus doar după ce instalezi serviciul corespunzător din _Install > Service_, iar ambele fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), comută între conturi și alege un nod de ieșire, o mașină prin care traficul tău de internet iese în afară (atât mașinile tale, cât și regiunile Mullvad apar în acea listă).

De asemenea, navighează prin mașinile tale. Cu una selectată, `s` trimite fișiere către ea prin Taildrop, transferul de fișiere al Tailscale, care este cel mai rapid mod de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei, iar `d` numele ei DNS complet. Există și un buton de trimitere pe fiecare rând de mașină, dacă preferi să dai clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețele](36-networking.md) pentru mai multe.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Scoaterea oricăruia dintre servicii îi ia și widgetul de pe bara de sus.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Ambele se deschid și de la pictogramele lor din bara de sus.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. Asta înseamnă de obicei o apăsare lungă pe butonul lui de alimentare sau Bluetooth până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi în panou.
3. Găsește dispozitivul sub _AVAILABLE_ și apasă _Pair_.

Gata. Dispozitivul urcă la _CONNECTED_, iar de atunci se reconectează singur când este pornit prin apropiere. Rămâne în panou sub _PAIRED_ cât timp este plecat, unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce căștile se conectează, alege-le ca ieșire în panoul Audio.

### Alegerea de unde iese sunetul și unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și fiecare loc unde poate merge sunetul: difuzoarele laptopului, căști, un monitor prin HDMI, un difuzor Bluetooth. Dă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet chiar acum, cu un volum propriu, așa că poți da mai încet o filă de browser sau un joc fără să atingi restul. Apare doar cât timp se redă ceva.

Pe tastatură, tastele de volum și de dezactivare a sunetului fac ce te-ai aștepta, iar `Alt` cu volum mai tare sau mai încet se mișcă în trepte mai fine. `Shift + Mute` sare la următoarea ieșire, care este modul rapid de a comuta între difuzoare și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut între reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, marchează ca de încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Același lucru ca butoanele panoului |
| `omarchy audio output switch` | Sare la următoarea ieșire |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, sau `+1` și `-1` pentru trepte fine |
| `omarchy audio input mute` | Dezactivează sau reactivează sunetul microfonului |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanare](50-troubleshooting.md).

## Indicatori

Micul grup din centru este widgetul indicatori. Acestea sunt glife de stare pentru modurile pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) programat, o înregistrare a ecranului activă și rămâi treaz, plus avertismente roșii cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este pornită. Se aprind când modul este activ și altfel nu îți stau în cale. Trece cu mouse-ul chiar lângă ele, unde ar sta cele inactive, iar acelea apar estompat, așa că poți da clic pe unul ca să îl pornești fără să îi știi tasta rapidă. Dacă dai clic pe unul activ, îl oprești la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde roșu cât timp cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate în [comutatoare](16-toggles-idle-screensaver.md).

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Și dacă te interesează doar unele dintre ele, listează-le pe cele pe care le vrei în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatori, așa că secțiuni diferite pot arăta submulțimi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Dă dublu clic stânga pe același spațiu gol ca să parcurgi ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să îl reordonezi sau aruncă-l în altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc unde va ateriza.

Mijlocul barei este o cutie: tot ce este în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. Cât timp tragi un widget, cutia apare ca un contur sau ca o linie de-a lungul barei când este goală, și poți să îl lași în ea sau lângă ea. Când o lăsare ar ateriza în cutie, cutia crește ca să primească widgetul.

Un widget pe care îl vrei prin preajmă, dar nu mereu la vedere, poate merge în sertarul zonei de notificare: trage-l peste zona de notificare, iar sertarul se deschide ca să îl primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este sus. Trage-l înapoi pe bară ca să îl pui la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ are poziția, iar _Background_ alege cum este desenată bara: _Opaque_, _Glassy_ (transparent, cu ce este în spatele lui estompat) sau _Clear_.

Aceleași lucruri au comenzi, ceea ce vrei pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pentru a adăuga sau a scoate un widget cu totul, folosește comenzile pentru pluginuri. `omarchy plugin list` tipărește fiecare widget pe care shell-ul îl cunoaște, cu id-ul lui, și apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ascunderea barei

`Super + Shift + Space` comută bara între ascunsă și vizibilă. Panourile și tastele rapide continuă să funcționeze, doar că recuperezi pixelii. Se află și în meniu sub _Appearance > Menu Bar > Hide_.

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

Fiecare widget este o intrare într-una dintre cele cinci matrice de aspect, iar setările lui stau inline pe acea intrare. Nu există un fișier separat de setări și niciun subobiect `config`. `format`, `formatAlt` (la ce trece clic dreapta ciclic) și `verticalFormat` ale ceasului locuiesc toate chiar acolo pe `{ "id": "omarchy.clock" }`.

`center` este cutia din mijlocul barei: tot ce este în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a cutiei, și așa rămâne ceasul exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și sunt centrate împreună; lasă-l gol și `centerBegin` cu `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită ținută minte: **odată ce ai propriul tău `shell.json`, el este cel care contează**. Până personalizezi ceva, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, este al tău. Omarchy nu își amestecă valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune aspectul livrat la loc oricând vrei să o iei de la zero.

Același fișier păstrează și timpii tăi de inactivitate la nivelul superior, în afara cheii `bar`. Vezi [inactivitate](16-toggles-idle-screensaver.md#idle).
