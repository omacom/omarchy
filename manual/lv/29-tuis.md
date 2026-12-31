# Termināļa lietotnes

TUI (terminal user interface) ir pilnekrāna lietotne, kas darbojas terminālī un tiek vadīta no tastatūras. Omarchy uz tām balstās, jo tās ir ātras, tās seko jūsu tēmai un tās darbojas vienādi arī caur SSH. Šīs ir tās, kas jau ir instalētas.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) ir lieliska alternatīva kaut kam līdzīgam GitHub Desktop lietotnei, un tā darbojas terminālī.

Varat to palaist tieši, dodoties uz jebkuru Git pārvaldītu direktoriju un palaižot `lazygit`. Vai arī varat to palaist [Neovim](30-neovim.md) iekšienē, kur to var startēt ar `Space G G`.

Starp dažādajām rūtīm pārslēdzaties ar `Tab`. Failu rūtī atlasāt failus sagatavošanai ar `Space`, un pēc tam varat izveidot jaunu commit ar `c`. Visas pieejamās komandas varat redzēt ar `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) ir skaists resursu pārvaldnieks, kas rāda atmiņas, CPU, diska un tīkla lietojumu. Tas arī uzskaita visus aktīvos procesus un ļauj tos pārvaldīt.

Omarchy to sauc par Activity Monitor (Task Manager, ja nākat no Windows), un to palaižat no lietotņu palaidēja vai nospiežot `Super + Shift + T`. Tas atveras kā peldošs logs, kuru ar `Super + T` varat pārvērst par mozaīkas logu.

## Herdr

[Herdr](https://herdr.dev) ir termināļa darbvietas pārvaldnieks, kas radīts kodēšanas [aģentu](32-ai.md) palaišanai. Tas dod jums darbvietas, cilnes un rūtis, un uztur tās visas darbībā pastāvīgā sesijā, no kuras varat atvienoties un vēlāk atgriezties, līdzīgi kā [Tmux](25-terminal.md#tmux).

To palaižat (vai atkal pievienojaties esošajai sesijai) no lietotņu palaidēja vai ar `Super + Ctrl + Return`. Omarchy piedāvā Herdr konfigurāciju, kas atspoguļo tās Tmux konfigurāciju, tāpēc arī šeit prefiksa taustiņš ir `Ctrl + Space`. Visus īsinājumtaustiņus varat pārlūkot ar `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) rāda sistēmas informāciju, piemēram, kodola versiju, darblaiku, tēmu, CPU, atmiņu un daudz ko citu. Tas ir populārā neofetch rīka pēctecis.

Omarchy to ir iekļāvis kā _Sistēma > Par_ Omarchy izvēlnē (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) ir retro termināļa mūzikas atskaņotājs, ko iedvesmojis Winamp 2.x, komplektā ar iebūvētām radiostacijām lo-fi bītiem. Palaidiet to ar `Super + Shift + Alt + M` vai no Omarchy izvēlnes sadaļā _Lietotnes_. Nospiediet `?`, lai redzētu pilnu taustiņu sarakstu.

## Bet kā ar Wi-Fi un Bluetooth?

Jūs neatradīsiet TUI Wi-Fi un Bluetooth vajadzībām. Tie darbi pieder paneļiem [augšējā joslā](09-the-top-bar.md#the-panels). Noklikšķiniet uz Wi-Fi ikonas augšējā joslā (vai nospiediet `Super + Ctrl + N`), lai redzētu tīklus un izveidotu savienojumu, un noklikšķiniet uz Bluetooth ikonas (vai nospiediet `Super + Ctrl + B`), lai savienotu pārī un pievienotu ierīces. Plašāku informāciju skatiet [tīklošanā](36-networking.md).

## Savu pievienošana

Jebkura termināļa programma var saņemt pilnvērtīgas lietotnes apstrādi. Dodieties uz _Instalēt > TUI_ Omarchy izvēlnē (`Super + Space`), piešķiriet tai nosaukumu, palaišanas komandu, loga stilu un ikonu, un tā parādīsies lietotņu palaidējā tāpat kā jebkura cita lietotne. To atkal varat noņemt sadaļā _Noņemt > TUI_.
