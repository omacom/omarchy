# Ateinate iš Mac ar Windows

Jei metų metus praleidote su macOS ar Windows, jūsų pirštai žino šimtą dalykų, kurių jūsų smegenys jau pamiršo, kad kada nors išmoko. Šis skyrius yra vertimo sluoksnis: kur tie instinktai atsiduria Omarchy. Pačios funkcijos išsamiai aprašytos kitur. Čia – tik žemėlapis.

### Super yra visa ko centras

Visa raumenų atmintis, kurią susikūrėte aplink Cmd ar Windows klavišą, perkeliama į vieną klavišą: Super. Tai Windows klavišas PC klaviatūroje, ir jis yra beveik kiekvieno Omarchy sparčiojo klavišo pagrindas.

Jūsų Spotlight ar Raycast ar Start meniu refleksas tampa `Super + Space`. Tai atidaro Omarchy meniu, kuris paleidžia programėles, keičia nustatymus, įdiegia programinę įrangą, fiksuoja ekraną ir atlieka beveik viską kitą. Pradėkite vesti tekstą, kad filtruotumėte. `Super + Alt + Space` rodo visas programėles viename tinklelyje, kaip tai daro Launchpad. Žr. [langai ir darbo sritys](08-navigation.md).

### Jokių darbalaukio piktogramų, o dokas nesimaišo po kojomis

