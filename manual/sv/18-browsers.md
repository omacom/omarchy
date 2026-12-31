# Webbläsare

Omarchy levereras med [Google Chrome](https://www.google.com/chrome/) som standardwebbläsare. `Super + Shift + Return` (eller `Super + Shift + B`) öppnar den, och `Super + Shift + Alt + B` öppnar ett privat fönster. Den är temad för att matcha resten av ditt system, och det är den som varje [webbapp](19-web-apps.md) körs i.

![Google Chrome i Omarchy-temat som visar omarchy.org](images/browsers-chrome.webp)

Chrome öppnas direkt till ett webbläsarfönster: det finns ingen välkomstskärm eller inloggningsuppmaning, användningsstatistik och kraschrapporter skickas inte till Google, och uppmaningarna om annonsintegritet är avstängda. Du kan fortfarande logga in på ditt Google-konto från profilknappen när du vill ha synkronisering.

Om Chrome inte är din smak är du inte fast med den. Under _Install > Browser_ i Omarchy-menyn hittar du [Chromium](https://www.chromium.org/) (det rena bygget med öppen källkod som Chrome är gjord av), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) och [Ladybird](https://ladybird.org/) (Edge endast på x86-maskiner). Välj en så installerar Omarchy den, ställer in den med förnuftiga standardinställningar och tillämpar ditt nuvarande tema på den.

## Gör en till standard

Att installera en webbläsare gör den inte till standard. För att byta går du till _Setup > Defaults > Browser_ och väljer en. Den nuvarande standardwebbläsaren är markerad med en bock, och väljer du en webbläsare du inte har ännu installeras den först.

Från terminalen är det:

```bash
omarchy default browser firefox
```

Kör den utan argument så berättar den vilken som är den nuvarande standardwebbläsaren. Det här ställer in standarden för hela systemet, så det är inte bara Omarchys snabbtangenter som följer med. Allt som öppnar en länk, från en chattapp till ett terminalkommando, går till webbläsaren du valde.

## Copy URL och Download Video

Webbläsarna i Chromium-familjen (själva Chromium, Chrome, Edge, Brave och Brave Origin) levereras med tre Omarchy-tillägg: två som sträcker sig ut ur webbläsaren och in i resten av ditt system, och ett som städar upp WhatsApp.

**Copy URL** lägger den aktuella flikens adress på ditt urklipp med `Alt + Shift + L`. Det går snabbare än att klicka i adressfältet och kopiera, och eftersom det går via systemets urklipp i stället för webbläsarens får du en Omarchy-avisering som bekräftar det, och URL:en är omedelbart tillgänglig i [urklippshistoriken](11-unified-clipboard-history.md) och varje annan app. Det finns en knapp i verktygsfältet också, om du föredrar att klicka.

**Download Video** hämtar videon som spelas på sidan du tittar på med `Alt + Shift + D`. Den lämnar över URL:en till [yt-dlp](https://github.com/yt-dlp/yt-dlp), så den fungerar på betydligt fler ställen än YouTube, och nedladdningen hamnar i `~/Videos`. En avisering följer nedladdningen med dess namn och storlek, och spelar upp videon när du klickar på den i slutet. Om nedladdningen misslyckas berättar den varför och erbjuder att försöka igen. Ställ in `OMARCHY_YTDLP_DIR` om du hellre vill att filerna hamnar någon annanstans. Se [FAQ](51-faq.md) för var du lägger miljövariabler.

Båda tilläggen pratar med Omarchy via en liten hjälpare som installeras åt dig tillsammans med webbläsaren. Det är den biten som låter en webbsidas video hamna i din hemkatalog och en URL hamna i din urklippshistorik, vilket ett vanligt tillägg inte kan göra på egen hand.

**WhatsApp Slim** får WhatsApp Web att följa ditt systemtema och fäller ihop dess chattlista när fönstret är smalt.

De här är endast för Chromium-familjen. Firefox och Zen får dem inte.

## Firefox och Zen

Firefox och Zen är en annan familj, så de får annan behandling: Omarchy ställer in dem med förnuftiga standardinställningar och växlar dem till inbyggt Wayland-läge (Wayland är det displaysystem Omarchy kör på), vilket du vill ha för fraktionell skalning och mjuk rullning med styrplattan.

De får inte Chromium-tilläggen ovan, och de temas inte av Omarchy, så de delarna av upplevelsen får du ställa in själv.

## Ladybird

Ladybird är en webbläsare skriven från grunden, med sin egen motor i stället för Chromiums eller Firefox. Den är fortfarande i alfa, så räkna med webbplatser som inte fungerar ännu, och Omarchy installerar den som den kommer: inga tillägg, inget tema, inga policyer. Den har inget privat fönster heller, så `Super + Shift + Alt + B` öppnar den med en tillfällig profil som raderas när du stänger den. [Webbappar](19-web-apps.md) fortsätter att köras i Chrome eller Chromium.

## Ta bort en igen

Vilken som helst av de här webbläsarna, Chrome inkluderad, kan tas bort igen under _Remove > Browser_. Länkar går sedan till Chrome eller Chromium om den andra fortfarande är installerad.
