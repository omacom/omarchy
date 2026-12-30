# Navegadors

Omarchy inclou [Google Chrome](https://www.google.com/chrome/) com a navegador per defecte. `Super + Shift + Return` (o `Super + Shift + B`) l'obre, i `Super + Shift + Alt + B` obre una finestra privada. Té un tema que combina amb la resta del teu sistema, i és on s'executa cada [aplicació web](19-web-apps.md).

![Google Chrome amb el tema d'Omarchy mostrant omarchy.org](images/browsers-chrome.webp)

Chrome s'obre directament en una finestra del navegador: no hi ha cap pantalla de benvinguda ni cap sol·licitud d'inici de sessió, no s'envien estadístiques d'ús ni informes d'errors a Google, i els avisos de privadesa de la publicitat estan desactivats. Encara pots iniciar sessió al teu compte de Google des del botó de perfil sempre que vulguis sincronització.

Si Chrome no t'agrada, no t'hi has de quedar. A _Install > Browser_, al menú d'Omarchy, hi trobaràs [Chromium](https://www.chromium.org/) (la compilació senzilla de codi obert a partir de la qual es fa Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) i [Ladybird](https://ladybird.org/) (Edge només en màquines x86). Tria'n un i Omarchy l'instal·la, el configura amb uns valors per defecte sensats i hi aplica el teu tema actual.

## Fer que un sigui el per defecte

Instal·lar un navegador no el promou. Per canviar-lo, vés a _Setup > Defaults > Browser_ i tria'n un. El per defecte actual està marcat amb una marca de verificació, i triar un navegador que encara no tens l'instal·la primer.

Des del terminal, és:

```bash
omarchy default browser firefox
```

Executa'l sense cap argument i et dirà quin és el per defecte actual. Això estableix el per defecte per a tot el sistema, de manera que no són només les tecles d'accés ràpid d'Omarchy les que s'hi adapten. Tot el que obri un enllaç, des d'una aplicació de xat fins a una ordre del terminal, va al navegador que has triat.

## Copy URL i Download Video

Els navegadors de la família Chromium (el mateix Chromium, Chrome, Edge, Brave i Brave Origin) inclouen tres extensions d'Omarchy: dues que surten del navegador i arriben a la resta del teu sistema, i una que posa ordre a WhatsApp.

**Copy URL** posa l'adreça de la pestanya actual al teu porta-retalls amb `Alt + Shift + L`. És més ràpid que fer clic a la barra d'adreces i copiar, i com que passa pel porta-retalls del sistema en lloc del del navegador, reps una notificació d'Omarchy que ho confirma i l'URL està disponible immediatament a l'[historial del porta-retalls](11-unified-clipboard-history.md) i en totes les altres aplicacions. També hi ha un botó a la barra d'eines, si prefereixes fer clic.

**Download Video** agafa el vídeo que es reprodueix a la pàgina que estàs mirant amb `Alt + Shift + D`. Passa l'URL a [yt-dlp](https://github.com/yt-dlp/yt-dlp), així que funciona en molts més llocs que només YouTube, i la descàrrega arriba a `~/Videos`. Una notificació segueix la descàrrega amb el seu nom i la seva mida, i reprodueix el vídeo quan hi fas clic al final. Si la descàrrega falla, diu per què i t'ofereix tornar-ho a provar. Defineix `OMARCHY_YTDLP_DIR` si prefereixes que els fitxers vagin en un altre lloc. Consulta les [FAQ](51-faq.md) per saber on posar les variables d'entorn.

Ambdues extensions es comuniquen amb Omarchy mitjançant un petit ajudant que s'instal·la per a tu juntament amb el navegador. Aquesta és la peça que permet que el vídeo d'una pàgina web acabi al teu directori personal i que un URL acabi al teu historial del porta-retalls, cosa que una extensió normal no pot fer per si sola.

**WhatsApp Slim** fa que WhatsApp Web segueixi el tema del teu sistema i replega la seva llista de xats quan la finestra és estreta.

Són només per a la família Chromium. Firefox i Zen no les reben.

## Firefox i Zen

Firefox i Zen són una família diferent, així que reben un tractament diferent: Omarchy els configura amb uns valors per defecte sensats i els canvia al mode natiu de Wayland (Wayland és el sistema de pantalla en què s'executa Omarchy), que és el que vols per a l'escalat fraccional i un desplaçament suau amb el panell tàctil.

No reben les extensions de Chromium anteriors, i Omarchy no els hi aplica cap tema, així que aquestes parts de l'experiència les has de configurar tu.

## Ladybird

Ladybird és un navegador escrit des de zero, amb el seu propi motor en lloc del de Chromium o el de Firefox. Encara està en fase alfa, així que espera trobar llocs que encara no funcionen, i Omarchy l'instal·la tal com ve: sense extensions, sense tema, sense polítiques. Tampoc no té finestra privada, així que `Super + Shift + Alt + B` l'obre amb un perfil temporal que s'elimina quan el tanques. Les [aplicacions web](19-web-apps.md) continuen executant-se a Chrome o Chromium.

## Tornar a eliminar-ne un

Qualsevol d'aquests navegadors, Chrome inclòs, es pot tornar a treure a _Remove > Browser_. Aleshores, els enllaços van a Chrome o Chromium si l'altre encara està instal·lat.
