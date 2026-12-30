# Shell-plugins

Nästan allt du ser på Omarchy-skrivbordet är en plugin: den övre raden och varje widget på den, panelerna som fälls ner från den, helskärmsöverläggen som emoji-väljaren och urklippshanteraren, själva Omarchy-menyn, låsskärmen och bakgrundstjänsterna som håller koll på ditt batteri och värmer upp skärmen på natten. De körs alla inuti ett enda långlivat program som heter `omarchy-shell`, byggt på Quickshell.

Det spelar roll för dig eftersom det betyder att du kan stänga av delar av skrivbordet, byta ut dem, lägga till sådana som andra har gjort eller skriva dina egna, utan att röra en enda rad av Omarchys källkod.

Det finns två sorter:

- **Inbyggda plugins** följer med Omarchy och bor i `$OMARCHY_PATH/shell/plugins/`. Deras id:n börjar alla med `omarchy.`, som `omarchy.clock`, `omarchy.network` och `omarchy.notifications`. Det prefixet är reserverat, så ingen annans plugin kan göra anspråk på det.
- **Tredjepartsplugins** är allt du lägger till själv, dina egna experiment eller något du hittade på nätet. De bor i `~/.config/omarchy/plugins/` och får en mer begränsad vy av skalet än de inbyggda får.

## Se vad du har

```
omarchy plugin list
```

Det skriver ut varje plugin med dess id, om den är aktiverad, om den är inbyggd eller från tredje part, dess sorter och dess visningsnamn. Lägg till `--json` om du matar det till något annat.

## Slå på och stänga av dem

Använd _Konfiguration > Plugins_ i Omarchy-menyn (`Super + Space`), som har Aktivera, Inaktivera, Lägg till, Klona och Ta bort, var och en med en väljare som bara erbjuder de plugins som är meningsfulla för den åtgärden. Eller från terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Själva raden är en plugin utan avstängt läge. Det finns alltid exakt en rad, så du ersätter den genom att aktivera en annan. Var widgets sitter på raden beskrivs i [den övre raden](09-the-top-bar.md).

Omarchys auktoriseringsfrågor på skrivbordet (Polkit) behöver låsskärmen för att bekräfta att du är upplåst. Om du inaktiverar `omarchy.lock` utan en fungerande ersättare avvisar skrivbordet förfrågningar utan att visa någon fråga, även medan du använder skrivbordet. Kör `omarchy plugin enable omarchy.lock` och försök åtgärden igen. Det ändrar inte hur `sudo` fungerar i en terminal.

## Lägga till en plugin som någon annan har gjort

