# Plugins för skalet

Omarchy-skrivbordet körs som en enda långlivad Quickshell-process som heter `omarchy-shell`, och nästan allt du ser på skärmen är en plugin i den. Fältet är en plugin. Det är även panelerna som fälls ner från det, helskärmsöverläggen som emoji-väljaren och urklippshanteraren, själva Omarchy-menyn, låsskärmen, polkit-dialogen och de huvudlösa tjänsterna som håller koll på ditt batteri och värmer upp skärmen på natten.

Det är inte bara en implementeringsdetalj. Det betyder att du kan stänga av delar av skrivbordet, byta ut dem eller skriva egna utan att röra en enda rad av Omarchys källkod.

Förstapartspluginsen följer med Omarchy och ligger i `$OMARCHY_PATH/shell/plugins/`. Allt du lägger till själv — dina egna experiment, eller något du hittade på GitHub — ligger i `~/.config/omarchy/plugins/`. Båda upptäcks på samma sätt vid start, men inbyggda plugins får betrodda skalgränssnitt medan tredjepartsplugins får ett begränsat gränssnitt avgränsat till deras egen tjänst och livscykel. Kloner av inbyggda plugins behåller bara den källspecifika konfiguration och de UI-anrop som behövs för det ursprungliga beteendet.

## Se vad du har

```
omarchy plugin list
```

Det skriver ut varje upptäckt plugin med dess id, om den är aktiverad, om den är från första part eller tredje part, dess typer och dess visningsnamn. Lägg till `--json` om du ska mata det till något annat.

