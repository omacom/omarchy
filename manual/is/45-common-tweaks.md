# Algengar lagfæringar

Þetta eru litlu breytingarnar sem fólk gerir oftast á útliti Omarchy. Upplýsingar um hvar stillingaskrárnar eru og hvernig þær virka er að finna í [stillingaskrár](44-dotfiles.md).

Öðru hverju þarf kerfisuppfærsla að endurstilla stillingu í upprunalegt ástand. Ef það gerist glatast breytingarnar þínar ekki, heldur eru þær settar í `.bak.<timestamp>` skrá við hliðina á upprunalegu skránni.

Ef þú klúðrar einhverju getur þú endurheimt einstaka stillingu í gegnum _Uppfærsla > Stillingar_ í Omarchy-valmyndinni (`Super + Space`). Ef þú _í alvörunni_ klúðrar öllu, sjá [endurstilling í sjálfgefin gildi](44-dotfiles.md#resetting-to-the-defaults).

### Birta öll bakkatákn allan tímann

Sjálfgefið eru bakkatákn, eins og Dropbox, 1Password eða Steam, falin á bak við örina sem stækkar bakkann í efstu stikunni, sem birtir þau þegar þú heldur bendlinum yfir henni. Ef þú vilt hafa þau sýnileg allan tímann skaltu hægrismella á stækkunarörina til að opna stjórnun bakkatákna og festa síðan táknin sem þú vilt halda sýnilegum. Þú getur líka falið þau sem þú vilt aldrei sjá.

### Rúnnuð gluggahorn

Sjálfgefin hönnun Omarchy er með ferköntuð horn, en ef þú vilt mýkja það aðeins skaltu velja _Útlit > Gluggar > Gluggahorn > Rúnnuð horn_ í Omarchy-valmyndinni eða keyra `omarchy hyprland corners rounded`. _Þemahorn_ fer aftur í það sem þemað notar.

Til að velja þinn eigin radíus skaltu vera áfram á _Þemahornum_ (`omarchy hyprland corners theme`), þar sem Rúnnuð og Skörp hlaðast inn eftir stillingunni þinni og hnekkja henni. Fjarlægðu síðan athugasemdamerkin við ávalning í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Fjarlægja gluggabil

Á fartölvuskjám kjósa sumir að sóa engum pixlum í gluggabil (eða jafnvel efstu stiku, sem þú getur slökkt á og kveikt með `Super + Shift + Space`). Slökktu á öllum bilum og römmum með _Útlit > Gluggar > Gluggabil af_ í Omarchy-valmyndinni eða `Super + Shift + Backspace`. Þau haldast slökkt þar til þú kveikir á þeim aftur.

### Gera hluti auðveldari að sjá

Omarchy er með nokkrar stillingar fyrir þegar erfitt er að lesa af skjánum eða hann er of annasamur:

- **Þysja að öllum skjánum.** `Super + Ctrl + Z` þysjar inn að þar sem bendillinn er og útsýnið fylgir bendlinum þegar þú hreyfir hann. Ýttu aftur á það til að þysja meira inn og `Super + Ctrl + Alt + Z` til að þysja alla leið út aftur.
- **Stærri texti alls staðar.** Skjáborðið í efstu stikunni er með stillingu fyrir textastærð sem kvarðar texta í valmyndum og borðum Omarchy sjálfs, í forritum og í skipanalínum, án þess að stækka allt annað. `omarchy display text size 16` gerir það frá skipanalínu og `omarchy display text size reset` fer aftur.
- **Stærra allt.** `Super + /` eykur kvörðun skjásins í þrepum og `Super + Alt + /` minnkar hana í þrepum. Sjá [skjái](34-monitors.md).
- **Engin hreyfing.** _Útlit > Hreyfingar af_ í Omarchy-valmyndinni slekkur á hreyfingum, óskýrleika og skuggum.
- **Gegnheilir gluggar.** _Útlit > Gluggar > Ógegnsæi glugga > Ógegnsæir gluggar_ kemur í veg fyrir að nokkuð sjáist í gegn á bak við það sem þú ert að lesa.
- **Talinnsláttur í stað þess að vélrita.** Haltu inni `Right Alt` og talaðu. Sjá [talinnsláttur](15-text-extraction-dictation.md).

Omarchy fylgir hvorki skjálesari, skjályklaborð né festilyklar.
