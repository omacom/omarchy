# Instrumente de dezvoltare

Omarchy este făcut pentru programare. Acest capitol acoperă editorii, mediile pentru limbaje, Docker și instrumentele Git care fie sunt deja instalate, fie sunt la o alegere distanță în meniul Omarchy.

## Editori alternativi

Omarchy vine cu [Plain](20-guis.md#plain) ca editor implicit pe instalările noi și cu [Neovim](30-neovim.md) preinstalat, dar dacă vrei ceva un pic mai mainstream și mai familiar, deschide meniul Omarchy (`Super + Space`) și vezi opțiunile de sub _Install > Editor_: VSCode, Grok Build (fost Cursor), Zed, Sublime Text, Helix, Vim și Emacs.

Dacă nu găsești ce cauți, verifică _Install > Package_ să vezi dacă există un pachet Arch pentru el, iar dacă nu, încearcă _Install > AUR_ să verifici AUR, Arch User Repository cu pachete făcute de comunitate. Vezi [alte pachete](17-other-packages.md).

Editorul original `vi` este și el disponibil din start. Rulează `vi filename` ca să editezi un fișier în terminal.

Potrivirea temei este oferită pentru `VSCode`, `Grok Build`, `VSCodium` și `Helix`.

Poți seta editorul implicit la nivel de sistem sub _Setup > Defaults > Editor_.

## Mediu

Omarchy îți permite să configurezi o mulțime întreagă de medii de dezvoltare prin secțiunea _Install > Development_ din meniul Omarchy (`Super + Space`). Vei găsi, bineînțeles, _Ruby on Rails_, dar și toate cele trei runtime-uri majore pentru JavaScript (Node.js, Bun, Deno), precum și framework-uri PHP populare ca Laravel și Symfony. Ah, și mai sunt și Go, Rust, Python, Java, Elixir (cu Phoenix), .NET, OCaml, Zig, Clojure și Scala. Este o selecție foarte largă!

Majoritatea acestor medii sunt gestionate de [Mise](https://mise.jdx.dev/). Este un instrument care îți permite să instalezi și să rulezi mai multe versiuni ale unui limbaj de programare pe aceeași mașină. Este ca rbenv sau rvm pentru Ruby ori virtualenv pentru Python, dar funcționează pentru o grămadă de medii diferite.

Ca să instalezi, să zicem, Ruby de unul singur, ai rula `mise use -g ruby`, ceea ce va instala Ruby și îl va seta totodată ca implicit global. Sau, dacă proiectul tău are un fișier `.ruby-version`, poți pur și simplu să rulezi `mise i` în rădăcina acelui proiect.

Mise gestionează doar runtime-urile pe care le configurezi din _Install > Development_ sau cu `mise use` de unul singur; Omarchy nu instalează nimic prin el de la sine. `omarchy update` le actualizează odată cu restul Omarchy, iar aliasul `mup` actualizează doar instrumentele gestionate de Mise.

## Instrumente CLI preinstalate

`uv`, Node.js și `playwright-cli` (pentru ca agenții să controleze un browser, folosind Chrome-ul instalat) vin instalate ca pachete, iar `omarchy update` le menține la zi odată cu restul sistemului. [Hunk](https://github.com/modem-dev/hunk) și CLI-urile GitHub, Basecamp, Cloudflare și HEY sunt la o alegere distanță sub _Install > CLI_, iar [agenții de programare](32-ai.md) sub _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) aproape că nu mai are nevoie de nicio prezentare. Îți permite să rulezi containere izolate, iar Omarchy instalează tot ce trebuie ca să-l rulezi bine, inclusiv Docker însuși și [Docker Compose](https://docs.docker.com/compose/).

În linia de comandă rulezi Docker cu `sudo`: `sudo docker ps`, `sudo docker compose up`. Instrumentele grafice care vorbesc cu Docker, ca [VM-ul Windows](24-windows-vm.md), cer autorizare când au nevoie de ea.

Asta pentru că, implicit, utilizatorul tău *nu* este în grupul `docker`. Grupul acela este, efectiv, root fără parolă: orice din el poate rula `docker run -v /:/host` și poate prelua controlul mașinii, așa că un singur script sau o singură dependență dubioasă care rulează ca tine ar fi altfel la o singură comandă distanță de root.

Dacă vrei comoditatea de a rula Docker fără `sudo` și înțelegi compromisul, activeaz-o din _Setup > Security > Sudoless Docker_ (sau rulează `omarchy setup security sudoless docker`), ceea ce te adaugă în grupul `docker` după un avertisment. Apoi `docker` simplu și aliasul `d` funcționează fără `sudo`.

Poți configura bazele de date uzuale pentru dezvoltarea locală în Docker folosind _Install > Development > Docker DB_ în meniul Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) este `gh`, pentru a lucra cu depozite, issue-uri și pull request-uri din terminal. _Setup > Git_ îl instalează când alegi să te autentifici în GitHub acolo: deschide pagina GitHub pentru token nou cu numele computerului tău și scope-urile corecte deja completate, așa că tu doar generezi tokenul și îl lipești înapoi. Sau instalează-l separat din _Install > CLI > GitHub_. Apoi `gh repo clone org/repo` clonează un depozit; rulează `gh --help` ca să-i explorezi comenzile.

[Lazygit](29-tuis.md#lazygit) este preinstalat pentru a lucra cu Git însuși.