Nėra piktogramų, kurias reikėtų dėlioti darbalaukyje. Dokas yra, bet jis pasislepia, kai tik darbo srityje atsiranda langas, kol nustumiate žymeklį prie jo ekrano krašto (apatinio, nebent jį perkėlėte). Žr. [dokas](08-navigation.md#the-dock).

Programėlės paleidžiamos sparčiuoju klavišu arba iš meniu: `Super + Return` – terminalui, `Super + Shift + Return` – naršyklei, o `Super + K` – visko, kas susieta, sąrašui.

Vienintelis nuolatinis sąsajos elementas yra [viršutinė juosta](09-the-top-bar.md), kuri atlieka tai, ką anksčiau jums darė meniu juosta, sistemos dėklas ir Notification Center. Beveik kiekvienas jos valdiklis ką nors daro paspaudus kairiuoju, dešiniuoju ir viduriniu pelės mygtuku.

### Langai išsidėsto patys

Didžiausias mąstymo pokytis: nereikia tampyti langų ar pritraukti jų prie ekrano pusių. Atidarote langą ir jis užima visą ekraną. Atidarote antrą – ir jie jį pasidalija. Niekada nereikia žvejoti lango iš po kito, nes langai nesidengia.

Kai jums tikrai reikia slankiojo lango, `Super + T` perjungia aktyvųjį iš išdėstymo plytelėmis (ir atgal). Bet pirmiausia suteikite plytelių išdėstymui tikrą šansą. Tai – viso reikalo širdis. [Langai ir darbo sritys](08-navigation.md) jus per tai praves.

Darbo sritys atrodys pažįstamos: tai macOS Spaces arba Windows virtualūs darbalaukiai, tik čia jūs jas iš tikrųjų naudosite, nes `Super + 1/2/3/4` iškart peršoka į vieną, o `Super + Shift + 1/2/3/4` ten nusiunčia aktyvų langą. Jokio animacijos delsimo, tik momentiniai peršokimai. Tai reiškia, kad jums gali net nebereikėti kelių monitorių, jei buvote prie to pripratę anksčiau.

### Kopijavimas ir įklijavimas tiesiog veikia

Mac kompiuteryje visur turėjote Cmd + C. Windows kompiuteryje visur turėjote Ctrl + C, išskyrus terminalą, kur jis nužudo jūsų programą. Omarchy jums duoda `Super + C`, `Super + X` ir `Super + V`, ir jie veikia visur, įskaitant terminalą. Nereikia mokytis atskiro reflekso apvalkalui.

Windows žmonės: jūsų Win + V iškarpinės istorija gyvena ant `Super + Ctrl + V`, ir joje laikomi ne tik tekstai, bet ir vaizdai. Žr. [iškarpinė](11-unified-clipboard-history.md).

### Vertimo lentelė

| Ko siekiate | Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start meniu | `Super + Space`, Omarchy meniu |
| AirDrop | LocalSend, per `Super + Ctrl + S`. Žr. [darbalaukio programėlės](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` arba `Print Screen`. Žr. [ekrano nuotraukos ir įrašymas](14-screenshots-recording.md) |
| Ekrano bendrinimas skambučio metu | Pradėkite tai iš skambučio, tada pasirinkite ekraną, langą ar sritį. Žr. [ekrano bendrinimas](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ programėlių tinklelyje (`Super + Alt + Space`). Žr. [kaip pridėti spausdintuvą?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Pranešimų istorija ant `Super + Shift + Alt + ,` |
| Time Machine (sistemai) | Automatinės [sistemos momentinės kopijos](48-system-snapshots.md) kiekvieno atnaujinimo metu |
| App Store / diegimo programos atsisiuntimas | _Install_ meniu arba `omarchy pkg add`. Žr. [kiti paketai](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ meniu, kuris redaguoja paprastus konfigūracijos failus. Žr. [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, ant `Super + Shift + F`. Žr. [darbalaukio programėlės](20-guis.md#files) |
| Safari / Edge | Google Chrome ant `Super + Shift + Return`; pasirinkite kitą skiltyje _Setup > Defaults > Browser_. Žr. [naršyklės](18-browsers.md) |
| Preview / Photos | Omaview nuotraukoms, vaizdo ir muzikai, Document Viewer PDF failams. Žr. [darbalaukio programėlės](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, ant `Super + Shift + N`; pasirinkite kitą skiltyje _Setup > Defaults > Editor_ |

### Kai kurie dalykai tikrai yra kitokie

Daug nustatymų gyvena jūsų redaguojamuose tekstiniuose failuose, o ne skydeliuose, kuriuos spaudinėjate. Tai skamba primityviai, kol nesuprantate, kad tai reiškia, jog kiekvieną pakeitimą galima pamatyti, nukopijuoti į kitą savo kompiuterį ir įdėti į versijų kontrolę. _Setup_ meniu jus iškart nukelia į tinkamą failą ir, kai baigiate, paleidžia iš naujo tai, ką reikia paleisti iš naujo.

Atnaujinimai ateina per vieną komandą, _Update > Omarchy_, kuri atnaujina patį Omarchy ir kiekvieną sistemos paketą, prieš tai padarydama momentinę kopiją. Jokių atskirų programėlių atnaujintojų, erzinančių jus atsitiktiniais momentais. Žr. [atnaujinimai](47-updates.md).

Programinė įranga ateina iš paketų tvarkytuvės, o ne iš atsisiųstų diegimo programų. Žr. [kiti paketai](17-other-packages.md).

O kai uždarote langą, programėlė iš tikrųjų išsijungia. Nėra macOS nežinios, kur programa toliau veikia be jokių langų. `Super + W` (arba `Super + Q`, jei atvykote su tokia pirštų atmintimi) reiškia – dingo.

### Mac aparatinėje įrangoje

Omarchy gerai veikia Intel Mac kompiuteriuose, o M1, M2 ir M3 Mac kompiuteriuose – su Omarchy for Apple Silicon. Žr. [Mac palaikymas](05-mac-support.md). O klaviatūra jums maloni: Omarchy nieko neperdaro, o Linux laiko Command klavišą Super, todėl Super yra būtent ten, kur visada buvo Cmd. Jūsų nykštys persikraustymo nė nepastebės.

### Skirkite tam dvi savaites

Instinktai persikelia greičiau, nei manote. Kartą permeskite akimis [sparčiųjų klavišų](10-hotkeys.md) skyrių, o kai tik užstringate dėl susiejimo, spauskite `Super + K`. Jis parodys juos visus. Tai vienintelis spartusis klavišas, kurį jums iš tikrųjų reikia įsiminti.
