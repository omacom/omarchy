# Bara superioară

Banda de-a lungul părții de sus a ecranului este bara Omarchy. Nu este o bară de stare atașată ulterior, ci o parte a shell-ului Omarchy, singurul proces Quickshell cu viață lungă care desenează și meniul, notificările, popup-urile OSD și ecranul de blocare. De aceea se potrivește perfect ca temă cu tot restul și de aceea un panou se deschide instantaneu, în loc să pornească o aplicație nouă.

Este și singura componentă a desktopului care este mereu pe ecran, așa că merită să știi ce fac toate acele mici glife.

## Ce se află pe ea în mod implicit

Bara are trei secțiuni. În stânga se află sigla Omarchy (lansatorul de meniu) și indicatoarele spațiilor de lucru. În centru ai indicatoarele de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă de actualizare Omarchy. În dreapta: tava de sistem, aspectul tastaturii (când este configurat mai mult de un aspect sau o metodă de introducere), agenții, bluetooth, audio, rețeaua, afișajul și alimentarea.

Câteva dintre acestea apar numai când au ceva de spus. Aspectul tastaturii apare numai dacă ai configurat mai mult de un aspect sau o metodă de introducere. Insigna de actualizare apare numai când te așteaptă o actualizare Omarchy. Încă două widgeturi stau în dreapta și apar numai când sunt relevante: un widget pentru cameră cât timp camera web este în uz, cu gamma, contrast și saturație pentru imaginea ei, și un widget Shure MV7+ cât timp acel microfon este conectat.

## Ce se întâmplă când dai clic

Aproape fiecare widget face ceva la clic stânga, dreapta și din mijloc, iar câteva răspund la derulare. Aceasta este partea pe care oamenii o ratează — butoanele din dreapta și din mijloc sunt cele unde se ascunde o mare parte din lucrurile bune.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Focalizează acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Popup cu calendar | Schimbă ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătează |
| Vreme | Popup cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătează |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panoul audio · derulare: volumul de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Comută radioul | — |
| Afișaj | Panoul de afișaj | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Comută procentul bateriei | — |
| Media | Redare/pauză | Popup cu coperta | Mijloc: următorul · derulare: anteriorul/următorul |
| Agenți | Panoul Agenți | Lansează agentul tău | Mijloc: reîmprospătează utilizarea |
| Tavă | Treci cu cursorul peste pentru a dezvălui sertarul | Clic dreapta pe chevron pentru a gestiona | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce este în acel tabel se află pe bara ta din prima. Widgetul media (MPRIS cu ce se redă acum, cu o piesă și un artist care se derulează) și widgetul pentru microfon sunt ambele integrate, dar dezactivate în mod implicit — adaugă-le dacă le vrei, așa cum este descris mai jos.

## Panourile

Dacă dai clic pe o pictogramă din bară, se deschide un panou, care este un popup adevărat, cu glisoare, liste și navigare de la tastatură, nu un simplu tooltip. Fiecare are și o tastă rapidă, așa că nu trebuie niciodată să țintești o glifă de 16 pixeli:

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

Panourile nu sunt simple afișaje de informații. Sunt locul unde chiar faci lucrul respectiv:

- **Audio** are un glisor pentru volumul principal, un selector pentru dispozitivul de ieșire și un mixer pentru fiecare aplicație, așa că poți da mai încet acea singură filă de browser fără să te atingi de tot restul.
- **Rețea** scanează după Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele, cu conectare/deconectare și niveluri ale bateriei.
- **Alimentare** arată încărcarea, dimensiunea și starea de sănătate a bateriei tale, prezintă grafic ultimele 24 de ore ale nivelului bateriei și ale timpului petrecut pe alimentare (treci cu cursorul peste o oră ca să vezi ce a consumat) alături de timpul cu ecranul pornit, arată câtă baterie a consumat ultima suspendare, limitează încărcarea ca să menajeze bateria (cu o încărcare completă, o singură dată, până la 100% pentru când călătorești) și schimbă profilele de alimentare (ține minte o alegere separată pentru baterie și pentru AC).
- **Afișaj** arată câte un ecran pe rând, cu luminozitatea, dimensiunea textului, scara, rezoluția și rata de reîmprospătare ale acestuia. Cu mai mult de un ecran, o hartă de dedesubt le arată pe toate la dimensiunile lor relative: trage unul lângă altul ca să le aranjezi, dă clic dreapta pe unul ca să îl rotești sau schimbă întreaga configurație între Extend și Mirror. Vezi [monitoare](33-monitors.md) pentru povestea mai detaliată.
- **Ceas** deschide o grilă lunară cu numere de săptămână ISO și navigare între luni.
- **Ceas mondial** păstrează câte un rând pentru fiecare oraș, cu vremea de acolo și cu felul în care decurge ziua lui. Căutarea găsește orașe mici, precum și fuse orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă rândul de sus numește orașul greșit, dă clic pe el și spune unde te afli; alege un loc dintr-un alt fus orar și ceasul sistemului se mută și el acolo, ceea ce este util când călătorești. Trece cu cursorul peste un oraș și dă clic pe butonul cu persoană ca să spui cine locuiește acolo — nume simple sau identificatori GitHub cu `@` ca să le aduci și fețele alături.

Fiecare panou acceptă atât tastatura, cât și mouse-ul: săgețile mută, Return activează, Tab trece la panoul vecin, iar Escape închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, deoarece aceasta nu are un panou propriu. Așa că numărul corespunde pictogramei spre care ai arăta.

