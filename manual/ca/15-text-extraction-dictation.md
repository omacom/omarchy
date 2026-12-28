# Extracció de text i dictat

Dues maneres d'obtenir text sense escriure'l: extreure'l de qualsevol cosa que hi hagi a la pantalla, o dictar-lo.

### Extracció de text

Prem `Super + Ctrl + Print Screen` per seleccionar una regió de la pantalla per a l'extracció de text. Tesseract, un motor OCR (reconeixement de text) de codi obert, convertirà ràpidament aquesta selecció en text i la posarà al porta-retalls. Després només has de prémer `Super + V` per enganxar. També és a _Trigger > Capture_ al menú d'Omarchy, amb la resta de les [eines de captura](14-screenshots-recording.md).

Això és molt útil per agafar adreces dels peus d'imatges o números de telèfon incrustats en titulars de llocs web.

![Una notificació que confirma que el text de la selecció s'ha copiat al porta-retalls](images/text-extraction.webp)

### Dictat

Mantén premut `Right Alt` i parla, i el text dictat apareixerà a l'àrea d'entrada enfocada quan el deixis anar. O prem `Alt + Space` per començar a dictar i de nou per aturar-ho.

S'admeten quatre backends de dictat (els programes que fan la transcripció), i les mateixes tecles ràpides funcionen amb tots. Tria'n un a través de _Setup > Defaults > Dictation_ al menú d'Omarchy. En seleccionar un backend, s'instal·la si cal i esdevé el predeterminat per al dictat.

| Backend | Com funciona | Configuració |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | El predeterminat en les instal·lacions noves en qualsevol altra llengua, amb processament al núvol sense descàrregues de models fora de línia | La seva pròpia finestra de configuració, on tries el processament al núvol o el local. Es manté actualitzat amb `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | El predeterminat en les instal·lacions noves en àrab, xinès, neerlandès, anglès, francès, alemany, grec, italià, japonès, coreà, polonès, portuguès, castellà i vietnamita, i detecta per si mateix en quina d'aquestes llengües parles. Funciona completament a la teva màquina, sense cap compte ni servei en segon pla. Una descàrrega de 430MB, més uns 440MB en Intel Panther Lake, on s'executa a la NPU. També elimina els "um" i els falsos inicis | Res a configurar. Mentre escolta, la música i els vídeos es posen en pausa, apareix una icona de micròfon a la barra superior i una resplendor segueix la teva veu per la part inferior de la finestra |
| [Voxtype](https://voxtype.io/) | Funciona a la teva màquina. Carrega un model base d'anglès que ocupa 150MB | Canvia el model amb `voxtype setup model`, i la resta de la configuració a `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funciona a la teva màquina. Descarrega el seu model de veu durant la configuració i s'executa com a servei d'usuari `hex.service` | Obre la seva finestra des de la icona de la safata a la barra superior o executant `hex` per canviar el model i altres opcions |

Executa `omarchy default dictation` per veure quin està seleccionat.

Algunes coses que cal saber sobre les tecles:

- `Right Alt` també inicia el dictat quan s'utilitza juntament amb un altre modificador, així que utilitza `Left Alt` per a les tecles ràpides que necessiten Alt.
- En les distribucions de teclat on `Right Alt` és AltGr, inclòs quan una distribució així és una a la qual canvies, mantén-lo premut tot sol un moment per dictar. AltGr premut juntament amb una altra tecla continua escrivint el seu caràcter.
- En seleccionar Superwhisper, es desactiva la seva pròpia tecla ràpida de mantenir premut i el seu propi commutador es defineix com a `Ctrl + Alt + Space`, de manera que queda separat de les tecles de gravació d'Omarchy. Superwhisper requereix almenys una tecla ràpida de gravació pròpia, i la seva tecla ràpida de cancel·lació continua disponible. No cal cap configuració de Superwhisper a `~/.config/hypr/`.
- Si vas configurar el dictat abans que `Alt + Space` esdevingués el predeterminat, pot ser que encara tinguis `F9` per a prémer per parlar o `Super + Ctrl + X` per activar o desactivar el dictat. El tauler d'agents també utilitza `Super + Ctrl + X`. Per alliberar aquestes tecles per a les aplicacions i el tauler, elimina qualsevol assignació antiga de dictat a _Setup > Keyboard > Keybindings_.

Per a les teves pròpies tecles ràpides i scripts, utilitza `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. El backend seleccionat s'encarrega de la gravació i la transcripció.

### Afegir un altre backend

Es poden integrar backends addicionals sense canviar Omarchy:

- Proporciona un executable anomenat `omarchy-dictation-<backend>` al `PATH` que accepti `start`, `stop` i `toggle` i retorni ràpidament, amb un estat diferent de zero en cas d'error. `stop` ha de tenir èxit quan el proveïdor està inactiu o no disponible.
- Proporciona `omarchy-install-dictation-<backend>` per a la configuració; `omarchy default dictation <backend>` el llança. Configura el proveïdor i crida `omarchy-dictation-use <backend>` després d'una configuració correcta, cosa que atura el backend anterior i desa la selecció.
- Els noms dels backends utilitzen lletres minúscules, dígits i guions.
- Afegeix una entrada al menú Defaults a través d'una extensió del menú d'Omarchy per cridar aquest selector.
- La integració opcional d'escriptori pot viure a `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
