# Neovim

[Neovim](https://neovim.io/) este un editor de text controlat de la tastatură care rulează în terminal. Nu este editorul implicit pe instalările noi (acela este [Plain](20-guis.md#plain)), dar vine instalat cu o configurare completă, pachetul `omarchy-nvim`, care a fost reglat cu drag ca să arate ce e mai bun din ce se poate obține direct din cutie. Fără să trebuiască să scrii nici măcar un rând de configurare! Este construit pe [LazyVim](https://www.lazyvim.org/), o distribuție de pluginuri și configurări Neovim. Este extraordinar.

Neovim este o implementare modernă a [editorului vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) creat de Bill Joy încă din 1976. Este un editor modal în care modul de inserare și modul de comandă sunt separate și e ca o superputere odată ce înveți chiar și doar o parte din setul incredibil de bogat de comenzi de la tastatură. Dar are și o curbă de învățare destul de abruptă!

## Pornirea Neovim

De obicei, cel mai ușor este să folosești Neovim din terminal, navigând la directorul în care vrei să lucrezi și tastând `n`. `n` este aliasul pentru `nvim`, care va deschide implicit directorul curent. Poți deschide un singur fișier cu `n myfile.txt`.

`Super + Shift + N` lansează editorul tău implicit, care pe instalările noi este Plain. Alege Neovim la _Setup > Defaults > Editor_ ca să-l lanseze pe acesta în schimb.

## Învățarea vim

Dacă ești complet nou în editarea în stil vim, îți recomand să urmărești [seria Vim As Your Editor a lui ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) pe YouTube. Acolo vei învăța noțiunile de bază. Doar să știi că, spre deosebire de editoarele mainstream mai familiare, îți va lua mai mult timp să ajungi la o competență de bază cu vim. Dar odată ce reușești, răsplata este și ea mai mare.

Dacă vrei să înveți limbajul vim de bază, am scris despre [sintaxa în trei părți](https://world.hey.com/dhh/wonderful-vi-a1d034d3) și despre cum să faci acele combinații spectaculoase!

Neovim este practic infinit configurabil. Dacă chiar vrei să o iei razna, îți poți crea propria configurare Neovim de la zero. Există un curs excelent de la [Typecraft despre configurarea Neovim de la zero](https://www.youtube.com/watch?v=zHTeCSVAFNY). Și [ThePrimeagen are și el unul](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Noțiuni de bază LazyVim

Nu o să te învăț vim în această scurtă introducere, dar îți pot arăta câteva noțiuni de bază din LazyVim și cum să te miști prin el.

Mai întâi, Neovim are conceptul de tastă leader. Aceasta este, practic, poarta către toate comenzile. LazyVim a setat-o la `Space`. Așa că apas-o pur și simplu, așteaptă o secundă și vei vedea o mulțime de opțiuni explicate direct acolo.

Iată câteva comenzi de bază pe care le folosesc tot timpul:

- `Space Space` - Găsește cu căutare fuzzy orice fișier din directorul curent.
- `Space S G` - Caută în toate fișierele folosind grep, cu previzualizare.
- `Space E` - Comută afișarea arborelui de fișiere.
- `Ctrl + W W` - Sari din arborele de fișiere în editor și înapoi.
- `Shift + H` - Mergi la stânga între filele deschise (vim le numește buffere).
- `Shift + L` - Mergi la dreapta între filele deschise.
- `Space B D` - Închide o filă.
- `Space B O` - Închide toate celelalte file în afară de cea curentă.
- `Space G G` - Lansează LazyGit într-un panou flotant din directorul curent.
- `Space U W` - Comută încadrarea soft a textului.

Cât timp ești în arborele de fișiere (`Space E` ca să-l afișezi, `Ctrl + W W` ca să sari acolo), poți adăuga un fișier nou cu `a` sau un director nou cu `A`. Apasă `?` cât timp ești în arbore ca să vezi toate comenzile.

Poți vedea toate comenzile posibile pe [pagina LazyVim Keymaps](https://www.lazyvim.org/keymaps), iar cele de mai sus se află și în referința de [scurtături](10-hotkeys.md#neovim-w-lazyvim).

## Utilizarea Neovim pentru editări cu sudo

Dacă trebuie să editezi fișiere pe care le poți modifica doar ca administrator (root), rulează `sudoedit /etc/sudoers.d/00-sudo-only-file`. Acesta deschide editorul tău implicit, așa că setează Neovim la _Setup > Defaults > Editor_ dacă îl vrei acolo cu toate pluginurile tale.
