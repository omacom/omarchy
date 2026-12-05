# Skalltillegg

Skrivebordet i Omarchy kjører som én langlivet Quickshell-prosess kalt `omarchy-shell`, og nesten alt du ser på skjermen, er et tillegg inni den. Topplinjen er et tillegg. Det samme er panelene som faller ned fra den, fullskjermsoverleggene som emojivelgeren og utklippstavlebehandleren, selve Omarchy-menyen, låseskjermen, polkit-dialogen og de hodeløse tjenestene som passer på batteriet ditt og varmer opp skjermen om natten.

Det er ikke bare en implementasjonsdetalj. Det betyr at du kan slå av deler av skrivebordet, bytte dem ut eller skrive dine egne uten å røre en eneste linje av kildekoden til Omarchy.

Førstepartstilleggene følger med Omarchy og ligger i `$OMARCHY_PATH/shell/plugins/`. Alt du legger til selv — dine egne eksperimenter, eller noe du fant på GitHub — ligger i `~/.config/omarchy/plugins/`. Begge oppdages på samme måte ved oppstart, men innebygde tillegg får klarerte skallgrensesnitt, mens tredjepartstillegg får et begrenset grensesnitt avgrenset til sin egen tjeneste og livssyklus. Kloner av innebygde tillegg beholder bare den kildespesifikke konfigurasjonen og UI-kallene som trengs for den opprinnelige oppførselen.

## Se hva du har

```
omarchy plugin list
```

Det skriver ut hvert oppdagede tillegg med ID, om det er aktivert, om det er fra første- eller tredjepart, typene dets og visningsnavnet dets. Legg til `--json` hvis du skal mate det til noe annet.

