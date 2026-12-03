# Izstrādes rīki

## Alternatīvi redaktori

Omarchy jaunās instalācijās par noklusējuma redaktoru tiek piegādāts Plain un ir iepriekšinstalēts [Neovim](https://neovim.io/), bet, ja vēlies ko nedaudz plašāk izplatītu un pazīstamāku, vari palaist Omarchy Menu (`Super + Space`) un apskatīt iespējas sadaļā _Install > Editor_. Tur sarakstā ir VSCode, Grok Build (agrāk Cursor), Zed, Sublime Text, Helix, Vim un Emacs. Ja neatrodi to, ko meklē, ieskaties sadaļā _Install > Package_ un noskaidro, vai tas nav pieejams Arch pakotnē (un, ja nav, pamēģini _Install > AUR_, lai pārbaudītu AUR).

Oriģinālais `vi` redaktors arī ir pieejams uzreiz pēc instalēšanas. Palaid `vi filename`, lai terminālī rediģētu failu.

Motīvu saskaņošana tiek piedāvāta `VSCode`, `Grok Build`, `VSCodium` un `Helix`.

Sistēmas mēroga noklusējuma redaktoru vari iestatīt sadaļā `Setup > Defaults > Editor`.

## Vide

Omarchy atbalsta veselas virknes izstrādes vides iestatīšanu caur Omarchy Menu (`Super + Space`) sadaļu _Install > Development_. Tur, protams, atradīsi _Ruby on Rails_, bet arī visus trīs galvenos JavaScript izpildlaikus (Node.js, Bun, Deno), kā arī populārus PHP ietvarus, piemēram, Laravel un Symfony. Ak, un tur ir arī Go, Rust, Python, Java, Elixir (ar Phoenix), .NET, OCaml, Zig, Clojure un Scala. Tā ir ļoti plaša izvēle!

Lielāko daļu šo vides pārvalda [Mise](https://mise.jdx.dev/). Tas ir rīks, kas ļauj vienā datorā instalēt un palaist vairākas programmēšanas valodas versijas. Tas ir kā rbenv vai rvm priekš Ruby vai virtualenv priekš Python, bet darbojas ar veselu virkni dažādu vides.

Lai instalētu, piemēram, Ruby, tu palaistu `mise use -g ruby`, kas gan instalēs Ruby, gan iestatīs to kā globālo noklusējumu. Vai arī, ja tavam projektam ir .ruby-version fails, šī projekta saknē vari vienkārši palaist `mise i`.

## Iepriekšinstalēti CLI rīki

`uv`, Node.js un `playwright-cli` (lai aģenti varētu vadīt pārlūku, izmantojot instalēto Chrome) tiek piegādāti instalēti kā pakotnes, un `omarchy update` tos uztur aktuālus kopā ar pārējo sistēmu. [Hunk](https://github.com/modem-dev/hunk) un GitHub, Basecamp, Cloudflare un HEY CLI ir tikai vienas izvēles attālumā sadaļā _Install > CLI_, bet [kodēšanas aģenti](17-ai.md) — sadaļā _Install > AI > CLI_.

mise pārvalda tikai tos izpildlaikus, kurus tu iestati sadaļā _Install > Development_; Omarchy caur to pats no sevis neko neinstalē. Palaid `omarchy update`, lai tos atjauninātu kopā ar pārējo Omarchy; aizstājvārds `mup` atjaunina tikai mise pārvaldītos rīkus. Lai savai konfigurācijai pievienotu kādu citu rīku, izmanto `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) diez vai vajag kādu ievadu. Tas ļauj palaist izolētus konteinerus, un Omarchy instalē visu, kas vajadzīgs, lai to labi palaistu, tostarp pašu Docker un [Docker Compose](https://docs.docker.com/compose/).

Pēc noklusējuma tavs lietotājs *nav* grupā `docker`. Šī grupa faktiski ir root bez paroles — jebkas, kas tajā atrodas, var palaist `docker run -v /:/host` un pārņemt datoru —, tāpēc vienam negantam skriptam vai atkarībai, kas darbojas tavā vārdā, citādi līdz root pietrūktu tikai vienas komandas. Tāpēc komandrindā Docker palaid ar `sudo` (`sudo docker ps`, `sudo docker compose up`), bet grafiskie rīki, kas sazinās ar dēmonu — Windows VM —, prasa autorizāciju, kad tā ir nepieciešama. Ja vēlies atgūt ērtības, ko sniedz iestatījums bez `sudo`, un saproti kompromisu, iespējo to sadaļā **Setup > Security > Sudoless Docker** (vai palaid `omarchy-setup-security-sudoless-docker`), kas pēc brīdinājuma pievienos tevi grupai `docker`; tad parastais `docker` un aizstājvārds `d` atkal darbosies bez `sudo`.

Izplatītākās datubāzes lokālai izstrādei Docker vari iestatīt, Omarchy izvēlnē izmantojot _Install > Development > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ir `gh` darbam ar repozitorijiem, problēmziņojumiem un izmaiņu pieprasījumiem no termināļa. _Setup > Git_ to instalē, kad tur izvēlies pierakstīties GitHub: tas atver GitHub jauno pilnvaru lapu, kurā jau ir aizpildīts tava datora nosaukums un pareizās piekļuves jomas, tāpēc tev tikai jāizveido pilnvara un jāielīmē tā atpakaļ. Vai arī instalē to atsevišķi no _Install > CLI > GitHub_. Tad `gh repo clone org/repo` noklonē repozitoriju; palaid `gh --help`, lai izpētītu tā komandas.

[Lazygit](https://github.com/jesseduffield/lazygit) ir iepriekšinstalēts darbam ar pašu Git.
