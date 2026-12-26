# Pluginuri pentru shell

Aproape tot ce vezi pe desktopul Omarchy este un plugin: bara de sus și fiecare widget de pe ea, panourile care se deschid din ea, suprapunerile pe tot ecranul, cum ar fi selectorul de emoji și managerul de clipboard, meniul Omarchy în sine, ecranul de blocare și serviciile din fundal care îți monitorizează bateria și îți încălzesc ecranul noaptea. Toate rulează în interiorul unui singur program cu durată lungă de viață numit `omarchy-shell`, construit pe Quickshell.

Asta contează pentru tine pentru că înseamnă că poți dezactiva părți ale desktopului, le poți înlocui, poți adăuga unele făcute de alții sau le poți scrie pe ale tale, fără să atingi o linie din codul sursă al Omarchy.

Există două tipuri:

- **Pluginuri încorporate** sunt livrate cu Omarchy și se află în `$OMARCHY_PATH/shell/plugins/`. Id-urile lor încep toate cu `omarchy.`, cum ar fi `omarchy.clock`, `omarchy.network` și `omarchy.notifications`. Acel prefix este rezervat, așa că pluginul nimănui altcuiva nu îl poate revendica.
- **Pluginuri terțe** sunt orice adaugi tu însuți, experimentele tale proprii sau ceva ce ai găsit online. Ele se află în `~/.config/omarchy/plugins/` și au o vedere mai limitată asupra shell-ului decât cele încorporate.

## Cum vezi ce ai

```
omarchy plugin list
```

Asta afișează fiecare plugin cu id-ul său, dacă este activat, dacă este încorporat sau terț, tipurile sale și numele afișat. Adaugă `--json` dacă îl dai mai departe către altceva.

## Cum le activezi și le dezactivezi

Folosește _Setup > Plugins_ din meniul Omarchy (`Super + Space`), care are Enable, Disable, Add, Clone și Remove, fiecare cu un selector care oferă doar pluginurile care au sens pentru acțiunea respectivă. Sau din terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bara în sine este un plugin fără stare de dezactivare. Există întotdeauna exact o bară, așa că o înlocuiești activând alta. Unde stau widgeturile pe bară este descris în [bara de sus](09-the-top-bar.md).

Solicitările de autorizare pe desktop ale Omarchy (Polkit) au nevoie de ecranul de blocare pentru a confirma că ești deblocat. Dacă dezactivezi `omarchy.lock` fără o înlocuire funcțională, desktopul respinge solicitările fără să afișeze o solicitare, chiar și în timp ce folosești desktopul. Rulează `omarchy plugin enable omarchy.lock` și încearcă din nou acțiunea. Asta nu schimbă modul în care funcționează `sudo` într-un terminal.

## Cum adaugi un plugin făcut de altcineva

