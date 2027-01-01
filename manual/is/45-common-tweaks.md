# Algengar fínstillingar

Þetta eru litlu breytingarnar sem fólk gerir oftast á Omarchy. Sjá [stillingaskrár](44-dotfiles.md) um hvar stillingaskrárnar eru og hvernig þær virka.

Stundum þarf kerfisuppfærsla að endurstilla stillingu í upprunalegt ástand. Ef það gerist týnast breytingarnar þínar ekki, heldur eru þær settar í `.bak.<timestamp>` skrá við hliðina á upprunalegu skránni.

Ef þú klúðrar einhverju geturðu endurstillt einstaka stillingu með _Update > Config_ í Omarchy-valmyndinni (`Super + Space`). Ef þú klúðrar *virkilega* öllu, sjá [að endurstilla á sjálfgefin gildi](44-dotfiles.md#resetting-to-the-defaults).

### Sýna öll tákn í bakka allan tímann

Sjálfgefið eru tákn í bakka, eins og Dropbox, 1Password eða Steam, falin á bak við stækkunarörina fyrir bakkann í efstu stikunni, sem sýnir þau þegar þú heldur bendlinum yfir henni. Ef þú vilt hafa þau sýnileg allan tímann skaltu hægrismella á stækkunarörina til að opna stjórnun tákna í bakka og festa síðan táknin sem þú vilt halda sýnilegum. Þú getur líka falið þau sem þú vilt aldrei sjá.

### Rúnnað gluggahorn

Sjálfgefin hönnun Omarchy er með kassalaga horn, en ef þú vilt mýkja það aðeins skaltu velja _Appearance > Windows > Corners > Rounded_ í Omarchy-valmyndinni, eða keyra `omarchy hyprland corners rounded`. _Theme_ fer aftur í það sem þemað notar.

Til að velja þinn eigin radíus skaltu vera áfram á _Theme_ (`omarchy hyprland corners theme`), þar sem Rounded og Sharp hlaðast eftir stillingunni þinni og yfirskrifa hana. Taktu síðan afleiðingu á rúnun úr athugasemd í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjarlægja bil milli glugga

Á fartölvuskjám kjósa sumir að sóa ekki neinum díllum í bil milli glugga (eða jafnvel efstu stiku, sem þú getur slökkt og kveikt á með `Super + Shift + Space`). Slökktu á öllum bilum og römmum með _Appearance > Windows > Gaps Off_ í Omarchy-valmyndinni, eða `Super + Shift + Backspace`. Þau eru áfram slökkt þar til þú kveikir á þeim aftur.

### Að gera hluti auðveldara að sjá

Omarchy er með nokkrar stillingar fyrir þegar erfitt er að lesa af skjánum eða hann er of annasamur:

- **Þysja að öllum skjánum.** `Super + Ctrl + Z` þysjar að þar sem bendillinn er, og sýnin fylgir bendlinum þegar þú hreyfir hann. Ýttu aftur til að þysja meira að, og `Super + Ctrl + Alt + Z` til að þysja alveg út aftur.
- **Stærri texti alls staðar.** Skjástillingaborðið í efstu stikunni er með stillingu fyrir textastærð sem kvarðar texta í eigin valmyndum og borðum Omarchy, í öppum og í skipanalínum, án þess að gera allt annað stærra. `omarchy display text size 16` gerir það úr skipanalínu, og `omarchy display text size reset` fer aftur.
- **Stærra allt.** `Super + /` stækkar kvörðun skjásins og `Super + Alt + /` minnkar hana. Sjá [skjái](34-monitors.md).
- **Engin hreyfing.** _Appearance > Animations Off_ í Omarchy-valmyndinni slekkur á hreyfimyndum, þoku og skuggum.
- **Gagnsæislausir gluggar.** _Appearance > Windows > Opacity > Opaque_ kemur í veg fyrir að nokkuð sjáist í gegn fyrir aftan það sem þú ert að lesa.
- **Upplestur í stað þess að vélrita.** Haltu `Right Alt` og talaðu. Sjá [upplestur](15-text-extraction-dictation.md).

Omarchy fylgir hvorki skjálesari, skjáborðstastatur né festilyklar.

### Tungumál og svæði

Omarchy talar 50 tungumál, sama safn og omarchy.org, og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Setup > Region > Language_, eða keyra `omarchy language <code>` í skipanalínu (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og eigin tilkynningar Omarchy skipta strax um tungumál, og hvert app sem þú opnar á eftir fylgir líka. Öpp sem þegar voru opin skipta þegar þú endurræsir þau.

![Omarchy-valmyndin skiptir á milli ensku, katalónsku, grísku, pólsku og sinhalísku](images/language-menu.webp)

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og annað svæði gerir (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), skaltu velja svæði undir _Setup > Region > Formats_, þar sem hver valkostur sýnir dæmi, eða keyra `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Same as language_ fer aftur í eigin snið tungumálsins. Eins og tungumálaskipti nær það til appa sem þú opnar á eftir.

Omarchy kemur í tveimur útgáfum. Kínverska útgáfan er með Kínaspegla Omarchy (netþjónana sem uppfærslur sækja af), og öpp sem virka í meginlands-Kína í stað þeirra sem eru bönnuð, með flýtilyklum þeirra. Alþjóðlega útgáfan er allt annað. Uppsetningarforritið velur kínversku útgáfuna út frá tímabelti meginlands-Kína.

Til að skipta skaltu velja _China_ eða _Global_ undir _Setup > Region > Edition_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við öppum og flýtilyklum útgáfunnar og uppfærir kerfið strax frá speglum hennar; þróunartól eins og npm, pip og Go fylgja eftir næstu endurræsingu þína.
