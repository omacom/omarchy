# Pluginuri Shell

Desktopul Omarchy rulează ca un singur proces Quickshell de lungă durată numit `omarchy-shell`, și aproape tot ce vezi pe ecran este un plugin în interiorul lui. Bara este un plugin. La fel sunt și panourile care se deschid din ea, suprapunerile pe tot ecranul, cum ar fi selectorul de emoji și managerul de clipboard, meniul Omarchy însuși, ecranul de blocare, dialogul polkit și serviciile headless care îți monitorizează bateria și îți încălzesc ecranul noaptea.

Asta nu este doar un detaliu de implementare. Înseamnă că poți dezactiva părți ale desktopului, le poți înlocui sau îți poți scrie propriile părți fără să atingi o linie din codul sursă al Omarchy.

Pluginurile first-party sunt livrate împreună cu Omarchy și se află în `$OMARCHY_PATH/shell/plugins/`. Orice adaugi tu însuți — experimentele tale sau ceva ce ai găsit pe GitHub — se află în `~/.config/omarchy/plugins/`. Ambele sunt descoperite în același mod la pornire, dar pluginurile încorporate primesc interfețe shell de încredere, în timp ce pluginurile terțe primesc o interfață limitată, restrânsă la propriul serviciu și la propriul ciclu de viață. Clonele pluginurilor încorporate păstrează doar configurația specifică sursei și apelurile UI necesare pentru comportamentul original.

## Cum vezi ce ai

```
omarchy plugin list
```

Asta afișează fiecare plugin descoperit, cu id-ul său, dacă este activat, dacă este first-party sau terț, tipurile sale și numele său afișat. Adaugă `--json` dacă îl dai mai departe către altceva.

