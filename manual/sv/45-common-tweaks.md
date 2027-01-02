# Vanliga justeringar

Det här är de små ändringarna som folk oftast gör i Omarchy. För var konfigurationsfilerna finns och hur de fungerar, se [konfigurationsfiler](44-dotfiles.md).

Ibland måste en systemuppdatering återställa en konfiguration till sitt ursprungliga skick. Om det händer går dina ändringar inte förlorade, utan läggs i en `.bak.<timestamp>`-fil bredvid originalet.

Om du klantar till något kan du återställa en enskild konfiguration via _Uppdatering > Konfiguration_ i Omarchy-menyn (`Super + Space`). Om du klantar till det _rejält_, se [återställa till standardvärdena](44-dotfiles.md#resetting-to-the-defaults).

### Visa alla ikoner i systemfältet hela tiden

Som standard är ikoner i systemfältet, som Dropbox, 1Password eller Steam, dolda bakom expanderpilen för systemfältet i den övre raden, som visar dem när du hovrar över den. Om du vill ha dem exponerade hela tiden högerklickar du på expanderpilen för att öppna hanteraren för ikoner i systemfältet, och fäster sedan de ikoner du vill ha kvar synliga. Du kan också dölja dem du aldrig vill se.

### Rundade fönsterhörn

Omarchys standarddesign har fyrkantiga hörn, men om du vill mjuka upp det lite väljer du _Utseende > Fönster > Hörn > Rundade_ i Omarchy-menyn, eller kör `omarchy hyprland corners rounded`. _Tema_ går tillbaka till det som temat använder.

För att välja din egen radie stannar du på _Tema_ (`omarchy hyprland corners theme`), eftersom Rundade och Skarpa laddas efter din konfiguration och åsidosätter den. Ta sedan bort kommentaren för rounding i `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ta bort mellanrum mellan fönster

På bärbara datorers skärmar föredrar vissa att inte slösa några pixlar på mellanrum mellan fönster (eller ens en övre rad, som du kan slå av med `Super + Shift + Space`). Stäng av alla mellanrum och kanter med _Utseende > Fönster > Mellanrum av_ i Omarchy-menyn, eller `Super + Shift + Backspace`. De förblir avstängda tills du slår på dem igen.

### Att göra saker lättare att se

Omarchy har en handfull inställningar för när skärmen är svår att läsa eller för rörig:

- **Zooma hela skärmen.** `Super + Ctrl + Z` zoomar in där pekaren är, och vyn följer pekaren när du rör dig. Tryck igen för mer, och `Super + Ctrl + Alt + Z` för att zooma hela vägen ut igen.
- **Större text överallt.** Skärmpanelen i den övre raden har en inställning för textstorlek som skalar text i Omarchys egna menyer och paneler, i appar och i terminaler, utan att göra allt annat större. `omarchy display text size 16` gör det från en terminal, och `omarchy display text size reset` går tillbaka.
- **Större allting.** `Super + /` stegar skärmskalningen uppåt och `Super + Alt + /` stegar den nedåt. Se [skärmar](34-monitors.md).
- **Ingen rörelse.** _Utseende > Animationer av_ i Omarchy-menyn stänger av animationer, oskärpa och skuggor.
- **Ogenomskinliga fönster.** _Utseende > Fönster > Opacitet > Ogenomskinlig_ stoppar allt från att synas igenom bakom det du läser.
- **Diktering istället för att skriva.** Håll ned `Right Alt` och prata. Se [diktering](15-text-extraction-dictation.md).

Omarchy levereras inte med någon skärmläsare, något skärmtangentbord eller tröga tangenter.

### Språk och region

Omarchy talar 50 språk, samma uppsättning som omarchy.org, och engelska är standard. För att byta öppnar du Omarchy-menyn och går till _Inställningar > Region > Språk_, eller kör `omarchy language <code>` i en terminal (`omarchy language list` visar koderna). Menyn, skrivbordet och Omarchys egna aviseringar byter språk omedelbart, och varje app du öppnar efteråt följer också med. Appar som redan var öppna byter när du startar om dem.

![Omarchy-menyn som växlar mellan engelska, katalanska, grekiska, polska och singalesiska](images/language-menu.webp)

För att behålla språket men skriva datum, tider, tal, pengar, enheter och pappersstorlekar som en annan region gör (engelska med europeiska datum och 24-timmarsklocka, till exempel) väljer du en region under _Inställningar > Region > Format_, där varje val visar ett exempel, eller kör `omarchy region formats <code>` (`omarchy region formats list` visar koderna). _Samma som språket_ går tillbaka till språkets egna format. Precis som ett språkbyte når det apparna du öppnar efteråt.

Omarchy finns i två utgåvor. Kinautgåvan har Omarchys speglar i Kina (servrarna som uppdateringar laddas ner från), och appar som fungerar i Fastlandskina i stället för blockerade sådana, med deras kortkommandon. Den globala utgåvan är allt annat. Installationsprogrammet väljer Kinautgåvan utifrån en tidszon i Fastlandskina.

För att byta väljer du _Kina_ eller _Global_ under _Inställningar > Region > Utgåva_, eller kör `omarchy region set cn` eller `omarchy region set global`. Det lägger till utgåvans appar och kortkommandon och uppdaterar systemet från dess speglar direkt; utvecklarverktyg som npm, pip och Go följer efter vid din nästa omstart.
