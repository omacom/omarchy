# Biežākie pielāgojumi

Šīs ir nelielās izmaiņas, ko cilvēki visbiežāk veic Omarchy izskatā. Par to, kur atrodas konfigurācijas faili un kā tie darbojas, skatiet [konfigurācijas failus](44-dotfiles.md).

Reizēm sistēmas atjauninājumam nākas atjaunot konfigurāciju tās sākotnējā stāvoklī. Ja tā notiek, jūsu izmaiņas nepazūd, bet tiek ievietotas `.bak.<timestamp>` failā blakus oriģinālam.

Ja kaut ko sačakarējat, atsevišķu konfigurāciju varat atjaunot Omarchy izvēlnē (`Super + Space`) ar _Update > Config_. Ja _tiešām_ sačakarējat visu, skatiet [atiestatīšanu uz noklusējumiem](44-dotfiles.md#resetting-to-the-defaults).

### Rādīt visas paplātes ikonas visu laiku

Pēc noklusējuma paplātes ikonas, piemēram, Dropbox, 1Password vai Steam, ir paslēptas aiz paplātes izvērsēja bultiņas augšējā joslā, kas tās parāda, kad tai pārvelkat ar kursoru. Ja vēlaties, lai tās visu laiku būtu atklātas, ar labo pogu noklikšķiniet uz izvērsēja bultiņas, lai atvērtu paplātes ikonu pārvaldnieku, un pēc tam piespraudiet ikonas, kuras vēlaties paturēt redzamas. Varat arī paslēpt tās, kuras nekad nevēlaties redzēt.

### Noapaļoti logu stūri

Omarchy noklusējuma dizains ir ar kvadrātveida stūriem, bet, ja vēlaties to nedaudz mīkstināt, Omarchy izvēlnē izvēlieties _Appearance > Windows > Window Corners > Rounded Corners_ vai palaidiet `omarchy hyprland corners rounded`. _Theme Corners_ atgriež atpakaļ to, ko izmanto tēma.

Lai izvēlētos savu rādiusu, palieciet pie _Theme Corners_ (`omarchy hyprland corners theme`), jo Rounded un Sharp tiek ielādēti pēc jūsu konfigurācijas un to pārraksta. Pēc tam failā `~/.config/hypr/looknfeel.lua` noņemiet komentāra atzīmi no noapaļošanas:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Noņemt logu atstarpes

Portatīvo datoru displejos daži cilvēki labprāt netērē nevienu pikseli logu atstarpēm (vai pat augšējai joslai, kuru varat ieslēgt un izslēgt ar `Super + Shift + Space`). Izslēdziet visas atstarpes un apmales Omarchy izvēlnē ar _Appearance > Windows > Window Gaps Off_ vai ar `Super + Shift + Backspace`. Tās paliek izslēgtas, līdz atkal tās ieslēdzat.

### Kā padarīt visu vieglāk saskatāmu

Omarchy ir vairāki iestatījumi gadījumiem, kad ekrānu ir grūti salasīt vai tas ir pārāk aizņemts:

- **Tuvināt visu ekrānu.** `Super + Ctrl + Z` tuvina vietu, kur atrodas rādītājs, un skats seko rādītājam, kad pārvietojaties. Nospiediet to vēlreiz, lai tuvinātu vēl vairāk, un `Super + Ctrl + Alt + Z`, lai attālinātu atpakaļ līdz galam.
- **Lielāks teksts visur.** Augšējās joslas displeja panelī ir teksta lieluma iestatījums, kas mērogo tekstu paša Omarchy izvēlnēs un paneļos, lietotnēs un termināļos, nepadarot lielāku neko citu. `omarchy display text size 16` to izdara no termināļa, un `omarchy display text size reset` atgriež atpakaļ.
- **Lielāks viss.** `Super + /` pa solim palielina displeja mērogošanu, un `Super + Alt + /` to pa solim samazina. Skatiet [monitorus](34-monitors.md).
- **Bez kustības.** _Appearance > Animations Off_ Omarchy izvēlnē izslēdz animācijas, izpludināšanu un ēnas.
- **Necaurspīdīgi logi.** _Appearance > Windows > Window Opacity > Opaque Windows_ neļauj nekam spīdēt cauri aiz tā, ko lasāt.
- **Diktēšana rakstīšanas vietā.** Turiet nospiestu `Right Alt` un runājiet. Skatiet [diktēšanu](15-text-extraction-dictation.md).

Omarchy komplektā nav ekrāna lasītāja, ekrāna tastatūras vai lipīgo taustiņu.
