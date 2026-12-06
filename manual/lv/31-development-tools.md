# Izstrādes rīki

Omarchy ir radīts programmēšanai. Šajā nodaļā apskatīti redaktori, valodu vides, Docker un Git rīki, kas jau ir instalēti vai ir viena izvēles attālumā Omarchy izvēlnē.

## Alternatīvi redaktori

Omarchy jaunās instalācijās kā noklusējuma redaktors tiek piegādāts [Plain](20-guis.md#plain), un [Neovim](30-neovim.md) ir iepriekš instalēts, bet, ja vēlies ko mazliet ierastāku un pazīstamāku, atver Omarchy izvēlni (`Super + Space`) un apskati iespējas sadaļā _Install > Editor_: VSCode, Grok Build (agrāk Cursor), Zed, Sublime Text, Helix, Vim un Emacs.

Ja neatrod to, ko meklē, pārbaudi _Install > Package_, vai tam ir pieejama Arch pakotne, un, ja nav, pamēģini _Install > AUR_, lai pārbaudītu AUR — Arch User Repository ar kopienas veidotām pakotnēm. Skaties [citas pakotnes](17-other-packages.md).

Oriģinālais `vi` redaktors arī ir pieejams jau no kastes. Palaid `vi filename`, lai rediģētu failu terminālī.

Tēmu saskaņošana tiek piedāvāta `VSCode`, `Grok Build`, `VSCodium` un `Helix`.

Sistēmas mēroga noklusējuma redaktoru vari iestatīt sadaļā _Setup > Defaults > Editor_.

## Vide

Omarchy atbalsta vesela lēruma izstrādes vižu iestatīšanu, izmantojot Omarchy izvēlnes (`Super + Space`) sadaļu _Install > Development_. Tur, protams, atradīsi _Ruby on Rails_, bet arī visus trīs galvenos JavaScript izpildlaikus (Node.js, Bun, Deno), kā arī populārus PHP ietvarus, piemēram, Laravel un Symfony. Ak, un tur ir arī Go, Rust, Python, Java, Elixir (ar Phoenix), .NET, OCaml, Zig, Clojure un Scala. Tā ir ļoti plaša izvēle!

Lielāko daļu šo vižu pārvalda [Mise](https://mise.jdx.dev/). Tas ir rīks, kas ļauj vienā datorā instalēt un palaist vairākas vienas programmēšanas valodas versijas. Tas ir kā rbenv vai rvm priekš Ruby vai virtualenv priekš Python, bet darbojas veselai virknei dažādu vižu.

Lai pats instalētu, teiksim, Ruby, tu palaistu `mise use -g ruby`, kas gan instalēs Ruby, gan iestatīs to kā globālo noklusējumu. Vai arī, ja tavam projektam ir `.ruby-version` fails, projekta saknes mapē vari vienkārši palaist `mise i`.

Mise pārvalda tikai tos izpildlaikus, kurus tu iestati sadaļā _Install > Development_ vai pats ar `mise use`; Omarchy caur to pats no sevis neko neinstalē. `omarchy update` tos atjaunina kopā ar pārējo Omarchy, bet `mup` aizstājvārds atjaunina tikai Mise pārvaldītos rīkus.

## Iepriekš instalēti CLI rīki

`uv`, Node.js un `playwright-cli` (lai aģenti varētu vadīt pārlūku, izmantojot instalēto Chrome) tiek piegādāti kā instalētas pakotnes, un `omarchy update` uztur tos aktuālus kopā ar pārējo sistēmu. [Hunk](https://github.com/modem-dev/hunk) un GitHub, Basecamp, Cloudflare un HEY CLI ir viena izvēles attālumā sadaļā _Install > CLI_, bet [kodēšanas aģenti](32-ai.md) — sadaļā _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) diez vai vajag īpaši iepazīstināt. Tas ļauj palaist izolētus konteinerus, un Omarchy instalē visu, kas vajadzīgs, lai tas labi darbotos, tostarp pašu Docker un [Docker Compose](https://docs.docker.com/compose/).

Komandrindā Docker palaiž ar `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafiskie rīki, kas sazinās ar Docker, piemēram, [Windows VM](24-windows-vm.md), lūdz autorizāciju, kad tā ir vajadzīga.

Tas ir tāpēc, ka pēc noklusējuma tavs lietotājs *nav* `docker` grupā. Šī grupa faktiski ir root bez paroles: jebkas tajā var palaist `docker run -v /:/host` un pārņemt datoru, tāpēc viens negants skripts vai atkarība, kas darbojas ar tavām tiesībām, citādi būtu tikai vienas komandas attālumā no root.

Ja vēlies ērtību palaist Docker bez `sudo` un saproti kompromisu, iespējo to sadaļā _Setup > Security > Sudoless Docker_ (vai palaid `omarchy setup security sudoless docker`), kas pēc brīdinājuma pievienos tevi `docker` grupai. Tad parastais `docker` un `d` aizstājvārds darbosies bez `sudo`.

Ierastākās datubāzes lokālajai izstrādei Docker vidē vari iestatīt, izmantojot _Install > Development > Docker DB_ Omarchy izvēlnē.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ir `gh` darbam ar repozitorijiem, issues un pull requestiem no termināļa. _Setup > Git_ to instalē, kad tur izvēlies pierakstīties GitHub: tas atver GitHub jauno tokenu lapu ar tava datora nosaukumu un pareizajām scopes jau aizpildītām, tāpēc tev tikai jāizveido tokens un jāielīmē tas atpakaļ. Vai instalē to atsevišķi sadaļā _Install > CLI > GitHub_. Tad `gh repo clone org/repo` klonē repozitoriju; palaid `gh --help`, lai izpētītu tā komandas.

[Lazygit](29-tuis.md#lazygit) ir iepriekš instalēts darbam ar pašu Git.