Id-urile pluginurilor sunt în spații de nume. Cele încorporate încep toate cu `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — iar acel spațiu de nume este rezervat, așa că un plugin terț nu îl poate revendica niciodată.

## Activarea și dezactivarea lor

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sau folosește meniul: _Setup > Plugins_ conține Enable, Disable, Add, Clone și Remove, fiecare cu un selector care oferă doar pluginurile care au sens pentru acțiunea respectivă.

Starea de activare este stocată în `~/.config/omarchy/shell.json`, iar regula diferă ușor pentru cele două tipuri de pluginuri. Un plugin terț este activat exact atunci când id-ul său apare undeva în acel fișier — ca intrare în aspectul barei, ca intrare în `plugins[]` sau ca `bar.id`. Pluginurile first-party care nu sunt widgeturi de bară funcționează invers: sunt activate în mod implicit și se dezactivează doar dacă sunt listate în `disabledPlugins[]`.

Un plugin de bară completă nu are deloc o stare de dezactivare. Există întotdeauna exact o bară, așa că o înlocuiești activând alta. Plasarea widgeturilor de bară este tratată în [bara superioară](05-the-top-bar.md).

## Adăugarea unui plugin din git

Un plugin terț este pur și simplu un repo git cu un `manifest.json` la rădăcină.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Înainte să facă orice, îți spune clar că pluginurile rulează ca cod arbitrar, fără sandbox, în interiorul procesului tău shell de lungă durată, îți arată URL-ul și îți cere confirmarea. Ia asta în serios. Interfața pluginurilor terțe nu expune direct servicii de autentificare, iar o bară de înlocuire primește doar capabilități limitate pentru interfața UI configurată, fără autentificare. Pluginurile vizuale partajează totuși scena QML a shell-ului și pot parcurge obiectele părinte obișnuite, în timp ce tot codul pluginurilor rulează cu tot ce poate accesa contul tău de utilizator. Starea de autentificare este protejată separat, prin păstrarea acelor servicii în afara grafului de obiecte gazdă accesibile. Adaugă doar repo-uri pe care ești dispus să le rulezi și citește-le înainte să le activezi.

O bară de înlocuire poate reda widgeturile instalate, dar widgeturile terțe bazate pe servicii pot avea funcționalitate redusă acolo, deoarece barei nu i se permite să solicite obiectul de serviciu activ al altui plugin. Revino la `omarchy.bar` încorporat dacă un astfel de widget are nevoie de serviciul său companion.

Apoi clonează repo-ul într-un director de pregătire, validează manifestul, refuză instalarea dacă alt plugin revendică deja acel id și îl mută în `~/.config/omarchy/plugins/<id>/`. Fără `--enable`, te întreabă dacă vrei să îl activezi acum, iar poți spune nu și poți merge să citești mai întâi codul. Pentru a spune unde merge un widget de bară, dă-i o plasare — `--section tray`, `--index 2` sau `--before`/`--after` alt widget — ceea ce îl activează chiar acolo, fără întrebări. Nu rulează niciodată nimic din plugin, nu execută niciodată un hook de instalare și nu cere niciodată sudo — clonează fișiere, verifică manifestul și comută un bit prin IPC.

Actualizarea este un pull fast-forward al aceluiași checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Fără niciun id, actualizează fiecare plugin gestionat prin git pe care îl ai. Îți arată diff-ul înainte să îl aplice, refuză actualizarea dacă ai modificări locale peste care nu poate face fast-forward și revine la versiunea anterioară dacă noua revizie nu trece validarea.

```
omarchy plugin remove acme.weather
```

Eliminarea dezactivează mai întâi pluginul, apoi îl șterge dacă este un checkout git (repo-ul există în continuare în upstream) sau îi elimină legătura dacă este un symlink. Un folder de plugin făcut manual, fără repo git, este mutat într-o copie de rezervă cu marcaj temporal în directorul de pluginuri, în loc să fie șters definitiv.

## Clonarea unui plugin încorporat pentru a-l modifica

Aceasta este partea mea preferată. Dacă vrei să schimbi modul în care se comportă un widget încorporat, nu edita fișierele din `$OMARCHY_PATH` — acelea aparțin pachetului, iar următoarea actualizare le va suprascrie. Clonează-l în schimb:

```
omarchy plugin clone omarchy.clock
```

Asta copiază întregul plugin în `~/.config/omarchy/plugins/dhh.clock` (numele tău de utilizator, nu al meu), îl redenumește în "My Clock", îl activează și comută shell-ul de la cel încorporat la copia ta — păstrând poziția și setările unui widget de bară existent. Adaugă `--edit` pentru a deschide imediat noul director în `$EDITOR`, ceea ce face pentru tine și meniul _Setup > Plugins > Clone Plugin_.

Prefixul cu numele de utilizator face ca id-ul clonei tale să rămână al tău, așa că partajarea ei nu intră în coliziune cu a nimănui altcuiva. Apelurile făcute către id-ul original încorporat sunt direcționate către clona ta, așa că nimic din ce se referea la `omarchy.clock` nu trebuie actualizat. Și dacă faci o varză din ea, `omarchy plugin remove dhh.clock` readuce pluginul încorporat.

Salvarea unui fișier oriunde sub `~/.config/omarchy/plugins/` reîncarcă automat codul pluginului, așa că poți lăsa editorul deschis și poți urmări cum îți apar modificările.

## Scrierea propriului plugin

Un plugin este un director cu un `manifest.json` și ceva QML. Manifestul declară `schemaVersion: 1`, un `id`, `name`, `version`, unul sau mai multe `kinds` și un obiect `entryPoints` care indică fișierul QML pentru fiecare tip:

| Tip | Ce este |
|------|------------|
| `bar-widget` | O componentă pe care bara activă o poate pune într-o secțiune |
| `panel` | O fereastră plutitoare persistentă sau invocată |
| `overlay` | O suprapunere pe tot ecranul |
| `menu` | O suprafață de meniu invocată |
| `service` | Un singleton headless, fără UI |
| `bar` | O bară completă care o înlocuiește pe cea încorporată |

Un plugin poate declara mai multe tipuri deodată — pluginul media este atât `service`, cât și `bar-widget`. Widgeturile de bară primesc un bloc suplimentar `barWidget`, cu un nume afișat, o categorie, un `defaultSection` opțional și `allowMultiple`, care spune dacă are sens să ai mai multe pe bară. Majoritatea widgeturilor îl setează la `false`; distanțierele și indicatoarele îl setează la `true`.

Înainte să publici ceva, verifică-l:

```
omarchy plugin validate ./my-plugin
```

Asta rulează aceleași verificări pe care le face shell-ul la încărcare: versiunea schemei, câmpurile obligatorii, un id care nu este rezervat, puncte de intrare care sunt căi relative sigure și care există efectiv, un punct de intrare pentru fiecare tip pe care l-ai declarat și niciun symlink nicăieri în folder.

Pentru dezvoltarea de pluginuri, vezi [referința shell-ului](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) și [catalogul de pluginuri first-party](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Partajarea pluginului tău cu lumea

După ce ai făcut ceva ce îți place, pune-l într-un repo git public. Acesta este întregul mecanism de distribuție — oricine poate apoi rula `omarchy plugin add` cu URL-ul tău și îl poate avea funcțional în câteva secunde.

Pentru a-i ajuta pe oameni să îl găsească efectiv, listează-l pe [plugins.omarchy.org](https://plugins.omarchy.org). Acesta este marketplace-ul pentru pluginurile shell Omarchy și este primul loc în care să te uiți când te întrebi dacă cineva a construit deja widgetul pe care urmează să îl scrii. Răsfoiește-l înainte să începi!
