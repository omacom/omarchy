# Extracció de text i dictat

Dues maneres d'obtenir text sense escriure'l: extreu-lo de qualsevol cosa que hi hagi a la pantalla, o digues-lo.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor d'OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i el posarà al porta-retalls. Després només has de prémer `Super + V` per enganxar-ho. També és a _Trigger > Capture_ del menú d'Omarchy, amb la resta d'[eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces dels peus d'imatge o números de telèfon incrustats en titulars de llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premut `Right Alt` i parla, i el text dictat apareixerà a l'àrea d'entrada enfocada quan el deixis anar. O prem `Alt + Space` per començar a dictar i una altra vegada per aturar-te.

Hi ha quatre motors de dictat compatibles (els programes que fan la transcripció), i les mateixes tecles de drecera funcionen amb tots. Tria'n un a _Setup > Defaults > Dictation_ del menú d'Omarchy. En seleccionar un motor, s'instal·la si cal i esdevé el predeterminat per al dictat.

| Motor | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en les instal·lacions noves, amb processament al núvol sense descàrregues de models fora de línia | La seva pròpia finestra de configuració, on tries el processament al núvol o local. Es manté actualitzat amb `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funciona completament a la teva màquina, sense cap compte ni servei en segon pla. Una descàrrega de 430MB, més uns 440MB a Intel Panther Lake, on s'executa a la NPU. També elimina els «um» i les començades en fals | Res a configurar. Mentre escolta, es mostra una icona de micròfon a la barra superior i una resplendor segueix la teva veu per la part inferior de la finestra |
| [Voxtype](https://voxtype.io/) | Funciona a la teva màquina. Carrega un model d'anglès bàsic que ocupa 150MB | Canvia el model amb `voxtype setup model`, i altres ajustos a `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona a la teva màquina. Descarrega el seu model de veu durant la configuració i s'executa com el servei d'usuari `hex.service` | Obre la seva finestra des de la icona de la safata de la barra superior o executant `hex` per canviar el model i altres ajustos |

Executa `omarchy default dictation` per veure quin està seleccionat.

Algunes coses que cal saber sobre les tecles:

- `Right Alt` també inicia el dictat quan s'utilitza juntament amb un altre modificador, així que utilitza `Left Alt` per a les tecles de drecera que necessitin Alt.
- En les distribucions de teclat on `Right Alt` és AltGr, inclòs quan una distribució així és una de les que canvies, mantén-lo premut sol durant un moment per dictar. AltGr premut juntament amb una altra tecla continua escrivint el seu caràcter.
- En seleccionar Superwhisper es desactiva la seva pròpia tecla de drecera de mantenir premut i el seu commutador es defineix com a `Ctrl + Alt + Space`, de manera que es manté separat de les tecles d'enregistrament d'Omarchy. Superwhisper requereix com a mínim una tecla de drecera d'enregistrament pròpia, i la seva tecla de drecera de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` es convertís en l'opció predeterminada, és possible que encara tinguis `F9` per a prémer per parlar o `Super + Ctrl + X` per activar o desactivar el dictat. El panell d'agents també utilitza `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el panell, elimina qualsevol assignació antiga de dictat a _Setup > Keyboard > Keybindings_.

Per a les teves pròpies tecles de drecera i scripts, utilitza `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El motor seleccionat s'encarrega de l'enregistrament i la transcripció.

### Com afegir un altre motor

Els motors addicionals es poden integrar sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` al `PATH` que accepti `start`, `stop` i `toggle` i que retorni ràpidament, amb un estat diferent de zero en cas d'error. `stop` ha de tenir èxit quan el proveïdor estigui inactiu o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` l'inicia. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el motor anterior i desa la selecció.
- Els noms dels motors utilitzen lletres minúscules, dígits i guionets.
- Afegeix una entrada al menú Defaults mitjançant una extensió del menú d'Omarchy per cridar aquest selector.
- La integració opcional d'escriptori pot viure a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