### Tailscale și Dropbox

Încă două widgeturi apar pe bară numai după ce instalezi serviciul corespunzător din **Install → Service** și ambele merită cunoscute, pentru că fac mai mult decât să raporteze starea.

Panoul **Tailscale** conectează și deconectează tailnet-ul, comută între conturi și alege un nod de ieșire (atât mașinile tale, cât și regiunile Mullvad apar în acea listă). De asemenea, îți răsfoiește mașinile — iar cu una selectată, `s` îi trimite fișiere prin Taildrop, care este cea mai rapidă metodă de a muta un fișier pe telefonul tău sau pe un alt laptop. `c` copiază adresa IP a mașinii, `n` numele ei, iar `d` numele ei DNS complet. Există și un buton de trimitere pe fiecare rând al unei mașini, dacă preferi să dai clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Eliminarea oricăruia dintre servicii îi scoate din nou widgetul de pe bară.

## Indicatoare

Micul grup din centru este widgetul de indicatoare. Acestea sunt glife de stare pentru modurile pe care le-ai activat: nu deranja, lumină de noapte, un [memento](09-reminders.md) aflat în coadă, o înregistrare activă a ecranului și rămâne treaz, plus avertismente roșii cât timp sudo fără parolă sau [autentificarea fără parolă](48-security.md#passwordless-login) este activată. Se aprind când modul este activ și, în rest, stau deoparte — trece cu cursorul chiar lângă ele, acolo unde ar sta cele inactive, ca să tragi cu ochiul la acelea. Dacă dai clic pe un indicator, comuți acel mod. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu cât timp cineva este conectat la această mașină prin gliff.

Dacă preferi ca ele să fie mereu vizibile, setează `alwaysShow` la `true` pe widget. Iar dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai mult de un widget de indicatoare, așa că secțiuni diferite pot arăta subseturi diferite.

## Rearanjarea barei

Bara se configurează singură. Nu trebuie să deschizi un fișier de configurare ca să muți lucruri.

Apucă o porțiune goală a barei din jurul centrului și trage-o spre o altă margine a ecranului, iar bara se mută acolo — stânga, dreapta, sus sau jos, toate funcționează, iar fiecare widget se adaptează (barele verticale revin la forme compacte, doar cu pictograme). Un clic lungținut pornește aceeași tragere. Dă dublu-clic stânga pe același spațiu gol ca să schimbi ciclic fundalul barei de la transparent la sticlos la opac. Și trage orice widget ca să îl reordonezi sau să îl arunci în altă secțiune; celelalte widgeturi se dau la o parte ca să facă loc acolo unde va ajunge.

Mijlocul barei este o casetă: tot ce se află în ea rămâne centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, caseta se arată ca un contur sau ca o linie de-a curmezișul barei când este goală, și poți plasa widgetul în ea sau lângă ea. Când o plasare ar ajunge în casetă, caseta se mărește ca să primească widgetul înăuntru.

Un widget pe care îl vrei la îndemână, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l peste tavă, iar sertarul se deschide ca să îl primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare și sertarul și își ține sertarul deschis cât timp panoul lui este deschis. Trage-l înapoi pe bară ca să îl pui la loc.

Dacă preferi să alegi dintr-un meniu, **Appearance → Menu Bar** conține poziția, iar **Bar Background** alege felul în care este desenată bara: **Opaque Bar**, **Glassy Bar** (transparentă, cu ceea ce se află în spatele ei estompat) sau **Clear Bar**.

Aceleași lucruri au comenzi, ceea ce îți dorești pentru o configurație [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini complet un widget, folosește comenzile pentru pluginuri. `omarchy plugin list` tipărește fiecare widget pe care shell-ul îl cunoaște, împreună cu id-ul lui, și apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ascunderea barei

`Super + Shift + Space` ascunde bara și o aduce înapoi fără să omoare shell-ul — panourile și tastele rapide continuă să funcționeze, tu doar îți recuperezi pixelii. Se află și în meniu, la **Appearance → Menu Bar → Hide Bar**.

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

Fiecare widget este o singură intrare într-una dintre cele cinci matrice de aspect, iar setările lui stau inline pe acea intrare — nu există un fișier separat de setări și niciun sub-obiect `config`. `format`, `formatAlt` (la ce trece clicul dreapta în mod ciclic) și `verticalFormat` ale ceasului trăiesc toate chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este caseta din mijlocul barei: tot ce se află în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a casetei, și așa rămâne ceasul exact în centru chiar și atunci când vremea și insigna de actualizare vin și pleacă. Pune mai mult de un widget în `center` și ele sunt centrate împreună; lasă-l gol și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită interiorizată: **odată ce ai propriul tău `shell.json`, el este canonic**. Până să personalizezi ceva, shell-ul citește fișierul implicit al Omarchy. Din momentul în care tragi un widget, rulezi `omarchy bar` sau editezi tu însuți fișierul, el îți aparține — nu există nicio îmbinare profundă, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune la loc aspectul livrat ori de câte ori vrei să o iei de la zero.

Același fișier conține și timpii tăi de inactivitate la nivel superior, în afara cheii `bar`: `idle.screensaver` și `idle.lock`, ambele în secunde de când ai devenit inactiv. Așa că screensaverul implicit pornește la 150 de secunde, iar blocarea la 300.
