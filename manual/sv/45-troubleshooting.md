# Felsökning

### Jag förstörde mitt system med en uppdatering!

Försök först att [rulla tillbaka ditt system](47-system-snapshots.md) till versionen före din senaste uppdatering. Om det inte fungerar, använd `omarchy-debug` för att dela ditt problem i #omarchy-help på Discord. Och om allt det misslyckas kan du installera om standardkonfigurationerna och paketen med `omarchy-reinstall`.

### Varför är vissa appar så stora på min skärm?

Omarchy utgår från en högupplöst skärm med 2x för GTK- och X11-appar, så det sätter `GDK_SCALE` till 2 tills du väljer en skala i skärmpanelen (`Super + Ctrl + D`). Om du har en 1x-skärm och GTK- eller X11-appar blir överdimensionerade, välj 1x för den i skärmpanelen, eller lägg till `hl.env("GDK_SCALE", "1")` i `~/.config/hypr/monitors.lua` (och starta sedan om alla appar som är överdimensionerade). Se [manualen om skärmar](33-monitors.md).

För Spotify kan du använda `Ctrl + Minus` för att krympa gränssnittet (och `Ctrl + Plus` för att göra det större).

### Varför slutade alla mina Super-tangentbindningar att fungera?

På vissa ASUS ROG- och TUF-laptops är `Fn + Super` en lättmissad kombination som växlar ett lås för Windows-tangenten i firmware (avsett för gaming så att du inte lämnar ett spel av misstag). Ingenting på skärmen talar om att det har hänt. Medan låset är på skickar Super ingenting alls — så varje Omarchy-bindning som använder Super slutar bara fungera, och det ser ut som att Hyprland har gått sönder.

Tryck på `Fn + Super` en gång innan du gräver i `~/.config/hypr/`, och om det inte får Super att fungera igen, tryck en gång till så att du inte lämnar låset på. Det här är inte Fn-lock, som bara ändrar vad F-tangentraden gör.

### Min Wi-Fi, Bluetooth, mitt ljud eller min styrplatta slutade precis fungera

Innan du startar om, prova att starta om det krånglande delsystemet för sig. _Update > Hardware_ i Omarchy-menyn har Wi-Fi, Bluetooth, Audio och Trackpad, och att ladda om ett av dem löser de flesta "det fungerade för fem minuter sedan"-situationerna — ett Bluetooth-headset som inte vill återansluta, en styrplatta som dog efter ett viloläge, ljud som försvann när du kopplade ur en skärm.

### Varför spelar inte mina externa högtalare?

Troligen för att de inte är inställda som primär utgång. Klicka på högtalarikonen på höger sida av baren, så öppnas volympopupen där du kan välja utgångsenhet (och mixa volymer per app också).

### Mina laptophögtalare låter konstigt

På vissa laptops tillämpar Omarchy automatiskt en högtalarjustering som korrigerar de inbyggda högtalarnas frekvensrespons. `omarchy audio tuning status` talar om för dig om en justering är aktiv på din maskin, och `omarchy audio tuning off` stänger av den om du hellre vill höra högtalarna råa.

### Varför kan jag inte logga in eller använda sudo med mitt lösenord?

Du skrev det troligen fel tio gånger och blev utelåst. Utlåsningen hävs av sig själv efter två minuter. Om du inte kan vänta, och det här händer på låsskärmen, kan du trycka på `CTRL + ALT + F2` för att starta en ny TTY där du kan logga in som root, och sedan köra `faillock --reset --user [your-username]`. Det återställer utlåsningen, och sedan är du redo att köra igen.

### Mitt lösenord accepteras, men jag kommer tillbaka till inloggningsskärmen

En trasig sessionsmiljöfil kan hindra skrivbordet från att starta även när ditt lösenord är korrekt. Det här är särskilt värt att kontrollera efter att du har redigerat `~/.config/uwsm/env.d/`.

Tryck på `Ctrl + Alt + F2`, logga in med ditt vanliga användarnamn och lösenord, och inspektera den aktuella uppstartens användarjournal:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Leta efter ett fel som namnger en av dina miljöfiler, till exempel `bad substitution`, strax före ett meddelande om att env-utdatamarkeringen inte hittades. Flytta ut den filen från `env.d` innan du försöker logga in igen. Om felet till exempel namnger `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM hoppar över en fil med ett syntaxfel, men ett fatalt fel som bara visar sig medan filen körs, som `bad substitution`, kan fortfarande hindra skrivbordet från att starta. En rollback av en systemögonblicksbild reparerar inte dessa filer, eftersom `/home` inte rullas tillbaka.

När du kan logga in igen, fixa den sparade kopian innan du flyttar tillbaka den. `sh -n` fångar syntaxfel utan att köra filen, men kan inte fånga alla fel som inträffar när den source:as. Håll en fungerande terminal öppen medan du testar ändringar.

### Varför visas inte mina 1Password-auktoriseringsuppmaningar för 1Password SSH Agent / CLI?

Det här kan hända av 2 anledningar:

För att den utförliga godkännandeuppmaningen ska visas måste Settings > Advanced > Use Hardware Acceleration vara påslaget. _Obs: Det här kräver en omstart för att börja fungera._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Eller om du inte har startat 1Password sedan du startade upp, kommer uppmaningen inte att visas.
