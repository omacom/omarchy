# Biežākie pielāgojumi

Šīs ir nelielās izmaiņas, ko cilvēki visbiežāk veic Omarchy izskatā. Par to, kur atrodas konfigurācijas faili un kā tie darbojas, skatiet [konfigurācijas faili](44-dotfiles.md).

Reizēm sistēmas atjauninājumam konfigurācija jāatjauno tās sākotnējā stāvoklī. Ja tā notiek, jūsu izmaiņas nepazūd, bet tiek ievietotas `.bak.<timestamp>` failā blakus oriģinālam.

Ja kaut ko sabojājat, varat atjaunot atsevišķu konfigurāciju, izmantojot _Update > Config_ Omarchy izvēlnē (`Super + Space`). Ja _patiešām_ sabojājat visu, skatiet [atjaunošana uz noklusējumiem](44-dotfiles.md#resetting-to-the-defaults).

### Rādīt visas paplātes ikonas visu laiku

Pēc noklusējuma paplātes ikonas, piemēram, Dropbox, 1Password vai Steam, ir paslēptas aiz paplātes izvērsēja bultiņas augšējā joslā, kas tās parāda, kad pār to novietojat kursoru. Ja vēlaties, lai tās visu laiku būtu redzamas, ar labo pogu noklikšķiniet uz izvērsēja bultiņas, lai atvērtu paplātes ikonu pārvaldnieku, pēc tam piespraudiet ikonas, ko vēlaties paturēt redzamas. Varat arī paslēpt tās, ko nekad nevēlaties redzēt.

### Noapaļoti logu stūri

Omarchy noklusējuma dizainam ir kvadrātveida stūri, bet, ja vēlaties to nedaudz mīkstināt, Omarchy izvēlnē izvēlieties _Appearance > Windows > Corners > Rounded_ vai palaidiet `omarchy hyprland corners rounded`. _Theme_ atgriež to, ko izmanto attiecīgā tēma.

Lai izvēlētos savu rādiusu, palieciet pie _Theme_ (`omarchy hyprland corners theme`), jo Rounded un Sharp tiek ielādēti pēc jūsu konfigurācijas un to pārraksta. Pēc tam atkomentējiet noapaļošanu failā `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Noņemt logu atstarpes

Klēpjdatoru ekrānos daži cilvēki dod priekšroku netērēt nevienu pikseli logu atstarpēm (vai pat augšējai joslai, ko varat izslēgt ar `Super + Shift + Space`). Izslēdziet visas atstarpes un apmales ar _Appearance > Windows > Gaps Off_ Omarchy izvēlnē vai `Super + Shift + Backspace`. Tās paliek izslēgtas, līdz tās atkal ieslēdzat.

### Kā padarīt visu vieglāk saskatāmu

Omarchy ir daži iestatījumi gadījumiem, kad ekrānu ir grūti salasīt vai tas ir pārāk pārblīvēts:

- **Tālummaiņa visā ekrānā.** `Super + Ctrl + Z` pietuvina vietu, kur atrodas rādītājs, un skats seko rādītājam, kad to pārvietojat. Nospiediet to vēlreiz, lai pietuvinātu vēl vairāk, un `Super + Ctrl + Alt + Z`, lai pilnībā attālinātu atpakaļ.
- **Lielāks teksts visur.** Augšējās joslas displeja panelī ir teksta lieluma iestatījums, kas mērogo tekstu Omarchy paša izvēlnēs un paneļos, lietotnēs un termināļos, nepadarot lielāku visu pārējo. `omarchy display text size 16` to dara no termināļa, un `omarchy display text size reset` atgriež atpakaļ.
- **Lielāks viss.** `Super + /` pa pakāpienam palielina displeja mērogošanu, un `Super + Alt + /` to samazina. Skatiet [monitorus](34-monitors.md).
- **Bez kustības.** _Appearance > Animations Off_ Omarchy izvēlnē izslēdz animācijas, izpludināšanu un ēnas.
- **Necaurspīdīgi logi.** _Appearance > Windows > Opacity > Opaque_ neļauj nekam spīdēt cauri aiz tā, ko lasāt.
- **Diktēšana rakstīšanas vietā.** Turiet nospiestu `Right Alt` un runājiet. Skatiet [diktēšanu](15-text-extraction-dictation.md).

Omarchy netiek piegādāts ar ekrāna lasītāju, ekrāna tastatūru vai lipīgajiem taustiņiem.
