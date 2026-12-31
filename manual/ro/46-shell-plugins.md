# Pluginuri de shell

Aproape tot ce vezi pe desktopul Omarchy este un plugin: bara de sus și fiecare widget de pe ea, panourile care coboară din ea, suprapunerile pe întreg ecranul, cum ar fi selectorul de emoji și managerul de clipboard, meniul Omarchy însuși, ecranul de blocare și serviciile de fundal care îți monitorizează bateria și îți încălzesc ecranul noaptea. Toate rulează în interiorul unui singur program cu durată lungă de viață, numit `omarchy-shell`, construit pe Quickshell.

Asta contează pentru tine, pentru că înseamnă că poți opri părți ale desktopului, le poți înlocui, poți adăuga unele făcute de alți oameni sau le poți scrie pe ale tale, fără să atingi o linie din codul sursă Omarchy.

Există două tipuri:

- **Pluginurile integrate** vin cu Omarchy și se află în `$OMARCHY_PATH/shell/plugins/`. Identificatorii lor încep toți cu `omarchy.`, cum ar fi `omarchy.clock`, `omarchy.network` și `omarchy.notifications`. Acest prefix este rezervat, așa că pluginul nimănui altcuiva nu îl poate revendica.
- **Pluginurile terțe** sunt orice adaugi tu însuți, experimentele tale proprii sau ceva ce ai găsit online. Ele se află în `~/.config/omarchy/plugins/` și au o vedere mai limitată asupra shell-ului decât cele integrate.

## Cum vezi ce ai

```
omarchy plugin list
```

Asta afișează fiecare plugin cu identificatorul său, dacă este activat, dacă este integrat sau terț, tipurile sale și numele său afișat. Adaugă `--json` dacă îl dai altui program.

## Cum le pornești și le oprești

Folosește _Setup > Plugins_ din meniul Omarchy (`Super + Space`), care are Enable, Disable, Add, Clone și Remove, fiecare cu un selector care oferă doar pluginurile care au sens pentru acea acțiune. Sau din terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bara însăși este un plugin fără stare de oprit. Există întotdeauna exact o bară, așa că o înlocuiești activând alta. Unde stau widgeturile pe bară este acoperit în [bara de sus](09-the-top-bar.md).

Solicitările de autorizare ale desktopului Omarchy (Polkit) au nevoie de ecranul de blocare pentru a confirma că ești deblocat. Dacă dezactivezi `omarchy.lock` fără o înlocuire funcțională, desktopul respinge solicitările fără să afișeze o solicitare, chiar și în timp ce folosești desktopul. Rulează `omarchy plugin enable omarchy.lock` și încearcă din nou acțiunea. Asta nu schimbă modul în care funcționează `sudo` într-un terminal.

## Adăugarea unui plugin făcut de altcineva