Börja på [plugins.omarchy.org](https://plugins.omarchy.org), marknadsplatsen för Omarchy shell-plugins. En tredjepartsplugin är bara ett git-repo med en `manifest.json` i roten, så du lägger till en med dess URL, från _Konfiguration > Plugins > Lägg till_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Innan den gör något visar den dig URL:en och ber dig bekräfta. Ta det på allvar: en plugin är osandlådad kod som körs inuti ditt skrivbord, med allt ditt användarkonto kan nå. Omarchy håller sina autentiseringstjänster utom räckhåll för en tredjepartsplugin, men det är den enda muren. Lägg bara till repon du är villig att köra, och läs dem innan du aktiverar dem.

Att lägga till en plugin kopierar bara filer. Den laddar ner repot, kontrollerar att det är en giltig plugin, vägrar om en annan plugin redan gör anspråk på samma id och flyttar den till `~/.config/omarchy/plugins/<id>/`. Den kör aldrig något från pluginen, kör aldrig någon installationshook och frågar aldrig efter sudo. Utan `--enable` frågar den om du vill ha den på nu, och du kan säga nej och gå och läsa koden först.

För att säga var en radwidget ska hamna ger du den en placering: `--section tray`, `--index 2` eller `--before`/`--after` en annan widget. Det slår på den just där, utan att fråga.

### Uppdatera

```
omarchy plugin update acme.weather
omarchy plugin update
```

Utan id uppdaterar den varje plugin du lagt till från git. Den visar dig diffen innan den tillämpar den och vägrar uppdateringar som skulle skriva över lokala redigeringar eller ignorerade filer. Den validerar uppdateringen tillsammans med eventuella behållna lokala redigeringar innan den ändrar den installerade kopian. Om valideringen misslyckas förblir den installerade versionen och de lokala redigeringarna som de var.

### Ta bort

```
omarchy plugin remove acme.weather
```

Borttagning inaktiverar pluginen först, raderar den sedan om den kom från git (repot finns fortfarande online) eller avlänkar den om den är en symlink. En handgjord pluginmapp utan git-repo flyttas till en tidsstämplad säkerhetskopia inuti plugin-katalogen i stället för att raderas rakt av.

## Klona en inbyggd för att ändra den

Det här är min favoritdel. Om du vill ändra hur en inbyggd widget beter sig ska du inte redigera filerna under `$OMARCHY_PATH`. De tillhör paketet och nästa uppdatering kommer att skriva över dem. Klona den i stället:

```
omarchy plugin clone omarchy.clock
```

Det kopierar hela pluginen till `~/.config/omarchy/plugins/dhh.clock` (ditt användarnamn, inte mitt), döper om den till "Min klocka", aktiverar den och växlar över skalet från den inbyggda till din kopia, samtidigt som den behåller en befintlig radwidgets position och inställningar. Lägg till `--edit` för att öppna den nya katalogen i din `$EDITOR` direkt, vilket är vad menyns _Konfiguration > Plugins > Klona_ gör åt dig.

Användarnamnsprefixet håller din klons id till ditt, så att dela den inte krockar med någon annans. Allt som hänvisade till `omarchy.clock` styrs om till din klon, så inget annat behöver uppdateras. Och om du rör till det sätter `omarchy plugin remove dhh.clock` tillbaka den inbyggda.

Att spara en fil var som helst under `~/.config/omarchy/plugins/` laddar om pluginen automatiskt, så du kan lämna redigeraren öppen och se dina ändringar landa.

## Skriva din egen

En plugin är en katalog med en `manifest.json` och lite QML, språket som Quickshell-gränssnitt skrivs i. Manifestet deklarerar `schemaVersion: 1`, ett `id`, `name`, `version`, en eller flera `kinds` och ett `entryPoints`-objekt som pekar på QML-filen för varje sort:

| Sort | Vad det är |
|------|------------|
| `bar-widget` | En komponent som den aktiva raden kan placera i en sektion |
| `panel` | Ett flytande fönster som antingen ligger kvar eller kallas fram |
| `overlay` | Ett helskärmsöverlägg |
| `menu` | En meny-yta som kallas fram |
| `service` | En headless singleton utan UI |
| `bar` | En hel rad som ersätter den inbyggda |

En plugin kan deklarera flera sorter på en gång: mediapluginen är både en `service` och en `bar-widget`. Radvidgets får ett extra `barWidget`-block med ett visningsnamn, en kategori, ett valfritt `defaultSection` och `allowMultiple`, som säger om det är meningsfullt att ha mer än en på raden. De flesta widgets sätter det till `false`; utfyllnader och indikatorer sätter det till `true`.

Innan du publicerar något, kontrollera det:

```
omarchy plugin validate ./my-plugin
```

Det kör samma kontroller som skalet gör vid inläsning: schemaversionen, de obligatoriska fälten, ett id som inte är reserverat, ingångspunkter som är säkra relativa sökvägar och faktiskt finns, en ingångspunkt för varje sort du gjorde anspråk på och inga symlänkar någonstans inuti mappen.

För pluginutveckling, se [shell-referensen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) och [katalogen över förstapartsplugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Vad tredjepartsplugins kan och inte kan göra

- En tredjepartsplugin får ett gränssnitt avgränsat till sin egen tjänst och livscykel, utan direkt tillgång till autentiseringstjänster. Visuella plugins delar fortfarande skalets QML-scen, och all pluginkod körs med allt ditt användarkonto kan nå.
- En klon av en inbyggd behåller bara den konfiguration och de UI-anrop som originalet behövde.
- En ersättningsrad kan visa installerade widgets, men en tredjepartswidget som beror på sin egen bakgrundstjänst kan ha reducerad funktionalitet där, eftersom raden inte får begära en annan plugins levande tjänst. Växla tillbaka till den inbyggda `omarchy.bar` om en sådan widget behöver sin följetjänst.

### Hur aktiveringsläget lagras

Aktiveringsläget bor i `~/.config/omarchy/shell.json`. En tredjepartsplugin är aktiverad exakt när dess id dyker upp någonstans i den filen: som en post i radlayouten, som en post i `plugins[]` eller som `bar.id`. Inbyggda plugins som inte är radwidgets är tvärtom: de är på som standard och stängs bara av genom att listas i `disabledPlugins[]`.

## Dela din med världen

När du har gjort något du gillar, lägg det i ett publikt git-repo. Det är hela distributionsmekanismen: vem som helst kan sedan köra `omarchy plugin add` mot din URL och ha det igång på några sekunder.

För att hjälpa folk att faktiskt hitta den, lista den på [plugins.omarchy.org](https://plugins.omarchy.org). Det är också första stället att titta på när du undrar om någon redan har byggt widgeten du är på väg att skriva. Bläddra där innan du börjar!
