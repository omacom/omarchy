# Browsere

Omarchy leveres med [Google Chrome](https://www.google.com/chrome/) som standardbrowser. `Super + Shift + Return` (eller `Super + Shift + B`) åbner den, og `Super + Shift + Alt + B` åbner et privat vindue. Den er tematiseret, så den matcher resten af dit system, og det er den, alle [webapps](19-web-apps.md) kører i.

![Google Chrome i Omarchy-temaet, der viser omarchy.org](images/browsers-chrome.webp)

Chrome åbner direkte i et browservindue: der er ingen velkomstskærm eller opfordring til at logge ind, brugsstatistik og nedbrudsrapporter sendes ikke til Google, og promptene om annoncebeskyttelse er slået fra. Du kan stadig logge ind på din Google-konto fra profilknappen, når som helst du vil have synkronisering.

Hvis Chrome ikke er din smag, er du ikke låst fast til den. Under _Install > Browser_ i Omarchy-menuen finder du [Chromium](https://www.chromium.org/) (den rene open source-version, som Chrome er bygget ud fra), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) og [Ladybird](https://ladybird.org/) (Edge kun på x86-maskiner). Vælg én, så installerer Omarchy den, sætter den op med fornuftige standardindstillinger og anvender dit nuværende tema på den.

## At gøre en til standard

At installere en browser gør den ikke automatisk til standard. For at skifte skal du gå til _Setup > Defaults > Browser_ og vælge en. Den nuværende standard er markeret med et flueben, og hvis du vælger en browser, du ikke har endnu, bliver den installeret først.

Fra terminalen er det:

```bash
omarchy default browser firefox
```

Kør den uden argument, så fortæller den dig den nuværende standard. Det sætter standarden for hele systemet, så det er ikke kun Omarchys genvejstaster, der følger med. Alt, der åbner et link, fra en chatapp til en terminalkommando, går til den browser, du har valgt.

## Copy URL og Download Video

Browserne i Chromium-familien (Chromium selv, Chrome, Edge, Brave og Brave Origin) leveres med tre Omarchy-udvidelser: to, der rækker ud af browseren og ind i resten af dit system, og en, der rydder op i WhatsApp.

**Copy URL** lægger den aktuelle fanes adresse på dit udklipsholder med `Alt + Shift + L`. Det er hurtigere end at klikke ind i adresselinjen og kopiere, og fordi den går gennem systemets udklipsholder i stedet for browserens, får du en Omarchy-besked, der bekræfter det, og URL'en er straks tilgængelig i [udklipshistorikken](11-unified-clipboard-history.md) og alle andre apps. Der er også en knap på værktøjslinjen, hvis du hellere vil klikke.

**Download Video** henter den video, der afspilles på den side, du kigger på, med `Alt + Shift + D`. Den giver URL'en videre til [yt-dlp](https://github.com/yt-dlp/yt-dlp), så den virker på langt mere end YouTube, og downloaden lander i `~/Videos`. En besked følger downloaden med dens navn og størrelse og afspiller videoen, når du klikker på den til sidst. Hvis downloaden mislykkes, fortæller den hvorfor og tilbyder at prøve igen. Sæt `OMARCHY_YTDLP_DIR`, hvis du hellere vil have filerne et andet sted hen. Se [FAQ](51-faq.md) for, hvor du skal lægge miljøvariabler.

Begge udvidelser taler med Omarchy via en lille hjælper, der installeres for dig sammen med browseren. Det er den del, der lader en websides video ende i din hjemmemappe og en URL ende i din udklipshistorik, hvilket en normal udvidelse ikke kan gøre på egen hånd.

**WhatsApp Slim** får WhatsApp Web til at følge dit systemtema og folder dens chatliste sammen, når vinduet er smalt.

Disse er kun til Chromium-familien. Firefox og Zen får dem ikke.

## Firefox og Zen

Firefox og Zen er en anden familie, så de får en anden behandling: Omarchy sætter dem op med fornuftige standardindstillinger og skifter dem til native Wayland-tilstand (Wayland er det displaysystem, Omarchy kører på), hvilket du vil have til fraktioneret skalering og jævn trackpad-rulning.

De får ikke Chromium-udvidelserne ovenfor, og de tematiseres ikke af Omarchy, så de dele af oplevelsen må du selv sætte op.

## Ladybird

Ladybird er en browser skrevet fra bunden, med sin egen motor i stedet for Chromiums eller Firefox'. Den er stadig i alpha, så forvent websteder, der endnu ikke virker, og Omarchy installerer den, som den kommer: ingen udvidelser, intet tema, ingen politikker. Den har heller ikke noget privat vindue, så `Super + Shift + Alt + B` åbner den med en midlertidig profil, der slettes, når du lukker den. [Webapps](19-web-apps.md) fortsætter med at køre i Chrome eller Chromium.

## At fjerne en igen

Enhver af disse browsere, Chrome inklusive, kan fjernes igen under _Remove > Browser_. Links går derefter til Chrome eller Chromium, hvis den anden stadig er installeret.
