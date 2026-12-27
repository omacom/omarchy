# Algengar fínstillingar

Þetta eru litlu breytingarnar sem fólk gerir oftast á útliti Omarchy. Sjá [stillingarskrár](44-dotfiles.md) til að vita hvar stillingarskrárnar eru og hvernig þær virka.

Stundum þarf kerfisuppfærsla að endurstilla stillingu í upprunalegt ástand. Ef það gerist glatast breytingarnar þínar ekki, heldur eru þær settar í `.bak.<timestamp>` skrá við hliðina á upprunalegu skránni.

Ef þú klúðrar einhverju getur þú endurheimt staka stillingu í gegnum _Update > Config_ í Omarchy-valmyndinni (`Super + Space`). Ef þú klúðrar *í alvörunni* öllu, sjá [að endurstilla í sjálfgefin gildi](44-dotfiles.md#resetting-to-the-defaults).

### Birta öll tákn í kerfisbakkanum alltaf

Sjálfgefið eru tákn í kerfisbakkanum, eins og Dropbox, 1Password eða Steam, falin á bak við stækkunarörina fyrir bakkann í efstu stikunni, sem birtir þau þegar þú heldur bendlinum yfir henni. Ef þú vilt hafa þau sýnileg alltaf skaltu hægrismella á stækkunarörina til að opna umsjón fyrir tákn í bakka og festa síðan táknin sem þú vilt halda sýnilegum. Þú getur líka falið þau sem þú vilt aldrei sjá.

### Rúnnuð gluggahorn

Sjálfgefin hönnun Omarchy er með ferköntuð horn, en ef þú vilt mýkja það aðeins skaltu velja _Appearance > Windows > Corners > Rounded_ í Omarchy-valmyndinni eða keyra `omarchy hyprland corners rounded`. _Theme_ fer aftur í það sem þemað notar.

Til að velja þinn eigin radíus skaltu vera áfram á _Theme_ (`omarchy hyprland corners theme`), þar sem Rounded og Sharp hlaðast inn á eftir stillingunum þínum og yfirskrifa þær. Taktu síðan athugasemdina af ávalningunni í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjarlægja bil á milli glugga

Á skjám fartölva kjósa sumir að sóa engum pixlum í bil á milli glugga (eða jafnvel efstu stiku, sem þú getur slökkt og kveikt á með `Super + Shift + Space`). Slökktu á öllum bilum og römmum með _Appearance > Windows > Gaps Off_ í Omarchy-valmyndinni eða `Super + Shift + Backspace`. Þau eru áfram slökkt þar til þú kveikir á þeim aftur.

### Að gera allt auðsærra

Omarchy er með handfylli af stillingum fyrir þegar erfitt er að lesa af skjánum eða hann er of annasamur:

- **Aðdráttur á allan skjáinn.** `Super + Ctrl + Z` stækkar aðdráttinn þar sem bendillinn er og útsýnið fylgir bendlinum þegar þú hreyfir hann. Ýttu aftur á það til að stækka enn meira og `Super + Ctrl + Alt + Z` til að minnka aðdráttinn aftur alveg út.
- **Stærri texti alls staðar.** Skjáborðið í efstu stikunni er með stillingu fyrir textastærð sem kvarðar texta í eigin valmyndum og borðum Omarchy, í forritum og í skipanalínum, án þess að gera allt annað stærra. `omarchy display text size 16` gerir það úr skipanalínu og `omarchy display text size reset` fer aftur í sjálfgefið.
- **Allt stærra.** `Super + /` stækkar kvörðun skjásins og `Super + Alt + /` minnkar hana. Sjá [skjái](34-monitors.md).
- **Engin hreyfing.** _Appearance > Animations Off_ í Omarchy-valmyndinni slekkur á hreyfimyndum, þoku og skuggum.
- **Ógagnsæir gluggar.** _Appearance > Windows > Opacity > Opaque_ kemur í veg fyrir að eitthvað sjáist í gegn fyrir aftan það sem þú ert að lesa.
- **Inntal í stað innsláttar.** Haltu inni `Right Alt` og talaðu. Sjá [inntal](15-text-extraction-dictation.md).

Omarchy fylgir hvorki skjálesari, skjá lyklaborð né fastir lyklar.
