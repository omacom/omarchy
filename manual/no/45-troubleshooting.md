# Feilsøking

### Jeg ødela systemet mitt med en oppdatering!

Prøv først å [rulle tilbake systemet](47-system-snapshots.md) til versjonen før den siste oppdateringen din. Hvis det ikke fungerer, bruk `omarchy-debug` til å dele problemet ditt på #omarchy-help i Discord. Og hvis alt annet slår feil, kan du installere standardkonfigurasjonene og -pakkene på nytt med `omarchy-reinstall`.

### Hvorfor er noen apper så store på skjermen min?

Omarchy forutsetter en 2x-skjerm med høy oppløsning for GTK- og X11-apper, så den setter `GDK_SCALE` til 2 til du velger en skalering i skjermpanelet (`Super + Ctrl + D`). Hvis du bruker en 1x-skjerm og GTK- eller X11-apper blir for store, velg 1x for den i skjermpanelet, eller legg til `hl.env("GDK_SCALE", "1")` i `~/.config/hypr/monitors.lua` (og start deretter alle apper som er for store, på nytt). Se [håndboken om skjermer](33-monitors.md).

For Spotify kan du bruke `Ctrl + Minus` til å krympe grensesnittet (og `Ctrl + Plus` til å gjøre det større).

### Hvorfor sluttet alle Super-tastebindingene mine å virke?

På noen bærbare ASUS ROG- og TUF-maskiner er `Fn + Super` en kombinasjon som er lett å overse, og som slår en fastvarebasert Windows-tastlås av og på (ment for gaming, så du ikke forlater et spill ved et uhell). Ingenting på skjermen forteller deg at det har skjedd. Mens låsen er på, sender Super ingenting i det hele tatt — så alle Omarchy-bindinger som bruker Super, slutter bare å virke, og det ser ut som Hyprland har gått i stykker.

Trykk `Fn + Super` én gang før du begynner å grave i `~/.config/hypr/`, og hvis det ikke får Super tilbake, trykk den igjen så du ikke lar låsen stå på. Dette er ikke Fn-lock, som bare endrer hva F-tasteraden gjør.

### Wi-Fi, Bluetooth, lyden eller styreflaten min sluttet bare å virke

Før du starter på nytt, prøv å starte delsystemet som krangler, på nytt for seg selv. _Update > Hardware_ i Omarchy-menyen har Wi-Fi, Bluetooth, Audio og Trackpad, og å laste inn ett av dem på nytt rydder opp i de fleste «det virket for fem minutter siden»-situasjoner — et Bluetooth-headset som ikke vil koble til igjen, en styreflate som gikk død etter hvilemodus, lyd som forsvant da du koblet fra en skjerm.

### Hvorfor spiller ikke de eksterne høyttalerne mine?

Sannsynligvis fordi de ikke er satt som primærutgang. Klikk på høyttalerikonet på høyre side av linjen, så åpner det volum-popupen der du kan velge utgangsenhet (og mikse volum per app også).

### Høyttalerne på den bærbare maskinen min låter rart

På noen bærbare maskiner bruker Omarchy automatisk en høyttalerjustering som korrigerer frekvensresponsen til de innebygde høyttalerne. `omarchy audio tuning status` forteller deg om en er aktiv på maskinen din, og `omarchy audio tuning off` slår den av hvis du heller vil høre høyttalerne rå.

### Hvorfor kan jeg ikke logge inn eller bruke sudo med passordet mitt?

Du skrev det sannsynligvis feil ti ganger og ble låst ute. Låsen går over av seg selv etter to minutter. Hvis du ikke kan vente, og dette skjer på låseskjermen, kan du trykke `CTRL + ALT + F2` for å starte en ny TTY der du kan logge inn som root, og deretter kjøre `faillock --reset --user [your-username]`. Det tilbakestiller låsen, og så er du klar igjen.

### Passordet mitt godtas, men jeg kommer tilbake til innloggingsskjermen

En ødelagt miljøfil for økten kan hindre skrivebordet i å starte selv når passordet ditt er riktig. Dette er spesielt verdt å sjekke etter at du har redigert `~/.config/uwsm/env.d/`.

Trykk `Ctrl + Alt + F2`, logg inn med vanlig brukernavn og passord, og se på brukerjournalen for gjeldende oppstart:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Se etter en feil som navngir en av miljøfilene dine, for eksempel `bad substitution`, rett før en melding om at env output-merket ikke ble funnet. Flytt den filen ut av `env.d` før du prøver å logge inn igjen. Hvis feilen for eksempel navngir `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM hopper over en fil med en syntaksfeil, men en fatal feil som bare dukker opp mens filen kjøres, som `bad substitution`, kan fortsatt hindre skrivebordet i å starte. En tilbakerulling til et system-snapshot reparerer ikke disse filene, fordi `/home` ikke rulles tilbake.

Når du får logget inn, reparer den lagrede kopien før du flytter den tilbake. `sh -n` fanger syntaksfeil uten å kjøre filen, men kan ikke fange alle feil som oppstår når den sources. Hold en terminal som virker, åpen mens du tester endringer.

### Hvorfor dukker ikke autoriseringsvarslene mine for 1Password SSH Agent / CLI fra 1Password opp?

Dette kan skje av 2 grunner:

For at det utfyllende godkjenningsvarselet skal dukke opp, må Settings > Advanced > Use Hardware Acceleration være slått på. _Merk: Dette krever en omstart for å begynne å virke._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Eller hvis du ikke har startet 1Password siden oppstart, dukker ikke varselet opp.
