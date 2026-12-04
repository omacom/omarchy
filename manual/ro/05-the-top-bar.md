# Bara de sus

Fâșia de-a lungul părții de sus a ecranului tău este bara Omarchy. Nu este o bară de stare atașată ulterior, ci parte din shell-ul Omarchy, singurul proces Quickshell cu viață lungă care desenează și meniul, notificările, ferestrele pop-up OSD și ecranul de blocare. De aceea se potrivește tematic perfect cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

Este și singura bucată din desktop care este mereu pe ecran, așa că merită să știi ce fac toate glifele acelea mici.

## Ce este pe ea în mod implicit

Bara are trei secțiuni. În stânga stă logo-ul Omarchy (lansatorul de meniu) și indicatorii spațiilor de lucru. În centru primești indicatorii de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy. În dreapta: tava de sistem, dispunerea tastaturii (când este configurată mai mult de o dispunere sau o metodă de intrare), agenții, bluetooth, rețeaua, audio, afișajul și alimentarea.

Câteva dintre ele apar numai când au ceva de spus. Dispunerea tastaturii apare numai dacă ai configurat mai mult de o dispunere sau o metodă de intrare. Insigna de actualizare apare numai când așteaptă o actualizare Omarchy.

## Explorarea prin clicuri

Aproape fiecare widget face ceva la clic stânga, dreapta și mijlociu, iar câteva răspund la derulare. Aceasta este partea pe care oamenii o ratează — butoanele dreapta și mijlociu sunt locul unde se ascund multe dintre lucrurile bune.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează spațiul de lucru respectiv pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendar | Parcurge ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panou ceas mondial | Reîmprospătează | Mijloc: reîmprospătare |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătare |
| Audio | Panou audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panou audio · derulare: volum de intrare |
| Rețea | Panou rețea | — | — |
| Bluetooth | Panou Bluetooth | Activează/dezactivează radioul | — |
| Afișaj | Panou afișaj | — | Derulare: luminozitate |
| Alimentare | Panou alimentare | Comută afișarea procentului bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următor |
| Agenți | Panou agenți | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Tavă | Treci cu mouse-ul pentru a dezvălui sertarul | Clic dreapta pe chevron pentru gestionare | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în tabelul acela este pe bara ta din prima. Atât widgetul media (MPRIS cu ce se redă acum, cu piesa și artistul derulându-se), cât și widgetul de microfon sunt integrate, dar oprite în mod implicit — adaugă-le dacă le vrei, cum se descrie mai jos.

## Panourile

Un clic pe o pictogramă din bară deschide un panou, care este o fereastră pop-up adevărată cu glisoare, liste și navigare cu tastatura, nu un tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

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

Panourile nu sunt simple afișaje. Sunt locul unde chiar faci lucrul respectiv:

- **Audio** are un glisor pentru volumul principal, un selector pentru dispozitivul de ieșire și un mixer per aplicație, ca să poți da mai încet fila aceea din browser fără să te atingi de restul.
- **Network** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele cu conectare/deconectare și nivelurile bateriei.
- **Power** arată statistici despre baterie, trasează grafic ultimele 24 de ore de nivel al bateriei și timp pe alimentare (treci cu mouse-ul peste o oră ca să vezi ce a consumat) alături de timpul cu ecranul pornit, limitează încărcarea ca să protejeze bateria, comută profilurile de alimentare (ține minte o alegere separată pentru baterie și AC) și afișează câteva informații despre sistem.
- **Display** are un glisor de luminozitate, dimensiunea textului, presetări de scalare a monitorului și — când ai mai mult de un ecran — controale per monitor. Vezi [monitoare](33-monitors.md) pentru povestea mai detaliată.
- **Clock** deschide o grilă lunară cu numere de săptămână ISO și navigare între luni.
- **World clock** păstrează câte un rând per oraș, cu vremea lui și cum îi merge ziua. Căutarea găsește orașe mici la fel de bine ca fuse orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, dă clic pe el și spune unde ești; alege un loc de pe alt fus orar și ceasul sistemului se mută și el acolo, ceea ce e util când călătorești. Treci cu mouse-ul peste un oraș și dă clic pe butonul cu persoană ca să spui cine locuiește acolo — nume simple sau identificatori GitHub cu `@` ca să le aducă și fețele.

Fiecare panou acceptă tastatura la fel de bine ca mouse-ul: săgețile mută, Return activează, Tab trece la panoul vecin, iar Escape închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, pentru că nu are un panou propriu. Așa că numărul corespunde pictogramei pe care ai arăta-o.

### Tailscale și Dropbox

