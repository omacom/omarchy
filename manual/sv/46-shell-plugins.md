# Skaltillägg

Nästan allt du ser på Omarchy-skrivbordet är ett tillägg: den övre listen och varje widget på den, panelerna som fälls ner från den, helskärmsöverläggen som emojiväljaren och urklippshanteraren, själva Omarchy-menyn, låsskärmen och bakgrundstjänsterna som håller koll på ditt batteri och värmer upp skärmen på natten. Alla körs inuti ett enda långlivat program som heter `omarchy-shell`, byggt på Quickshell.

Det har betydelse för dig eftersom det betyder att du kan stänga av delar av skrivbordet, byta ut dem, lägga till sådana som andra har gjort eller skriva egna, utan att röra en enda rad av Omarchys källkod.

Det finns två sorters:

- **Inbyggda tillägg** levereras med Omarchy och ligger i `$OMARCHY_PATH/shell/plugins/`. Deras id:n börjar alla med `omarchy.`, som `omarchy.clock`, `omarchy.network` och `omarchy.notifications`. Det prefixet är reserverat, så ingen annans tillägg kan göra anspråk på det.
- **Tredjepartstillägg** är allt du lägger till själv, dina egna experiment eller något du har hittat på nätet. De ligger i `~/.config/omarchy/plugins/` och får en mer begränsad vy av skalet än de inbyggda får.

## Se vad du har

```
omarchy plugin list
```

Det skriver ut varje tillägg med dess id, om det är aktiverat, om det är inbyggt eller från tredje part, dess typer och dess visningsnamn. Lägg till `--json` om du ska mata det till något annat.

## Slå på och stänga av dem

Använd _Inställningar > Tillägg_ i Omarchy-menyn (`Super + Space`), som har Aktivera, Inaktivera, Lägg till, Klona och Ta bort, var och en med en väljare som bara erbjuder de tillägg som är aktuella för den åtgärden. Eller från terminalen:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Själva listen är ett tillägg utan avstängt läge. Det finns alltid exakt en list, så du ersätter den genom att aktivera en annan. Var widgetar sitter på listen beskrivs i [den övre listen](09-the-top-bar.md).

Omarchys auktoriseringsmeddelanden på skrivbordet (Polkit) behöver låsskärmen för att bekräfta att du är upplåst. Om du inaktiverar `omarchy.lock` utan en fungerande ersättare avvisar skrivbordet förfrågningar utan att visa ett meddelande, även medan du använder skrivbordet. Kör `omarchy plugin enable omarchy.lock` och försök igen. Det ändrar inte hur `sudo` fungerar i en terminal.

## Lägga till ett tillägg som någon annan har gjort

