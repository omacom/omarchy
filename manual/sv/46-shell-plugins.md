# Shell-plugins

Nästan allt du ser på Omarchy-skrivbordet är en plugin: den övre raden och varje widget på den, panelerna som fälls ner från den, helskärmsöverläggen som emoji-väljaren och urklippshanteraren, själva Omarchy-menyn, låsskärmen och bakgrundstjänsterna som håller koll på ditt batteri och värmer upp din skärm på natten. De körs alla inuti ett enda långlivat program som heter `omarchy-shell`, byggt på Quickshell.

Det spelar roll för dig eftersom det betyder att du kan stänga av delar av skrivbordet, byta ut dem, lägga till sådana som andra har gjort eller skriva dina egna, utan att röra en enda rad av Omarchys källkod.

Det finns två sorter:

- **Inbyggda plugins** följer med Omarchy och ligger i `$OMARCHY_PATH/shell/plugins/`. Deras id:n börjar alla med `omarchy.`, som `omarchy.clock`, `omarchy.network` och `omarchy.notifications`. Det prefixet är reserverat, så ingen annans plugin kan göra anspråk på det.
- **Tredjepartsplugins** är allt du lägger till själv, dina egna experiment eller något du hittade på nätet. De ligger i `~/.config/omarchy/plugins/`, och får en mer begränsad vy av skalet än de inbyggda får.

## Se vad du har

```
omarchy plugin list
```

Det skriver ut varje plugin med dess id, om den är aktiverad, om den är inbyggd eller från tredje part, dess sorter och dess visningsnamn. Lägg till `--json` om du ska mata det till något annat.

## Slå på och stänga av dem

Använd _Setup > Plugins_ i Omarchy-menyn (`Super + Space`), som har Enable, Disable, Add, Clone och Remove, var och en med en väljare som bara erbjuder de plugins som är meningsfulla för den åtgärden. Eller från terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Själva raden är en plugin utan avstängt läge. Det finns alltid exakt en rad, så du ersätter den genom att aktivera en annan. Var widgets placeras på raden beskrivs i [den övre raden](09-the-top-bar.md).

## Lägga till en plugin som någon annan har gjort

