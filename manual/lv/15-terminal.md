# Terminālis

[Foot](https://codeberg.org/dnkl/foot) ir Omarchy noklusējuma terminālis. Tas ir ātrs, viegls un saderīgs pat ar veciem datoriem. Tomēr tas neatbalsta iebūvētas cilnes vai sadalījumus.

Ja lietojat Tmux, jums tas, iespējams, netraucēs, bet, ja nelietojat, mēs pilnībā atbalstām arī _Alacritty_, _Ghostty_ un _Kitty_ kā izvēles iespējas. Izvēlieties sev tīkamāko Omarchy izvēlnē sadaļā _Instalēt > Terminālis_.

Jaunu termināli palaižat ar `Super + Return`. (Šī kombinācija automātiski norādīs uz to termināli, kuru esat instalējis sadaļā _Instalēt > Terminālis_, un starp instalētajiem termināļiem varat pārslēgties sadaļā _Iestatīšana > Noklusējumi > Terminālis_.)

## Tmux

Tmux nodrošina konsekventu, programmējamu saskarni rūtīm, logiem (jeb cilnēm) un atsākamām sesijām neatkarīgi no jūsu termināļa. Tas darbojas pat attālos datoros, tāpēc, kad ar SSH pieslēdzaties serverim, varat izmantot to pašu pieeju.

`Super + Alt + Return` atver Tmux jaunā terminālī. Pirmajā reizē tas sāk sesiju ar nosaukumu Work; tā kā Tmux ir pastāvīgs process, termināļa aizvēršana to nebeidz, un tas pats karstais taustiņš jūs iemetīs tieši atpakaļ tajā. Nospiediet `Ctrl + Space` (to sauc par prefiksa taustiņu), pēc tam `s`, lai redzētu visas savas aktīvās sesijas.

Omarchy tiek piegādāts ar ergonomiski optimizētu Tmux konfigurāciju, kurai ir daudz apgūstamu taustiņu kombināciju, tāpēc turiet [krāpšanas lapu pie rokas](07-hotkeys.md#tmux).

## Tmux izkārtojuma funkcijas

Tā kā Tmux ir programmējams, mēs varam izmantot funkcijas izkārtojumu izveidei. Omarchy tiek piegādāts ar četrām dažādām funkcijām izplatītiem izstrādātāju izkārtojumiem.

`tdl [agent]` palaiž trīsdaļīgu, IDE līdzīgu saskarni ar jūsu redaktoru kreisajā pusē, jūsu izvēlēto AI aģentu labajā pusē (piemēram, `c` priekš opencode vai `cx` priekš Claude, vai `codex` priekš OpenAI) un pēc tam termināli apakšā. Redaktors ir tas, uz ko norāda `$EDITOR`, tāpēc vispirms sadaļā _Iestatīšana > Noklusējumi > Redaktors_ izvēlieties Neovim (vai citu termināļa redaktoru); Plain, noklusējums jaunās instalācijās, atveras savā logā, nevis rūtī.

Tātad `tdl c` palaistu šo (vai vienkārši `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Varat arī palaist otru aģentu ar `tdl c cx` (opencode + claude) (vai vienkārši `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Ir arī `tds`, kas palaiž četru daļu kvadrātu ar Neovim augšā kreisajā pusē, reāllaika diff vērotāju augšā labajā pusē, termināli apakšā kreisajā pusē un opencode apakšā labajā pusē. Tam nepieciešams Hunk no _Instalēt > CLI_ un OpenCode no _Instalēt > AI > CLI_.

Varat arī palaist šo izkārtojuma konfigurāciju katrai apakšmapei pašreizējā direktorijā, izmantojot `tdlm [agent]`, pēc tam pārvietoties ar `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Visbeidzot, varat palaist aģentu baru, izmantojot `tsl [panes] [command]`. Tātad `tsl 4 c` dos jums četru daļu režģi ar opencode aģentiem:

 ![tmux-tsl](images/tmux-tsl.webp)