Începe de la [plugins.omarchy.org](https://plugins.omarchy.org), piața de pluginuri de shell pentru Omarchy. Un plugin terț este doar un depozit git cu un `manifest.json` la rădăcina sa, așa că adaugi unul cu URL-ul său, din _Setup > Plugins > Add_ sau din terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Înainte să facă orice, îți arată URL-ul și îți cere să confirmi. Ia asta în serios: un plugin este cod nesandboxat care rulează în interiorul desktopului tău, cu tot ce poate accesa contul tău de utilizator. Omarchy ține serviciile sale de autentificare departe de un plugin terț, dar acesta este singurul zid. Adaugă doar depozite pe care ești dispus să le rulezi și citește-le înainte să le activezi.

Adăugarea unui plugin copiază doar fișiere. Descarcă depozitul, verifică dacă este un plugin valid, refuză dacă alt plugin revendică deja același id și îl mută în `~/.config/omarchy/plugins/<id>/`. Nu rulează niciodată nimic din plugin, nu execută niciodată un hook de instalare și nu cere niciodată sudo. Fără `--enable` te întreabă dacă vrei să îl pornești acum, iar tu poți spune nu și poți merge mai întâi să citești codul.

Pentru a spune unde merge un widget de bară, dă-i o plasare: `--section tray`, `--index 2` sau `--before`/`--after` alt widget. Asta îl pornește chiar acolo, fără să întrebe.

### Actualizarea

```
omarchy plugin update acme.weather
omarchy plugin update
```

Fără niciun id, actualizează fiecare plugin pe care l-ai adăugat din git. Îți arată diferența înainte să o aplice și refuză actualizările care ar suprascrie editări locale sau fișiere ignorate. Validează actualizarea împreună cu orice editări locale păstrate înainte să schimbe copia instalată. Dacă validarea eșuează, versiunea instalată și editările locale rămân așa cum erau.

### Eliminarea

```
omarchy plugin remove acme.weather
```

Eliminarea dezactivează mai întâi pluginul, apoi îl șterge dacă a venit din git (depozitul este încă online) sau îl deconectează dacă este un symlink. Un folder de plugin făcut manual, fără niciun depozit git, este mutat într-o copie de rezervă cu marcaj temporal în interiorul directorului de pluginuri, în loc să fie șters de-a dreptul.

## Clonarea unui plugin integrat pentru a-l modifica

Aceasta este partea mea preferată. Dacă vrei să schimbi modul în care se comportă un widget integrat, nu edita fișierele de sub `$OMARCHY_PATH`. Acelea aparțin pachetului, iar următoarea actualizare le va suprascrie. Clonează-l în schimb:

```
omarchy plugin clone omarchy.clock
```

Asta copiază întregul plugin în `~/.config/omarchy/plugins/dhh.clock` (numele tău de utilizator, nu al meu), îl redenumește în "My Clock", îl activează și comută shell-ul de la cel integrat la copia ta, păstrând poziția și setările unui widget de bară existent. Adaugă `--edit` pentru a deschide noul director în `$EDITOR` chiar acum, ceea ce face pentru tine meniul _Setup > Plugins > Clone_.

Prefixul cu numele de utilizator păstrează identificatorul clonei tale ca fiind al tău, așa că distribuirea ei nu se ciocnește cu a nimănui altcuiva. Orice se referea la `omarchy.clock` este rutat către clona ta, așa că nimic altceva nu trebuie actualizat. Și dacă o strici, `omarchy plugin remove dhh.clock` pune pluginul integrat înapoi.

Salvarea unui fișier oriunde sub `~/.config/omarchy/plugins/` reîncarcă pluginul automat, așa că poți lăsa editorul deschis și poți urmări cum apar modificările tale.

## Scrierea propriului plugin

Un plugin este un director cu un `manifest.json` și ceva QML, limbajul în care sunt scrise interfețele Quickshell. Manifestul declară `schemaVersion: 1`, un `id`, `name`, `version`, unul sau mai multe `kinds` și un obiect `entryPoints` care indică fișierul QML pentru fiecare tip:

| Kind | Ce este |
|------|------------|
| `bar-widget` | O componentă pe care bara activă o poate pune într-o secțiune |
| `panel` | O fereastră plutitoare persistentă sau invocată |
| `overlay` | O suprapunere pe întreg ecranul |
| `menu` | O suprafață de meniu invocată |
| `service` | Un singleton fără interfață, care rulează în fundal |
| `bar` | O bară completă care o înlocuiește pe cea integrată |

Un plugin poate declara mai multe tipuri deodată: pluginul media este atât un `service`, cât și un `bar-widget`. Widgeturile de bară primesc un bloc suplimentar `barWidget` cu un nume afișat, o categorie, un `defaultSection` opțional și `allowMultiple`, care spune dacă are sens să ai mai mult de unul pe bară. Majoritatea widgeturilor îl setează la `false`; distanțierele și indicatoarele îl setează la `true`.

Înainte să publici ceva, verifică-l:

```
omarchy plugin validate ./my-plugin
```

Asta rulează aceleași verificări pe care shell-ul le face la momentul încărcării: versiunea schemei, câmpurile obligatorii, un id care nu este rezervat, puncte de intrare care sunt căi relative sigure și care există efectiv, un punct de intrare pentru fiecare tip pe care l-ai revendicat și niciun symlink nicăieri în interiorul folderului.

Pentru dezvoltarea de pluginuri, vezi [referința shell-ului](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) și [catalogul de pluginuri proprii](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ce pot și ce nu pot face pluginurile terțe

- Un plugin terț primește o interfață limitată la propriul său serviciu și ciclu de viață, fără acces direct la serviciile de autentificare. Pluginurile vizuale partajează totuși scena QML a shell-ului, iar tot codul pluginurilor rulează cu tot ce poate accesa contul tău de utilizator.
- O clonă a unui plugin integrat păstrează doar apelurile de configurare și de interfață de care avea nevoie originalul său.
- O bară de înlocuire poate afișa widgeturile instalate, dar un widget terț care depinde de propriul său serviciu de fundal poate avea funcționalitate redusă acolo, deoarece barei nu i se permite să solicite serviciul activ al altui plugin. Revino la `omarchy.bar` integrat dacă un astfel de widget are nevoie de serviciul său companion.

### Cum este stocată starea de activare

Starea de activare se află în `~/.config/omarchy/shell.json`. Un plugin terț este activat exact atunci când identificatorul său apare undeva în acel fișier: ca intrare în aspectul barei, ca intrare în `plugins[]` sau ca `bar.id`. Pluginurile integrate care nu sunt widgeturi de bară sunt invers: sunt pornite implicit și se opresc doar dacă sunt listate în `disabledPlugins[]`.

## Cum îl distribui pe al tău lumii

După ce ai făcut ceva ce îți place, pune-l într-un depozit git public. Acesta este întregul mecanism de distribuție: oricine poate apoi rula `omarchy plugin add` cu URL-ul tău și îl are funcțional în câteva secunde.

Pentru a ajuta oamenii să îl găsească efectiv, listează-l la [plugins.omarchy.org](https://plugins.omarchy.org). Este, de asemenea, primul loc unde să cauți când te întrebi dacă cineva a construit deja widgetul pe care urmează să-l scrii. Răsfoiește-l înainte să începi!
