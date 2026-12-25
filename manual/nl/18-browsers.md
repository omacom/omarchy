# Browsers

Omarchy wordt geleverd met [Google Chrome](https://www.google.com/chrome/) als standaardbrowser. Met `Super + Shift + Return` (of `Super + Shift + B`) open je hem, en met `Super + Shift + Alt + B` open je een privévenster. Hij krijgt een thema dat past bij de rest van je systeem, en elke [webapp](19-web-apps.md) draait erin.

![Google Chrome in het Omarchy-thema met omarchy.org](images/browsers-chrome.webp)

Chrome opent direct in een browservenster: er is geen welkomstscherm of aanmeldprompt, gebruiksstatistieken en crashrapporten worden niet naar Google gestuurd, en de advertentie-privacyprompts zijn uitgeschakeld. Je kunt je nog steeds aanmelden bij je Google-account via de profielknop wanneer je synchronisatie wilt.

Als Chrome je smaak niet is, zit je er niet aan vast. Onder _Install > Browser_ in het Omarchy-menu vind je [Chromium](https://www.chromium.org/) (de gewone open-source build waar Chrome van gemaakt is), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) en [Ladybird](https://ladybird.org/) (Edge alleen op x86-machines). Kies er één en Omarchy installeert hem, stelt hem in met verstandige standaardinstellingen en past je huidige thema erop toe.

## Er één als standaard instellen

Een browser installeren maakt hem nog niet de standaard. Om te wisselen ga je naar _Setup > Defaults > Browser_ en kies je er één. De huidige standaard is gemarkeerd met een vinkje, en als je een browser kiest die je nog niet hebt, wordt die eerst geïnstalleerd.

Vanuit de terminal is het:

```bash
omarchy default browser firefox
```

Voer het uit zonder argument en het vertelt je de huidige standaard. Dit stelt de standaard in voor het hele systeem, dus niet alleen de sneltoetsen van Omarchy volgen mee. Alles wat een link opent, van een chatapp tot een terminalopdracht, gaat naar de browser die je hebt gekozen.

## Copy URL en Download Video

De browsers uit de Chromium-familie (Chromium zelf, Chrome, Edge, Brave en Brave Origin) worden geleverd met drie Omarchy-extensies: twee die vanuit de browser reiken naar de rest van je systeem, en één die WhatsApp opruimt.

**Copy URL** zet het adres van het huidige tabblad op je klembord met `Alt + Shift + L`. Dat is sneller dan in de adresbalk klikken en kopiëren, en omdat het via het systeemklembord gaat in plaats van dat van de browser, krijg je een Omarchy-melding ter bevestiging en is de URL direct beschikbaar in de [klembordgeschiedenis](11-unified-clipboard-history.md) en elke andere app. Er is ook een werkbalkknop, als je liever klikt.

**Download Video** pakt de video die speelt op de pagina waar je naar kijkt met `Alt + Shift + D`. Hij geeft de URL door aan [yt-dlp](https://github.com/yt-dlp/yt-dlp), dus het werkt op veel meer dan alleen YouTube, en de download belandt in `~/Videos`. Een melding volgt de download met de naam en grootte ervan, en speelt de video af wanneer je er aan het einde op klikt. Als de download mislukt, staat er waarom en wordt aangeboden het opnieuw te proberen. Stel `OMARCHY_YTDLP_DIR` in als je de bestanden liever ergens anders heen laat gaan. Zie de [FAQ](51-faq.md) voor waar je omgevingsvariabelen plaatst.

Beide extensies praten met Omarchy via een kleine helper die samen met de browser voor je wordt geïnstalleerd. Dat is het stukje waardoor de video van een webpagina in je thuismap kan belanden en een URL in je klembordgeschiedenis kan belanden, wat een normale extensie in haar eentje niet kan.

**WhatsApp Slim** laat WhatsApp Web je systeemthema volgen en klapt de chatlijst in wanneer het venster smal is.

Deze zijn alleen voor de Chromium-familie. Firefox en Zen krijgen ze niet.

## Firefox en Zen

Firefox en Zen zijn een andere familie, dus ze krijgen een andere behandeling: Omarchy stelt ze in met verstandige standaardinstellingen en schakelt ze over naar de native Wayland-modus (Wayland is het weergavesysteem waarop Omarchy draait), wat je wilt voor fractionele schaling en soepel scrollen met het trackpad.

Ze krijgen de Chromium-extensies hierboven niet, en ze krijgen geen thema van Omarchy, dus die delen van de ervaring moet je zelf instellen.

## Ladybird

Ladybird is een browser die vanaf nul is geschreven, met een eigen engine in plaats van die van Chromium of Firefox. Hij is nog in alfa, dus verwacht sites die nog niet werken, en Omarchy installeert hem zoals hij komt: geen extensies, geen thema, geen beleidsregels. Hij heeft ook geen privévenster, dus `Super + Shift + Alt + B` opent hem met een tijdelijk profiel dat wordt verwijderd wanneer je hem sluit. [Webapps](19-web-apps.md) blijven draaien in Chrome of Chromium.

## Er weer één verwijderen

Elk van deze browsers, Chrome inbegrepen, kun je weer verwijderen onder _Remove > Browser_. Links gaan dan naar Chrome of Chromium als de andere nog geïnstalleerd is.
