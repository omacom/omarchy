# Izstrādes rīki

## Alternatīvi redaktori

Omarchy jaunās instalācijās pēc noklusējuma tiek piegādāts ar Plain kā noklusējuma redaktoru un iepriekš instalētu [Neovim](https://neovim.io/), bet, ja vēlies ko mazliet ierastāku un pazīstamāku, vari palaist Omarchy Menu (`Super + Space`) un apskatīt iespējas sadaļā _Install > Editor_. Tur ir uzskaitīti VSCode, Cursor, Zed, Sublime Text, Helix, Vim un Emacs. Ja neatrod to, ko meklē, ieskaties _Install > Package_ un pārbaudi, vai tā nav Arch pakotnē (un, ja nav, pamēģini _Install > AUR_, lai pārbaudītu AUR).

Oriģinālais `vi` redaktors arī ir pieejams jau no kastes. Palaid `vi filename`, lai rediģētu failu terminālī.

Motīvu saskaņošana tiek piedāvāta `VSCode`, `Cursor`, `VSCodium` un `Helix`.

Sistēmas mēroga noklusējuma redaktoru vari iestatīt sadaļā `Setup > Defaults > Editor`.

## Vide

Omarchy atbalsta veselas virknes izstrādes vižu iestatīšanu, izmantojot Omarchy Menu (`Super + Space`) sadaļu _Install > Development_. Tur, protams, atradīsi _Ruby on Rails_, bet arī visus trīs galvenos JavaScript izpildlaikus (Node.js, Bun, Deno), kā arī populārus PHP ietvarus, piemēram, Laravel un Symfony. Ak, un tur ir arī Go, Rust, Python, Java, Elixir (ar Phoenix), .NET, OCaml, Zig, Clojure un Scala. Tā ir ļoti plaša izvēle!

Lielāko daļu šo vižu pārvalda [Mise](https://mise.jdx.dev/). Tas ir rīks, kas ļauj vienā datorā instalēt un palaist vairākas programmēšanas valodas versijas. Tas ir līdzīgs rbenv vai rvm priekš Ruby vai virtualenv priekš Python, bet darbojas daudzām dažādām vidēm.

Lai instalētu, teiksim, Ruby, palaid `mise use -g ruby` — tas gan instalēs Ruby, gan iestatīs to kā globālo noklusējumu. Vai arī, ja tavam projektam ir .ruby-version fails, vari vienkārši palaist `mise i` šī projekta saknē.

## Iepriekš instalēti CLI rīki

`uv`, Node.js un `playwright-cli` (lai agenti varētu darbināt pārlūku, izmantojot instalēto Chrome) tiek instalēti kā pakotnes, un `omarchy update` uztur tos atjauninātus kopā ar pārējo sistēmu. [Hunk](https://github.com/modem-dev/hunk) un GitHub, Basecamp, Cloudflare un HEY CLI ir viena izvēle attālumā sadaļā _Install > CLI_, bet [kodēšanas agenti](17-ai.md) — sadaļā _Install > AI > CLI_.

mise pārvalda tikai tos izpildlaikus, kurus iestati sadaļā _Install > Development_; Omarchy pats caur to neko neinstalē. Palaid `omarchy update`, lai tos atjauninātu kopā ar pārējo Omarchy; aizstājvārds `mup` atjaunina tikai mise pārvaldītos rīkus. Lai savai konfigurācijai pievienotu citu rīku, izmanto `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) diez vai vajag īpaši stādīt priekšā. Tas ļauj palaist izolētus konteinerus, un Omarchy instalē visu, kas nepieciešams, lai to labi darbinātu, tostarp pašu Docker un [Docker Compose](https://docs.docker.com/compose/).

Pēc noklusējuma tavs lietotājs *nav* `docker` grupā. Šī grupa faktiski ir root bez paroles — jebkas tajā var palaist `docker run -v /:/host` un pārņemt datoru —, tāpēc viens negodīgs skripts vai atkarība, kas darbojas ar tavām tiesībām, citādi būtu tikai vienas komandas attālumā no root. Tāpēc komandrindā Docker palaid ar `sudo` (`sudo docker ps`, `sudo docker compose up`), bet grafiskie rīki, kas sazinās ar dēmonu — Windows VM —, vajadzības gadījumā prasa autorizāciju. Ja vēlies atgūt ērtības, ko sniedz iestatījums bez grupas, un izproti kompromisu, iespējo to sadaļā **Setup > Security > Sudoless Docker** (vai palaid `omarchy-setup-security-sudoless-docker`), kas pēc brīdinājuma pievieno tevi `docker` grupai; tad parastais `docker` un aizstājvārds `d` atkal darbosies bez `sudo`.

Parastās datubāzes vietējai izstrādei Docker vari iestatīt, izmantojot _Install > Development > Docker DB_ Omarchy izvēlnē.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ir `gh` darbam ar repozitorijiem, problēmām un pull requests no termināļa. _Setup > Git_ to instalē, kad izvēlies tur pierakstīties GitHub: tas atver GitHub jauna tokena lapu, kurā jau ir aizpildīts tava datora nosaukums un pareizās scopes, tāpēc tev tikai jāģenerē tokens un jāielīmē tas atpakaļ. Vai arī instalē to atsevišķi sadaļā _Install > CLI > GitHub_. Tad `gh repo clone org/repo` klonē repozitoriju; palaid `gh --help`, lai izpētītu tā komandas.

[Lazygit](https://github.com/jesseduffield/lazygit) ir iepriekš instalēts darbam ar pašu Git.
