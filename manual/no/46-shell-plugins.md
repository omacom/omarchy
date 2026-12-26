# Shell-plugins

Nesten alt du ser på Omarchy-skrivebordet er en plugin: topplinjen og hver widget på den, panelene som folder seg ned fra den, fullskjermoverleggene som emojivelgeren og utklippstavlebehandleren, selve Omarchy-menyen, låseskjermen og bakgrunnstjenestene som overvåker batteriet ditt og varmer opp skjermen om natten. De kjører alle inne i ett langlivet program kalt `omarchy-shell`, bygget på Quickshell.

Det betyr noe for deg fordi det betyr at du kan slå av deler av skrivebordet, bytte dem ut, legge til dem andre har laget, eller skrive dine egne, uten å røre en linje av Omarchys kildekode.

Det finnes to typer:

- **Innebygde plugins** leveres med Omarchy og ligger i `$OMARCHY_PATH/shell/plugins/`. Id-ene deres starter alle med `omarchy.`, som `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Det prefikset er reservert, så ingen annens plugin kan gjøre krav på det.
- **Tredjeparts-plugins** er alt du legger til selv, dine egne eksperimenter eller noe du fant på nettet. De ligger i `~/.config/omarchy/plugins/`, og får et mer begrenset syn på skallet enn de innebygde får.

## Se hva du har

```
omarchy plugin list
```

Den skriver ut hver plugin med dens id, om den er aktivert, om den er innebygd eller tredjeparts, dens typer og visningsnavnet. Legg til `--json` hvis du skal mate den til noe annet.

## Slå dem av og på

Bruk _Oppsett > Plugins_ i Omarchy-menyen (`Super + Space`), som har Aktiver, Deaktiver, Legg til, Klon og Fjern, hver med en velger som bare tilbyr plugins som gir mening for den handlingen. Eller fra terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Selve linjen er en plugin uten av-tilstand. Det finnes alltid nøyaktig én linje, så du erstatter den ved å aktivere en annen. Hvor widgets plasseres på linjen, er dekket i [topplinjen](09-the-top-bar.md).

## Legge til en plugin noen andre har laget

Start på [plugins.omarchy.org](https://plugins.omarchy.org), markedsplassen for Omarchy shell-plugins. En tredjeparts-plugin er bare et git-repo med en `manifest.json` i roten, så du legger til en med URL-en dens, fra _Oppsett > Plugins > Legg til_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Før den gjør noe som helst, viser den deg URL-en og ber deg bekrefte. Ta det på alvor: en plugin er kode uten sandkasse som kjører inne i skrivebordet ditt, med alt brukerkontoen din kan nå. Omarchy holder autentiseringstjenestene sine utenfor rekkevidde for en tredjeparts-plugin, men det er den eneste muren. Legg bare til repoer du er villig til å kjøre, og les dem før du aktiverer dem.

Å legge til en plugin kopierer bare filer. Den laster ned repoet, sjekker at det er en gyldig plugin, nekter hvis en annen plugin allerede gjør krav på samme id, og flytter den inn i `~/.config/omarchy/plugins/<id>/`. Den kjører aldri noe fra pluginen, utfører aldri en installasjonskrok og ber aldri om sudo. Uten `--enable` spør den om du vil ha den på nå, og du kan si nei og gå og lese koden først.

For å si hvor en linjewidget skal, gir du den en plassering: `--section tray`, `--index 2`, eller `--before`/`--after` en annen widget. Det slår den på akkurat der, uten å spørre.

### Oppdatere

```
omarchy plugin update acme.weather
omarchy plugin update
```

Uten id oppdaterer den hver plugin du har lagt til fra git. Den viser deg diffen før den tar den i bruk, nekter å oppdatere hvis du har lokale endringer den ikke kan fast-forwarde forbi, og ruller tilbake hvis den nye versjonen ikke består valideringen.

### Fjerne

```
omarchy plugin remove acme.weather
```

Fjerning deaktiverer pluginen først, og sletter den deretter hvis den kom fra git (repoet er fortsatt på nettet), eller avlenker den hvis den er en symlink. En håndlaget pluginmappe uten git-repo flyttes til en tidsstemplet sikkerhetskopi inne i pluginmappen i stedet for å bli slettet helt.

## Klone en innebygd for å endre den

Dette er favorittdelen min. Hvis du vil endre hvordan en innebygd widget oppfører seg, ikke rediger filene under `$OMARCHY_PATH`. De tilhører pakken, og neste oppdatering vil overskrive dem. Klon den i stedet:

```
omarchy plugin clone omarchy.clock
```

Det kopierer hele pluginen til `~/.config/omarchy/plugins/dhh.clock` (brukernavnet ditt, ikke mitt), gir den nytt navn til "My Clock", aktiverer den og bytter skallet over fra den innebygde til kopien din, mens den beholder en eksisterende linjewidgets posisjon og innstillinger. Legg til `--edit` for å åpne den nye mappen i `$EDITOR` med en gang, som er det menyens _Oppsett > Plugins > Klon_ gjør for deg.

Brukernavnprefikset gjør klonens id til din, så deling av den kolliderer ikke med noen annens. Alt som refererte til `omarchy.clock`, rutes til klonen din, så ingenting annet trenger å oppdateres. Og hvis du roter det til, setter `omarchy plugin remove dhh.clock` den innebygde tilbake.

Å lagre en fil hvor som helst under `~/.config/omarchy/plugins/` laster pluginen på nytt automatisk, så du kan la editoren stå åpen og se endringene dine slå inn.

## Skrive dine egne

En plugin er en mappe med en `manifest.json` og litt QML, språket Quickshell-grensesnitt er skrevet i. Manifestet deklarerer `schemaVersion: 1`, en `id`, `name`, `version`, én eller flere `kinds`, og et `entryPoints`-objekt som peker på QML-filen for hver type:

| Type | Hva det er |
|------|------------|
| `bar-widget` | En komponent den aktive linjen kan slippe inn i en seksjon |
| `panel` | Et vedvarende eller fremkalt flytende vindu |
| `overlay` | Et fullskjermoverlegg |
| `menu` | En fremkalt menyflate |
| `service` | En hodeløs singleton uten UI |
| `bar` | En full linje som erstatter den innebygde |

En plugin kan deklarere flere typer på en gang: mediapluginen er både en `service` og en `bar-widget`. Linjewidgets får en ekstra `barWidget`-blokk med et visningsnavn, en kategori, en valgfri `defaultSection`, og `allowMultiple`, som sier om det gir mening å ha mer enn én på linjen. De fleste widgets setter den til `false`; avstandsstykker og indikatorer setter den til `true`.

Før du publiserer noe, sjekk det:

```
omarchy plugin validate ./my-plugin
```

Det kjører de samme sjekkene som skallet gjør ved innlastingstid: skjemaversjonen, de påkrevde feltene, en id som ikke er reservert, inngangspunkter som er trygge relative stier og faktisk finnes, et inngangspunkt for hver type du har gjort krav på, og ingen symlinks noe sted inne i mappen.

For pluginutvikling, se [shell-referansen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [katalogen over førsteparts-plugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hva tredjeparts-plugins kan og ikke kan gjøre

- En tredjeparts-plugin får et grensesnitt avgrenset til sin egen tjeneste og livssyklus, uten direkte tilgang til autentiseringstjenester. Visuelle plugins deler fortsatt skallets QML-scene, og all pluginkode kjører med alt brukerkontoen din kan nå.
- En klon av en innebygd beholder bare konfigurasjonen og UI-kallene originalen trengte.
- En erstatningslinje kan vise installerte widgets, men en tredjepartswidget som avhenger av sin egen bakgrunnstjeneste, kan ha redusert funksjonalitet der, fordi linjen ikke har lov til å be om en annen plugins levende tjeneste. Bytt tilbake til den innebygde `omarchy.bar` hvis en slik widget trenger følgetjenesten sin.

### Hvordan aktivert tilstand lagres

Aktivert tilstand ligger i `~/.config/omarchy/shell.json`. En tredjeparts-plugin er aktivert nøyaktig når dens id dukker opp et sted i den filen: som en oppføring i linjeoppsettet, som en oppføring i `plugins[]`, eller som `bar.id`. Innebygde plugins som ikke er linjewidgets, er motsatt: de er på som standard og slås bare av ved å bli listet i `disabledPlugins[]`.

## Dele dine med verden

Når du har laget noe du liker, legg det i et offentlig git-repo. Det er hele distribusjonsmekanismen: hvem som helst kan da kjøre `omarchy plugin add` mot URL-en din og ha det kjørende på sekunder.

For å hjelpe folk med å faktisk finne den, list den på [plugins.omarchy.org](https://plugins.omarchy.org). Det er også det første stedet å se når du lurer på om noen allerede har bygget widgeten du er i ferd med å skrive. Bla gjennom den før du starter!