Două widgeturi în plus apar pe bară numai după ce instalezi serviciul corespunzător din **Instalare → Serviciu**, și ambele merită cunoscute, pentru că fac mai mult decât să raporteze starea.

Panoul **Tailscale** conectează și deconectează tailnet-ul, comută între conturi și alege un nod de ieșire (atât mașinile tale, cât și regiunile Mullvad apar în lista aceea). Îți răsfoiește și mașinile — iar cu una selectată, `s` trimite fișiere către ea prin Taildrop, care este cel mai rapid mod de a muta un fișier pe telefonul tău sau pe alt laptop. `c` copiază IP-ul mașinii, `n` numele ei, iar `d` numele ei DNS complet. Există și un buton de trimitere pe fiecare rând de mașină, dacă preferi să dai clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Eliminarea oricăruia dintre servicii îi scoate widgetul înapoi de pe bară.

## Indicatori

Clusterul mic din centru este widgetul de indicatori. Acestea sunt glife de stare pentru modurile pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](09-reminders.md) în așteptare, o înregistrare de ecran activă și stai treaz, plus avertismente cât timp sudo fără parolă este pornit sau cineva este conectat la o sesiune la distanță. Se aprind când modul este activ și altfel nu te încurcă — treci cu mouse-ul chiar lângă ele, acolo unde ar sta cele inactive, ca să arunci o privire la acelea. Un clic pe un indicator comută modul respectiv. Încă unul este doar de stare: o sesiune la distanță se aprinde roșu cât timp cineva este conectat la această mașină prin gliff.

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe widget. Și dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatori, așa că secțiuni diferite pot afișa subseturi diferite.

## Rearanjarea barei

Bara se configurează singură. Nu trebuie să deschizi un fișier de configurare ca să muți lucruri.

Prinde o porțiune goală a barei din jurul centrului și trage-o spre altă margine a ecranului, iar bara se mută acolo — stânga, dreapta, sus sau jos merg toate, și fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere. Dă dublu clic stânga pe același spațiu gol ca să parcurgi ciclic fundalul barei de la transparent la sticlos la opac. Și trage orice widget ca să-l reordonezi sau să-l arunci în altă secțiune; celelalte widgeturi se dau la o parte ca să facă loc acolo unde va ateriza.

Mijlocul barei este o casetă: tot ce este în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, caseta apare ca un contur sau ca o linie de-a curmezișul barei când este goală, și poți plasa în ea sau lângă ea. Când o plasare ar ateriza în casetă, caseta crește ca să primească widgetul.

Un widget pe care îl vrei prin preajmă, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l peste tavă, iar sertarul se deschide ca să-l primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este sus. Trage-l înapoi pe bară ca să-l pui la loc.

Dacă preferi să alegi dintr-un meniu, **Aspect → Bara de meniu** are poziția, iar **Fundal bară** alege cum este desenată bara: **Bară opacă**, **Bară sticloasă** (transparentă, cu ce este în spatele ei estompat) sau **Bară transparentă**.

Aceleași lucruri au comenzi, care este ce vrei pentru o configurare cu [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pentru a adăuga sau elimina complet un widget, folosește comenzile de plugin. `omarchy plugin list` afișează fiecare widget pe care shell-ul îl cunoaște, cu id-ul lui, și apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ascunderea barei

`Super + Shift + Space` comută bara oprită și pornită fără să omoare shell-ul — panourile și tastele rapide funcționează în continuare, doar că recuperezi pixelii. Se află și în meniu, la **Aspect → Bara de meniu → Ascunde bara**.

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

Fiecare widget este o intrare într-una dintre cele cinci matrice de aspect, iar setările lui stau inline pe intrarea aceea — nu există un fișier de setări separat și niciun sub-obiect `config`. `format`, `formatAlt` (la care trece clicul dreapta ciclic) și `verticalFormat` ale ceasului trăiesc toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este caseta din mijlocul barei: tot ce este în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a casetei, așa rămâne ceasul fix în centru chiar și când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și vor fi centrate împreună; las-o goală și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită interiorizată: **odată ce ai propriul `shell.json`, el este canonic**. Până personalizezi ceva, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi fișierul tu însuți, este al tău — nu există îmbinare profundă, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune aspectul livrat la loc oricând vrei să începi de la zero.

Același fișier ține și timpii tăi de inactivitate la nivelul superior, în afara cheii `bar`: `idle.screensaver` și `idle.lock`, ambele în secunde de când ai devenit inactiv. Așa că protectorul de ecran implicit pornește la 150 de secunde, iar blocarea la 300.
