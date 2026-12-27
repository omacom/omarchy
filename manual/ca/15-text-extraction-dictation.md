# Extracció de text i dictat

Dues maneres d'obtenir text sense escriure'l: extreure'l de qualsevol cosa que hi hagi a la pantalla, o dictar-lo.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i el col·locarà al porta-retalls. Després només has de prémer `Super + V` per enganxar. També és a _Trigger > Capture_ al menú d'Omarchy, amb la resta de les [eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces dels peus de les imatges o números de telèfon incrustats als titulars dels llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premut `Right Alt` i parla, i el text dictat apareixerà a l'àrea d'entrada enfocada quan el deixis anar. O prem `Alt + Space` per començar a dictar i una altra vegada per aturar-ho.

S'admeten quatre backends de dictat (els programes que fan la transcripció), i les mateixes tecles d'accés ràpid funcionen amb tots. Tria'n un mitjançant _Setup > Defaults > Dictation_ al menú d'Omarchy. Seleccionar un backend l'instal·la si cal i el converteix en el predeterminat per al dictat.

| Backend | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en les instal·lacions noves, amb processament al núvol sense descàrregues de models fora de línia | La seva pròpia finestra de configuració, on tries el processament al núvol o local. Es manté actualitzat amb `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | S'executa completament a la teva màquina, sense compte ni servei en segon pla. Una descàrrega de 420MB. També elimina els "um"s i els falsos començaments, només en anglès | Res a configurar. Es mostra una icona de micròfon a la barra superior mentre escolta |
| [Voxtype](https://voxtype.io/) | S'executa a la teva màquina. Carrega un model d'anglès base que ocupa 150MB | Canvia el model amb `voxtype setup model`, i altres ajustos a `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | S'executa a la teva màquina. Descàrrega el seu model de veu durant la configuració i s'executa com el servei d'usuari `hex.service` | Obre la seva finestra des de la icona de la safata de la barra superior o executant `hex` per canviar el model i altres ajustos |

Executa `omarchy default dictation` per veure quin està seleccionat.

Unes quantes coses que cal saber sobre les tecles:

- `Right Alt` també inicia el dictat quan s'utilitza juntament amb un altre modificador, així que utilitza `Left Alt` per a les tecles d'accés ràpid que necessitin Alt.
- En les distribucions de teclat on `Right Alt` és AltGr, inclòs quan una distribució així és una de les que fas servir en alternar, mantén-lo premut tot sol un moment per dictar. AltGr premut juntament amb una altra tecla continua escrivint el seu caràcter.
- Seleccionar Superwhisper desactiva la seva pròpia tecla d'accés ràpid de mantenir premut i estableix el seu propi interruptor a `Ctrl + Alt + Space`, per mantenir-lo separat de les tecles de gravació d'Omarchy. Superwhisper requereix com a mínim una tecla d'accés ràpid de gravació pròpia, i la seva tecla d'accés ràpid de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` es convertís en el predeterminat, pot ser que encara tinguis `F9` per a premer per parlar o `Super + Ctrl + X` per activar i desactivar el dictat. El panell d'agents també utilitza `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el panell, elimina qualsevol assignació antiga de dictat a _Setup > Keyboard > Keybindings_.

Per a les teves pròpies tecles d'accés ràpid i scripts, utilitza `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El backend seleccionat s'encarrega de la gravació i la transcripció.

### Afegir un altre backend

Es poden integrar backends addicionals sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` a `PATH` que accepti `start`, `stop` i `toggle` i retorni ràpidament, amb un estat diferent de zero en cas d'error. `stop` ha de funcionar correctament quan el proveïdor està inactiu o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` el posa en marxa. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el backend anterior i desa la selecció.
- Els noms de backend utilitzen lletres minúscules, xifres i guionets.
- Afegeix una entrada al menú Defaults mitjançant una extensió del menú d'Omarchy per cridar aquest selector.
- La integració opcional amb l'escriptori pot viure a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
