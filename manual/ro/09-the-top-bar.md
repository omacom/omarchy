# Bara de sus

Fâșia de-a lungul marginii de sus a ecranului tău este bara de sus. Îți arată spațiile de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura piesă a desktopului care rămâne mereu pe ecran, așa că merită să știi ce fac toate acele mici glife.

Bara de sus face parte din shell-ul Omarchy, programul unic care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect tematic cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce este pe ea în mod implicit

Bara de sus are trei secțiuni:

- **Stânga:** logo-ul Omarchy (care deschide meniul Omarchy) și indicatorii spațiilor de lucru.
- **Centru:** [indicatorii](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** zona de notificare a sistemului (pictograme de la aplicațiile care rulează), aspectul tastaturii, agenții, bluetooth, audio, rețeaua, afișajul și alimentarea.

![Stânga barei de sus: logo-ul Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Centrul barei de sus: indicatorii de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Dreapta barei de sus: zona de notificare, apoi agenții, bluetooth, audio, afișajul, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre acestea apar doar atunci când au ceva de spus:

- Aspectul tastaturii apare doar dacă ai configurat mai mult de un aspect sau o metodă de introducere.
- Insigna de actualizare apare doar când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta în timp ce camera web este în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta în timp ce acel microfon este conectat.

## Făcând click de jur împrejur

Aproape fiecare widget face ceva la click stânga, dreapta și mijlociu, iar mai multe răspund la derulare. Aceasta este partea pe care oamenii o ratează: butoanele din dreapta și din mijloc sunt locurile unde se ascunde o mare parte din lucrurile bune.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendarul | Parcurge ciclic formatul etichetei | Mijloc: selectorul de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătează |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătează |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panoul audio · derulare: volumul de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Comută radioul | — |
| Afișaj | Panoul de afișaj | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Comută procentul bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următorul |
| Agenți | Panoul Agenți | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Zona de notificare | Treci cu mouse-ul peste pentru a dezvălui sertarul | Click dreapta pe chevron pentru a gestiona | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în acel tabel se află pe bara ta de sus din fabrică. Widgetul media (ce se redă acum, cu o piesă și un artist care derulează) și widgetul pentru microfon sunt ambele integrate, dar dezactivate în mod implicit. Adaugă-le dacă le vrei, așa cum este descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Un click pe o pictogramă din bara de sus deschide un panou, care este o fereastră pop-up adevărată cu glisoare, liste și navigare de la tastatură, mai degrabă decât un tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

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

Bluetooth, Audio, Afișaj și Alimentare se află și în meniul Omarchy sub _Configurare > Hardware_, iar Wi-Fi sub _Configurare > Rețea_, fiecare cât timp pictograma sa este pe bară.

Panourile nu sunt simple afișaje de valori. Sunt locul unde chiar faci lucrul respectiv:

- **Audio** are un glisor principal pentru volum, un selector al dispozitivului de ieșire și un mixer per aplicație, ca să poți da mai încet acea filă de browser fără să atingi tot restul.
- **Rețea** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele cu conectare/deconectare și niveluri ale bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Alimentare** arată nivelul de încărcare al bateriei tale, dimensiunea și starea ei de sănătate și câtă baterie a consumat ultima suspendare. Reprezintă grafic ultimele 24 de ore ale nivelului bateriei și ale timpului conectat la alimentare (treci cu mouse-ul peste o oră ca să vezi cât a consumat) alături de timpul tău cu ecranul pornit. Limitează și încărcarea pentru a menaja bateria (cu o completare unică până la 100% pentru când călătorești) și schimbă profilurile de alimentare (reține o alegere separată pentru baterie și AC).
- **Afișaj** arată un afișaj pe rând, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale acestuia. Cu mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, fă click dreapta pe unul ca să îl rotești sau schimbă întreaga configurație între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe detalii.
- **Ceas** deschide o grilă lunară cu numere de săptămâni ISO și trecere de la o lună la alta.
- **Ceas mondial** păstrează un rând pentru fiecare oraș, cu vremea lui și cum îi merge ziua. Căutarea găsește orașe mici la fel ca fuse orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, fă click pe el și spune unde te afli. Alege un loc din alt fus orar și ceasul sistemului se mută și el acolo, ceea ce este util când călătorești. Treci cu mouse-ul peste un oraș și fă click pe butonul cu persoana ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` pentru a le aduce și chipurile.

Fiecare panou acceptă tastatura la fel de bine ca mouse-ul: săgețile mută, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste zona de notificare, deoarece aceasta nu are un panou propriu. Așa că numărul se potrivește cu pictograma pe care ai arăta-o.

### Tailscale și Dropbox

Două widgeturi suplimentare apar pe bara de sus doar după ce instalezi serviciul corespunzător din _Instalare > Serviciu_, iar ambele fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), schimbă între conturi și alege un nod de ieșire, o mașină prin care traficul tău de internet iese (în acea listă apar atât mașinile tale, cât și regiuni Mullvad).

Explorează și mașinile tale. Cu una selectată, `s` trimite fișiere către ea prin Taildrop, transferul de fișiere al Tailscale, care este cea mai rapidă modalitate de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei, iar `d` numele ei DNS complet. Există și un buton de trimitere pe fiecare rând al mașinii, dacă preferi să faci click. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețele](36-networking.md) pentru mai multe detalii.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Eliminarea oricăruia dintre servicii îi scoate widgetul de pe bara de sus.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ceea ce auzi și de ceea ce te aude: Audio cu `Super + Ctrl + A` și Bluetooth cu `Super + Ctrl + B`. Ambele se deschid și de la pictogramele lor din bara de sus.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. Asta înseamnă de obicei o apăsare lungă pe butonul său de alimentare sau Bluetooth până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Scanează imediat ce se deschide. Dacă Bluetooth este dezactivat, activează-l mai întâi în panou.
3. Găsește dispozitivul sub _DISPONIBILE_ și apasă _Asociază_.

Asta e tot. Dispozitivul se mută sus la _CONECTATE_, iar de atunci se reconectează singur atunci când este pornit în apropiere. Rămâne în panou sub _ASOCIATE_ în timp ce este plecat, unde îl poți _Conecta_ manual, îl poți _Deconecta_ sau îl poți _Uita_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce se conectează căștile, alege-le ca ieșire în panoul Audio.

### Alegerea de unde iese sunetul și unde intră

Panoul Audio are trei părți:

- _IEȘIRE_ are volumul și fiecare loc unde poate merge sunetul: difuzoarele laptopului, căștile, un monitor prin HDMI, un difuzor Bluetooth. Fă click pe unul ca să trimiți totul acolo, inclusiv ce se redă deja. AirPods cu anulare a zgomotului își arată aici și bateria și trei moduri de ascultare: _Noiseless_ blochează lumea din afară, _Adaptive_ se ajustează la ea, iar _Transparent_ o lasă să intre.
- _INTRARE_ face același lucru pentru microfoane.
- _SURSE_ listează fiecare aplicație care produce sunet chiar acum, cu un volum propriu, ca să poți da mai încet o filă de browser sau un joc fără să atingi restul. Apare doar în timp ce se redă ceva.

Pe tastatură, tastele pentru volum și dezactivarea sunetului fac ce te-ai aștepta, iar `Alt` cu volum mai tare sau mai încet se mișcă în pași mai fini. `Shift + Mute` sare la ieșirea următoare, care este modalitatea rapidă de a comuta între difuzoare și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut după reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, marchează ca de încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La fel ca butoanele panoului |
| `omarchy audio output switch` | Sari la ieșirea următoare |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau activează microfonul |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanare](50-troubleshooting.md).

## Indicatori

Micul grup din centru este widgetul indicatori. Acestea sunt glife de stare pentru modurile pe care le-ai activat: nu deranja, lumină de noapte, un [memento](13-reminders.md) în așteptare, o înregistrare activă a ecranului și rămâne treaz, plus avertismente roșii în timp ce sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este activată. Se aprind când modul este activ și altfel nu stau în cale. Treci cu mouse-ul chiar lângă ele, acolo unde ar sta cele inactive, iar acelea apar estompate, ca să poți face click pe unul ca să îl activezi fără să îi cunoști tasta rapidă. Un click pe unul activ îl dezactivează la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde roșu în timp ce cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate la [comutatoare](16-toggles-idle-screensaver.md).

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Și dacă te interesează doar unele dintre ele, listează-le pe cele pe care le vrei în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatori, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un click urmat de menținere pornește aceeași tragere.
- **Schimbă-i fundalul.** Fă dublu click stânga pe același spațiu gol pentru a parcurge ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să îl reordonezi sau să îl arunci în altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc unde va ajunge.

Mijlocul barei este o cutie: tot ce este în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, cutia apare ca un contur sau ca o linie de-a lungul barei atunci când este goală, și poți lăsa widgetul în ea sau lângă ea. Când o lăsare ar ajunge în cutie, cutia crește ca să primească widgetul.

Un widget pe care îl vrei prin preajmă, dar nu mereu la vedere, poate merge în sertarul zonei de notificare: trage-l peste zona de notificare, iar sertarul se deschide ca să îl primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis în timp ce panoul lui este sus. Trage-l înapoi pe bară ca să îl pui la loc.

Dacă preferi să alegi dintr-un meniu, _Aspect > Bara de meniu_ are poziția, iar _Fundal_ alege cum este desenată bara: _Opac_, _Sticlos_ (transparent, cu ce este în spatele ei estompat) sau _Transparent_.

Aceleași lucruri au comenzi, ceea ce vrei pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pentru a adăuga sau elimina complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` tipărește fiecare widget pe care shell-ul îl cunoaște, împreună cu id-ul lui, iar apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### O bară de activități sau o bară de meniu

Trei widgeturi suplimentare sunt integrate și dezactivate în mod implicit, pentru o bară care funcționează ca cea de pe computerul din care ai venit. Ele apar pe o bară de-a lungul părții de sus sau de jos.

| Widget | Ce este | Activează-l |
| --- | --- | --- |
| Listă de ferestre | Ferestrele spațiului de lucru după pictogramă și titlu. Fă click pe una ca să o focalizezi sau ca să o minimizezi pe cea în care te afli; click mijlociu o închide | `omarchy plugin enable omarchy.window-list` |
| Bară de meniu | Meniuri pentru aplicația în care te afli și ferestrele ei și unul pentru sistem atunci când meniul Omarchy nu este pe bară | `omarchy plugin enable omarchy.menu-bar` |
| Titlul ecranului | Versiunea Omarchy și memoria liberă | `omarchy plugin enable omarchy.screen-title` |

Lista de ferestre și bara de meniu aduc înapoi și ferestrele minimizate. Fără niciuna dintre ele, un dock dezactivat iese la iveală în timp ce o fereastră este minimizată.

Meniul Omarchy poate purta un cuvânt lângă logo-ul său, cum ar fi Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ascunderea barei

`Super + Shift + Space` comută bara între ascunsă și vizibilă. Panourile și tastele rapide continuă să funcționeze, doar că recuperezi pixelii. Se află și în meniu sub _Aspect > Bara de meniu > Ascunde_.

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

Fiecare widget este o intrare în unul dintre cele cinci array-uri de aspect, iar setările lui stau inline pe acea intrare. Nu există un fișier separat pentru setări și niciun sub-obiect `config`. `format`, `formatAlt` (la ce trece click dreapta ciclic) și `verticalFormat` ale ceasului trăiesc toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este cutia din mijlocul barei: tot ce este în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a cutiei, iar așa rămâne ceasul exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și vor fi centrate împreună; lasă-l gol și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită internalizată: **odată ce ai propriul tău `shell.json`, acela contează**. Până când personalizezi ceva, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, el îți aparține. Omarchy nu își îmbină valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune aspectul livrat la loc ori de câte ori vrei să începi de la zero.

Același fișier păstrează și timpii tăi de inactivitate la nivelul superior, în afara cheii `bar`. Vezi [inactivitate](16-toggles-idle-screensaver.md#idle).
