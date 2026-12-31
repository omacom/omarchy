# Extracció de text i dictat

Dues maneres d'obtenir text sense teclejar-lo: extreure'l de qualsevol cosa de la pantalla o dictar-lo.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i la col·locarà al porta-retalls. Després només has de prémer `Super + V` per enganxar. També és a _Trigger > Capture_ al menú d'Omarchy, amb la resta de les [eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces dels peus de les imatges o números de telèfon incrustats als titulars de llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premut `Right Alt` i parla, i el text dictat apareix a l'àrea d'entrada enfocada. O prem `Alt + Space` per començar a dictar i una altra vegada per aturar-ho.

Hi ha tres motors de dictat compatibles (els programes que fan la transcripció), i les mateixes drecerees de teclat funcionen amb tots ells. Tria'n un mitjançant _Setup > Dictation > Engine_ al menú d'Omarchy. En seleccionar un motor, aquest s'instal·la si cal i esdevé el predeterminat per al dictat.

| Motor | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en les instal·lacions noves en qualsevol altra llengua, on prémer `Alt + Space` per primera vegada l'instal·la (una descàrrega de 65MB). Fa servir processament al núvol sense descàrregues de models sense connexió | La seva pròpia finestra de configuració, on tries el processament al núvol o local. Es manté actualitzat mitjançant `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | El predeterminat en les instal·lacions noves en àrab, xinès, neerlandès, anglès, francès, alemany, grec, italià, japonès, coreà, polonès, portuguès, castellà i vietnamita, i detecta per si sol en quina d'aquestes llengües parles. Funciona completament a la teva màquina, sense cap compte ni servei en segon pla. Una descàrrega de 430MB, més uns 440MB addicionals a Intel Panther Lake, on s'executa a la NPU. També elimina els «um» i els falsos inicis | Res a configurar. Ho escriu tot de cop quan t'atures, o mentre parles amb _Setup > Dictation > Live_. Els noms de la finestra on dictes surten correctament, perquè llegeix la finestra mentre parles, sense emmagatzemar ni enviar res. Indica altres noms i termes que interpreta malament a _Setup > Dictation > Words_, un per línia. Mentre escolta, la música i els vídeos es pausen, una icona de micròfon apareix a la barra superior i una resplendor segueix la teva veu per la part inferior de la finestra |
| [Hex](https://anoma.ly/hex/) | Funciona a la teva màquina. Descàrrega el seu model de veu durant la configuració i s'executa com el servei d'usuari `hex.service` | Obre la seva finestra des de la icona de la safata de la barra superior o executant `hex` per canviar el model i altres paràmetres |

Executa `omarchy default dictation` per veure quin hi ha seleccionat.

Algunes coses que has de saber sobre les tecles:

- `Right Alt` també inicia el dictat quan es fa servir juntament amb un altre modificador, així que fes servir `Left Alt` per a les drecerees de teclat que necessiten Alt.
- En les distribucions de teclat en què `Right Alt` és AltGr, inclòs quan una distribució així és una de les que pots seleccionar en alternar, mantén-la premuda sola durant un moment per dictar. AltGr premut juntament amb una altra tecla continua escrivint el seu caràcter.
- En seleccionar Superwhisper, es desactiva la seva pròpia drecera de mantenir premut i el seu propi commutador s'estableix a `Ctrl + Alt + Space`, mantenint-lo separat de les tecles d'enregistrament d'Omarchy. Superwhisper requereix com a mínim una drecera d'enregistrament pròpia, i la seva drecera de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` esdevingués el predeterminat, pot ser que encara tinguis `F9` per a prémer per parlar o `Super + Ctrl + X` per activar o desactivar el dictat. El tauler d'agents també fa servir `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el tauler, elimina qualsevol assignació antiga de dictat a _Setup > Keyboard > Keybindings_.

Per a les teves pròpies drecerees de teclat i scripts, fes servir `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El motor seleccionat s'encarrega de l'enregistrament i la transcripció.

### Afegir un altre motor

Els motors addicionals es poden integrar sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` a `PATH` que accepti `start`, `stop` i `toggle` i retorni ràpidament, amb un estat diferent de zero en cas d'error. `stop` ha de tenir èxit quan el proveïdor està inactiu o no està disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` el llança. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el motor anterior i desa la selecció.
- Els noms dels motors fan servir lletres minúscules, dígits i guionets.
- Afegeix una entrada de menú a `setup.dictation.engine` mitjançant una extensió del menú d'Omarchy per cridar aquest selector.
- La integració opcional d'escriptori pot residir a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
