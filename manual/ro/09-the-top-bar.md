# Bara de sus

Banda de-a lungul părții de sus a ecranului este bara de sus. Ea arată spațiile tale de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura piesă a desktopului care este mereu pe ecran, așa că merită să știi ce fac toate acele mici glife.

Bara de sus face parte din shell-ul Omarchy, programul unic care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce se află pe ea în mod implicit

Bara de sus are trei secțiuni:

- **Stânga:** sigla Omarchy (care deschide meniul Omarchy) și indicatorii spațiilor de lucru.
- **Centru:** [indicatorii](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** tava de sistem (pictograme de la aplicațiile care rulează), aspectul tastaturii, agenții, bluetooth, audio, rețeaua, afișajul și alimentarea. Când mai multe persoane [folosesc computerul împreună](49-security.md#sharing-a-computer), la capăt există o pictogramă pentru comutarea între ele.

![Partea stângă a barei de sus: sigla Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Partea centrală a barei de sus: indicatorii de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Partea dreaptă a barei de sus: tava, apoi agenții, bluetooth, audio, afișaj, rețea și alimentare](images/top-bar-right.webp)

Unele dintre ele apar doar când au ceva de spus:

- Aspectul tastaturii apare doar dacă ai configurat mai mult de un aspect sau o metodă de introducere.
- Insigna de actualizare apare doar când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta cât timp camera ta web este în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta cât timp acel microfon este conectat.

## Ce se întâmplă când dai clic

Aproape fiecare widget face ceva la clic stânga, dreapta și mijlociu, iar mai multe răspund la derulare. Asta este partea pe care oamenii o ratează: în butoanele dreapta și mijlociu se ascunde multă treabă bună.

| Widget | Stânga | Dreapta | Mijlociu / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendar | Schimbă ciclic formatul etichetei | Mijlociu: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătare | Mijlociu: reîmprospătare |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijlociu: reîmprospătare |
| Audio | Panoul audio | Dezactivează sunetul | Mijlociu: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijlociu: panoul audio · derulare: volumul de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Comută radioul | — |
| Afișaj | Panoul de afișaj | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Comută procentul bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijlociu: următorul · derulare: anterior/următor |
| Agenți | Panoul agenților | Lansează agentul tău | Mijlociu: reîmprospătează utilizarea |
| Tavă | Treci cu cursorul pentru a dezvălui sertarul | Clic dreapta pe chevron pentru a gestiona | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în tabelul acela se află pe bara ta de sus din start. Widgetul media (ce se redă acum, cu o piesă și un artist care defilează) și widgetul pentru microfon sunt ambele integrate, dar dezactivate în mod implicit. Adaugă-le dacă le vrei, așa cum este descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Dacă dai clic pe o pictogramă din bara de sus, se deschide un panou, care este o fereastră pop-up adevărată, cu glisoare, liste și navigare de la tastatură, nu un tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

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

Bluetooth, Audio, Afișaj și Alimentare se află și în meniul Omarchy, la _Setup > Hardware_, iar Wi-Fi la _Setup > Network_, fiecare atâta timp cât pictograma lui este pe bară.

Panourile nu sunt simple afișaje. Acolo faci efectiv lucrul respectiv:

- **Audio** are un glisor principal pentru volum, un selector pentru dispozitivul de ieșire și un mixer per aplicație, așa că poți da mai încet fila aceea de browser fără să atingi tot restul.
- **Rețea** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele, cu conectare/deconectare și niveluri ale bateriei. Asocierea unui dispozitiv nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Alimentare** arată nivelul de încărcare al bateriei tale, dimensiunea și starea ei de sănătate și câtă baterie a consumat ultima suspendare. Reprezintă grafic ultimele 24 de ore de nivel al bateriei și de timp pe alimentare (treci cu cursorul peste o oră ca să vezi ce a consumat), alături de timpul tău cu ecranul pornit. De asemenea, limitează încărcarea ca să cruțe bateria (cu o încărcare unică până la 100% pentru când călătorești) și schimbă profilurile de alimentare (ține minte o alegere separată pentru baterie și AC).
- **Afișaj** arată câte un afișaj odată, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale acestuia. Când ai mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, dă clic dreapta pe unul ca să îl rotești sau comută întreaga configurație între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe detalii.
- **Ceas** deschide o grilă lunară cu numere de săptămână ISO și navigare între luni.
- **Ceas mondial** ține câte un rând pentru fiecare oraș, cu vremea lui și cum decurge ziua acolo. Căutarea găsește și localități, nu doar fusuri orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, dă clic pe el și spune unde ești. Alege un loc pe alt fus orar și ceasul sistemului se mută și el acolo, ceea ce este util când călătorești. Treci cu cursorul peste un oraș și dă clic pe butonul cu persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` ca să le aduci și fețele.

Fiecare panou acceptă și tastatura, nu doar mouse-ul: săgețile navighează, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, pentru că ea nu are un panou propriu. Așa că numărul corespunde pictogramei pe care ai arăta-o cu degetul.

### Tailscale și Dropbox

Încă două widgeturi apar pe bara de sus doar după ce instalezi serviciul corespunzător din _Install > Service_, iar ambele fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), comută între conturi și alege un nod de ieșire, o mașină prin care iese traficul tău de internet (în lista aceea apar atât mașinile tale, cât și regiunile Mullvad).

Îți răsfoiește și mașinile. Cu una selectată, `s` trimite fișiere către ea prin Taildrop, transferul de fișiere al Tailscale, care este cel mai rapid mod de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei, iar `d` numele ei DNS complet. Există și un buton de trimitere pe fiecare rând de mașină, dacă preferi să dai clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețea](36-networking.md) pentru mai multe detalii.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Eliminarea oricăruia dintre servicii îi scoate widgetul înapoi de pe bara de sus.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Ambele se deschid și de la pictogramele lor din bara de sus.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. De obicei, asta înseamnă o apăsare lungă pe butonul lui de pornire sau Bluetooth, până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi în panou.
3. Găsește dispozitivul sub _AVAILABLE_ și apasă _Pair_.

Gata. Dispozitivul urcă la _CONNECTED_, iar de atunci se reconectează singur când este pornit în apropiere. Cât timp este plecat, rămâne în panou sub _PAIRED_, unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce se conectează căștile, alege-le ca ieșire în panoul Audio.

### Alegerea de unde iese sunetul și unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și fiecare loc pe unde poate ieși sunetul: difuzoarele laptopului, căștile, un monitor prin HDMI, un difuzor Bluetooth. Dă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja. AirPods cu anulare a zgomotului își arată aici și bateria și trei moduri de ascultare: _Noiseless_ blochează lumea de afară, _Adaptive_ se ajustează la ea, iar _Transparent_ o lasă să intre.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet chiar acum, cu un volum propriu, așa că poți da mai încet o filă de browser sau un joc fără să atingi restul. Apare doar cât timp se redă ceva.

Pe tastatură, tastele de volum și de dezactivare a sunetului fac ce te-ai aștepta, iar `Alt` împreună cu volum mai tare sau mai încet se mișcă în pași mai fini. `Shift + Mute` sare la ieșirea următoare, care este modul rapid de a comuta între difuzoare și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, ținut minte la reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, marchează ca de încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La fel ca butoanele panoului |
| `omarchy audio output switch` | Sare la ieșirea următoare |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau activează microfonul |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanare](50-troubleshooting.md).

## Indicatori

Micul grup din centru este widgetul de indicatori. Acestea sunt glife de stare pentru moduri pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) aflat în coadă, o înregistrare activă a ecranului și rămâi treaz, plus avertismente, roșii în majoritatea temelor, cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este activată. Se aprind când modul este activ și altfel nu îți stau în cale. Treci cu cursorul chiar lângă ele, unde ar sta cele inactive, iar acelea apar estompat, așa că poți da clic pe unul ca să îl pornești fără să îi cunoști tasta rapidă. Dacă dai clic pe unul activ, îl oprești la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate în [comutatoare](16-toggles-idle-screensaver.md).

Cât timp [Omarchy Dictation](15-text-extraction-dictation.md) ascultă, în bară apare un microfon. Dă clic pe el ca să oprești înregistrarea și să lipești textul.

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Iar dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatori, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Dă dublu clic stânga pe același spațiu gol ca să schimbi ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să îl reordonezi sau ca să îl arunci într-o altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc acolo unde va ateriza.

Mijlocul barei este o casetă: tot ce se află în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, caseta apare ca un contur sau ca o linie de-a latul barei când este goală și poți arunca în ea sau lângă ea. Când o aruncare ar ateriza în casetă, caseta crește ca să primească widgetul.

Un widget pe care îl vrei la îndemână, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l peste tavă, iar sertarul se deschide ca să îl primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este sus. Trage-l înapoi pe bară ca să îl pui la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ are poziția, iar _Background_ alege cum este desenată bara: _Opaque_, _Glassy_ (transparentă, cu ce este în spatele ei estompat) sau _Clear_.

Aceleași lucruri au comenzi, ceea ce vrei pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` tipărește fiecare widget pe care shell-ul îl cunoaște, împreună cu id-ul lui, iar apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### O bară de sarcini sau o bară de meniu

Încă trei widgeturi sunt integrate și dezactivate în mod implicit, pentru o bară care funcționează ca aceea de pe computerul de pe care ai venit. Ele apar pe o bară de-a lungul părții de sus sau de jos.

| Widget | Ce este | Pornește-l |
| --- | --- | --- |
| Listă de ferestre | Ferestrele spațiului de lucru, după pictogramă și titlu. Dă clic pe una ca să o focalizezi sau ca să o minimizezi pe cea în care ești; clicul mijlociu o închide | `omarchy plugin enable omarchy.window-list` |
| Bară de meniu | Meniuri pentru aplicația în care ești și ferestrele ei și unul pentru sistem când meniul Omarchy nu este pe bară | `omarchy plugin enable omarchy.menu-bar` |
| Titlul ecranului | Versiunea Omarchy și memoria liberă | `omarchy plugin enable omarchy.screen-title` |

Lista de ferestre și bara de meniu aduc înapoi și ferestrele minimizate. Fără niciuna dintre ele, un dock care este oprit iese la iveală cât timp o fereastră este minimizată.

Meniul Omarchy poate purta un cuvânt lângă sigla lui, cum ar fi Start:

```bash
omarchy bar set omarchy.menu label Start
```

Meniul se deschide în mijlocul ecranului. Ca să se deschidă lipit de butonul lui, așa cum face un meniu start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Ascunderea barei

`Super + Shift + Space` ascunde bara și o aduce înapoi. Panourile și tastele rapide continuă să funcționeze, pur și simplu primești pixelii înapoi. Se află și în meniu, la _Appearance > Menu Bar > Hide_.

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

Fiecare widget este o intrare într-una dintre cele cinci matrice de aspect, iar setările lui stau inline pe intrarea aceea. Nu există un fișier separat pentru setări și nici un sub-obiect `config`. `format`, `formatAlt` (la ce trece clicul dreapta ciclic) și `verticalFormat` ale ceasului locuiesc toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este caseta din mijlocul barei: tot ce se află în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a casetei, ceea ce face ca ceasul să rămână exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și vor fi centrate împreună; las-o goală și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită interiorizată: **odată ce ai propriul tău `shell.json`, acela contează**. Până când personalizezi ceva, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, este al tău. Omarchy nu își îmbină valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune aspectul livrat la loc ori de câte ori vrei să o iei de la zero.

Același fișier ține și timpii tăi de inactivitate la nivelul de sus, în afara cheii `bar`. Vezi [inactivitate](16-toggles-idle-screensaver.md#idle).