ID-ene til tillegg bruker navnerom. De innebygde begynner alle med `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — og det navnerommet er reservert, så et tredjepartstillegg kan aldri gjøre krav på det.

## Slå dem av og på

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Eller bruk menyen: _Oppsett > Tillegg_ har Aktivere, Deaktivere, Legge til, Klone og Fjerne, hver med en velger som bare tilbyr tilleggene det gir mening å bruke for den handlingen.

Aktivert tilstand lagres i `~/.config/omarchy/shell.json`, og regelen er litt forskjellig for de to typene tillegg. Et tredjepartstillegg er aktivert nøyaktig når ID-en dets står et eller annet sted i den filen — som en oppføring i oppsettet for topplinjen, som en oppføring i `plugins[]`, eller som `bar.id`. Førstepartstillegg som ikke er elementer på topplinjen, er motsatt: De er på som standard og slås bare av ved å bli oppført i `disabledPlugins[]`.

Et tillegg som utgjør en hel topplinje, har ingen av-tilstand i det hele tatt. Det finnes alltid nøyaktig én topplinje, så du erstatter den ved å aktivere en annen. Plassering av elementer på topplinjen er dekket i [topplinjen](05-the-top-bar.md).

## Legge til et tillegg fra git

Et tredjepartstillegg er bare et git-repo med en `manifest.json` i roten.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Før det gjør noe som helst, forteller det deg rett ut at tillegg kjører som vilkårlig kode uten sandkasse inni den langlivede skallprosessen din, viser deg URL-en og ber deg bekrefte. Ta det på alvor. Grensesnittet for tredjepartstillegg eksponerer ikke autentiseringstjenester direkte, og en erstatningstopplinje får bare begrensede muligheter for konfigurert brukergrensesnitt som ikke gjelder autentisering. Visuelle tillegg deler fortsatt QML-scenen til skallet og kan gå gjennom vanlige foreldreobjekter, mens all tilleggskode kjører med alt brukerkontoen din kan nå. Autentiseringstilstand beskyttes separat ved å holde disse tjenestene utenfor den tilgjengelige vertsobjektgrafen. Legg bare til repoer du er villig til å kjøre, og les dem før du aktiverer dem.

En erstatningstopplinje kan gjengi installerte elementer, men tjenestestøttede tredjepartselementer kan få redusert funksjonalitet der fordi topplinjen ikke får lov til å be om det aktive tjenesteobjektet til et annet tillegg. Bytt tilbake til den innebygde `omarchy.bar` hvis et slikt element trenger følgetjenesten sin.

Deretter kloner det repoet til en mellomlagringskatalog, validerer manifestet, avviser installasjonen hvis et annet tillegg allerede gjør krav på den ID-en, og flytter det til `~/.config/omarchy/plugins/<id>/`. Uten `--enable` spør det om du vil ha det på nå, og du kan si nei og gå og lese koden først. For å si hvor et element på topplinjen skal, gir du det en plassering — `--section tray`, `--index 2`, eller `--before`/`--after` et annet element — som slår det på akkurat der, uten spørsmål. Det kjører aldri noe fra tillegget, kjører aldri en installasjonskrok og ber aldri om sudo — det kloner filer, sjekker manifestet og endrer en bit over IPC.

Oppdatering er en fast-forward pull av den samme utsjekkingen:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Uten ID oppdaterer det alle git-styrte tillegg du har. Det viser deg diffen før det tar den i bruk, avviser oppdateringen hvis du har lokale endringer det ikke kan fast-forwarde forbi, og ruller tilbake hvis den nye revisjonen ikke består valideringen.

```
omarchy plugin remove acme.weather
```

Fjerning deaktiverer tillegget først, og sletter det deretter hvis det er en git-utsjekking (repoet finnes fortsatt oppstrøms) eller fjerner lenken hvis det er en symbolsk lenke. En håndlaget tilleggsmappe uten git-repo flyttes til en tidsstemplet sikkerhetskopi inni tilleggskatalogen i stedet for å bli slettet helt.

## Klone et innebygd tillegg for å endre det

Dette er favorittdelen min. Hvis du vil endre hvordan et innebygd element oppfører seg, ikke rediger filene under `$OMARCHY_PATH` — de tilhører pakken, og neste oppdatering vil overskrive dem. Klon det i stedet:

```
omarchy plugin clone omarchy.clock
```

Det kopierer hele tillegget til `~/.config/omarchy/plugins/dhh.clock` (brukernavnet ditt, ikke mitt), gir det navnet "Min klokke", aktiverer det og bytter skallet over fra det innebygde til kopien din — og beholder posisjonen og innstillingene til et eksisterende element på topplinjen. Legg til `--edit` for å åpne den nye katalogen i `$EDITOR` med en gang, som er det menyens _Oppsett > Tillegg > Klon tillegg_ gjør for deg.

Brukernavnprefikset sørger for at ID-en til klonen din forblir din, så det å dele den ikke kolliderer med noen andres. Kall som gjøres til den opprinnelige innebygde ID-en, rutes til klonen din, så ingenting som henviste til `omarchy.clock`, trenger å oppdateres. Og hvis du roter det til, setter `omarchy plugin remove dhh.clock` det innebygde tilbake.

Å lagre en fil hvor som helst under `~/.config/omarchy/plugins/` laster tilleggskoden på nytt automatisk, så du kan la redigeringsprogrammet stå åpent og se endringene dine tre i kraft.

## Skrive dine egne

Et tillegg er en katalog med en `manifest.json` og litt QML. Manifestet erklærer `schemaVersion: 1`, en `id`, `name`, `version`, én eller flere `kinds`, og et `entryPoints`-objekt som peker på QML-filen for hver type:

| Kind | What it is |
|------|------------|
| `bar-widget` | En komponent den aktive topplinjen kan plassere i en seksjon |
| `panel` | Et vedvarende eller fremkalt flytende vindu |
| `overlay` | Et fullskjermsoverlegg |
| `menu` | En fremkalt menyflate |
| `service` | En hodeløs singleton uten brukergrensesnitt |
| `bar` | En hel topplinje som erstatter den innebygde |

Et tillegg kan erklære flere typer samtidig — medietillegget er både en `service` og en `bar-widget`. Elementer på topplinjen får en ekstra `barWidget`-blokk med et visningsnavn, en kategori, en valgfri `defaultSection`, og `allowMultiple`, som sier om det gir mening å ha mer enn ett på topplinjen. De fleste elementer setter den til `false`; avstandselementer og indikatorer setter den til `true`.

Før du publiserer noe som helst, sjekk det:

```
omarchy plugin validate ./my-plugin
```

Det kjører de samme sjekkene som skallet gjør ved lasting: skjemaversjonen, de påkrevde feltene, en ID som ikke er reservert, inngangspunkter som er trygge relative stier og faktisk finnes, et inngangspunkt for hver type du gjorde krav på, og ingen symbolske lenker noe sted inni mappen.

For utvikling av tillegg, se [referansen for skallet](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [katalogen over førstepartstillegg](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Dele dine med verden

Når du har laget noe du liker, legg det i et offentlig git-repo. Det er hele distribusjonsmekanismen — hvem som helst kan deretter kjøre `omarchy plugin add` mot URL-en din og ha det i gang på sekunder.

For å hjelpe folk med faktisk å finne det, før det opp på [plugins.omarchy.org](https://plugins.omarchy.org). Det er markedsplassen for tillegg til Omarchy-skallet, og det er det første stedet å lete når du lurer på om noen allerede har bygget elementet du er i ferd med å skrive. Bla i den før du starter!
