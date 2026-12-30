# Extracció de text i dictat

Dues maneres d'obtenir text sense escriure'l: extreure'l de qualsevol cosa que hi hagi a la pantalla, o dir-lo en veu alta.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i el posarà al porta-retalls. Després només has de prémer `Super + V` per enganxar-lo. També és a _Activador > Captura_ al menú d'Omarchy, amb la resta de les [eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces de peus de pàgina d'imatges o números de telèfon incrustats en titulars de llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premut `Right Alt` i parla, i el text dictat apareixerà a l'àrea d'entrada que tingui el focus. O prem `Alt + Space` per començar a dictar i una altra vegada per aturar-te.

S'admeten quatre backends de dictat (els programes que fan la transcripció), i les mateixes dreceres funcionen amb tots. Tria'n un a _Configuració > Dictat > Motor_ al menú d'Omarchy. En seleccionar un backend, s'instal·la si cal i esdevé el predeterminat per al dictat.

| Backend | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en instal·lacions noves en qualsevol altra llengua, on prémer `Alt + Space` per primera vegada l'instal·la (una descàrrega de 65MB). Utilitza processament al núvol sense descàrregues de models fora de línia | La seva pròpia finestra de configuració, on tries el processament al núvol o local. Es manté actualitzat amb `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | El predeterminat en instal·lacions noves en àrab, xinès, neerlandès, anglès, francès, alemany, grec, italià, japonès, coreà, polonès, portuguès, espanyol i vietnamita, i detecta per si mateix quina d'aquestes llengües parles. Funciona completament a la teva màquina, sense cap compte ni servei en segon pla. Una descàrrega de 430MB, més uns 440MB en Intel Panther Lake, on s'executa a la NPU. També elimina els "eh" i els inicis en fals | Res a configurar. Escriu tot de cop quan t'atures, o mentre parles amb _Configuració > Dictat > En directe_. Els noms de la finestra on dictes surten bé, perquè llegeix la finestra mentre parles, sense emmagatzemar ni enviar res. Enumera altres noms i termes que entén malament a _Configuració > Dictat > Paraules_, un per línia. Mentre escolta, la música i els vídeos es pausen, apareix una icona de micròfon a la barra superior i una resplendor segueix la teva veu per la part inferior de la finestra |
| [Voxtype](https://voxtype.io/) | Funciona a la teva màquina. Carrega un model d'anglès base que ocupa 150MB | Canvia el model amb `voxtype setup model`, i altres paràmetres a `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona a la teva màquina. Baixa el seu model de veu durant la configuració i s'executa com el servei d'usuari `hex.service` | Obre la seva finestra des de la icona de la safata a la barra superior o executant `hex` per canviar el model i altres paràmetres |

Executa `omarchy default dictation` per veure quin està seleccionat.

Unes quantes coses que cal saber sobre les tecles:

- `Right Alt` també inicia el dictat quan s'utilitza juntament amb un altre modificador, així que utilitza `Left Alt` per a les dreceres que necessitin Alt.
- En distribucions de teclat on `Right Alt` és AltGr, inclòs quan una distribució així és una de les que pots activar, mantén-la premuda tota sola un moment per dictar. AltGr premut juntament amb una altra tecla continua escrivint el seu caràcter.
- En seleccionar Superwhisper, es desactiva la seva pròpia drecera de mantenir premut i el seu propi commutador es posa a `Ctrl + Alt + Space`, de manera que queda separat de les tecles de gravació d'Omarchy. Superwhisper requereix com a mínim una drecera de gravació pròpia, i la seva drecera de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` esdevingués el predeterminat, potser encara tens `F9` per prémer per parlar o `Super + Ctrl + X` per commutar el dictat. El panell d'agents també utilitza `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el panell, elimina qualsevol assignació antiga de dictat a _Configuració > Teclat > Assignacions de tecles_.

Per a les teves pròpies dreceres i scripts, utilitza `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El backend seleccionat s'encarrega de la gravació i la transcripció.

### Afegir un altre backend

Es poden integrar backends addicionals sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` a `PATH` que accepti `start`, `stop` i `toggle` i retorni ràpidament, amb un estat diferent de zero en cas d'error. `stop` ha de tenir èxit quan el proveïdor estigui inactiu o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` el llança. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el backend anterior i desa la selecció.
- Els noms de backend utilitzen lletres minúscules, dígits i guionets.
- Afegeix una entrada de menú a `setup.dictation.engine` mitjançant una extensió de menú d'Omarchy per cridar aquest selector.
- La integració d'escriptori opcional pot residir a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
