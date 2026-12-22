# Pluginuri pentru shell

Aproape tot ce vezi pe desktopul Omarchy este un plugin: bara superioară și fiecare widget de pe ea, panourile care coboară din ea, suprapunerile pe tot ecranul, cum ar fi selectorul de emoji și managerul de clipboard, meniul Omarchy însuși, ecranul de blocare și serviciile de fundal care îți monitorizează bateria și îți încălzesc ecranul noaptea. Toate rulează în interiorul unui singur program cu durată lungă de viață numit `omarchy-shell`, construit pe Quickshell.

Acest lucru contează pentru tine pentru că înseamnă că poți dezactiva părți ale desktopului, le poți înlocui, poți adăuga unele făcute de alți oameni sau le poți scrie pe ale tale, fără să atingi o linie din codul sursă Omarchy.

Există două feluri:

- **Pluginurile integrate** vin cu Omarchy și se află în `$OMARCHY_PATH/shell/plugins/`. Id-urile lor încep toate cu `omarchy.`, cum ar fi `omarchy.clock`, `omarchy.network` și `omarchy.notifications`. Acel prefix este rezervat, așa că pluginul nimănui altcuiva nu îl poate revendica.
- **Pluginurile terțe** sunt orice adaugi tu însuți, experimentele tale proprii sau ceva ce ai găsit online. Ele se află în `~/.config/omarchy/plugins/` și primesc o vedere mai limitată asupra shell-ului decât cele integrate.

## Cum vezi ce ai

```
omarchy plugin list
```

Aceasta afișează fiecare plugin cu id-ul său, dacă este activat, dacă este integrat sau terț, felurile sale și numele său afișat. Adaugă `--json` dacă îl transmiți către altceva.

## Pornirea și oprirea lor

Folosește _Setup > Plugins_ în meniul Omarchy (`Super + Space`), care are Enable, Disable, Add, Clone și Remove, fiecare cu un selector care oferă doar pluginurile care au sens pentru acea acțiune. Sau din terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bara însăși este un plugin fără stare de oprire. Există întotdeauna exact o bară, așa că o înlocuiești activând alta. Unde stau widgeturile pe bară este acoperit în [bara superioară](09-the-top-bar.md).

## Adăugarea unui plugin făcut de altcineva

