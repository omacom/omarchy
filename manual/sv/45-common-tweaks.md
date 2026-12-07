# Vanliga justeringar

Det här är de små ändringar som folk oftast gör av Omarchys utseende. För var konfigurationsfilerna finns och hur de fungerar, se [konfigurationsfiler](44-dotfiles.md).

Ibland måste en systemuppdatering återställa en konfiguration till dess ursprungliga skick. Om det händer går dina ändringar inte förlorade, utan läggs i en `.bak.<timestamp>`-fil bredvid originalet.

Om du strular till något kan du återställa en enskild konfiguration via _Uppdatera > Konfiguration_ i Omarchy-menyn (`Super + Space`). Om du _verkligen_ strular till allt, se [återställa till standardvärdena](44-dotfiles.md#resetting-to-the-defaults).

### Visa alla ikoner i systemfältet hela tiden

Som standard döljs ikoner i systemfältet, som Dropbox, 1Password eller Steam, bakom expanderpilen för systemfältet i den övre panelen, som visar dem när du hovrar över den. Om du vill att de ska synas hela tiden högerklickar du på expanderpilen för att öppna hanteraren för systemfältsikoner, och fäster sedan de ikoner du vill ha synliga. Du kan också dölja dem du aldrig vill se.

### Rundade fönsterhörn

Omarchys standarddesign har fyrkantiga hörn, men om du vill mjuka upp det lite väljer du _Utseende > Fönster > Fönsterhörn > Rundade hörn_ i Omarchy-menyn, eller kör `omarchy hyprland corners rounded`. _Temahörn_ går tillbaka till det som temat använder.

För att välja din egen radie stannar du på _Temahörn_ (`omarchy hyprland corners theme`), eftersom Rounded och Sharp läses in efter din konfiguration och åsidosätter den. Avkommentera sedan rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ta bort fönstermellanrum

På bärbara datorers skärmar föredrar en del att inte slösa några pixlar på mellanrum mellan fönster (eller ens en övre panel, som du kan slå av med `Super + Shift + Space`). Stäng av alla mellanrum och kanter med _Utseende > Fönster > Fönstermellanrum av_ i Omarchy-menyn, eller `Super + Shift + Backspace`. De förblir avstängda tills du slår på dem igen.

### Göra saker lättare att se

Omarchy har en handfull inställningar för när skärmen är svår att läsa eller för rörig:

- **Zooma hela skärmen.** `Super + Ctrl + Z` zoomar in där pekaren är, och vyn följer pekaren när du flyttar den. Tryck igen för mer, och `Super + Ctrl + Alt + Z` för att zooma hela vägen ut igen.
- **Större text överallt.** Skärmpanelen i den övre panelen har en inställning för textstorlek som skalar text i Omarchys egna menyer och paneler, i appar och i terminaler, utan att göra allt annat större. `omarchy display text size 16` gör det från en terminal, och `omarchy display text size reset` återställer.
- **Större allt.** `Super + /` ökar skärmskalningen stegvis och `Super + Alt + /` minskar den stegvis. Se [bildskärmar](34-monitors.md).
- **Ingen rörelse.** _Utseende > Animationer av_ i Omarchy-menyn stänger av animationer, oskärpa och skuggor.
- **Solida fönster.** _Utseende > Fönster > Fönsteropacitet > Ogenomskinliga fönster_ hindrar att något syns igenom bakom det du läser.
- **Diktering i stället för att skriva.** Håll `Right Alt` intryckt och tala. Se [diktering](15-text-extraction-dictation.md).

Omarchy levereras inte med någon skärmläsare, något skärmtangentbord eller tröga tangenter.
