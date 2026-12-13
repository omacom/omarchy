# Bara de sus

Fâșia de-a lungul părții de sus a ecranului tău este bara de sus. Îți arată spațiile de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura parte a desktopului care rămâne mereu pe ecran, așa că merită să știi ce fac toate glifele acelea mici.

Bara de sus face parte din shell-ul Omarchy, singurul program care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce este pe ea în mod implicit

Bara de sus are trei secțiuni:

- **Stânga:** logo-ul Omarchy (care deschide meniul Omarchy) și indicatorii spațiilor de lucru.
- **Centru:** [indicatorii](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** zona de notificare a sistemului (pictograme de la aplicațiile care rulează), dispunerea tastaturii, agenții, bluetooth, audio, rețeaua, afișajul și alimentarea.

![Partea stângă a barei de sus: logo-ul Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Partea centrală a barei de sus: indicatorii de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Partea dreaptă a barei de sus: zona de notificare, apoi agenții, bluetooth, audio, afișajul, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre acestea apar doar atunci când au ceva de spus:

- Dispunerea tastaturii apare doar dacă ai configurat mai mult de o dispunere sau o metodă de introducere.
- Insigna de actualizare apare doar când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta cât timp camera web este în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta cât timp acel microfon este conectat.

## Ce fac clicurile

Aproape fiecare widget face ceva la clic stânga, dreapta și mijloc, iar mai multe răspund la derulare. Aceasta este partea pe care oamenii o ratează: în butoanele din dreapta și din mijloc se ascunde multă treabă bună.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendar | Parcurge ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătare |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătare |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panoul audio · derulare: volumul de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Activează/dezactivează radioul | — |
| Afișaj | Panoul de afișaj | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Activează/dezactivează procentul bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următorul |
| Agenți | Panoul agenților | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Zonă de notificare | Treci cu mouse-ul pentru a dezvălui sertarul | Clic dreapta pe chevron pentru a gestiona | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în acel tabel se află pe bara ta de sus din prima. Widgetul media (ce se redă acum, cu o piesă și un artist care derulează) și widgetul pentru microfon sunt ambele încorporate, dar dezactivate în mod implicit. Adaugă-le dacă le vrei, așa cum este descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Făcând clic pe o pictogramă din bara de sus se deschide un panou, care este o fereastră pop-up adevărată, cu glisoare, liste și navigare de la tastatură, mai degrabă decât un sfat instrumental. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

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
| `Super + Ctrl + 1-9` | Activează/dezactivează al n-lea panou din secțiunea din dreapta |

Panourile nu sunt simple afișaje. În ele faci efectiv treaba:

- **Audio** are un glisor pentru volumul principal, un selector al dispozitivului de ieșire și un mixer per aplicație, așa că poți da mai încet fila aceea de browser fără să atingi tot restul.
- **Rețea** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele cu conectare/deconectare și niveluri ale bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Alimentare** arată încărcarea, dimensiunea și starea de sănătate a bateriei tale și câtă baterie a folosit ultima suspendare. Reprezintă grafic ultimele 24 de ore ale nivelului bateriei și timpul pe alimentare (treci cu mouse-ul peste o oră ca să vezi ce a folosit) alături de timpul tău cu ecranul pornit. De asemenea, limitează încărcarea ca să cruțe bateria (cu o încărcare unică până la 100% pentru când călătorești) și comută profilurile de alimentare (reține o alegere separată pentru baterie și AC).
- **Afișaj** arată câte un afișaj pe rând, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale acestuia. Cu mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, fă clic dreapta pe unul ca să îl rotești sau comută întreaga configurație între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe detalii.
- **Ceas** deschide o grilă lunară cu numerele săptămânilor ISO și trecerea de la o lună la alta.
- **Ceas mondial** păstrează câte un rând pentru fiecare oraș, cu vremea lui și cum îi merge ziua. Căutarea găsește orașe mici la fel de bine ca fuse orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, fă clic pe el și spune unde te afli. Alege un loc dintr-alt fus orar și ceasul sistemului se mută și el acolo, ceea ce e la îndemână când călătorești. Treci cu mouse-ul peste un oraș și fă clic pe butonul cu persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` ca să le aduci și fețele.

Fiecare panou acceptă tastatura la fel de bine ca mouse-ul: săgețile mișcă, `Return` activează, `Tab` trece la panoul vecin și `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste zona de notificare, întrucât aceasta nu are un panou propriu. Așa că numărul corespunde pictogramei pe care ai arăta-o.

### Tailscale și Dropbox

Încă două widgeturi apar pe bara de sus doar după ce instalezi serviciul corespunzător din _Instalare > Serviciu_, iar ambele fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), comută între conturi și alege un exit node, o mașină prin care iese traficul tău de internet (atât mașinile tale, cât și regiunile Mullvad apar în acea listă).

Îți și răsfoiește mașinile. Cu una selectată, `s` trimite fișiere către ea prin Taildrop, transferul de fișiere al Tailscale, care este cel mai rapid mod de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei și `d` numele ei DNS complet. Există și un buton de trimitere pe fiecare rând de mașină, dacă preferi să faci clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețea](36-networking.md) pentru mai multe detalii.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Eliminarea oricăruia dintre servicii îi scoate din nou widgetul de pe bara de sus.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Ambele se deschid și de la pictogramele lor din bara de sus.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. De obicei asta înseamnă o apăsare lungă pe butonul lui de alimentare sau Bluetooth până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi în panou.
3. Găsește dispozitivul sub _DISPONIBILE_ și apasă _Asociază_.

