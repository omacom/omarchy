# Biežākie pielāgojumi

Šīs ir nelielās izmaiņas, ko cilvēki Omarchy veic visbiežāk. Par to, kur atrodas konfigurācijas faili un kā tie darbojas, skatiet [konfigurācijas failus](44-dotfiles.md).

Reizēm sistēmas atjauninājumam nākas atjaunot konfigurāciju tās sākotnējā stāvoklī. Ja tā notiek, jūsu izmaiņas nepazūd, bet tiek ievietotas `.bak.<timestamp>` failā blakus oriģinālam.

Ja kaut ko sabojājat, atsevišķu konfigurāciju varat atjaunot, izmantojot _Atjaunināšana > Konfigurācija_ Omarchy izvēlnē (`Super + Space`). Ja _tiešām_ visu sabojājat, skatiet [atjaunošanu uz noklusējuma vērtībām](44-dotfiles.md#resetting-to-the-defaults).

### Visu laiku rādīt visas teknes ikonas

Pēc noklusējuma teknes ikonas, piemēram, Dropbox, 1Password vai Steam, ir paslēptas aiz teknes izvēršanas bultiņas augšējā joslā, kas tās parāda, kad uzvirzāt tai kursoru. Ja vēlaties, lai tās būtu redzamas visu laiku, ar labo pogu noklikšķiniet uz izvēršanas bultiņas, lai atvērtu teknes ikonu pārvaldnieku, un pēc tam piespraudiet ikonas, ko vēlaties paturēt redzamas. Varat arī paslēpt tās, ko nekad nevēlaties redzēt.

### Noapaļoti logu stūri

Omarchy noklusējuma dizains ir ar kvadrātveida stūriem, bet, ja vēlaties to nedaudz mīkstināt, Omarchy izvēlnē izvēlieties _Izskats > Logi > Stūri > Noapaļoti_ vai palaidiet `omarchy hyprland corners rounded`. Opcija _Motīvs_ atgriežas pie tā, ko izmanto motīvs.

Lai izvēlētos savu rādiusu, palieciet pie _Motīvs_ (`omarchy hyprland corners theme`), jo Noapaļoti un Asi tiek ielādēti pēc jūsu konfigurācijas un to pārraksta. Pēc tam `~/.config/hypr/looknfeel.lua` failā atkomentējiet noapaļošanu:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Logu atstarpju noņemšana

Klēpjdatoru displejos daži cilvēki labprāt netērē nevienu pikseli logu atstarpēm (vai pat augšējai joslai, ko varat izslēgt ar `Super + Shift + Space`). Izslēdziet visas atstarpes un apmales ar _Izskats > Logi > Atstarpes izslēgtas_ Omarchy izvēlnē vai ar `Super + Shift + Backspace`. Tās paliek izslēgtas, līdz atkal tās ieslēdzat.

### Kā visu padarīt vieglāk saskatāmu

Omarchy ir daži iestatījumi gadījumiem, kad ekrānu ir grūti salasīt vai tas ir pārāk aizņemts:

- **Pietuvināt visu ekrānu.** `Super + Ctrl + Z` pietuvina vietu, kur atrodas rādītājs, un skats seko rādītājam, kad pārvietojaties. Nospiediet to vēlreiz, lai pietuvinātu vēl vairāk, un `Super + Ctrl + Alt + Z`, lai attālinātu līdz galam atpakaļ.
- **Lielāks teksts visur.** Displeja panelim augšējā joslā ir teksta lieluma iestatījums, kas mērogo tekstu Omarchy paša izvēlnēs un paneļos, lietotnēs un termināļos, nepadarot lielāku neko citu. `omarchy display text size 16` to izdara no termināļa, un `omarchy display text size reset` atgriežas atpakaļ.
- **Lielāks viss.** `Super + /` par vienu soli palielina displeja mērogošanu, un `Super + Alt + /` to par vienu soli samazina. Skatiet [monitorus](34-monitors.md).
- **Bez kustības.** _Izskats > Animācijas izslēgtas_ Omarchy izvēlnē izslēdz animācijas, izpludināšanu un ēnas.
- **Necaurspīdīgi logi.** _Izskats > Logi > Necaurspīdīgums > Necaurspīdīgi_ neļauj nekam spīdēt cauri aiz tā, ko lasāt.
- **Diktēšana rakstīšanas vietā.** Turiet nospiestu `Right Alt` un runājiet. Skatiet [diktēšanu](15-text-extraction-dictation.md).

Omarchy komplektā nav ekrāna lasītāja, ekrāna tastatūras vai pielīpošo taustiņu.

### Valoda un reģions

Omarchy runā 50 valodās — tajā pašā kopumā, kas pieejama vietnē omarchy.org, — un noklusējuma valoda ir angļu valoda. Lai pārslēgtu, atveriet Omarchy izvēlni un dodieties uz _Iestatīšana > Reģions > Valoda_ vai terminālī palaidiet `omarchy language <code>` (`omarchy language list` parāda kodus). Izvēlne, darbvirsma un Omarchy paša paziņojumi valodu maina nekavējoties, un arī katra lietotne, ko atverat pēc tam, tai seko. Lietotnes, kas jau bija atvērtas, pārslēdzas, tiklīdz tās restartējat.

![Omarchy izvēlne, kas pārslēdzas starp angļu, katalāņu, grieķu, poļu un singāļu valodu](images/language-menu.webp)

Lai paturētu valodu, bet datumus, laikus, skaitļus, naudu, mērvienības un papīra izmērus rakstītu tā, kā to dara citā reģionā (piemēram, angļu valoda ar Eiropas datumiem un 24 stundu pulksteni), izvēlieties reģionu sadaļā _Iestatīšana > Reģions > Formāti_, kur katrai izvēlei tiek rādīts paraugs, vai palaidiet `omarchy region formats <code>` (`omarchy region formats list` parāda kodus). Opcija _Tāpat kā valodai_ atgriežas pie pašas valodas formātiem. Tāpat kā valodas pārslēgšana, tā sasniedz lietotnes, ko atverat pēc tam.

Omarchy ir pieejams divos izdevumos. Ķīnas izdevumā ir Omarchy Ķīnas spoguļserveri (serveri, no kuriem lejupielādē atjauninājumus), un bloķēto lietotņu vietā ir lietotnes, kas darbojas kontinentālajā Ķīnā, ar to karstajiem taustiņiem. Globālais izdevums ir viss pārējais. Instalētājs Ķīnas izdevumu izvēlas pēc kontinentālās Ķīnas laika joslas.

Lai pārslēgtu, sadaļā _Iestatīšana > Reģions > Izdevums_ izvēlieties _Ķīna_ vai _Globālais_ vai palaidiet `omarchy region set cn` vai `omarchy region set global`. Tas nekavējoties pievieno izdevuma lietotnes un karstos taustiņus un atjaunina sistēmu no tā spoguļserveriem; izstrādātāju rīki, piemēram, npm, pip un Go, seko pēc nākamās restartēšanas.