Börja på [plugins.omarchy.org](https://plugins.omarchy.org), marknadsplatsen för Omarchy-skaltillägg. Ett tredjepartstillägg är bara ett git-repo med en `manifest.json` i roten, så du lägger till ett med dess URL, från _Inställningar > Tillägg > Lägg till_ eller terminalen:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Innan det gör något visar det dig URL:en och ber dig bekräfta. Ta det på allvar: ett tillägg är kod utan sandlåda som körs inne i ditt skrivbord, med allt ditt användarkonto kan komma åt. Omarchy håller sina autentiseringstjänster utom räckhåll för tredjepartstillägg, men det är den enda muren. Lägg bara till repor som du är villig att köra, och läs dem innan du aktiverar dem.

Att lägga till ett tillägg kopierar bara filer. Det laddar ner repot, kontrollerar att det är ett giltigt tillägg, vägrar om ett annat tillägg redan gör anspråk på samma id och flyttar det till `~/.config/omarchy/plugins/<id>/`. Det kör aldrig något från tillägget, kör aldrig en installationshook och ber aldrig om sudo. Utan `--enable` frågar det om du vill ha det påslaget nu, och du kan säga nej och gå och läsa koden först.

För att säga var en listwidget ska hamna ger du den en placering: `--section tray`, `--index 2` eller `--before`/`--after` en annan widget. Det slår på den just där, utan att fråga.

### Uppdatera

```
omarchy plugin update acme.weather
omarchy plugin update
```

Utan id uppdaterar det varje tillägg som du har lagt till från git. Det visar dig diffen innan den tillämpas, vägrar att uppdatera om du har lokala ändringar som det inte kan snabbspola förbi, och rullar tillbaka om den nya versionen inte klarar valideringen.

### Ta bort

```
omarchy plugin remove acme.weather
```

Borttagning inaktiverar tillägget först och tar sedan bort det om det kom från git (repot finns fortfarande online), eller tar bort länken till det om det är en symlink. En handgjord tilläggsmapp utan git-repo flyttas till en tidsstämplad säkerhetskopia inne i tilläggskatalogen i stället för att tas bort helt.

## Klona ett inbyggt tillägg för att ändra det

Det här är min favoritdel. Om du vill ändra hur en inbyggd widget beter sig ska du inte redigera filerna under `$OMARCHY_PATH`. De tillhör paketet och nästa uppdatering kommer att skriva över dem. Klona den i stället:

```
omarchy plugin clone omarchy.clock
```

Det kopierar hela tillägget till `~/.config/omarchy/plugins/dhh.clock` (ditt användarnamn, inte mitt), döper om det till "Min klocka", aktiverar det och växlar skalet över från det inbyggda till din kopia, samtidigt som en befintlig listwidgets position och inställningar behålls. Lägg till `--edit` för att öppna den nya katalogen i din `$EDITOR` direkt, vilket är vad menyns _Inställningar > Tillägg > Klona_ gör åt dig.

Prefixet med användarnamn gör att din klons id förblir ditt, så att dela den inte krockar med någon annans. Allt som hänvisade till `omarchy.clock` dirigeras till din klon, så inget annat behöver uppdateras. Och om du rör till det lägger `omarchy plugin remove dhh.clock` tillbaka det inbyggda.

Att spara en fil var som helst under `~/.config/omarchy/plugins/` laddar om tillägget automatiskt, så du kan lämna redigeraren öppen och se dina ändringar träda i kraft.

## Skriva ett eget

Ett tillägg är en katalog med en `manifest.json` och lite QML, det språk som Quickshell-gränssnitt skrivs i. Manifestet deklarerar `schemaVersion: 1`, ett `id`, `name`, `version`, en eller flera `kinds` och ett `entryPoints`-objekt som pekar på QML-filen för varje typ:

| Typ | Vad det är |
|------|------------|
| `bar-widget` | En komponent som den aktiva listen kan placera i en sektion |
| `panel` | Ett beständigt eller framkallat flytande fönster |
| `overlay` | Ett överlägg i helskärm |
| `menu` | En framkallad menyyta |
| `service` | Ett huvudlöst singleton-objekt utan UI |
| `bar` | En hel list som ersätter den inbyggda |

Ett tillägg kan deklarera flera typer samtidigt: mediatillägget är både en `service` och en `bar-widget`. Listwidgetar får ett extra `barWidget`-block med ett visningsnamn, en kategori, en valfri `defaultSection` och `allowMultiple`, som säger om det är meningsfullt att ha mer än en på listen. De flesta widgetar sätter den till `false`; distanselement och indikatorer sätter den till `true`.

Innan du publicerar något, kontrollera det:

```
omarchy plugin validate ./my-plugin
```

Den kör samma kontroller som skalet gör vid inläsning: schemaversionen, de obligatoriska fälten, ett id som inte är reserverat, ingångspunkter som är säkra relativa sökvägar och faktiskt finns, en ingångspunkt för varje typ du har gjort anspråk på, och inga symlinks någonstans inne i mappen.

För tilläggsutveckling, se [shell-referensen](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) och [katalogen över förstapartstillägg](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Vad tredjepartstillägg kan och inte kan göra

- Ett tredjepartstillägg får ett gränssnitt avgränsat till sin egen tjänst och livscykel, utan direkt åtkomst till autentiseringstjänster. Visuella tillägg delar fortfarande skalets QML-scen, och all tilläggskod körs med allt ditt användarkonto kan komma åt.
- En klon av ett inbyggt tillägg behåller bara de konfigurations- och UI-anrop som originalet behövde.
- En ersättningslist kan visa installerade widgetar, men en tredjepartswidget som är beroende av sin egen bakgrundstjänst kan få minskad funktionalitet där, eftersom listen inte får begära ett annat tilläggs levande tjänst. Växla tillbaka till det inbyggda `omarchy.bar` om en sådan widget behöver sin tillhörande tjänst.

### Hur aktiverat läge lagras

Aktiverat läge lagras i `~/.config/omarchy/shell.json`. Ett tredjepartstillägg är aktiverat exakt när dess id förekommer någonstans i den filen: som en post i listlayouten, som en post i `plugins[]`, eller som `bar.id`. Inbyggda tillägg som inte är listwidgetar fungerar tvärtom: de är på som standard och stängs bara av genom att listas i `disabledPlugins[]`.

## Dela ditt med världen

När du har gjort något du gillar, lägg det i ett offentligt git-repo. Det är hela distributionsmekanismen: vem som helst kan sedan köra `omarchy plugin add` mot din URL och ha det igång på några sekunder.

För att hjälpa folk att faktiskt hitta det, lista det på [plugins.omarchy.org](https://plugins.omarchy.org). Det är också första stället att titta på när du undrar om någon redan har byggt den widget du tänker skriva. Bläddra där innan du börjar!
