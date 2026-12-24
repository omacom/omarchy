# Nettlesere

Omarchy leveres med [Google Chrome](https://www.google.com/chrome/) som standardnettleser. `Super + Shift + Return` (eller `Super + Shift + B`) åpner den, og `Super + Shift + Alt + B` åpner et privat vindu. Den er tematisert for å matche resten av systemet ditt, og det er den alle [webapper](19-web-apps.md) kjører i.

![Google Chrome i Omarchy-temaet som viser omarchy.org](images/browsers-chrome.webp)

Chrome åpner rett i et nettleservindu: det er ingen velkomstskjerm eller påloggingsmelding, bruksstatistikk og krasjrapporter sendes ikke til Google, og meldingene om annonsepersonvern er slått av. Du kan fortsatt logge på Google-kontoen din fra profilknappen når du vil ha synkronisering.

Hvis Chrome ikke er i din smak, er du ikke låst til den. Under _Install > Browser_ i Omarchy-menyen finner du [Chromium](https://www.chromium.org/) (den enkle åpen kildekode-versjonen Chrome er laget av), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) og [Ladybird](https://ladybird.org/) (Edge bare på x86-maskiner). Velg en, så installerer Omarchy den, setter den opp med fornuftige standardvalg og bruker ditt nåværende tema på den.

## Å gjøre en til standard

Å installere en nettleser gjør den ikke til standard. For å bytte går du til _Setup > Defaults > Browser_ og velger en. Den nåværende standarden er merket med en hake, og hvis du velger en nettleser du ikke har ennå, installeres den først.

Fra terminalen er det:

```bash
omarchy default browser firefox
```

Kjør den uten argument, så forteller den deg hva som er standard nå. Dette setter standarden for hele systemet, så det er ikke bare Omarchy-hurtigtastene som følger med. Alt som åpner en lenke, fra en chat-app til en terminalkommando, går til nettleseren du valgte.

## Copy URL og Download Video

Nettleserne i Chromium-familien (Chromium selv, Chrome, Edge, Brave og Brave Origin) leveres med tre Omarchy-utvidelser: to som strekker seg ut av nettleseren og inn i resten av systemet ditt, og én som rydder opp i WhatsApp.

**Copy URL** legger adressen til den nåværende fanen på utklippstavlen din med `Alt + Shift + L`. Det er raskere enn å klikke seg inn i adressefeltet og kopiere, og fordi det går gjennom systemets utklippstavle i stedet for nettleserens, får du et Omarchy-varsel som bekrefter det, og URL-en er umiddelbart tilgjengelig i [utklippstavlehistorikken](11-unified-clipboard-history.md) og alle andre apper. Det finnes en verktøylinjeknapp også, hvis du foretrekker å klikke.

**Download Video** henter videoen som spilles av på siden du ser på, med `Alt + Shift + D`. Den leverer URL-en til [yt-dlp](https://github.com/yt-dlp/yt-dlp), så den fungerer på langt mer enn YouTube, og nedlastingen havner i `~/Videos`. Fremdriften vises i den samme skjermvisningen som volum og lysstyrke bruker, og oppdateres på stedet i stedet for å hope seg opp som varsler. Sett `OMARCHY_YTDLP_DIR` hvis du heller vil at filene skal havne et annet sted. Se [FAQ](51-faq.md) for hvor du putter miljøvariabler.

Begge utvidelsene snakker med Omarchy gjennom en liten hjelper som installeres for deg sammen med nettleseren. Det er den biten som lar en video fra en nettside havne i hjemmekatalogen din og en URL havne i utklippstavlehistorikken din, noe en vanlig utvidelse ikke kan gjøre på egen hånd.

**WhatsApp Slim** får WhatsApp Web til å følge systemtemaet ditt og kollapser chattelisten sin når vinduet er smalt.

Disse er bare for Chromium-familien. Firefox og Zen får dem ikke.

## Firefox og Zen

Firefox og Zen er en annen familie, så de får annen behandling: Omarchy setter dem opp med fornuftige standardvalg og bytter dem til innebygd Wayland-modus (Wayland er skjermsystemet Omarchy kjører på), noe du vil ha for brøkskalering og jevn rulling med styreflaten.

De får ikke Chromium-utvidelsene ovenfor, og de er ikke tematisert av Omarchy, så de delene av opplevelsen må du sette opp selv.

## Ladybird

Ladybird er en nettleser skrevet fra bunnen av, med sin egen motor i stedet for Chromium sin eller Firefox sin. Den er fortsatt i alfa, så forvent nettsteder som ikke fungerer ennå, og Omarchy installerer den som den er: ingen utvidelser, intet tema, ingen policyer. Den har heller ikke noe privat vindu, så `Super + Shift + Alt + B` åpner den med en midlertidig profil som slettes når du lukker den. [Webapper](19-web-apps.md) fortsetter å kjøre i Chrome eller Chromium.

## Å fjerne en igjen

Alle disse nettleserne, Chrome inkludert, kan fjernes igjen under _Remove > Browser_. Lenker går da til Chrome eller Chromium hvis den andre fortsatt er installert.