Gata. Dispozitivul urcă la _CONECTATE_, iar de atunci se reconectează singur când este pornit în apropiere. Rămâne în panou sub _ASOCIATE_ cât timp este plecat, unde îl poți _Conecta_ manual, îl poți _Deconecta_ sau îl poți _Uita_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce se conectează căștile, alege-le ca ieșire în panoul Audio.

### Alegerea de unde iese sunetul și unde intră

Panoul Audio are trei părți:

- _IEȘIRE_ are volumul și fiecare loc unde poate merge sunetul: difuzoarele laptopului, căștile, un monitor prin HDMI, un difuzor Bluetooth. Fă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja.
- _INTRARE_ face același lucru pentru microfoane.
- _SURSE_ listează fiecare aplicație care produce sunet chiar acum cu un volum propriu, așa că poți da mai încet o filă de browser sau un joc fără să atingi restul. Apare doar cât timp se redă ceva.

Pe tastatură, tastele de volum și de dezactivare a sunetului fac ce te-ai aștepta, iar `Alt` cu volum mai tare sau mai încet se mișcă în pași mai fini. `Shift + Mute` sare la ieșirea următoare, ceea ce este modul rapid de a comuta între difuzoare și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut între reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, acordă încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La fel ca butoanele panoului |
| `omarchy audio output switch` | Sari la ieșirea următoare |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau activează microfonul |

Dacă sunetul sau Bluetooth nu mai funcționează deloc, vezi [depanare](50-troubleshooting.md).

## Indicatori

Micul grup din centru este widgetul de indicatori. Acestea sunt glife de stare pentru modurile pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) în așteptare, o înregistrare a ecranului activă și rămâi treaz, plus avertismente roșii cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este pornită. Se aprind când modul este activ și altfel nu îți stau în cale. Treci cu mouse-ul chiar lângă ele, unde ar sta cele inactive, iar acelea apar estompate, așa că poți face clic pe unul ca să îl pornești fără să îi cunoști tasta rapidă. Făcând clic pe unul activ îl oprești la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate la [comutări](16-toggles-idle-screensaver.md).

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Și dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatori, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre o altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Fă dublu clic stânga pe același spațiu gol pentru a parcurge ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să îl rearanjezi sau să îl arunci într-altă secțiune. Celelalte widgeturi alunecă depărtându-se ca să facă loc unde va ateriza.

Mijlocul barei este o casetă: orice se află în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, caseta se arată ca un contur sau ca o linie de-a curmezișul barei când este goală, și poți să îl lași în ea sau lângă ea. Când o lăsare ar ateriza în casetă, caseta crește pentru a primi widgetul.

Un widget pe care îl vrei prin preajmă, dar nu mereu la vedere, poate merge în sertarul zonei de notificare: trage-l pe zona de notificare, iar sertarul se deschide ca să îl primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este deschis. Trage-l înapoi pe bară ca să îl pui la loc.

Dacă preferi să alegi dintr-un meniu, _Aspect > Bară de meniu_ are poziția, iar _Fundalul barei_ alege cum este desenată bara: _Bară opacă_, _Bară sticloasă_ (transparentă, cu ce e în spatele ei estompat) sau _Bară transparentă_.

Aceleași lucruri au comenzi, ceea ce vrei pentru o configurație [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` tipărește fiecare widget pe care shell-ul îl cunoaște împreună cu id-ul lui, iar apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ascunderea barei

`Super + Shift + Space` dezactivează și reactivează bara. Panourile și tastele rapide continuă să funcționeze, pur și simplu primești pixelii înapoi. Se află și în meniu, sub _Aspect > Bară de meniu > Ascunde bara_.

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

Fiecare widget este o intrare într-una dintre cele cinci matrice de aspect, iar setările lui stau inline pe acea intrare. Nu există un fișier separat de setări și niciun sub-obiect `config`. `format`, `formatAlt` (la ce trece ciclic clicul dreapta) și `verticalFormat` ale ceasului se află toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este caseta din mijlocul barei: tot ce e în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a casetei, ceea ce face ca ceasul să rămână exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și vor fi centrate împreună; las-o goală și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită interiorizată: **odată ce ai propriul tău `shell.json`, acesta este cel care contează**. Până când nu personalizezi nimic, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, el îți aparține. Omarchy nu își îmbină valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiuni viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune aspectul livrat la loc ori de câte ori vrei să o iei de la zero.

Același fișier păstrează și timpii tăi de inactivitate la nivelul superior, în afara cheii `bar`. Vezi [modul inactiv](16-toggles-idle-screensaver.md#idle).
