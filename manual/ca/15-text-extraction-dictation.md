# Extracció de text i dictat

Dues maneres d'obtenir text sense escriure'l: extreu-lo de qualsevol cosa que hi hagi a la pantalla, o digues-lo en veu alta.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i la col·locarà al porta-retalls. Després només has de prémer `Super + V` per enganxar. També és a _Trigger > Capture_ al menú d'Omarchy, amb la resta de les [eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces de peus d'imatge o números de telèfon incrustats en titulars de llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premut `Right Alt` i parla, i el text dictat apareix a l'àrea d'entrada enfocada quan el deixes anar. O prem `Alt + Space` per començar a dictar i de nou per aturar-ho.

Hi ha quatre motors de dictat compatibles (els programes que fan la transcripció), i les mateixes tecles d'accés ràpid funcionen amb tots. Tria'n un a _Setup > Defaults > Dictation_ al menú d'Omarchy. En seleccionar un motor, s'instal·la si cal i es converteix en el predeterminat per al dictat.

| Motor | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en instal·lacions noves, amb processament al núvol sense descàrregues de models fora de línia | La seva pròpia finestra de configuració, on tries processament al núvol o local. Es manté actualitzat amb `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funciona completament a la teva màquina, sense compte ni servei en segon pla. Una descàrrega de 430MB, més uns 440MB a Intel Panther Lake, on s'executa a la NPU. També elimina els "um" i els inicis en fals | Res a configurar. Mentre escolta, la música i els vídeos es pausen, una icona de micròfon apareix a la barra superior i una resplendor segueix la teva veu per la part inferior de la finestra |
| [Voxtype](https://voxtype.io/) | Funciona a la teva màquina. Carrega un model d'anglès base que ocupa 150MB | Canvia el model amb `voxtype setup model`, i altres paràmetres a `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona a la teva màquina. Descàrrega el seu model de veu durant la configuració i s'executa com el servei d'usuari `hex.service` | Obre la seva finestra des de la icona de la safata a la barra superior o executant `hex` per canviar el model i altres paràmetres |

Executa `omarchy default dictation` per veure quin està seleccionat.

Algunes coses que has de saber sobre les tecles:

- `Right Alt` també inicia el dictat quan s'utilitza juntament amb un altre modificador, així que utilitza `Left Alt` per a les tecles d'accés ràpid que necessiten Alt.
- En distribucions de teclat on `Right Alt` és AltGr, inclòs quan una distribució així és una a la qual canvies, mantén-la premuda sola un moment per dictar. AltGr premut juntament amb una altra tecla continua escrivint el seu caràcter.
- En seleccionar Superwhisper es desactiva la seva pròpia tecla d'accés ràpid de mantenir premut i el seu commutador es configura a `Ctrl + Alt + Space`, de manera que queda separat de les tecles de gravació d'Omarchy. Superwhisper requereix almenys una tecla d'accés ràpid de gravació pròpia, i la seva tecla d'accés ràpid de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` es convertís en el predeterminat, potser encara tens `F9` per a prémer per parlar o `Super + Ctrl + X` per commutar el dictat. El panell d'agents també utilitza `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el panell, elimina qualsevol assignació antiga de dictat a _Setup > Keyboard > Keybindings_.

Per a les teves pròpies tecles d'accés ràpid i scripts, utilitza `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El motor seleccionat s'encarrega de la gravació i la transcripció.

### Afegir un altre motor

Es poden integrar motors addicionals sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` a `PATH` que accepti `start`, `stop` i `toggle` i retorni de seguida, amb un estat no zero en cas d'error. `stop` ha de tenir èxit quan el proveïdor està inactiu o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` el posa en marxa. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el motor anterior i desa la selecció.
- Els noms dels motors utilitzen lletres minúscules, dígits i guionets.
- Afegeix una entrada al menú Defaults mitjançant una extensió del menú d'Omarchy per cridar aquest selector.
- La integració opcional d'escriptori pot viure a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
