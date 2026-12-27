# Extracció de text i dictat

Dues maneres d'obtenir text sense escriure'l: extreure'l de qualsevol cosa que hi hagi a la pantalla, o dictar-lo.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i el col·locarà al porta-retalls. Després només has de prémer `Super + V` per enganxar-lo. També és a _Trigger > Capture_ al menú d'Omarchy, amb la resta d'[eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces dels peus d'imatge o números de telèfon incrustats als titulars de llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premut `Right Alt` i parla, i el text dictat apareix a l'àrea d'entrada enfocada quan el deixes anar. O prem `Alt + Space` per començar a dictar i de nou per aturar-te.

S'admeten tres backends de dictat (els programes que fan la transcripció), i les mateixes dreceres funcionen amb tots. Tria'n un mitjançant _Setup > Defaults > Dictation_ al menú d'Omarchy. En seleccionar un backend, s'instal·la si cal i esdevé el predeterminat per al dictat.

| Backend | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en instal·lacions noves, amb processament al núvol sense descàrregues de models fora de línia | La seva pròpia finestra de configuració, on tries el processament al núvol o local. Es manté actualitzat amb `omarchy update` |
| [Voxtype](https://voxtype.io/) | S'executa a la teva màquina. Carrega un model d'anglès bàsic que ocupa 150MB | Canvia el model amb `voxtype setup model`, i altres paràmetres a `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | S'executa a la teva màquina. Baixa el seu model de veu durant la configuració i s'executa com a servei d'usuari `hex.service` | Obre la seva finestra des de la icona de la safata a la barra superior o executant `hex` per canviar el model i altres paràmetres |

Executa `omarchy default dictation` per veure quin està seleccionat.

Algunes coses que has de saber sobre les tecles:

- `Right Alt` també inicia el dictat quan s'utilitza juntament amb un altre modificador, així que utilitza `Left Alt` per a les dreceres de teclat que necessitin Alt.
- En distribucions de teclat on `Right Alt` és AltGr, inclòs quan canvies a una distribució així, mantén-la premuda tota sola un moment per dictar. AltGr premut juntament amb una altra tecla continua escrivint el seu caràcter.
- En seleccionar Superwhisper, es desactiva la seva pròpia drecera de mantenir premut i el seu commutador es configura a `Ctrl + Alt + Space`, mantenint-lo separat de les tecles de gravació d'Omarchy. Superwhisper requereix com a mínim una drecera de gravació pròpia, i la seva drecera de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` esdevingués l'opció predeterminada, potser encara tens `F9` per a prémer per parlar o `Super + Ctrl + X` per commutar el dictat. El panell d'agents també utilitza `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el panell, elimina qualsevol assignació antiga de dictat a _Setup > Keyboard > Keybindings_.

Per a les teves pròpies dreceres i scripts, utilitza `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El backend seleccionat s'encarrega de la gravació i la transcripció.

### Afegir un altre backend

Es poden integrar backends addicionals sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` a `PATH` que accepti `start`, `stop` i `toggle` i que retorni immediatament, amb un estat diferent de zero en cas d'error. `stop` ha de tenir èxit quan el proveïdor està inactiu o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` l'inicia. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el backend anterior i desa la selecció.
- Els noms dels backends utilitzen lletres minúscules, dígits i guionets.
- Afegeix una entrada al menú Defaults mitjançant una extensió del menú d'Omarchy per cridar aquest selector.
- La integració d'escriptori opcional pot residir a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
