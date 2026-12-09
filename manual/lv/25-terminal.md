# Terminālis

Terminālis ir vieta, kur tu raksti komandas, un Omarchy vidē tu to izmantosi daudz. Jaunu termināli tu startē ar `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) ir Omarchy noklusējuma terminālis. Tas ir ātrs, viegls un saderīgs pat ar veciem datoriem. Tomēr tas neatbalsta iebūvētās cilnes vai sadalījumus.

Ja tu izmanto [Tmux](#tmux), tev tas, iespējams, netraucēs, bet, ja neizmanto, Omarchy pilnībā atbalsta arī _Alacritty_, _Ghostty_ un _Kitty_ kā alternatīvas. Izvēlies sev tīkamāko Omarchy izvēlnē sadaļā _Install > Terminal_. `Super + Return` automātiski norādīs uz to termināli, kuru būsi instalējis šādā veidā, un starp instalētajiem termināļiem vari pārslēgties sadaļā _Setup > Defaults > Terminal_.

## Tmux

Tmux sadala vienu termināli rūtīs un logos (jeb cilnēs) un uztur tos darbībā sesijā arī pēc termināļa aizvēršanas. Tas darbojas vienādi neatkarīgi no tava termināļa un pat attālos datoros, tāpēc, kad tu ar SSH pieslēdzies serverim, vari izmantot to pašu pieeju.

`Super + Alt + Return` atver Tmux jaunā terminālī. Pirmajā reizē tas startē sesiju ar nosaukumu Work. Šī termināļa aizvēršana sesiju nebeidz, un tas pats karstais taustiņš tevi iemetīs tieši atpakaļ tajā.

Lielākā daļa Tmux karsto taustiņu sākas ar prefiksa taustiņu: nospied `Ctrl + Space`, atlaid un pēc tam nospied nākamo taustiņu. Tā `Ctrl + Space` un pēc tam `s` parāda visas tavas aktīvās sesijas.

Omarchy tiek piegādāts ar ergonomiski optimizētu Tmux konfigurāciju, kurai ir daudz apgūstamu karsto taustiņu, tāpēc turi [špikeri pie rokas](10-hotkeys.md#tmux) (`Super + Alt + K` to parāda uz ekrāna).

## Tmux izkārtojuma funkcijas

Tā kā Tmux ir programmējams, viena komanda var izveidot veselu izkārtojumu. Omarchy tiek piegādāts ar četrām funkcijām izplatītiem izstrādātāju izkārtojumiem. Palaid tās Tmux sesijas iekšienē. Īsais saraksts ir [apvalka funkcijās](28-shell-functions.md#dev-layouts).

`tdl [agent]` startē trīsdaļīgu, IDE līdzīgu saskarni ar tavu redaktoru pa kreisi, tavu izvēlēto [AI aģentu](32-ai.md) pa labi (piemēram, `c` opencode, `cx` Claude vai `codex` OpenAI) un pēc tam termināli apakšā.

Redaktors ir tas, uz ko norāda `$EDITOR`, tāpēc vispirms sadaļā _Setup > Defaults > Editor_ izvēlies Neovim (vai citu termināļa redaktoru). Plain, kas jaunās instalācijās ir noklusējums, atveras savā logā, nevis rūtī.

Tātad `tdl c` startētu šo (vai vienkārši `ic`):

![tdl izkārtojums: redaktors pa kreisi, aģents pa labi un terminālis visā apakšā](images/tmux-tdl.webp)

Tu vari startēt arī otru aģentu ar `tdl c cx` (opencode + claude) (vai vienkārši `icx`):

![tdl izkārtojums ar diviem aģentiem vienu virs otra pa labi](images/tmux-tdl2.webp)

Ir arī `tds`, kas startē četrdaļīgu kvadrātu ar Neovim augšā pa kreisi, reāllaika atšķirību vērotāju augšā pa labi, termināli apakšā pa kreisi un opencode apakšā pa labi. Tam vajadzīgs Hunk no _Install > CLI_ un OpenCode no _Install > AI > CLI_.

Tu vari startēt arī šo izkārtojuma konfigurāciju katrai apakšmapei pašreizējā direktorijā ar `tdlm [agent]`, pēc tam pārvietoties ar `Alt + 1/2/3/4/5/...`:

![tdlm izkārtojums ar vienu tmux logu katrai projekta mapei](images/tmux-tdlm.webp)

Visbeidzot, tu vari startēt aģentu baru ar `tsl [panes] [command]`. Tātad `tsl 4 c` dos tev četrdaļīgu opencode aģentu režģi:

![tsl izkārtojums ar četriem aģentiem režģī](images/tmux-tsl.webp)
