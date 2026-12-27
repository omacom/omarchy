# Nettlesere

Omarchy leveres med [Google Chrome](https://www.google.com/chrome/) som standard nettleser. `Super + Shift + Return` (eller `Super + Shift + B`) åpner den, og `Super + Shift + Alt + B` åpner et privat vindu. Den har et tema som matcher resten av systemet ditt, og den er det alle [webapper](19-web-apps.md) kjører i.

![Google Chrome i Omarchy-temaet som viser omarchy.org](images/browsers-chrome.webp)

Chrome åpner rett i et nettleservindu: det er ingen velkomstskjerm eller forespørsel om å logge på, bruksstatistikk og krasjrapporter sendes ikke til Google, og forespørslene om annonsepersonvern er slått av. Du kan fortsatt logge på Google-kontoen din fra profilknappen når som helst hvis du vil ha synkronisering.

Hvis Chrome ikke faller i smak hos deg, sitter du ikke fast med den. Under _Install > Browser_ i Omarchy-menyen finner du [Chromium](https://www.chromium.org/) (den rene åpen kildekode-utgaven Chrome er bygget fra), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) og [Ladybird](https://ladybird.org/) (Edge kun på x86-maskiner). Velg én, så installerer Omarchy den, setter den opp med fornuftige standardinnstillinger og bruker det nåværende temaet ditt på den.

## Slik gjør du én til standard

Å installere en nettleser gjør den ikke til standard. For å bytte går du til _Setup > Defaults > Browser_ og velger én. Den nåværende standarden er merket med en hake, og hvis du velger en nettleser du ikke har ennå, installeres den først.

Fra terminalen er det:

```bash
omarchy default browser firefox
```

Kjør den uten argumenter, så forteller den deg hva som er standard nå. Dette setter standarden for hele systemet, så det er ikke bare Omarchy-hurtigtastene som følger etter. Alt som åpner en lenke, fra en chat-app til en terminalkommando, går til nettleseren du valgte.

## Copy URL og Download Video

Nettleserne i Chromium-familien (Chromium selv, Chrome, Edge, Brave og Brave Origin) leveres med tre Omarchy-utvidelser: to som strekker seg ut av nettleseren og inn i resten av systemet ditt, og én som rydder opp i WhatsApp.

**Copy URL** legger adressen til den nåværende fanen på utklippstavlen med `Alt + Shift + L`. Det går raskere enn å klikke deg inn i adressefeltet og kopiere, og fordi den går gjennom systemets utklippstavle i stedet for nettleserens, får du et Omarchy-varsel som bekrefter det, og URL-en er umiddelbart tilgjengelig i [utklippstavlehistorikken](11-unified-clipboard-history.md) og i alle andre apper. Det finnes også en knapp på verktøylinjen hvis du foretrekker å klikke.

**Download Video** henter videoen som spilles av på siden du ser på, med `Alt + Shift + D`. Den sender URL-en til [yt-dlp](https://github.com/yt-dlp/yt-dlp), så den fungerer på langt mer enn YouTube, og nedlastingen havner i `~/Videos`. Et varsel følger nedlastingen med navn og størrelse, og spiller av videoen når du klikker på det til slutt. Hvis nedlastingen mislykkes, sier den hvorfor og tilbyr å prøve igjen. Sett `OMARCHY_YTDLP_DIR` hvis du heller vil at filene skal havne et annet sted. Se [FAQ](51-faq.md) for hvor du skal legge miljøvariabler.

Begge utvidelsene snakker med Omarchy gjennom en liten hjelper som installeres for deg sammen med nettleseren. Det er den biten som gjør at en video på en nettside kan havne i hjemmekatalogen din og en URL kan havne i utklippstavlehistorikken din, noe en vanlig utvidelse ikke kan gjøre på egen hånd.

**WhatsApp Slim** får WhatsApp Web til å følge systemtemaet ditt og kollapser chattelisten når vinduet er smalt.

Disse finnes kun for Chromium-familien. Firefox og Zen får dem ikke.

## Firefox og Zen

Firefox og Zen er en annen familie, så de får annen behandling: Omarchy setter dem opp med fornuftige standardinnstillinger og setter dem i innebygd Wayland-modus (Wayland er displaysystemet Omarchy kjører på), noe du vil ha for fraksjonell skalering og jevn rulling med styreflaten.

De får ikke Chromium-utvidelsene ovenfor, og de blir ikke tematisert av Omarchy, så de delene av opplevelsen må du sette opp selv.

## Ladybird

Ladybird er en nettleser skrevet fra bunnen av, med sin egen motor i stedet for Chromium eller Firefox sin. Den er fortsatt i alfa, så regn med nettsteder som ikke fungerer ennå, og Omarchy installerer den slik den kommer: ingen utvidelser, intet tema, ingen policyer. Den har heller ikke noe privat vindu, så `Super + Shift + Alt + B` åpner den med en midlertidig profil som slettes når du lukker den. [Webapper](19-web-apps.md) fortsetter å kjøre i Chrome eller Chromium.

## Fjerne én igjen

Alle disse nettleserne, Chrome inkludert, kan fjernes igjen under _Remove > Browser_. Lenker går da til Chrome eller Chromium hvis den andre fortsatt er installert.