Începe de la [plugins.omarchy.org](https://plugins.omarchy.org), piața pentru pluginuri de shell Omarchy. Un plugin terț este doar un repo git cu un `manifest.json` la rădăcina sa, așa că adaugi unul cu URL-ul său, din _Setup > Plugins > Add Plugin_ sau din terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Înainte să facă orice, îți arată URL-ul și îți cere să confirmi. Ia asta în serios: un plugin este cod nesandboxat care rulează în interiorul desktopului tău, cu tot ce poate accesa contul tău de utilizator. Omarchy ține serviciile sale de autentificare departe de accesul unui plugin terț, dar acesta este singurul zid. Adaugă doar repo-uri pe care ești dispus să le rulezi și citește-le înainte să le activezi.

Adăugarea unui plugin doar copiază fișiere. Descarcă repo-ul, verifică dacă este un plugin valid, refuză dacă alt plugin revendică deja același id și îl mută în `~/.config/omarchy/plugins/<id>/`. Nu rulează niciodată nimic din plugin, nu execută niciodată un hook de instalare și nu cere niciodată sudo. Fără `--enable` te întreabă dacă vrei să fie pornit acum, iar tu poți spune nu și poți merge să citești mai întâi codul.

Ca să spui unde merge un widget de bară, dă-i o plasare: `--section tray`, `--index 2` sau `--before`/`--after` alt widget. Asta îl pornește chiar acolo, fără să întrebe.

### Actualizarea

```
omarchy plugin update acme.weather
omarchy plugin update
```

Fără niciun id, actualizează fiecare plugin pe care l-ai adăugat din git. Îți arată diff-ul înainte să îl aplice, refuză să actualizeze dacă ai modificări locale peste care nu poate face fast-forward și revine înapoi dacă noua versiune nu trece validarea.

### Eliminarea

```
omarchy plugin remove acme.weather
```

Eliminarea dezactivează mai întâi pluginul, apoi îl șterge dacă a venit din git (repo-ul este încă online) sau îl deconectează dacă este un symlink. Un folder de plugin făcut manual, fără repo git, este mutat într-o copie de rezervă cu marcaj temporal în interiorul directorului de pluginuri, în loc să fie șters definitiv.

## Clonarea unui plugin integrat ca să îl modifici

Aceasta este partea mea preferată. Dacă vrei să schimbi cum se comportă un widget integrat, nu edita fișierele din `$OMARCHY_PATH`. Acelea aparțin pachetului și următoarea actualizare le va suprascrie. Clonează-l în schimb:

```
omarchy plugin clone omarchy.clock
```

Aceasta copiază întregul plugin în `~/.config/omarchy/plugins/dhh.clock` (numele tău de utilizator, nu al meu), îl redenumește în "My Clock", îl activează și comută shell-ul de la cel integrat la copia ta, păstrând poziția și setările unui widget de bară existent. Adaugă `--edit` ca să deschizi noul director în `$EDITOR`-ul tău imediat, ceea ce face pentru tine _Setup > Plugins > Clone Plugin_ din meniu.

Prefixul cu numele de utilizator păstrează id-ul clonei tale ca fiind al tău, așa că partajarea ei nu intră în coliziune cu a nimănui altcuiva. Orice se referea la `omarchy.clock` este rutat către clona ta, așa că nimic altceva nu trebuie actualizat. Și dacă faci o harababură din el, `omarchy plugin remove dhh.clock` repune pluginul integrat la loc.

Salvarea unui fișier oriunde sub `~/.config/omarchy/plugins/` reîncarcă pluginul automat, așa că poți lăsa editorul deschis și poți privi cum aterizează modificările tale.

## Scrierea propriului plugin

Un plugin este un director cu un `manifest.json` și ceva QML, limbajul în care sunt scrise interfețele Quickshell. Manifestul declară `schemaVersion: 1`, un `id`, `name`, `version`, unul sau mai multe `kinds` și un obiect `entryPoints` care indică fișierul QML pentru fiecare fel:

| Kind | Ce este |
|------|------------|
| `bar-widget` | O componentă pe care bara activă o poate pune într-o secțiune |
| `panel` | O fereastră plutitoare persistentă sau invocată |
| `overlay` | O suprapunere pe tot ecranul |
| `menu` | O suprafață de meniu invocată |
| `service` | Un singleton fără cap, fără interfață de utilizator |
| `bar` | O bară completă care o înlocuiește pe cea integrată |

Un plugin poate declara mai multe feluri deodată: pluginul media este atât un `service`, cât și un `bar-widget`. Widgeturile de bară primesc un bloc `barWidget` suplimentar cu un nume afișat, o categorie, un `defaultSection` opțional și `allowMultiple`, care spune dacă are sens să ai mai mult de unul pe bară. Majoritatea widgeturilor îl setează la `false`; distanțierele și indicatoarele îl setează la `true`.

Înainte să publici orice, verifică-l:

```
omarchy plugin validate ./my-plugin
```

Aceasta rulează aceleași verificări pe care le face shell-ul la încărcare: versiunea schemei, câmpurile obligatorii, un id care nu este rezervat, puncte de intrare care sunt căi relative sigure și chiar există, un punct de intrare pentru fiecare fel pe care l-ai revendicat și niciun symlink nicăieri în interiorul folderului.

Pentru dezvoltarea de pluginuri, vezi [referința pentru shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) și [catalogul de pluginuri first-party](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ce pot și ce nu pot face pluginurile terțe

- Un plugin terț primește o interfață limitată la propriul său serviciu și ciclu de viață, fără acces direct la serviciile de autentificare. Pluginurile vizuale partajează totuși scena QML a shell-ului, iar tot codul pluginurilor rulează cu tot ce poate accesa contul tău de utilizator.
- O clonă a unui plugin integrat păstrează doar apelurile de configurare și de interfață de utilizator de care avea nevoie originalul.
- O bară de înlocuire poate afișa widgeturile instalate, dar un widget terț care depinde de propriul serviciu de fundal poate avea funcționalitate redusă acolo, deoarece barei nu i se permite să solicite serviciul activ al altui plugin. Revino la `omarchy.bar` integrat dacă un astfel de widget are nevoie de serviciul său companion.

### Cum este stocată starea de activare

Starea de activare se află în `~/.config/omarchy/shell.json`. Un plugin terț este activat exact atunci când id-ul său apare undeva în acel fișier: ca o intrare de aspect al barei, ca o intrare în `plugins[]` sau ca `bar.id`. Pluginurile integrate care nu sunt widgeturi de bară sunt invers: sunt pornite implicit și se opresc doar prin faptul că sunt listate în `disabledPlugins[]`.

## Împărtășirea pluginului tău cu lumea

Odată ce ai făcut ceva ce îți place, pune-l într-un repo git public. Acesta este întregul mecanism de distribuție: oricine poate apoi rula `omarchy plugin add` pe URL-ul tău și îl poate avea rulând în câteva secunde.

Ca să ajuți oamenii să îl găsească cu adevărat, listează-l la [plugins.omarchy.org](https://plugins.omarchy.org). Este și primul loc unde să cauți când te întrebi dacă cineva a construit deja widgetul pe care urmează să îl scrii. Răsfoiește-l înainte să începi!
