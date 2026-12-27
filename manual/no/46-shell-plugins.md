# Skalltillegg

Nesten alt du ser på Omarchy-skrivebordet er et tillegg: topplinjen og hver eneste widget på den, panelene som feller seg ned fra den, fullskjermoverleggene som emoji-velgeren og utklippstavlebehandleren, selve Omarchy-menyen, låseskjermen og bakgrunnstjenestene som følger med på batteriet ditt og varmer opp skjermen om kvelden. Alle kjører de inne i ett langlivet program som heter `omarchy-shell`, bygget på Quickshell.

Det betyr noe for deg fordi det betyr at du kan slå av deler av skrivebordet, bytte dem ut, legge til tillegg andre har laget, eller skrive dine egne, uten å røre en eneste linje av Omarchys kildekode.

Det finnes to typer:

- **Innebygde tillegg** følger med Omarchy og ligger i `$OMARCHY_PATH/shell/plugins/`. Id-ene deres starter alle med `omarchy.`, som `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Det prefikset er reservert, så ingen andres tillegg kan gjøre krav på det.
- **Tredjepartstillegg** er alt du legger til selv, dine egne eksperimenter eller noe du fant på nettet. De ligger i `~/.config/omarchy/plugins/`, og får et mer begrenset syn på skallet enn de innebygde får.

## Se hva du har

```
omarchy plugin list
```

Den skriver ut hvert tillegg med id-en, om det er aktivert, om det er innebygd eller fra en tredjepart, typene det har, og visningsnavnet. Legg til `--json` hvis du skal mate det inn i noe annet.

## Slå dem av og på

Bruk _Oppsett > Tillegg_ i Omarchy-menyen (`Super + Space`), som har Aktiver, Deaktiver, Legg til, Klon og Fjern, hver med en velger som bare tilbyr tilleggene som gir mening for den handlingen. Eller fra terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Selve topplinjen er et tillegg uten av-tilstand. Det finnes alltid nøyaktig én topplinje, så du erstatter den ved å aktivere en annen. Hvor widgeter sitter på topplinjen, er dekket i [topplinjen](09-the-top-bar.md).

Omarchys autorisasjonsforespørsler på skrivebordet (Polkit) trenger låseskjermen for å bekrefte at du er låst opp. Hvis du deaktiverer `omarchy.lock` uten en fungerende erstatning, avviser skrivebordet forespørsler uten å vise en forespørsel, selv mens du bruker skrivebordet. Kjør `omarchy plugin enable omarchy.lock` og prøv handlingen på nytt. Dette endrer ikke hvordan `sudo` fungerer i en terminal.

## Legge til et tillegg noen andre har laget

Start på [plugins.omarchy.org](https://plugins.omarchy.org), markedsplassen for tillegg til Omarchy-skallet. Et tredjepartstillegg er bare et git-repo med en `manifest.json` i roten, så du legger til ett med URL-en dets, fra _Oppsett > Tillegg > Legg til_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Før det gjør noe som helst, viser det deg URL-en og ber deg bekrefte. Ta det på alvor: et tillegg er kode uten sandkasse som kjører inne i skrivebordet ditt, med alt brukerkontoen din kan nå. Omarchy holder autentiseringstjenestene sine utenfor rekkevidde for et tredjepartstillegg, men det er den eneste muren. Legg bare til repoer du er villig til å kjøre, og les dem før du aktiverer dem.

Å legge til et tillegg kopierer bare filer. Det laster ned repoet, kontrollerer at det er et gyldig tillegg, nekter hvis et annet tillegg allerede gjør krav på samme id, og flytter det inn i `~/.config/omarchy/plugins/<id>/`. Det kjører aldri noe fra tillegget, kjører aldri en installasjonshook, og ber aldri om sudo. Uten `--enable` spør det om du vil ha det på nå, og du kan si nei og gå og lese koden først.

For å si hvor en widget på topplinjen skal, gir du den en plassering: `--section tray`, `--index 2`, eller `--before`/`--after` en annen widget. Det slår den på akkurat der, uten å spørre.

### Oppdatere

```
omarchy plugin update acme.weather
omarchy plugin update
```

Uten id oppdaterer den hvert tillegg du la til fra git. Den viser deg diffen før den tas i bruk, nekter å oppdatere hvis du har lokale endringer som hindrer en fast-forward, og ruller tilbake hvis den nye versjonen ikke består valideringen.

### Fjerne

```
omarchy plugin remove acme.weather
```

Å fjerne deaktiverer tillegget først, og sletter det deretter hvis det kom fra git (repoet er fortsatt på nettet), eller avlenker det hvis det er en symlink. En mappe med et tillegg du har laget selv, uten git-repo, blir flyttet til en tidsstemplet sikkerhetskopi inne i tilleggsmappen i stedet for å bli slettet helt.

## Klone et innebygd tillegg for å endre det

Dette er favorittdelen min. Hvis du vil endre hvordan en innebygd widget oppfører seg, ikke rediger filene under `$OMARCHY_PATH`. De tilhører pakken, og neste oppdatering vil overskrive dem. Klon den i stedet:

```
omarchy plugin clone omarchy.clock
```

Det kopierer hele tillegget inn i `~/.config/omarchy/plugins/dhh.clock` (brukernavnet ditt, ikke mitt), gir det nytt navn til "Min klokke", aktiverer det, og bytter skallet over fra det innebygde til kopien din, og beholder posisjonen og innstillingene til en eksisterende widget på topplinjen. Legg til `--edit` for å åpne den nye mappen i `$EDITOR` med en gang, noe menyens _Oppsett > Tillegg > Klon_ gjør for deg.

Prefikset med brukernavn holder id-en til klonen din din, så det å dele den kolliderer ikke med noen andres. Alt som refererte til `omarchy.clock`, rutes til klonen din, så ingenting annet trenger å oppdateres. Og hvis du roter det til, setter `omarchy plugin remove dhh.clock` det innebygde tilbake.

Å lagre en fil hvor som helst under `~/.config/omarchy/plugins/` laster tillegget på nytt automatisk, så du kan la editoren stå åpen og se endringene dine lande.

## Skrive ditt eget

Et tillegg er en mappe med en `manifest.json` og noe QML, språket Quickshell-grensesnitt er skrevet i. Manifestet erklærer `schemaVersion: 1`, en `id`, `name`, `version`, én eller flere `kinds`, og et `entryPoints`-objekt som peker på QML-filen for hver type:

| Type | Hva det er |
|------|------------|
| `bar-widget` | En komponent som den aktive topplinjen kan plassere i en seksjon |
| `panel` | Et vedvarende eller fremkalt flytende vindu |
| `overlay` | Et fullskjermoverlegg |
| `menu` | En fremkalt menyflate |
| `service` | En singleton som kjører i bakgrunnen uten brukergrensesnitt |
| `bar` | En full topplinje som erstatter den innebygde |

Et tillegg kan erklære flere typer samtidig: medietillegget er både en `service` og en `bar-widget`. Widgeter til topplinjen får en ekstra `barWidget`-blokk med et visningsnavn, en kategori, en valgfri `defaultSection`, og `allowMultiple`, som sier om det gir mening å ha mer enn én på topplinjen. De fleste widgeter setter den til `false`; avstandselementer og indikatorer setter den til `true`.

Før du publiserer noe, sjekk det:

```
omarchy plugin validate ./my-plugin
```

Det kjører de samme kontrollene som skallet gjør ved lasting: skjemaversjonen, de påkrevde feltene, en id som ikke er reservert, inngangspunkter som er trygge relative stier og faktisk finnes, et inngangspunkt for hver type du gjorde krav på, og ingen symlinker noe sted inne i mappen.

For utvikling av tillegg, se [skallreferansen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [katalogen over førstepartstillegg](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hva tredjepartstillegg kan og ikke kan gjøre

- Et tredjepartstillegg får et grensesnitt avgrenset til sin egen tjeneste og livssyklus, uten direkte tilgang til autentiseringstjenester. Visuelle tillegg deler fortsatt QML-scenen til skallet, og all tilleggskode kjører med alt brukerkontoen din kan nå.
- En klone av et innebygd tillegg beholder bare konfigurasjons- og UI-kallene originalen trengte.
- En erstatningstopplinje kan vise installerte widgeter, men en tredjepartswidget som avhenger av sin egen bakgrunnstjeneste, kan ha redusert funksjonalitet der, fordi topplinjen ikke får lov til å be om en annen tilleggs aktive tjeneste. Bytt tilbake til den innebygde `omarchy.bar` hvis en slik widget trenger følgetjenesten sin.

### Hvordan aktiveringsstatus lagres

Aktiveringsstatus ligger i `~/.config/omarchy/shell.json`. Et tredjepartstillegg er aktivert nøyaktig når id-en dets dukker opp et sted i den filen: som en oppføring i oppsettet til topplinjen, som en oppføring i `plugins[]`, eller som `bar.id`. Innebygde tillegg som ikke er widgeter til topplinjen, er motsatt: de er på som standard og slås bare av ved å bli listet i `disabledPlugins[]`.

## Dele ditt med verden

Når du har laget noe du liker, legg det i et offentlig git-repo. Det er hele distribusjonsmekanismen: hvem som helst kan da kjøre `omarchy plugin add` mot URL-en din og ha det kjørende på sekunder.

For å hjelpe folk med faktisk å finne det, list det på [plugins.omarchy.org](https://plugins.omarchy.org). Det er også det første stedet å se når du lurer på om noen allerede har bygget widgeten du er i ferd med å skrive. Bla gjennom den før du begynner!
