# Bara de sus

Banda de-a lungul marginii de sus a ecranului este bara de sus. Afișează spațiile tale de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura parte a desktopului care rămâne mereu pe ecran, așa că merită să știi ce fac toate acele mici glife.

Bara de sus face parte din shell-ul Omarchy, singurul program care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce conține în mod implicit

Bara de sus are trei secțiuni:

- **Stânga:** sigla Omarchy (care deschide meniul Omarchy) și indicatorii spațiilor de lucru.
- **Centru:** [indicatorii](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** tava de sistem (pictograme de la aplicațiile care rulează), aspectul tastaturii, agenții, bluetooth, audio, rețea, afișaj și alimentare.

![Stânga barei de sus: sigla Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Centrul barei de sus: indicatorii de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Dreapta barei de sus: tava, apoi agenții, bluetooth, audio, afișaj, rețea și alimentare](images/top-bar-right.webp)

Câteva dintre ele apar doar când au ceva de spus:

- Aspectul tastaturii apare doar dacă ai configurat mai mult de un aspect sau o metodă de introducere.
- Insigna de actualizare apare doar când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta cât timp camera web este în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta cât timp acel microfon este conectat.

## Ce face fiecare clic

Aproape fiecare widget face ceva la clic stânga, dreapta și mijloc, iar mai multe răspund la derulare. Asta e partea pe care oamenii o ratează: pe butoanele din dreapta și din mijloc se ascunde o mare parte din lucrurile bune.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendar | Comută ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătare |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătare |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panou audio · derulare: volum de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Comută radioul | — |
| Afișaj | Panoul de afișaj | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Comută procentul bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următorul |
| Agenți | Panoul Agenți | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Tavă | Treci cu mouse-ul peste ea ca să deschizi sertarul | Clic dreapta pe chevron ca să-l gestionezi | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce e în tabelul acela se află pe bara ta de sus din fabrică. Widgetul media (ce se redă acum, cu o piesă și un artist care derulează) și widgetul pentru microfon sunt ambele încorporate, dar dezactivate în mod implicit. Adaugă-le dacă le vrei, cum e descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Dacă dai clic pe o pictogramă din bara de sus, se deschide un panou, adică o fereastră pop-up adevărată, cu glisoare, liste și navigare de la tastatură, nu un simplu tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

| Tastă rapidă | Panou |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Comută al n-lea panou din secțiunea din dreapta |

Bluetooth, Audio, Display și Power se află și în meniul Omarchy, la _Setup > Hardware_, iar Wi-Fi la _Setup > Network_, fiecare atâta timp cât pictograma lui se află pe bară.

Panourile nu sunt simple afișaje. Acolo faci efectiv lucrul respectiv:

- **Audio** are un glisor principal pentru volum, un selector al dispozitivului de ieșire și un mixer per aplicație, așa că poți da mai încet acea singură filă de browser fără să atingi tot restul.
- **Network** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele, cu conectare/deconectare și niveluri ale bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Power** arată încărcarea, dimensiunea și starea de sănătate a bateriei tale și câtă baterie a consumat ultima suspendare. Îți prezintă sub formă de grafic ultimele 24 de ore de nivel al bateriei și timp pe alimentare (treci cu mouse-ul peste o oră ca să vezi ce a consumat), alături de timpul tău cu ecranul pornit. Limitează și încărcarea, ca să cruțe bateria (cu o încărcare unică până la 100% pentru când călătorești) și comută profilurile de alimentare (reține o alegere separată pentru baterie și pentru AC).
- **Display** arată câte un afișaj o dată, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale lui. Cu mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, dă clic dreapta pe unul ca să-l rotești sau comută întreaga configurație între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe detalii.
- **Clock** deschide o grilă lunară cu numere de săptămână ISO și navigare între luni.
- **World clock** păstrează câte un rând pentru fiecare oraș, cu vremea lui și cum decurge ziua acolo. Căutarea găsește și orașe mici, nu doar fusuri orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, dă clic pe el și spune unde te afli. Alege un loc dintr-un alt fus orar și ceasul sistemului se mută și el acolo, ceea ce e util când călătorești. Treci cu mouse-ul peste un oraș și dă clic pe butonul cu persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` ca să le aduci și fețele.

Fiecare panou acceptă și tastatura, nu doar mouse-ul: săgețile mută, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, pentru că ea nu are un panou al ei. Așa că numărul corespunde pictogramei spre care ai arăta.

### Tailscale și Dropbox

Alte două widgeturi apar pe bara de sus abia după ce instalezi serviciul corespunzător din _Install > Service_, iar ambele fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), comută între conturi și alege un nod de ieșire, o mașină prin care iese traficul tău de internet (atât mașinile tale, cât și regiunile Mullvad apar în acea listă).

De asemenea, navighează prin mașinile tale. Cu una selectată, `s` îi trimite fișiere prin Taildrop, transferul de fișiere al Tailscale, care este cel mai rapid mod de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei, iar `d` numele ei DNS complet. Pe fiecare rând de mașină există și un buton de trimitere, dacă preferi să dai clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețea](36-networking.md) pentru mai multe detalii.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Eliminarea oricărui serviciu îi scoate din nou widgetul de pe bara de sus.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Ambele se deschid și de pe pictogramele lor din bara de sus.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. Asta înseamnă, de obicei, o apăsare lungă pe butonul lui de alimentare sau Bluetooth, până când un indicator luminos clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi din panou.
3. Găsește dispozitivul sub _AVAILABLE_ și apasă _Pair_.

Asta e tot. Dispozitivul se mută sus, la _CONNECTED_, și de atunci se reconectează singur când este pornit prin apropiere. Cât este plecat, rămâne în panou sub _PAIRED_, unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce se conectează căștile, alege-le ca ieșire în panoul Audio.

### Alegerea locului de unde iese sunetul și pe unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și fiecare loc pe unde poate ieși sunetul: difuzoarele laptopului, căștile, un monitor prin HDMI, un difuzor Bluetooth. Dă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja. AirPods cu anulare a zgomotului își arată aici și bateria și trei moduri de ascultare: _Noiseless_ blochează lumea din afară, _Adaptive_ se adaptează la ea, iar _Transparent_ o lasă să intre.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet chiar acum, cu un volum propriu, așa că poți da mai încet o filă de browser sau un joc fără să le atingi pe celelalte. Apare doar cât timp se redă ceva.

Pe tastatură, tastele pentru volum și dezactivarea sunetului fac ce te-ai aștepta, iar `Alt` împreună cu volum sus sau jos se mișcă în pași mai fini. `Shift + Mute` sare la ieșirea următoare, care este modul rapid de a comuta între difuzoare și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut după reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, marchează drept de încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La fel ca butoanele din panou |
| `omarchy audio output switch` | Sare la ieșirea următoare |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau reactivează microfonul |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanare](50-troubleshooting.md).

## Indicatori

Micul grup din centru este widgetul pentru indicatori. Acestea sunt glife de stare pentru moduri pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) în așteptare, o înregistrare activă a ecranului și rămâi treaz, plus avertismente, roșii în majoritatea temelor, cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este activă. Ele se aprind când modul este activ și, în rest, stau deoparte. Treci cu mouse-ul chiar lângă ele, acolo unde ar sta cele inactive, iar acelea apar estompate, așa că poți da clic pe unul ca să-l pornești fără să-i știi tasta rapidă. Dacă dai clic pe unul activ, îl oprești la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate în [comutatoare](16-toggles-idle-screensaver.md).

Cât timp [Omarchy Dictation](15-text-extraction-dictation.md) ascultă, în bară apare un microfon. Dă clic pe el ca să oprești înregistrarea și să lipești textul.

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Iar dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget pentru indicatori, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Prinde o bucată goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Dă dublu clic stânga pe același spațiu gol ca să parcurgi ciclic fundalul barei, de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să-l reordonezi sau aruncă-l în altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc acolo unde va ajunge.

Mijlocul barei este o casetă: tot ce se află în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, caseta apare ca un contur sau ca o linie de-a lungul barei când este goală, și poți lăsa widgetul în ea sau lângă ea. Când o lăsare ar ajunge în casetă, caseta se mărește ca să primească widgetul.

Un widget pe care îl vrei la îndemână, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l pe tavă, iar sertarul se deschide ca să-l primească. Rămâne acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este deschis. Trage-l din nou afară, pe bară, ca să-l pui la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ conține poziția, iar _Background_ alege cum este desenată bara: _Opaque_, _Glassy_ (transparentă, cu ce se află în spatele ei estompat) sau _Clear_.

Aceleași lucruri au comenzi, ceea ce îți trebuie pentru o configurație cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` afișează fiecare widget cunoscut de shell, cu id-ul lui, și apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### O bară de sarcini sau o bară de meniu

Încă trei widgeturi sunt încorporate și dezactivate în mod implicit, pentru o bară care funcționează ca cea de pe computerul din care ai venit. Ele apar pe o bară de-a lungul marginii de sus sau de jos.

| Widget | Ce este | Pornește-l |
| --- | --- | --- |
| Listă de ferestre | Ferestrele spațiului de lucru, după pictogramă și titlu. Dă clic pe una ca s-o focalizezi sau ca s-o minimizezi pe cea în care te afli; clic mijloc o închide | `omarchy plugin enable omarchy.window-list` |
| Bară de meniu | Meniuri pentru aplicația în care te afli și ferestrele ei și unul pentru sistem când meniul Omarchy nu este pe bară | `omarchy plugin enable omarchy.menu-bar` |
| Titlul ecranului | Versiunea Omarchy și memoria liberă | `omarchy plugin enable omarchy.screen-title` |

Lista de ferestre și bara de meniu aduc înapoi și ferestrele minimizate. Fără niciunul dintre ele, un dock care este oprit iese la iveală cât timp o fereastră este minimizată.

Meniul Omarchy poate purta un cuvânt lângă sigla lui, cum ar fi Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ascunderea barei

`Super + Shift + Space` ascunde bara și o readuce. Panourile și tastele rapide continuă să funcționeze, doar că îți recuperezi pixelii. Se află și în meniu, la _Appearance > Menu Bar > Hide_.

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

Fiecare widget este o intrare într-una dintre cele cinci liste de aspect, iar setările lui stau inline pe acea intrare. Nu există niciun fișier separat pentru setări și niciun sub-obiect `config`. `format`, `formatAlt` (la ce trece clic dreapta, ciclic) și `verticalFormat` ale ceasului stau toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este caseta din mijlocul barei: tot ce se află în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a casetei, și așa rămâne ceasul exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și acestea sunt centrate împreună; lasă-l gol și `centerBegin` și `centerEnd` se întâlnesc la mijlocul barei.

O regulă care merită învățată pe de rost: **odată ce ai propriul tău `shell.json`, acela contează**. Până personalizezi ceva, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, este al tău. Omarchy nu își îmbină valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` readuce oricând aspectul livrat, când vrei să începi curat.

Același fișier păstrează și timpii tăi de inactivitate la nivelul superior, în afara cheii `bar`. Vezi [inactivitate](16-toggles-idle-screensaver.md#idle).