Plugin-id:n har namnrymder. De inbyggda börjar alla med `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — och den namnrymden är reserverad, så en tredjepartsplugin kan aldrig göra anspråk på den.

## Slå på och stänga av dem

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Eller använd menyn: _Setup > Plugins_ har Enable, Disable, Add, Clone och Remove, var och en med en väljare som bara erbjuder de plugins som är meningsfulla för den åtgärden.

Aktiverat tillstånd lagras i `~/.config/omarchy/shell.json`, och regeln skiljer sig något åt för de två typerna av plugin. En tredjepartsplugin är aktiverad exakt när dess id förekommer någonstans i den filen — som en post i fältets layout, som en post i `plugins[]`, eller som `bar.id`. Förstapartsplugins som inte är fältwidgets är tvärtom: de är på som standard och stängs bara av genom att listas i `disabledPlugins[]`.

En plugin för ett komplett fält har inget avstängt läge alls. Det finns alltid exakt ett fält, så du ersätter det genom att aktivera ett annat. Placering av fältwidgets täcks i [toppfältet](05-the-top-bar.md).

## Lägga till en plugin från git

En tredjepartsplugin är bara ett git-repo med en `manifest.json` i roten.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Innan den gör något talar den rakt ut om för dig att plugins körs som godtycklig kod utan sandbox inuti din långlivade skalprocess, visar dig URL:en och ber dig bekräfta. Ta det på allvar. Tredjepartspluginsens gränssnitt exponerar inte autentiseringstjänster direkt, och ett ersättningsfält får bara begränsade förmågor för konfigurerat UI utan autentisering. Visuella plugins delar ändå skalets QML-scen och kan vandra genom vanliga föräldraobjekt, medan all pluginkod körs med allt ditt användarkonto kan komma åt. Autentiseringstillstånd skyddas separat genom att hålla de tjänsterna utanför den nåbara värdobjektsgrafen. Lägg bara till repon du är villig att köra, och läs dem innan du aktiverar dem.

Ett ersättningsfält kan rendera installerade widgets, men tjänstebaserade tredjepartswidgets kan ha reducerad funktionalitet där eftersom fältet inte får begära en annan plugins levande tjänsteobjekt. Växla tillbaka till det inbyggda `omarchy.bar` om en sådan widget behöver sin följetjänst.

Sedan klonar den repot till en staging-katalog, validerar manifestet, vägrar installationen om en annan plugin redan gör anspråk på det id:t, och flyttar den till `~/.config/omarchy/plugins/<id>/`. Utan `--enable` frågar den om du vill ha den på nu, och du kan säga nej och gå och läsa koden först. För att ange var en fältwidget ska hamna ger du den en placering — `--section tray`, `--index 2`, eller `--before`/`--after` en annan widget — vilket slår på den direkt där, utan frågor. Den kör aldrig något från pluginen, kör aldrig någon installationshook och ber aldrig om sudo — den klonar filer, kontrollerar manifestet och slår om en bit över IPC.

Uppdatering är en fast-forward-pull av samma checkout:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Utan id uppdaterar den varje git-hanterad plugin du har. Den visar dig diffen innan den tillämpas, vägrar uppdatera om du har lokala ändringar den inte kan göra fast-forward förbi, och rullar tillbaka om den nya revisionen inte klarar valideringen.

```
omarchy plugin remove acme.weather
```

Borttagning inaktiverar pluginen först, tar sedan bort den om den är en git-checkout (repot finns fortfarande upstream) eller avlänkar den om den är en symlink. En handgjord plugin-mapp utan git-repo flyttas till en tidsstämplad backup inuti plugins-katalogen i stället för att tas bort helt.

## Klona en inbyggd plugin för att ändra den

Det här är min favoritdel. Om du vill ändra hur en inbyggd widget beter sig ska du inte redigera filerna under `$OMARCHY_PATH` — de tillhör paketet och nästa uppdatering kommer att skriva över dem. Klona den i stället:

```
omarchy plugin clone omarchy.clock
```

Det kopierar hela pluginen till `~/.config/omarchy/plugins/dhh.clock` (ditt användarnamn, inte mitt), döper om den till "My Clock", aktiverar den och växlar skalet från den inbyggda till din kopia — och behåller en befintlig fältwidgets position och inställningar. Lägg till `--edit` för att öppna den nya katalogen i din `$EDITOR` direkt, vilket är vad menyns _Setup > Plugins > Clone Plugin_ gör åt dig.

Prefixet med användarnamn gör att din klons id förblir ditt, så att dela den krockar inte med någon annans. Anrop till det ursprungliga inbyggda id:t dirigeras till din klon, så inget som refererade till `omarchy.clock` behöver uppdateras. Och om du rör till det sätter `omarchy plugin remove dhh.clock` tillbaka den inbyggda.

Att spara en fil var som helst under `~/.config/omarchy/plugins/` laddar om pluginkoden automatiskt, så du kan lämna redigeraren öppen och se dina ändringar slå igenom.

## Skriva dina egna

En plugin är en katalog med en `manifest.json` och lite QML. Manifestet deklarerar `schemaVersion: 1`, ett `id`, `name`, `version`, en eller flera `kinds`, och ett `entryPoints`-objekt som pekar på QML-filen för varje typ:

| Kind | What it is |
|------|------------|
| `bar-widget` | En komponent som det aktiva fältet kan placera i en sektion |
| `panel` | Ett beständigt eller framkallat flytande fönster |
| `overlay` | Ett helskärmsöverlägg |
| `menu` | En framkallad meny-yta |
| `service` | En huvudlös singleton utan UI |
| `bar` | Ett komplett fält som ersätter det inbyggda |

En plugin kan deklarera flera typer samtidigt — media-pluginen är både en `service` och en `bar-widget`. Fältwidgets får ett extra `barWidget`-block med ett visningsnamn, en kategori, en valfri `defaultSection`, och `allowMultiple`, som anger om det är meningsfullt att ha mer än en på fältet. De flesta widgets sätter den till `false`; avståndselement och indikatorer sätter den till `true`.

Innan du publicerar något, kontrollera den:

```
omarchy plugin validate ./my-plugin
```

Det kör samma kontroller som skalet gör vid inläsning: schemaversionen, de obligatoriska fälten, ett id som inte är reserverat, ingångspunkter som är säkra relativa sökvägar och faktiskt finns, en ingångspunkt för varje typ du gjort anspråk på, och inga symlinks någonstans inuti mappen.

För pluginutveckling, se [shell-referensen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) och [katalogen över förstapartsplugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Dela dina med världen

När du har gjort något du gillar, lägg det i ett offentligt git-repo. Det är hela distributionsmekanismen — vem som helst kan sedan köra `omarchy plugin add` mot din URL och ha den igång på några sekunder.

För att hjälpa folk att faktiskt hitta den, lista den på [plugins.omarchy.org](https://plugins.omarchy.org). Det är marknadsplatsen för Omarchy shell-plugins, och det är det första stället att titta på när du undrar om någon redan har byggt den widget du just ska skriva. Bläddra där innan du börjar!
