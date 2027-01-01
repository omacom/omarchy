# Extracció de text i dictat

Dues maneres d'obtenir text sense escriure'l: extreure'l de qualsevol cosa que hi hagi a la pantalla, o parlar.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i el posarà al porta-retalls. Després només has de prémer `Super + V` per enganxar. També és a _Activador > Captura_ al menú d'Omarchy, amb la resta de les [eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces dels peus d'imatges o números de telèfon incrustats en els titulars de llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premuda `Right Alt` i parla, i el text dictat apareix a l'àrea d'entrada que té el focus. O prem `Alt + Space` per començar a dictar i una altra vegada per aturar-ho.

S'admeten dos backends de dictat (els programes que fan la transcripció), i les mateixes tecles ràpides funcionen amb tots dos. Tria'n un mitjançant _Configuració > Dictat > Motor_ al menú d'Omarchy. Seleccionar un backend l'instal·la si cal i el converteix en el predeterminat per al dictat.

| Backend | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en instal·lacions noves en qualsevol altra llengua, on prémer `Alt + Space` per primera vegada l'instal·la (una descàrrega de 65MB). Utilitza processament al núvol sense descàrregues de models fora de línia | La seva pròpia finestra de configuració, on tries el processament al núvol o el local. Es manté actualitzat amb `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | El predeterminat en instal·lacions noves en àrab, xinès, neerlandès, anglès, francès, alemany, grec, italià, japonès, coreà, polonès, portuguès, castellà i vietnamita, i detecta per si mateix quina d'aquestes llengües parles. S'executa completament a la teva màquina, sense cap compte ni servei en segon pla. Una descàrrega de 430MB, més uns 440MB a Intel Panther Lake, on s'executa a la NPU. També elimina els «um» i els començaments en fals | No hi ha res a configurar. Escriu tot d'una vegada quan t'atures, o mentre parles amb _Configuració > Dictat > En directe_. Els noms de la finestra en què dictes surten bé, perquè llegeix la finestra mentre parles, sense emmagatzemar ni enviar res. Enumera altres noms i termes que entén malament a _Configuració > Dictat > Paraules_, un per línia. Mentre escolta, la música i els vídeos es pausen, una icona de micròfon apareix a la barra superior i una resplendor segueix la teva veu per la part inferior de la finestra |

Executa `omarchy default dictation` per veure quin està seleccionat.

Unes quantes coses que cal saber sobre les tecles:

- `Right Alt` també inicia el dictat quan s'utilitza juntament amb un altre modificador, així que utilitza `Left Alt` per a les dreceres que necessiten Alt.
- En distribucions de teclat on `Right Alt` és AltGr, inclòs quan una distribució així és una a la qual canvies, mantén-la premuda tota sola un moment per dictar. AltGr premuda juntament amb una altra tecla continua escrivint el seu caràcter.
- Seleccionar Superwhisper desactiva la seva pròpia tecla ràpida de mantenir premuda i estableix el seu propi commutador a `Ctrl + Alt + Space`, mantenint-lo separat de les tecles de gravació d'Omarchy. Superwhisper requereix almenys una tecla ràpida de gravació pròpia, i la seva tecla ràpida de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` es convertís en el predeterminat, pot ser que encara tinguis `F9` per a prémer per parlar o `Super + Ctrl + X` per commutar el dictat. El panell d'agents també utilitza `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el panell, elimina qualsevol assignació antiga de dictat a _Configuració > Teclat > Assignacions de tecles_.

Per a les teves pròpies tecles ràpides i scripts, utilitza `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El backend seleccionat s'encarrega de la gravació i la transcripció.

### Afegir un altre backend

Es poden integrar backends addicionals sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` a `PATH` que accepti `start`, `stop` i `toggle` i retorni ràpidament, amb un estat diferent de zero en cas d'error. `stop` ha de tenir èxit quan el proveïdor està inactiu o no està disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` l'inicia. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el backend anterior i desa la selecció.
- Els noms de backend utilitzen lletres minúscules, dígits i guionets.
- Afegeix una entrada de menú a `setup.dictation.engine` mitjançant una extensió del menú d'Omarchy per cridar aquest selector.
- La integració d'escriptori opcional pot viure a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