Începe de la [plugins.omarchy.org](https://plugins.omarchy.org), piața pentru pluginuri de shell Omarchy. Un plugin terț este doar un repo git cu un `manifest.json` în rădăcina sa, așa că adaugi unul cu URL-ul său, din _Setup > Plugins > Add_ sau din terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Înainte să facă orice, îți arată URL-ul și îți cere să confirmi. Ia asta în serios: un plugin este cod nesandboxat care rulează în interiorul desktopului tău, cu tot ce poate accesa contul tău de utilizator. Omarchy ține serviciile sale de autentificare departe de accesul unui plugin terț, dar acela este singurul zid. Adaugă doar repo-uri pe care ești dispus să le rulezi și citește-le înainte să le activezi.

Adăugarea unui plugin copiază doar fișiere. Descarcă repo-ul, verifică dacă este un plugin valid, refuză dacă un alt plugin revendică deja același id și îl mută în `~/.config/omarchy/plugins/<id>/`. Nu rulează niciodată nimic din plugin, nu execută niciodată un hook de instalare și nu cere niciodată sudo. Fără `--enable` te întreabă dacă vrei să îl activezi acum, iar tu poți spune nu și poți merge să citești mai întâi codul.

Pentru a spune unde merge un widget de bară, dă-i o plasare: `--section tray`, `--index 2` sau `--before`/`--after` față de alt widget. Asta îl activează chiar acolo, fără să întrebe.

### Actualizare

```
omarchy plugin update acme.weather
omarchy plugin update
```

Fără id, actualizează fiecare plugin pe care l-ai adăugat din git. Îți arată diff-ul înainte să îl aplice, refuză să actualizeze dacă ai modificări locale peste care nu poate face fast-forward și revine la versiunea anterioară dacă noua versiune nu trece validarea.

### Eliminare

```
omarchy plugin remove acme.weather
```

Eliminarea dezactivează mai întâi pluginul, apoi îl șterge dacă a venit din git (repo-ul este încă online) sau îl deconectează dacă este un symlink. Un folder de plugin făcut manual, fără repo git, este mutat într-o copie de rezervă cu marcaj temporal în interiorul directorului de pluginuri, în loc să fie șters definitiv.

## Cum clonezi un plugin încorporat ca să îl modifici

Aceasta este partea mea preferată. Dacă vrei să schimbi modul în care se comportă un widget încorporat, nu edita fișierele din `$OMARCHY_PATH`. Acelea aparțin pachetului, iar următoarea actualizare le va suprascrie. Clonează-l în schimb:

```
omarchy plugin clone omarchy.clock
```

Asta copiază întregul plugin în `~/.config/omarchy/plugins/dhh.clock` (numele tău de utilizator, nu al meu), îl redenumește în "My Clock", îl activează și comută shell-ul de la cel încorporat la copia ta, păstrând poziția și setările unui widget de bară existent. Adaugă `--edit` ca să deschizi noul director în `$EDITOR` chiar acum, ceea ce face pentru tine meniul _Setup > Plugins > Clone_.

Prefixul cu numele de utilizator face ca id-ul clonei tale să rămână al tău, așa că partajarea ei nu intră în conflict cu a nimănui altcuiva. Orice se referea la `omarchy.clock` este direcționat către clona ta, așa că nimic altceva nu trebuie actualizat. Și dacă faci o harababură din ea, `omarchy plugin remove dhh.clock` pune înapoi pluginul încorporat.

Salvarea unui fișier oriunde sub `~/.config/omarchy/plugins/` reîncarcă pluginul automat, așa că poți lăsa editorul deschis și poți urmări cum apar modificările tale.

## Cum îți scrii propriul plugin

Un plugin este un director cu un `manifest.json` și ceva QML, limbajul în care sunt scrise interfețele Quickshell. Manifestul declară `schemaVersion: 1`, un `id`, `name`, `version`, unul sau mai multe `kinds` și un obiect `entryPoints` care indică fișierul QML pentru fiecare tip:

| Tip | Ce este |
|------|------------|
| `bar-widget` | O componentă pe care bara activă o poate pune într-o secțiune |
| `panel` | O fereastră plutitoare persistentă sau invocată |
| `overlay` | O suprapunere pe tot ecranul |
| `menu` | O suprafață de meniu invocată |
| `service` | Un singleton headless fără interfață grafică |
| `bar` | O bară completă care o înlocuiește pe cea încorporată |

Un plugin poate declara mai multe tipuri deodată: pluginul media este atât un `service`, cât și un `bar-widget`. Widgeturile de bară primesc un bloc suplimentar `barWidget` cu un nume afișat, o categorie, un `defaultSection` opțional și `allowMultiple`, care spune dacă are sens să ai mai mult de unul pe bară. Majoritatea widgeturilor îl setează la `false`; distanțierele și indicatorii îl setează la `true`.

Înainte să publici ceva, verifică-l:

```
omarchy plugin validate ./my-plugin
```

Asta rulează aceleași verificări pe care le face shell-ul la încărcare: versiunea schemei, câmpurile necesare, un id care nu este rezervat, puncte de intrare care sunt căi relative sigure și chiar există, un punct de intrare pentru fiecare tip pe care l-ai revendicat și niciun symlink nicăieri în interiorul folderului.

Pentru dezvoltarea de pluginuri, vezi [referința pentru shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) și [catalogul de pluginuri first-party](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ce pot și ce nu pot face pluginurile terțe

- Un plugin terț primește o interfață limitată la propriul său serviciu și ciclu de viață, fără acces direct la serviciile de autentificare. Pluginurile vizuale partajează totuși scena QML a shell-ului, iar tot codul de plugin rulează cu tot ce poate accesa contul tău de utilizator.
- O clonă a unui plugin încorporat păstrează doar apelurile de configurare și de interfață grafică de care avea nevoie originalul său.
- O bară de înlocuire poate afișa widgeturile instalate, dar un widget terț care depinde de propriul său serviciu din fundal poate avea funcționalitate redusă acolo, deoarece barei nu i se permite să solicite serviciul live al altui plugin. Revino la `omarchy.bar` încorporat dacă un astfel de widget are nevoie de serviciul său companion.

### Cum este stocată starea de activare

Starea de activare se află în `~/.config/omarchy/shell.json`. Un plugin terț este activat exact atunci când id-ul său apare undeva în acel fișier: ca intrare în aspectul barei, ca intrare în `plugins[]` sau ca `bar.id`. Pluginurile încorporate care nu sunt widgeturi de bară funcționează invers: sunt activate implicit și se dezactivează doar fiind listate în `disabledPlugins[]`.

## Cum îl partajezi pe al tău cu lumea

După ce ai făcut ceva ce îți place, pune-l într-un repo git public. Acesta este întregul mecanism de distribuție: oricine poate apoi rula `omarchy plugin add` cu URL-ul tău și îl poate avea funcțional în câteva secunde.

Ca să ajuți oamenii să îl găsească de fapt, listează-l la [plugins.omarchy.org](https://plugins.omarchy.org). Este și primul loc în care să te uiți când te întrebi dacă cineva a construit deja widgetul pe care urmează să îl scrii. Răsfoiește-l înainte să începi!
