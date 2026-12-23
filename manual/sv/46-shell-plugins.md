# Skalplugins

Nästan allt du ser på Omarchy-skrivbordet är en plugin: den övre listen och varje widget på den, panelerna som fälls ner från den, helskärmsöverläggen som emoji-väljaren och urklippshanteraren, själva Omarchy-menyn, låsskärmen och bakgrundstjänsterna som håller koll på ditt batteri och värmer upp din skärm på natten. De körs alla inuti ett enda långlivat program som heter `omarchy-shell`, byggt på Quickshell.

Det spelar roll för dig eftersom det betyder att du kan stänga av delar av skrivbordet, byta ut dem, lägga till sådant som andra har gjort eller skriva dina egna, utan att röra en enda rad av Omarchys källkod.

Det finns två typer:

- **Inbyggda plugins** levereras med Omarchy och ligger i `$OMARCHY_PATH/shell/plugins/`. Deras id:n börjar alla med `omarchy.`, som `omarchy.clock`, `omarchy.network` och `omarchy.notifications`. Det prefixet är reserverat, så ingen annans plugin kan göra anspråk på det.
- **Tredjepartsplugins** är allt du lägger till själv, dina egna experiment eller något du har hittat på nätet. De ligger i `~/.config/omarchy/plugins/` och får en mer begränsad vy av skalet än de inbyggda.

## Se vad du har

```
omarchy plugin list
```

Det skriver ut varje plugin med dess id, om den är aktiverad, om den är inbyggd eller från tredje part, dess typer och dess visningsnamn. Lägg till `--json` om du ska mata det till något annat.

## Slå på och stänga av dem

Använd _Setup > Plugins_ i Omarchy-menyn (`Super + Space`), som har Enable, Disable, Add, Clone och Remove, var och en med en väljare som bara erbjuder de plugins som är meningsfulla för den åtgärden. Eller från terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Själva listen är en plugin utan avstängt läge. Det finns alltid exakt en list, så du ersätter den genom att aktivera en annan. Var widgets sitter på listen beskrivs i [den övre listen](09-the-top-bar.md).

## Lägga till en plugin som någon annan har gjort

