# Bara superioară

Fâșia din partea de sus a ecranului e bara superioară. Îți arată spațiile de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a restului, iar fiecare pictogramă de pe ea deschide un panou în care schimbi lucrurile respective. E singura piesă a desktopului care e mereu pe ecran, așa că merită să știi ce fac toate glifele acelea mici.

Bara superioară face parte din shell-ul Omarchy, singurul program care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea se asortează perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

## Ce se află pe ea în mod implicit

Bara superioară are trei secțiuni:

- **Stânga:** logo-ul Omarchy (care deschide meniul Omarchy) și indicatoarele spațiilor de lucru.
- **Centru:** [indicatoarele](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy.
- **Dreapta:** tava de sistem (pictograme de la aplicațiile care rulează), dispunerea tastaturii, agenții, bluetooth, audio, rețeaua, ecranul și alimentarea.

![Partea stângă a barei superioare: logo-ul Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Centrul barei superioare: indicatoarele de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Partea dreaptă a barei superioare: tava, apoi agenții, bluetooth, audio, ecranul, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre ele apar doar când au ceva de spus:

- Dispunerea tastaturii apare doar dacă ai configurat mai mult de o dispunere sau o metodă de introducere.
- Insigna de actualizare apare doar când așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta cât timp camera web e în uz, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta cât timp microfonul acela e conectat.

## Clicurile

Aproape fiecare widget face ceva la clic stânga, dreapta și de mijloc, iar câteva răspund și la derulare. Asta e partea pe care o scapă lumea: butoanele din dreapta și din mijloc ascund o mare parte din lucrurile bune.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează spațiul de lucru respectiv pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendarul | Schimbă ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătare |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătare |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panou audio · derulare: volum de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Pornește/oprește radioul | — |
| Ecran | Panoul de ecran | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Pornește/oprește afișarea procentului bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următor |
| Agenți | Panoul agenților | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Tavă | Treci cu mouse-ul pentru a dezvălui sertarul | Clic dreapta pe chevron pentru gestionare | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce e în tabelul acela se află pe bara ta superioară din cutie. Widgetul media (ce se redă acum, cu o piesă și un artist care derulează) și widgetul pentru microfon sunt amândouă integrate, dar oprite în mod implicit. Adaugă-le dacă le vrei, așa cum e descris la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Dacă dai clic pe o pictogramă de pe bara superioară, se deschide un panou, adică o fereastră pop-up adevărată, cu glisoare, liste și navigare de la tastatură, nu un simplu tooltip. Fiecare are și o combinație de taste, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

| Combinație de taste | Panou |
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

Bluetooth, Audio, Display și Power se află și în meniul Omarchy, sub _Setup > Hardware_, iar Wi-Fi sub _Setup > Network_, fiecare cât timp pictograma lui e pe bară.

Panourile nu sunt simple afișaje. Din ele chiar faci lucrul respectiv:

- **Audio** are un glisor principal de volum, un selector de dispozitiv de ieșire și un mixer per aplicație, așa că poți da mai încet fila aceea de browser fără să te atingi de restul.
- **Network** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele, cu conectare/deconectare și niveluri de baterie. Asocierea unuia nou e descrisă la [sunet și Bluetooth](#sound-and-bluetooth).
- **Power** arată încărcarea, dimensiunea și sănătatea bateriei tale, și câtă baterie a consumat ultimul repaus. Reprezintă grafic ultimele 24 de ore de nivel al bateriei și timp pe alimentare (treci cu mouse-ul peste o oră ca să vezi cât a consumat) alături de timpul tău cu ecranul pornit. Limitează și încărcarea ca să cruțe bateria (cu o încărcare unică până la 100% pentru când călătorești) și comută profilurile de alimentare (reține o alegere separată pentru baterie și pentru AC).
- **Display** arată câte un ecran, cu luminozitatea, dimensiunea textului, scalarea, rezoluția și rata de reîmprospătare ale lui. Cu mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, dă clic dreapta pe unul ca să-l rotești sau comută întreaga configurație între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe.
- **Clock** deschide o grilă lunară cu numere de săptămâni ISO și navigare între luni.
- **World clock** ține câte un rând pentru fiecare oraș, cu vremea lui și cum îi merge ziua. Căutarea găsește și localități, nu doar fusuri orare, așa că Fort Lauderdale e Fort Lauderdale, nu New York. Dacă rândul de sus indică orașul greșit, dă clic pe el și spune unde ești. Alege un loc dintr-un alt fus orar și ceasul sistemului se mută și el acolo, ceea ce e util când călătorești. Treci cu mouse-ul peste un oraș și dă clic pe butonul cu o persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@`, ca să le aducă și fețele.

Fiecare panou acceptă și tastatura, nu doar mouse-ul: săgețile mută, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, fiindcă ea nu are un panou propriu. Așa că numărul se potrivește cu pictograma spre care ai arăta.

### Tailscale și Dropbox

Încă două widgeturi apar pe bara superioară doar după ce instalezi serviciul potrivit din _Install > Service_, și amândouă fac mai mult decât să raporteze starea. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), comută între conturi și alege un nod de ieșire, o mașină prin care traficul tău de internet iese în afară (atât mașinile tale, cât și regiunile Mullvad apar în lista aceea).

Îți răsfoiește și mașinile. Cu una selectată, `s` trimite fișiere către ea prin Taildrop, transferul de fișiere al Tailscale, care e cea mai rapidă metodă să muți un fișier pe telefon sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei, iar `d` numele ei DNS complet. Pe fiecare rând de mașină există și un buton de trimitere, dacă preferi să dai clic. Același lucru din terminal e `omarchy tailscale send <machine> [file...]`. Vezi [rețelistică](36-networking.md) pentru mai multe.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Dacă elimini oricare dintre servicii, widgetul lui dispare la loc de pe bara superioară.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și ce te aude: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Amândouă se deschid și de la pictogramele lor din bara superioară.

### Conectarea căștilor, boxelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. De obicei, asta înseamnă o apăsare lungă pe butonul lui de pornire sau Bluetooth, până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Scanează imediat ce se deschide. Dacă Bluetooth e oprit, pornește-l mai întâi din panou.
3. Găsește dispozitivul sub _AVAILABLE_ și apasă _Pair_.

Atât. Dispozitivul urcă la _CONNECTED_, iar de atunci se reconectează singur când e pornit în apropiere. Cât timp e plecat, rămâne în panou sub _PAIRED_, unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_, ca să o iei de la capăt.

Dacă sunetul tot iese din laptop după ce se conectează căștile, alege-le ca ieșire în panoul Audio.

### Alegerea locului de unde iese sunetul și pe unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și fiecare loc pe unde poate ieși sunetul: boxele laptopului, căști, un monitor prin HDMI, o boxă Bluetooth. Dă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja. Căștile AirPods cu anulare a zgomotului își afișează aici și bateria, și cele trei moduri de ascultare: _Noiseless_ blochează lumea de afară, _Adaptive_ se adaptează la ea, iar _Transparent_ o lasă să intre.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet în momentul acela, cu volumul ei propriu, așa că poți da mai încet o filă de browser sau un joc fără să te atingi de restul. Apare doar cât timp se redă ceva.

Pe tastatură, tastele de volum și de dezactivare a sunetului fac ce te aștepți, iar `Alt` împreună cu volum mai tare sau mai încet merge în pași mai fini. `Shift + Mute` sare la următoarea ieșire, metoda rapidă de a comuta între boxe și căști. Tasta de dezactivare a microfonului dezactivează microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth e pornit și ce e conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, reținut după reporniri |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, acordă încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La fel ca butoanele panoului |
| `omarchy audio output switch` | Sare la următoarea ieșire |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volumul, sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau reactivează microfonul |

Dacă sunetul sau Bluetooth încetează cu totul să funcționeze, vezi [depanarea](50-troubleshooting.md).

## Indicatoare

Grupul mic din centru e widgetul de indicatoare. Acestea sunt glife de stare pentru moduri pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) în așteptare, o înregistrare activă a ecranului și rămâi treaz, plus avertizări, roșii în majoritatea temelor, cât timp sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) e activată. Se aprind când modul e activ și, în rest, stau deoparte. Treci cu mouse-ul chiar lângă ele, unde ar sta cele inactive, iar acelea apar estompat, așa că poți da clic pe unul ca să-l pornești fără să-i știi combinația de taste. Dacă dai clic pe unul activ, îl oprești la loc. Încă unul e doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva e conectat la mașina aceasta prin gliff. Modurile în sine sunt descrise în [comutatoare](16-toggles-idle-screensaver.md).

Cât timp [Omarchy Dictation](15-text-extraction-dictation.md) ascultă, în bară apare un microfon. Dă clic pe el ca să oprești înregistrarea și să lipești textul.

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Iar dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatoare, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucrurile. O faci cu mouse-ul:

- **Mută bara.** Apucă o porțiune goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos, toate merg, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Dă dublu clic stânga pe același spațiu gol ca să parcurgi ciclic fundalul barei, de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să-l reordonezi sau să-l arunci în altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc unde va ateriza.

Mijlocul barei e o casetă: tot ce e în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, caseta apare ca un contur sau, când e goală, ca o linie de-a latul barei, și poți să-l lași să cadă în ea sau lângă ea. Când o lăsare ar ateriza în casetă, caseta crește ca să primească widgetul.

Un widget pe care îl vrei la îndemână, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l peste tavă, iar sertarul se deschide ca să-l primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui e sus. Trage-l înapoi pe bară ca să-l pui la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ are poziția, iar _Background_ alege cum e desenată bara: _Opaque_, _Glassy_ (transparentă, cu ce e în spatele ei estompat) sau _Clear_.

Aceleași lucruri au și comenzi, care sunt ce-ți trebuie pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` afișează fiecare widget cunoscut de shell, împreună cu id-ul lui, și apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### O bară de activități sau o bară de meniu

Încă trei widgeturi sunt integrate și oprite în mod implicit, pentru o bară care funcționează ca aceea de pe computerul de pe care ai venit. Se afișează pe o bară de sus sau de jos.

| Widget | Ce este | Cum îl pornești |
| --- | --- | --- |
| Lista de ferestre | Ferestrele spațiului de lucru, după pictogramă și titlu. Dă clic pe una ca s-o focalizezi sau ca s-o minimizezi pe cea în care ești; clicul de mijloc o închide | `omarchy plugin enable omarchy.window-list` |
| Bara de meniu | Meniuri pentru aplicația în care ești și ferestrele ei, plus unul pentru sistem, când meniul Omarchy nu e pe bară | `omarchy plugin enable omarchy.menu-bar` |
| Titlul ecranului | Versiunea Omarchy și memoria liberă | `omarchy plugin enable omarchy.screen-title` |

Lista de ferestre și bara de meniu readuc și ferestrele minimizate. Fără niciuna dintre ele, un dock oprit apare cât timp o fereastră e minimizată.

Meniul Omarchy poate purta un cuvânt lângă logo, cum ar fi Start:

```bash
omarchy bar set omarchy.menu label Start
```

Meniul se deschide în mijlocul ecranului. Ca să se deschidă lipit de butonul lui, așa cum face un meniu de start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Ascunderea barei

`Super + Shift + Space` ascunde bara și o readuce. Panourile și combinațiile de taste continuă să funcționeze, doar că recuperezi pixelii. Se găsește și în meniu, sub _Appearance > Menu Bar > Hide_.

## Fișierul de configurare

Totul e stocat în `~/.config/omarchy/shell.json`, sub cheia `bar`. Iată o versiune prescurtată:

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

Fiecare widget e o intrare într-una dintre cele cinci liste de aspect, iar setările lui stau inline pe intrarea aceea. Nu există fișier de setări separat și nici sub-obiect `config`. `format`, `formatAlt` (la ce trece clicul dreapta, ciclic) și `verticalFormat` ale ceasului trăiesc toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` e caseta din mijlocul barei: tot ce e în ea e centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a casetei, și așa rămâne ceasul fix în centru chiar și când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și vor fi centrate împreună; las-o goală și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită interiorizată: **din momentul în care ai propriul tău `shell.json`, acela contează**. Până nu personalizezi nimic, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, e al tău. Omarchy nu își amestecă valorile implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune la loc aspectul livrat oricând vrei o foaie curată.

Același fișier ține și temporizările tale de inactivitate la nivel superior, în afara cheii `bar`. Vezi [inactivitatea](16-toggles-idle-screensaver.md#idle).