Börja på [plugins.omarchy.org](https://plugins.omarchy.org), marknadsplatsen för Omarchy-shell-plugins. En tredjepartsplugin är bara ett git-repo med en `manifest.json` i roten, så du lägger till en med dess URL, från _Setup > Plugins > Add_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Innan den gör någonting visar den dig URL:en och ber dig bekräfta. Ta det på allvar: en plugin är osandlådad kod som körs inne i ditt skrivbord, med allt ditt användarkonto kan komma åt. Omarchy håller sina autentiseringstjänster utom räckhåll för en tredjepartsplugin, men det är den enda muren. Lägg bara till repon du är villig att köra, och läs dem innan du aktiverar dem.

Att lägga till en plugin kopierar bara filer. Den laddar ner repot, kontrollerar att det är en giltig plugin, vägrar om en annan plugin redan gör anspråk på samma id och flyttar den till `~/.config/omarchy/plugins/<id>/`. Den kör aldrig någonting från pluginen, kör aldrig någon installationshook och ber aldrig om sudo. Utan `--enable` frågar den om du vill ha den påslagen nu, och du kan säga nej och gå och läsa koden först.

För att ange var en radwidget ska hamna ger du den en placering: `--section tray`, `--index 2`, eller `--before`/`--after` en annan widget. Det slår på den direkt där, utan att fråga.

### Uppdatera

```
omarchy plugin update acme.weather
omarchy plugin update
```

Utan id uppdaterar den varje plugin du har lagt till från git. Den visar dig diffen innan den tillämpar den, vägrar att uppdatera om du har lokala ändringar som den inte kan fast-forwarda förbi, och rullar tillbaka om den nya versionen inte klarar valideringen.

### Ta bort

```
omarchy plugin remove acme.weather
```

Borttagning inaktiverar pluginen först, och raderar den sedan om den kom från git (repot finns fortfarande online), eller avlänkar den om den är en symlink. En handgjord pluginmapp utan git-repo flyttas till en tidsstämplad säkerhetskopia inuti pluginmappen i stället för att raderas helt.

## Klona en inbyggd plugin för att ändra den

Det här är min favoritdel. Om du vill ändra hur en inbyggd widget beter sig ska du inte redigera filerna under `$OMARCHY_PATH`. De tillhör paketet och nästa uppdatering kommer att skriva över dem. Klona den i stället:

```
omarchy plugin clone omarchy.clock
```

Det kopierar hela pluginen till `~/.config/omarchy/plugins/dhh.clock` (ditt användarnamn, inte mitt), döper om den till "My Clock", aktiverar den och växlar skalet över från den inbyggda till din kopia, samtidigt som den behåller en befintlig radwidgets position och inställningar. Lägg till `--edit` för att öppna den nya mappen i din `$EDITOR` direkt, vilket är vad menyns _Setup > Plugins > Clone_ gör åt dig.

Användarnamnsprefixet håller din klons id till ditt, så att dela den inte krockar med någon annans. Allt som hänvisade till `omarchy.clock` dirigeras till din klon, så inget annat behöver uppdateras. Och om du rör till det sätter `omarchy plugin remove dhh.clock` tillbaka den inbyggda.

Att spara en fil någonstans under `~/.config/omarchy/plugins/` laddar om pluginen automatiskt, så du kan lämna redigeraren öppen och se dina ändringar slå igenom.

## Skriva dina egna

En plugin är en mapp med en `manifest.json` och lite QML, språket som Quickshell-gränssnitt skrivs i. Manifestet deklarerar `schemaVersion: 1`, ett `id`, `name`, `version`, en eller flera `kinds`, och ett `entryPoints`-objekt som pekar på QML-filen för varje sort:

| Kind | Vad det är |
|------|------------|
| `bar-widget` | En komponent som den aktiva raden kan släppa in i en sektion |
| `panel` | Ett beständigt eller framkallat flytande fönster |
| `overlay` | Ett helskärmsöverlägg |
| `menu` | En framkallad menyyta |
| `service` | En huvudlös singleton utan UI |
| `bar` | En hel rad som ersätter den inbyggda |

En plugin kan deklarera flera sorter på en gång: mediapluginen är både en `service` och en `bar-widget`. Radwidgets får ett extra `barWidget`-block med ett visningsnamn, en kategori, en valfri `defaultSection`, och `allowMultiple`, som säger om det är meningsfullt att ha mer än en på raden. De flesta widgets sätter den till `false`; distanser och indikatorer sätter den till `true`.

Innan du publicerar någonting, kontrollera det:

```
omarchy plugin validate ./my-plugin
```

Det kör samma kontroller som skalet gör vid laddningstillfället: schemaversionen, de obligatoriska fälten, ett id som inte är reserverat, ingångspunkter som är säkra relativa sökvägar och faktiskt finns, en ingångspunkt för varje sort du har gjort anspråk på, och inga symlinks någonstans inuti mappen.

För pluginutveckling, se [skalreferensen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) och [katalogen över förstapartsplugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Vad tredjepartsplugins kan och inte kan göra

- En tredjepartsplugin får ett gränssnitt avgränsat till dess egen tjänst och livscykel, utan direkt åtkomst till autentiseringstjänster. Visuella plugins delar fortfarande skalets QML-scen, och all pluginkod körs med allt ditt användarkonto kan komma åt.
- En klon av en inbyggd plugin behåller bara de konfigurations- och UI-anrop som originalet behövde.
- En ersättningsrad kan visa installerade widgets, men en tredjepartswidget som är beroende av sin egen bakgrundstjänst kan ha minskad funktionalitet där, eftersom raden inte får begära en annan plugins levande tjänst. Växla tillbaka till den inbyggda `omarchy.bar` om en sådan widget behöver sin följetjänst.

### Hur aktiverat tillstånd lagras

Aktiverat tillstånd bor i `~/.config/omarchy/shell.json`. En tredjepartsplugin är aktiverad exakt när dess id dyker upp någonstans i den filen: som en post i radens layout, som en post i `plugins[]`, eller som `bar.id`. Inbyggda plugins som inte är radwidgets är tvärtom: de är på som standard och stängs bara av genom att listas i `disabledPlugins[]`.

## Dela dina med världen

När du har gjort något du gillar, lägg det i ett offentligt git-repo. Det är hela distributionsmekanismen: vem som helst kan sedan köra `omarchy plugin add` mot din URL och ha det igång på några sekunder.

För att hjälpa folk att faktiskt hitta det, lista det på [plugins.omarchy.org](https://plugins.omarchy.org). Det är också det första stället att titta på när du undrar om någon redan har byggt widgeten du är på väg att skriva. Kolla där innan du börjar!