Börja på [plugins.omarchy.org](https://plugins.omarchy.org), marknadsplatsen för Omarchy-skalplugins. En tredjepartsplugin är bara ett git-repo med en `manifest.json` i roten, så du lägger till en med dess URL, från _Setup > Plugins > Add Plugin_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Innan den gör någonting visar den dig URL:en och ber dig bekräfta. Ta det på allvar: en plugin är osandlådad kod som körs inuti ditt skrivbord, med allt ditt användarkonto kan komma åt. Omarchy håller sina autentiseringstjänster utom räckhåll för en tredjepartsplugin, men det är den enda muren. Lägg bara till repon som du är beredd att köra, och läs dem innan du aktiverar dem.

Att lägga till en plugin kopierar bara filer. Den laddar ner repot, kontrollerar att det är en giltig plugin, vägrar om en annan plugin redan gör anspråk på samma id och flyttar den till `~/.config/omarchy/plugins/<id>/`. Den kör aldrig något från pluginen, kör aldrig någon installationshook och frågar aldrig efter sudo. Utan `--enable` frågar den om du vill ha den på nu, och du kan säga nej och gå och läsa koden först.

För att ange var en listwidget ska hamna ger du den en placering: `--section tray`, `--index 2` eller `--before`/`--after` en annan widget. Det slår på den direkt där, utan att fråga.

### Uppdatera

```
omarchy plugin update acme.weather
omarchy plugin update
```

Utan id uppdaterar den varje plugin som du har lagt till från git. Den visar dig diffen innan den tillämpar den, vägrar uppdatera om du har lokala ändringar som den inte kan snabbspola förbi, och rullar tillbaka om den nya versionen inte klarar valideringen.

### Ta bort

```
omarchy plugin remove acme.weather
```

Borttagning inaktiverar pluginen först, och raderar den sedan om den kom från git (repot finns fortfarande kvar på nätet), eller avlänkar den om den är en symlänk. En handgjord pluginmapp utan något git-repo flyttas till en tidsstämplad säkerhetskopia inuti plugin-katalogen i stället för att raderas rakt av.

## Klona en inbyggd för att ändra den

Det här är min favoritdel. Om du vill ändra hur en inbyggd widget beter sig ska du inte redigera filerna under `$OMARCHY_PATH`. De tillhör paketet och nästa uppdatering kommer att skriva över dem. Klona den i stället:

```
omarchy plugin clone omarchy.clock
```

Det kopierar hela pluginen till `~/.config/omarchy/plugins/dhh.clock` (ditt användarnamn, inte mitt), döper om den till "My Clock", aktiverar den och växlar över skalet från den inbyggda till din kopia, samtidigt som den behåller en befintlig listwidgets position och inställningar. Lägg till `--edit` för att öppna den nya katalogen i din `$EDITOR` direkt, vilket är vad menyns _Setup > Plugins > Clone Plugin_ gör åt dig.

Användarnamnsprefixet gör din klons id till ditt, så att dela den inte krockar med någon annans. Allt som hänvisade till `omarchy.clock` dirigeras om till din klon, så inget annat behöver uppdateras. Och om du rör till det ordentligt sätter `omarchy plugin remove dhh.clock` tillbaka den inbyggda.

Att spara en fil var som helst under `~/.config/omarchy/plugins/` laddar om pluginen automatiskt, så du kan låta redigeraren vara öppen och se dina ändringar landa.

## Skriva dina egna

En plugin är en katalog med en `manifest.json` och lite QML, språket som Quickshell-gränssnitt är skrivna i. Manifestet deklarerar `schemaVersion: 1`, ett `id`, `name`, `version`, en eller flera `kinds` och ett `entryPoints`-objekt som pekar på QML-filen för varje typ:

| Typ | Vad det är |
|------|------------|
| `bar-widget` | En komponent som den aktiva listen kan placera i en sektion |
| `panel` | Ett flytande fönster som finns kvar eller kallas fram |
| `overlay` | Ett överlägg i helskärm |
| `menu` | En framkallad menyyta |
| `service` | En headless singleton utan UI |
| `bar` | En fullständig list som ersätter den inbyggda |

En plugin kan deklarera flera typer samtidigt: mediepluginen är både en `service` och en `bar-widget`. Listwidgets får ett extra `barWidget`-block med ett visningsnamn, en kategori, en valfri `defaultSection` och `allowMultiple`, som anger om det är meningsfullt att ha mer än en på listen. De flesta widgets sätter den till `false`; distanser och indikatorer sätter den till `true`.

Innan du publicerar något ska du kontrollera det:

```
omarchy plugin validate ./my-plugin
```

Det kör samma kontroller som skalet gör vid inläsning: schemaversionen, de obligatoriska fälten, ett id som inte är reserverat, ingångspunkter som är säkra relativa sökvägar och faktiskt finns, en ingångspunkt för varje typ du har gjort anspråk på, och inga symlänkar någonstans inuti mappen.

För pluginutveckling, se [skalreferensen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) och [katalogen över förstapartsplugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Vad tredjepartsplugins kan och inte kan göra

- En tredjepartsplugin får ett gränssnitt avgränsat till dess egen tjänst och livscykel, utan direktåtkomst till autentiseringstjänster. Visuella plugins delar fortfarande skalets QML-scen, och all pluginkod körs med allt ditt användarkonto kan komma åt.
- En klon av en inbyggd behåller bara de konfigurations- och UI-anrop som originalet behövde.
- En ersättningslist kan visa installerade widgets, men en tredjepartswidget som är beroende av sin egen bakgrundstjänst kan ha nedsatt funktionalitet där, eftersom listen inte får begära en annan plugins levande tjänst. Växla tillbaka till den inbyggda `omarchy.bar` om en sådan widget behöver sin följetjänst.

### Hur aktiverat tillstånd lagras

Aktiverat tillstånd ligger i `~/.config/omarchy/shell.json`. En tredjepartsplugin är aktiverad exakt när dess id dyker upp någonstans i den filen: som en post i listens layout, som en post i `plugins[]` eller som `bar.id`. Inbyggda plugins som inte är listwidgets fungerar tvärtom: de är på som standard och stängs bara av genom att listas i `disabledPlugins[]`.

## Dela dina med världen

När du har gjort något du gillar, lägg det i ett offentligt git-repo. Det är hela distributionsmekanismen: vem som helst kan sedan köra `omarchy plugin add` mot din URL och ha det igång på några sekunder.

För att hjälpa folk att faktiskt hitta det, lista det på [plugins.omarchy.org](https://plugins.omarchy.org). Det är också första stället att titta på när du undrar om någon redan har byggt den widget du är på väg att skriva. Bläddra där innan du börjar!
