# Browsere

Omarchy leveres med [Google Chrome](https://www.google.com/chrome/) som standardbrowser. `Super + Shift + Return` (eller `Super + Shift + B`) åbner den, og `Super + Shift + Alt + B` åbner et privat vindue. Den er tematiseret, så den matcher resten af dit system, og det er den, enhver [webapp](19-web-apps.md) kører i.

![Google Chrome i Omarchy-temaet, der viser omarchy.org](images/browsers-chrome.webp)

Chrome åbner direkte til et browservindue: der er ingen velkomstskærm eller log ind-prompt, brugsstatistik og fejlrapporter sendes ikke til Google, og promptene om annoncer og privatliv er slået fra. Du kan stadig logge ind på din Google-konto fra profilknappen, når som helst du vil have synkronisering.

Hvis Chrome ikke er din smag, sidder du ikke fast med den. Under _Install > Browser_ i Omarchy-menuen finder du [Chromium](https://www.chromium.org/) (den helt almindelige open source-version, som Chrome er bygget fra), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) og [Ladybird](https://ladybird.org/) (Edge kun på x86-maskiner). Vælg en, så installerer Omarchy den, sætter den op med fornuftige standardindstillinger og anvender dit nuværende tema på den.

## Sådan gør du en til standard

At installere en browser gør den ikke til standard. For at skifte skal du gå til _Setup > Defaults > Browser_ og vælge en. Den nuværende standard er markeret med et flueben, og hvis du vælger en browser, du ikke har endnu, bliver den installeret først.

Fra terminalen er det:

```bash
omarchy default browser firefox
```

Kør den uden argumenter, så fortæller den dig, hvad den nuværende standard er. Dette angiver standarden for hele systemet, så det er ikke kun Omarchys genvejstaster, der følger med. Alt, der åbner et link, fra en chatapp til en terminalkommando, går til den browser, du valgte.

## Copy URL og Download Video

Browsere i Chromium-familien (selve Chromium, Chrome, Edge, Brave og Brave Origin) leveres med tre Omarchy-udvidelser: to, der rækker ud af browseren og ind i resten af dit system, og en, der rydder op i WhatsApp.

**Copy URL** lægger den aktuelle fanes adresse på dit udklipsholder med `Alt + Shift + L`. Det er hurtigere end at klikke i adresselinjen og kopiere, og fordi den går gennem systemets udklipsholder i stedet for browserens, får du en Omarchy-meddelelse, der bekræfter det, og URL'en er med det samme tilgængelig i [udklipsholderhistorikken](11-unified-clipboard-history.md) og enhver anden app. Der er også en knap på værktøjslinjen, hvis du foretrækker at klikke.

**Download Video** henter den video, der afspilles på den side, du kigger på, med `Alt + Shift + D`. Den giver URL'en til [yt-dlp](https://github.com/yt-dlp/yt-dlp), så den virker på langt mere end YouTube, og downloadet ender i `~/Videos`. Fremskridtet vises i den samme skærmvisning, som lydstyrke og lysstyrke bruger, og opdateres på stedet i stedet for at stable meddelelser op. Angiv `OMARCHY_YTDLP_DIR`, hvis du hellere vil have, at filerne ender et andet sted. Se [FAQ](51-faq.md) for, hvor du skal placere miljøvariabler.

Begge udvidelser taler med Omarchy gennem et lille hjælpeprogram, der installeres for dig sammen med browseren. Det er den del, der lader en websides video ende i din hjemmemappe og en URL ende i din udklipsholderhistorik, hvilket en almindelig udvidelse ikke kan gøre på egen hånd.

**WhatsApp Slim** får WhatsApp Web til at følge dit systemtema og folder dens chatliste sammen, når vinduet er smalt.

Disse er kun til Chromium-familien. Firefox og Zen får dem ikke.

## Firefox og Zen

Firefox og Zen tilhører en anden familie, så de får en anden behandling: Omarchy sætter dem op med fornuftige standardindstillinger og skifter dem til indbygget Wayland-tilstand (Wayland er det displaysystem, Omarchy kører på), hvilket du vil have for brøkskalering og jævn rulning med pegefeltet.

De får ikke Chromium-udvidelserne ovenfor, og de tematiseres ikke af Omarchy, så de dele af oplevelsen er op til dig selv at sætte op.

## Ladybird

Ladybird er en browser skrevet fra bunden, med sin egen motor frem for Chromiums eller Firefox'. Den er stadig i alfa, så forvent websteder, der ikke virker endnu, og Omarchy installerer den, som den kommer: ingen udvidelser, intet tema, ingen politikker. Den har heller ikke noget privat vindue, så `Super + Shift + Alt + B` åbner den med en midlertidig profil, der slettes, når du lukker den. [Webapps](19-web-apps.md) bliver ved med at køre i Chrome eller Chromium.

## Sådan fjerner du en igen

Enhver af disse browsere, Chrome inklusive, kan fjernes igen under _Remove > Browser_. Links går derefter til Chrome eller Chromium, hvis den anden stadig er installeret.
