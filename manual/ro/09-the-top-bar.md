# Bara de sus

Fâșia de de-a lungul părții de sus a ecranului tău este bara de sus. Ea îți arată spațiile de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi acele lucruri. Este singura parte a desktopului care rămâne mereu pe ecran, așa că merită să știi ce fac toate acele mici simboluri.

Bara de sus face parte din shell-ul Omarchy, singurul program care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se potrivește perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce vine pe ea implicit

Bara de sus are trei secțiuni:

- **Stânga:** sigla Omarchy (care deschide meniul Omarchy) și indicatoarele de spații de lucru.
- **Centru:** [indicatoarele](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** tava de sistem (pictograme de la aplicațiile care rulează), aspectul tastaturii, agenții, bluetooth, audio, rețeaua, afișajul și alimentarea.

![Stânga barei de sus: sigla Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Centrul barei de sus: indicatoarele de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Dreapta barei de sus: tava, apoi agenții, bluetooth, audio, afișajul, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre ele apar numai atunci când au ceva de spus:

- Aspectul tastaturii apare numai dacă ai configurat mai mult de un aspect sau o metodă de introducere.
- Insigna de actualizare apare numai atunci când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta în timp ce camera web este în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta în timp ce acel microfon este conectat.

## Cum faci clic pe ea

Aproape fiecare widget face ceva la clic stânga, dreapta și mijloc, iar mai multe răspund la derulare. Asta e partea pe care o ratează oamenii: butoanele din dreapta și din mijloc sunt cele unde se ascunde mult din ce e bun.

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
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următor |
| Agenți | Panoul Agenți | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Tavă | Trece cu mouse-ul peste ea pentru a dezvălui sertarul | Clic dreapta pe chevron pentru a o gestiona | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce e în tabelul acela se află pe bara ta de sus din fabrică. Widgetul media (ce se redă acum, cu o piesă și un artist care defilează) și widgetul pentru microfon sunt amândouă încorporate, dar dezactivate implicit. Adaugă-le dacă le vrei, cum se descrie la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Dacă faci clic pe o pictogramă din bara de sus, se deschide un panou, adică o adevărată fereastră pop-up cu glisoare, liste și navigare de la tastatură, nu un tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești un simbol de 16 pixeli:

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

Bluetooth, Audio, Afișaj și Alimentare se află și în meniul Omarchy, la _Setup > Hardware_, iar Wi-Fi la _Setup > Network_, fiecare atâta timp cât pictograma lui se află pe bară.

Panourile nu sunt simple afișaje. În ele faci efectiv lucrul respectiv:

- **Audio** are un glisor principal pentru volum, un selector de dispozitiv de ieșire și un mixer pe aplicație, așa că poți da mai încet fila aceea de browser fără să atingi tot restul.
- **Rețea** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele cu conectare/deconectare și niveluri ale bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Alimentare** îți arată încărcarea, dimensiunea și sănătatea bateriei și câtă baterie a folosit ultima suspendare. Afișează sub formă de grafic ultimele 24 de ore de nivel al bateriei și timp alimentat (trece cu mouse-ul peste o oră ca să vezi ce a folosit) alături de timpul tău cu ecranul pornit. Limitează și încărcarea ca să cruțe bateria (cu o încărcare unică până la 100% pentru atunci când călătorești) și schimbă profilele de alimentare (reține o alegere separată pentru baterie și AC).
- **Afișaj** arată un afișaj odată, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale acestuia. Cu mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, fă clic dreapta pe unul ca să îl rotești sau schimbă întregul aranjament între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe.
- **Ceas** deschide o grilă lunară cu numere de săptămâni ISO și trecere de la o lună la alta.
- **Ceas mondial** păstrează un rând pentru fiecare oraș, cu vremea lui și cum decurge ziua lui. Căutarea găsește și localități, nu numai fusuri orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, fă clic pe el și spune unde ești. Alege un loc dintr-un alt fus orar și ceasul sistemului se mută și el acolo, ceea ce e util când călătorești. Trece cu mouse-ul peste un oraș și fă clic pe butonul cu o persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` ca să le aduci și fețele.

Fiecare panou acceptă și tastatura, nu numai mouse-ul: săgețile mută, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, pentru că ea nu are un panou al ei. Așa că numărul se potrivește cu pictograma pe care ai arăta cu degetul.

### Tailscale și Dropbox

Alte două widgeturi apar pe bara de sus numai după ce instalezi serviciul corespunzător din _Install > Service_, iar amândouă fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), schimbă între conturi și alege un nod de ieșire, o mașină prin care traficul tău de internet iese (atât mașinile proprii, cât și regiunile Mullvad apar în lista aceea).

El îți răsfoiește și mașinile. Cu una selectată, `s` îi trimite fișiere prin Taildrop, transferul de fișiere al Tailscale, care este cea mai rapidă metodă de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei și `d` numele ei DNS complet. Pe fiecare rând de mașină există și un buton de trimitere, dacă preferi să faci clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețelistică](36-networking.md) pentru mai multe.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Dacă elimini oricare dintre servicii, widgetul lui dispare de pe bara de sus.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Amândouă se deschid și de la pictogramele lor din bara de sus.

### Conectarea căștilor, boxelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. De obicei asta înseamnă o apăsare lungă pe butonul lui de alimentare sau Bluetooth până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. El scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi în panou.
3. Găsește dispozitivul la _AVAILABLE_ și apasă _Pair_.

Asta e tot. Dispozitivul se mută sus la _CONNECTED_ și, de atunci încolo, se reconectează singur când este pornit în apropiere. Cât timp este plecat, rămâne în panou la _PAIRED_, unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce căștile se conectează, alege-le ca ieșire în panoul Audio.

### Alegerea locului de unde iese sunetul și unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și fiecare loc unde poate merge sunetul: boxele laptopului, căștile, un monitor prin HDMI, o boxă Bluetooth. Fă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja. AirPods cu anulare a zgomotului își arată aici și bateria și trei moduri de ascultare: _Noiseless_ blochează lumea de afară, _Adaptive_ se adaptează la ea, iar _Transparent_ o lasă să intre.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet chiar acum, cu un volum al ei, așa că poți da mai încet o filă de browser sau un joc fără să atingi restul. Apare numai în timp ce se redă ceva.

Pe tastatură, tastele de volum și de dezactivare a sunetului fac ce te-ai aștepta, iar `Alt` împreună cu volum mai tare sau mai încet se mișcă în pași mai fini. `Shift + Mute` sare la ieșirea următoare, care este metoda rapidă de a comuta între boxe și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut între reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, marchează ca de încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Același lucru ca butoanele din panou |
| `omarchy audio output switch` | Sare la ieșirea următoare |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau reactivează microfonul |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanare](50-troubleshooting.md).

## Indicatoare

Micul grup din centru este widgetul de indicatoare. Acestea sunt simboluri de stare pentru moduri pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) în așteptare, o înregistrare activă a ecranului și rămâi treaz, plus avertismente roșii cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este pornită. Ele se aprind când modul este activ și, în rest, nu îți stau în cale. Trece cu mouse-ul chiar lângă ele, unde ar sta cele inactive, iar acelea apar estompat, așa că poți face clic pe unul ca să îl pornești fără să îi știi tasta rapidă. Dacă faci clic pe unul activ, îl oprești la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva este conectat la această mașină prin gliff. Modurile în sine sunt tratate la [comutatoare](16-toggles-idle-screensaver.md).

În timp ce [Omarchy Dictation](15-text-extraction-dictation.md) ascultă, în bară apare un microfon. Fă clic pe el ca să oprești înregistrarea și să lipești textul.

Dacă preferi ca ele să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Iar dacă te interesează numai unele dintre ele, listează-le pe cele pe care le vrei în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatoare, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos funcționează toate, iar fiecare widget se adaptează (barele verticale revin la forme compacte, numai cu pictograme). Un clic și ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Fă dublu clic stânga pe același spațiu gol ca să parcurgi ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să îl reordonezi sau ca să îl arunci în altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc acolo unde va ajunge.

Mijlocul barei este o cutie: ce se află în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, cutia se arată ca un contur sau, când este goală, ca o linie de-a latul barei, iar tu poți plasa în ea sau lângă ea. Când o plasare ar ajunge în cutie, cutia crește ca să primească widgetul.

Un widget pe care îl vrei prin preajmă, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l peste tavă, iar sertarul se deschide ca să îl primească. El stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este sus. Trage-l înapoi pe bară ca să îl pui la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ are poziția, iar _Background_ alege cum este desenată bara: _Opaque_, _Glassy_ (transparentă, cu ce se află în spatele ei estompat) sau _Clear_.

Aceleași lucruri au comenzi, ceea ce îți trebuie pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` afișează fiecare widget pe care îl știe shell-ul, cu id-ul lui, și apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### O bară de activități sau o bară de meniu

Alte trei widgeturi sunt încorporate și dezactivate implicit, pentru o bară care funcționează ca aceea de pe computerul de pe care ai venit. Ele se arată pe o bară de-a lungul părții de sus sau de jos.

| Widget | Ce este | Pornește-l |
| --- | --- | --- |
| Lista de ferestre | Ferestrele spațiului de lucru, după pictogramă și titlu. Fă clic pe una ca să o focalizezi sau ca să o minimizezi pe cea în care ești; clic mijloc o închide | `omarchy plugin enable omarchy.window-list` |
| Bara de meniu | Meniuri pentru aplicația în care ești și ferestrele ei și unul pentru sistem atunci când meniul Omarchy nu se află pe bară | `omarchy plugin enable omarchy.menu-bar` |
| Titlul ecranului | Versiunea Omarchy și memoria liberă | `omarchy plugin enable omarchy.screen-title` |

Lista de ferestre și bara de meniu readuc și ferestrele minimizate. Fără niciuna dintre ele, un dock oprit apare cât timp o fereastră este minimizată.

Meniul Omarchy poate purta un cuvânt lângă sigla lui, cum ar fi Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ascunderea barei

`Super + Shift + Space` comută bara între oprită și pornită la loc. Panourile și tastele rapide continuă să funcționeze, doar că îți recuperezi pixelii. Se află și în meniu, la _Appearance > Menu Bar > Hide_.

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

Fiecare widget este o intrare într-una dintre cele cinci matrice de aspect, iar setările lui stau inline pe intrarea aceea. Nu există un fișier de setări separat și niciun subobiect `config`. `format`, `formatAlt` (formatul la care trece clicul dreapta) și `verticalFormat` ale ceasului trăiesc toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este cutia din mijlocul barei: tot ce se află în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a cutiei, și așa rămâne ceasul exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și ele sunt centrate împreună; lasă-l gol și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită interiorizată: **odată ce ai propriul tău `shell.json`, el este cel care contează**. Până când nu îți personalizezi nimic, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, el îți aparține. Omarchy nu își amestecă valorile implicite în fișierul tău, așa că în viitoarele versiuni Omarchy noile widgeturi implicite nu vor apărea automat pe bara ta. `omarchy bar defaults` pune oricând înapoi aspectul livrat, atunci când vrei să pornești de la zero.

Același fișier păstrează și timpii tăi de inactivitate la nivelul de sus, în afara cheii `bar`. Vezi [inactivitate](16-toggles-idle-screensaver.md#idle).
