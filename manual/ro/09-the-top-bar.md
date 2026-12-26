# Bara de sus

Banda din partea de sus a ecranului este bara de sus. Îți arată spațiile de lucru, ceasul și starea sunetului, a rețelei, a bateriei și a celorlalte, iar fiecare pictogramă de pe ea deschide un panou în care schimbi lucrurile respective. Este singura bucată din desktop care stă mereu pe ecran, așa că merită să știi ce fac toate glifele acelea mici.

Bara de sus face parte din shell-ul Omarchy, programul unic care desenează și meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. De aceea merge perfect cu tema tuturor celorlalte și de aceea un panou se deschide pe loc, în loc să pornească o aplicație nouă.

## Ce are pe ea implicit

Bara de sus are trei secțiuni:

- **Stânga:** logo-ul Omarchy (care deschide meniul Omarchy) și indicatoarele spațiilor de lucru.
- **Centru:** [indicatoarele](#indicators) de stare, ceasul, Elsewhen (un ceas mondial), vremea și o insignă pentru actualizările Omarchy.
- **Dreapta:** tava de sistem (pictogramele aplicațiilor care rulează), aspectul tastaturii, agenții, bluetooth, audio, rețeaua, afișarea și alimentarea.

![Stânga barei de sus: logo-ul Omarchy și numerele spațiilor de lucru](images/top-bar-left.webp)
![Centrul barei de sus: indicatoarele de stare, ceasul, ceasul mondial și vremea](images/top-bar-center.webp)

![Dreapta barei de sus: tava, apoi agenții, bluetooth, audio, afișarea, rețeaua și alimentarea](images/top-bar-right.webp)

Câteva dintre ele apar doar atunci când au ceva de spus:

- Aspectul tastaturii apare doar dacă ai configurat mai multe aspecte sau metode de intrare.
- Insigna pentru actualizări apare doar atunci când te așteaptă o actualizare Omarchy.
- Un widget pentru cameră apare în dreapta în timp ce camera web este folosită, cu gamma, contrast și saturație pentru imaginea ei.
- Un widget Shure MV7+ apare în dreapta în timp ce acel microfon este conectat.

## Ce faci cu clicurile

Aproape fiecare widget face câte ceva la clic stânga, clic dreapta și clic mijloc, iar mai multe răspund și la derulare. Asta e partea care le scapă oamenilor: butoanele din dreapta și din mijloc sunt cele unde se ascunde o mare parte din lucrurile bune.

| Widget | Stânga | Dreapta | Mijloc / derulare |
| --- | --- | --- | --- |
| Meniu | Meniul Omarchy | Terminal nou | — |
| Spații de lucru | Comută la acel spațiu de lucru pe acest monitor | — | Derulare: spațiul de lucru următor/anterior |
| Ceas | Fereastră pop-up cu calendarul | Schimbă ciclic formatul etichetei | Mijloc: selector de fus orar |
| Ceas mondial | Panoul ceasului mondial | Reîmprospătează | Mijloc: reîmprospătează |
| Vreme | Fereastră pop-up cu prognoza | Vremea completă ca notificare | Mijloc: reîmprospătează |
| Audio | Panoul audio | Dezactivează sunetul | Mijloc: panou · derulare: volum |
| Microfon | Dezactivează microfonul | — | Mijloc: panoul audio · derulare: volumul de intrare |
| Rețea | Panoul de rețea | — | — |
| Bluetooth | Panoul Bluetooth | Pornește/oprește radioul | — |
| Afișare | Panoul de afișare | — | Derulare: luminozitate |
| Alimentare | Panoul de alimentare | Afișează/ascunde procentul bateriei | — |
| Media | Redare/pauză | Fereastră pop-up cu coperta | Mijloc: următorul · derulare: anterior/următor |
| Agenți | Panoul de agenți | Pornește agentul tău | Mijloc: reîmprospătează utilizarea |
| Tavă | Ține cursorul deasupra ca să dezvălui sertarul | Dreapta pe chevron ca să gestionezi | — |
| Actualizare Omarchy | Rulează actualizarea | — | — |

Nu tot ce-i în tabelul ăsta se află pe bara ta de sus din start. Widgetul media (ce se redă acum, cu piesa și artistul derulându-se) și widgetul pentru microfon sunt amândouă integrate, dar sunt dezactivate implicit. Adaugă-le dacă le vrei, cum se explică la [rearanjarea barei](#rearranging-the-bar).

## Panourile

Un clic pe o pictogramă din bara de sus deschide un panou, adică o fereastră pop-up adevărată, cu glisoare, liste și navigare de la tastatură, nu un simplu tooltip. Fiecare are și o tastă rapidă, ca să nu trebuiască niciodată să ochesti o glifă de 16 pixeli:

| Tastă rapidă | Panou |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Rețea |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Afișare |
| `Super + Ctrl + P` | Alimentare |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | Ceas mondial |
| `Super + Ctrl + X` | Agenți |
| `Super + Ctrl + 1-9` | Deschide/închide al n-lea panou din secțiunea din dreapta |

Bluetooth, Audio, Afișare și Alimentare se găsesc și în meniul Omarchy, la _Setup > Hardware_, iar Wi-Fi la _Setup > Network_, fiecare atâta timp cât pictograma lui se află pe bară.

Panourile nu sunt simple afișaje. Din ele chiar faci lucrul respectiv:

- **Audio** are un glisor pentru volumul principal, un selector pentru dispozitivul de ieșire și un mixer pe aplicații, ca să poți da mai încet o singură filă de browser fără să te atingi de tot restul.
- **Rețea** scanează după rețele Wi-Fi, arată puterea semnalului, se conectează și te lasă să alegi un furnizor DNS.
- **Bluetooth** îți listează dispozitivele, cu conectare/deconectare și niveluri ale bateriei. Asocierea unuia nou este tratată la [sunet și Bluetooth](#sound-and-bluetooth).
- **Alimentare** arată încărcarea, mărimea și starea de sănătate a bateriei tale, precum și câtă baterie a consumat ultima perioadă de repaus. Desenează un grafic cu nivelul bateriei și timpul petrecut la priză din ultimele 24 de ore (ține cursorul deasupra unei ore ca să vezi cât a consumat) alături de timpul cu ecranul pornit. Limitează și încărcarea ca să cruțe bateria (cu o completare unică până la 100% pentru atunci când călătorești) și schimbă profilele de alimentare (ține minte o alegere separată pentru baterie și pentru AC).
- **Afișare** arată câte un ecran o dată, cu luminozitatea, mărimea textului, scara, rezoluția și rata de reîmprospătare ale lui. Cu mai multe ecrane, o hartă de dedesubt le arată pe toate la mărimile lor relative: trage unul lângă altul ca să le aranjezi, fă clic dreapta pe unul ca să-l rotești sau comută întregul ansamblu între Extend și Mirror. Vezi [monitoare](34-monitors.md) pentru mai multe.
- **Ceas** deschide o grilă lunară cu numerele săptămânilor ISO și cu trecere de la o lună la alta.
- **Ceas mondial** are câte un rând pentru fiecare oraș, cu vremea lui și cu cum îi merge ziua. Căutarea găsește și localități, nu doar fusuri orare, așa că Fort Lauderdale este Fort Lauderdale și nu New York. Dacă linia de sus numește orașul greșit, fă clic pe ea și spune unde te afli. Alege un loc aflat pe alt fus orar și ceasul sistemului se mută și el acolo, ceea ce prinde bine când călătorești. Ține cursorul deasupra unui oraș și fă clic pe butonul cu o persoană ca să spui cine locuiește acolo: nume simple sau identificatori GitHub cu `@` ca să le aduci și fețele.

Fiecare panou merge și de la tastatură, nu doar cu mouse-ul: săgețile mută, `Return` activează, `Tab` trece la panoul vecin, iar `Esc` închide.

`Super + Ctrl + 1-9` numără panourile de la stânga la dreapta în secțiunea din dreapta, sărind peste tavă, pentru că ea nu are un panou al ei. Așa că numărul se potrivește cu pictograma la care ai arăta.

### Tailscale și Dropbox

Alte două widgeturi apar pe bara de sus doar după ce instalezi serviciul potrivit din _Install > Service_, și amândouă fac mai mult decât să raporteze o stare. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md) pentru serviciile în sine.

Panoul **Tailscale** conectează și deconectează tailnet-ul tău (rețeaua privată pe care Tailscale o face din mașinile tale), comută între conturi și alege un nod de ieșire, o mașină prin care iese traficul tău de internet (în lista aia apar și mașinile tale, și regiunile Mullvad).

Te lasă și să răsfoiești mașinile tale. Cu una selectată, `s` îi trimite fișiere prin Taildrop, transferul de fișiere de la Tailscale, care este cel mai rapid fel de a muta un fișier pe telefon sau pe alt laptop. `c` copiază adresa IP a mașinii, `n` numele ei, iar `d` numele ei DNS complet. Pe fiecare rând de mașină există și un buton de trimitere, dacă preferi să faci clic. Același lucru din terminal este `omarchy tailscale send <machine> [file...]`. Vezi [rețea](36-networking.md) pentru mai multe.

Panoul **Dropbox** se ocupă de autentificare, arată cât spațiu de stocare ai folosit și listează fișierele sincronizate recent.

Dacă elimini oricare dintre servicii, widgetul lui dispare și el de pe bara de sus.

## Sunet și Bluetooth

Două panouri acoperă tot ce ține de ce auzi și de ce te aude pe tine: Audio pe `Super + Ctrl + A` și Bluetooth pe `Super + Ctrl + B`. Amândouă se deschid și din pictogramele lor din bara de sus.

### Conectarea căștilor, difuzoarelor, mouse-urilor și tastaturilor Bluetooth

1. Pune dispozitivul în modul de asociere. De obicei asta înseamnă o apăsare lungă pe butonul lui de alimentare sau Bluetooth până când o lumină clipește.
2. Deschide panoul Bluetooth cu `Super + Ctrl + B`. Scanează imediat ce se deschide. Dacă Bluetooth este oprit, pornește-l mai întâi din panou.
3. Găsește dispozitivul sub _AVAILABLE_ și apasă _Pair_.

Atât. Dispozitivul se mută sus, la _CONNECTED_, și de atunci încolo se reconectează singur atunci când este pornit prin preajmă. Cât este plecat, stă în panou sub _PAIRED_, de unde îl poți _Connect_ manual, îl poți _Disconnect_ sau îl poți _Forget_ ca să o iei de la capăt.

Dacă sunetul continuă să iasă din laptop după ce căștile se conectează, alege-le ca ieșire în panoul Audio.

### Alegerea pe unde iese sunetul și pe unde intră

Panoul Audio are trei părți:

- _OUTPUT_ are volumul și toate locurile pe unde poate ieși sunetul: difuzoarele laptopului, căștile, un monitor prin HDMI, un difuzor Bluetooth. Fă clic pe unul ca să trimiți totul acolo, inclusiv ce se redă deja. AirPods cu anulare a zgomotului își arată aici și bateria și cele trei moduri de ascultare: _Noiseless_ blochează lumea de afară, _Adaptive_ se adaptează la ea, iar _Transparent_ o lasă să intre.
- _INPUT_ face același lucru pentru microfoane.
- _SOURCES_ listează fiecare aplicație care produce sunet chiar acum, cu un volum al ei, ca să poți da mai încet o filă de browser sau un joc fără să te atingi de restul. Apare doar în timp ce se redă ceva.

La tastatură, tastele de volum și de dezactivare a sunetului fac ce te-ai aștepta, iar `Alt` împreună cu volum sus sau jos merge în pași mai fini. `Shift + Mute` sare la ieșirea următoare, care este felul rapid de a trece de la difuzoare la căști și invers. Tasta de dezactivare a microfonului oprește microfonul.

### Din terminal

| Comandă | Ce face |
| --- | --- |
| `omarchy bluetooth status` | Dacă Bluetooth este pornit și ce este conectat |
| `omarchy bluetooth on`, `off`, `toggle` | Radioul Bluetooth, ținut minte de la o repornire la alta |
| `omarchy bluetooth scan` | Caută dispozitive din apropiere |
| `omarchy bluetooth pair "AirPods Pro"` | Asociază, acordă încredere și conectează un dispozitiv, după nume sau adresă |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La fel ca butoanele din panou |
| `omarchy audio output switch` | Sare la ieșirea următoare |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volumul, sau `+1` și `-1` pentru pași fini |
| `omarchy audio input mute` | Dezactivează sau reactivează microfonul |

Dacă sunetul sau Bluetooth nu mai merg deloc, vezi [depanare](50-troubleshooting.md).

## Indicatoare

Mica grupare din centru este widgetul de indicatoare. Acestea sunt glife de stare pentru modurile pe care le-ai pornit: nu deranja, lumină de noapte, un [memento](13-reminders.md) aflat în așteptare, o înregistrare activă a ecranului și rămâne treaz, plus avertismente roșii în timp ce sudo fără parolă sau [autentificarea fără parolă](49-security.md#passwordless-login) este pornită. Se aprind atunci când modul este activ și, în rest, stau deoparte. Ține cursorul chiar lângă ele, acolo unde ar sta cele inactive, și acelea apar estompate, ca să poți face clic pe unul și să-l pornești fără să-i știi tasta rapidă. Un clic pe unul activ îl oprește la loc. Încă unul este doar de stare: o sesiune la distanță se aprinde în roșu în timp ce cineva este conectat la mașina asta prin gliff. Modurile în sine sunt tratate la [comutatoare](16-toggles-idle-screensaver.md).

Dacă preferi să fie mereu vizibile, setează `alwaysShow` la `true` pe intrarea `omarchy.indicators` din [fișierul de configurare](#the-config-file). Și dacă te interesează doar unele dintre ele, listează-le pe cele dorite în `items`: `["Dnd", "Reminder", "NightLight"]`. Poți avea mai multe widgeturi de indicatoare, așa că secțiuni diferite pot arăta submulțimi diferite.

## Rearanjarea barei

Nu trebuie să deschizi un fișier de configurare ca să muți lucruri. O faci cu mouse-ul:

- **Mută bara.** Apucă o bucată goală a barei, din jurul centrului, și trage-o spre altă margine a ecranului, iar bara se mută acolo. Stânga, dreapta, sus sau jos merg toate, iar fiecare widget se adaptează (barele verticale trec la forme compacte, doar cu pictograme). Un clic ținut apăsat pornește aceeași tragere.
- **Schimbă-i fundalul.** Fă dublu clic stânga pe același spațiu gol ca să treci ciclic fundalul barei de la transparent la sticlos la opac.
- **Mută un widget.** Trage orice widget ca să-l reordonezi sau ca să-l arunci în altă secțiune. Celelalte widgeturi se dau la o parte ca să facă loc acolo unde va cădea.

Mijlocul barei este o cutie: ce se află în ea stă centrat ca un singur grup, iar widgeturile de o parte și de alta a ei atârnă de marginile ei. În timp ce tragi un widget, cutia se arată ca un contur, sau ca o linie de-a latul barei atunci când este goală, și poți să-l lași să cadă în ea sau lângă ea. Atunci când o lăsare ar cădea în cutie, cutia crește ca să primească widgetul.

Un widget pe care îl vrei prin preajmă, dar nu mereu la vedere, poate merge în sertarul tăvii: trage-l peste tavă, iar sertarul se deschide ca să-l primească. Stă acolo după pictogramele aplicațiilor, apare ori de câte ori apare sertarul și își ține sertarul deschis cât timp panoul lui este sus. Trage-l înapoi pe bară ca să-l pui la loc.

Dacă preferi să alegi dintr-un meniu, _Appearance > Menu Bar_ are poziția, iar _Background_ alege cum este desenată bara: _Opaque_, _Glassy_ (transparentă, cu ce se află în spatele ei estompat) sau _Clear_.

Aceleași lucruri au și comenzi, care este ce-ți trebuie pentru o configurare cu [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ca să adaugi sau să elimini un widget cu totul, folosește comenzile pentru pluginuri. `omarchy plugin list` afișează fiecare widget pe care shell-ul îl cunoaște, împreună cu id-ul lui, și apoi:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### O bară de sarcini sau o bară de meniu

Alte trei widgeturi sunt integrate și dezactivate implicit, pentru o bară care merge ca cea de pe computerul din care ai venit. Se arată pe o bară de-a lungul părții de sus sau de jos.

| Widget | Ce este | Cum îl pornești |
| --- | --- | --- |
| Lista de ferestre | Ferestrele spațiului de lucru, după pictogramă și titlu. Fă clic pe una ca să te muți la ea sau ca să o minimizezi pe cea în care ești; clic mijloc o închide | `omarchy plugin enable omarchy.window-list` |
| Bara de meniu | Meniuri pentru aplicația în care ești și pentru ferestrele ei, plus unul pentru sistem atunci când meniul Omarchy nu este pe bară | `omarchy plugin enable omarchy.menu-bar` |
| Titlul ecranului | Versiunea Omarchy și memoria liberă | `omarchy plugin enable omarchy.screen-title` |

Lista de ferestre și bara de meniu aduc înapoi și ferestrele minimizate, așa că, cu oricare dintre ele pornită, poți opri dock-ul și tot poți minimiza.

Meniul Omarchy poate purta un cuvânt lângă logo-ul lui, de exemplu Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ascunderea barei

`Super + Shift + Space` ascunde bara și o aduce înapoi. Panourile și tastele rapide continuă să meargă, doar că-ți recuperezi pixelii. Se găsește și în meniu, la _Appearance > Menu Bar > Hide_.

## Fișierul de configurare

Totul este stocat în `~/.config/omarchy/shell.json`, sub cheia `bar`. Iată o versiune scurtată:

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

Fiecare widget este o singură intrare într-una dintre cele cinci matrice de aspect, iar setările lui stau în linie, pe acea intrare. Nu există un fișier separat de setări și niciun subobiect `config`. `format`, `formatAlt` (la ce trece clicul dreapta ciclic) și `verticalFormat` ale ceasului trăiesc chiar acolo, pe `{ "id": "omarchy.clock" }`.

`center` este cutia din mijlocul barei: tot ce se află în ea este centrat pe ecran ca un singur grup. `centerBegin` și `centerEnd` atârnă de o parte și de alta a cutiei, și așa rămâne ceasul exact în centru chiar și atunci când vremea și insigna pentru actualizări apar și dispar. Pune mai multe widgeturi în `center` și vor fi centrate împreună; las-o goală și `centerBegin` și `centerEnd` se întâlnesc în mijlocul barei.

O regulă care merită învățată pe de rost: **odată ce ai propriul tău `shell.json`, el este cel care contează**. Până nu personalizezi nimic, shell-ul citește fișierul implicit al Omarchy. În clipa în care tragi un widget, rulezi `omarchy bar` sau editezi singur fișierul, este al tău. Omarchy nu îmbină valorile lui implicite în fișierul tău, așa că widgeturile implicite noi din versiunile viitoare Omarchy nu vor apărea automat pe bara ta. `omarchy bar defaults` pune la loc aspectul livrat ori de câte ori vrei să pornești de la zero.

Același fișier ține și timpii tăi de inactivitate la nivelul de sus, în afara cheii `bar`. Vezi [inactivitate](16-toggles-idle-screensaver.md#idle).
