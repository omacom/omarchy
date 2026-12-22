# Kommersiella appar & tjänster

Omarchy är mest inriktat på att tillhandahålla fri programvara med öppen källkod, men det är inte religiöst på den punkten. Ibland är den bästa lösningen ett kommersiellt erbjudande, och det är helt okej. Här är några av de alternativ som Omarchy erbjuder en enkel installation för. De flesta finns under _Installera > Tjänst_ i Omarchy-menyn (`Super + Space`).

## 1Password

Att förvara dina lösenord i en lösenordshanterare är bästa praxis. I synnerhet om du arbetar i ett team. Och [1Password](https://1password.com/) är en utmärkt lösning, som också levereras med ett kommandoradsverktyg för att integrera nyckeluppslagningar i skript.

Du startar 1Password med `Super + Shift + /`. Om det inte är installerat ännu drar det snabbkommandot igång installationen först (du kan också använda _Installera > Tjänst > 1Password_ från Omarchy-menyn). Installationsprogrammet installerar också 1Passwords kommandoradsverktyg och konfigurerar 1Password-tillägget för Chrome och Chromium; starta om webbläsaren för att läsa in det.

## Bitwarden

[Bitwarden](https://bitwarden.com/) är alternativet med öppen källkod bland lösenordshanterarna, med en gratisnivå som täcker de flesta personliga behov. Installera det med _Installera > Tjänst > Bitwarden_ från Omarchy-menyn, vilket också installerar Bitwardens kommandoradsverktyg.

## Spotify

[Spotify](https://spotify.com/) är världens mest populära tjänst för strömmande musik. Omarchy levererar den som en [webbapp](19-web-apps.md), vilket ger dig den fullständiga spelaren, mediaknappar och Spotify Connect, men inte nedladdningar offline. Starta den med `Super + Shift + M`.

## Slack

[Slack](https://slack.com/) är där många team chattar, både inom företaget och med externa samarbetspartner. Installera det med _Installera > Tjänst > Slack_ från Omarchy-menyn, så öppnas det så snart det är klart.

## Notion

[Notion](https://www.notion.com/) är en arbetsyta för anteckningar, dokument och projekt. Installera dess skrivbordsapp med _Installera > Tjänst > Notion_ från Omarchy-menyn.

## WeChat

[WeChat](https://www.wechat.com/) är meddelandeappen som större delen av Kina använder, för chatt, samtal och att hålla kontakten med alla som bor där. Installera Tencents officiella Linux-klient med _Installera > Tjänst > WeChat_ från Omarchy-menyn, så öppnas den så snart den är klar. Den är endast tillgänglig på x86-datorer.

## Dropbox

[Dropbox](https://www.dropbox.com/) är ett utmärkt sätt att synkronisera filer mellan datorer och samtidigt ha en säkerhetskopia i molnet. För att konfigurera det väljer du _Installera > Tjänst > Dropbox_ från Omarchy-menyn. Det lägger till en Dropbox-ikon i toppfältet: klicka på den för att logga in, och använd sedan samma panel för att kontrollera ditt lagringsutrymme och öppna nyligen synkroniserade filer.

## Tailscale

[Tailscale](https://tailscale.com/) är ett mesh-VPN: det ansluter alla dina datorer och servrar till ett privat nätverk, ditt tailnet, så att de kan nå varandra säkert över internet. För att konfigurera det väljer du _Installera > Tjänst > Tailscale_ från Omarchy-menyn.

Det får en [panel i toppfältet](09-the-top-bar.md#tailscale-and-dropbox), en webbapp för administrationskonsolen och Taildrop för att skicka filer mellan dina datorer. Se [nätverk](36-networking.md).

## ONCE

[ONCE](https://once.com/) är 37signals serie av programvara som du köper en gång och kör på din egen server, som chattsystemet Campfire. Välj _Installera > Tjänst > ONCE_ från Omarchy-menyn för att installera det, vilket aktiverar dess bakgrundstjänst och tar dig till ONCE:s terminalgränssnitt så att du kan fortsätta därifrån.

## NordVPN

[NordVPN](https://nordvpn.com/) är en vanlig VPN-tjänst som låter din internettrafik komma ut i de flesta regioner runt om i världen. För att konfigurera den väljer du _Installera > Tjänst > NordVPN_ från Omarchy-menyn. Efter den omstart som den begär kör du `nordvpn login` för att autentisera.
