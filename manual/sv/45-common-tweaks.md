# Vanliga justeringar

Det här är de små ändringar folk oftast gör av Omarchys utseende. För information om var konfigurationsfilerna finns och hur de fungerar, se [konfigurationsfiler](44-dotfiles.md).

Ibland måste en systemuppdatering återställa en konfiguration till dess ursprungliga skick. Om det händer går dina ändringar inte förlorade, utan läggs i en `.bak.<timestamp>`-fil bredvid originalet.

Om du strular till något kan du återställa en enskild konfiguration via _Update > Config_ i Omarchy-menyn (`Super + Space`). Om du _verkligen_ strular till allting, se [återställa till standardvärdena](44-dotfiles.md#resetting-to-the-defaults).

### Visa alla systemfältsikoner hela tiden

Som standard döljs systemfältsikoner, som Dropbox, 1Password eller Steam, bakom pilen för att expandera systemfältet i den övre raden, som visar dem när du håller pekaren över den. Om du vill ha dem exponerade hela tiden högerklickar du på expanderpilen för att öppna hanteraren för systemfältsikoner och fäster sedan de ikoner du vill hålla synliga. Du kan också dölja dem du aldrig vill se.

### Rundade fönsterhörn

Omarchys standarddesign har fyrkantiga hörn, men om du vill mjuka upp det lite väljer du _Appearance > Windows > Corners > Rounded_ i Omarchy-menyn, eller kör `omarchy hyprland corners rounded`. _Theme_ går tillbaka till vad temat än använder.

För att välja din egen radie stannar du kvar på _Theme_ (`omarchy hyprland corners theme`), eftersom Rounded och Sharp laddas efter din konfiguration och åsidosätter den. Avkommentera sedan rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ta bort mellanrum mellan fönster

På bärbara datorers skärmar föredrar vissa att inte slösa några pixlar på mellanrum mellan fönster (eller ens en övre rad, som du kan slå av och på med `Super + Shift + Space`). Stäng av alla mellanrum och kanter med _Appearance > Windows > Gaps Off_ i Omarchy-menyn, eller `Super + Shift + Backspace`. De förblir avstängda tills du slår på dem igen.

### Gör saker lättare att se

Omarchy har en handfull inställningar för när skärmen är svår att läsa eller för rörig:

- **Zooma hela skärmen.** `Super + Ctrl + Z` zoomar in där pekaren är, och vyn följer pekaren när du rör dig. Tryck på den igen för mer, och `Super + Ctrl + Alt + Z` för att zooma hela vägen ut igen.
- **Större text överallt.** Skärmpanelen i den övre raden har en inställning för textstorlek som skalar text i Omarchys egna menyer och paneler, i appar och i terminaler, utan att göra allt annat större. `omarchy display text size 16` gör det från en terminal, och `omarchy display text size reset` går tillbaka.
- **Större allting.** `Super + /` ökar skärmskalningen ett steg och `Super + Alt + /` minskar den ett steg. Se [skärmar](34-monitors.md).
- **Ingen rörelse.** _Appearance > Animations Off_ i Omarchy-menyn stänger av animationer, oskärpa och skuggor.
- **Solida fönster.** _Appearance > Windows > Opacity > Opaque_ hindrar allt från att lysa igenom bakom det du läser.
- **Diktering i stället för att skriva.** Håll ned `Right Alt` och prata. Se [diktering](15-text-extraction-dictation.md).

Omarchy levereras inte med någon skärmläsare, något skärmtangentbord eller tröga tangenter.
