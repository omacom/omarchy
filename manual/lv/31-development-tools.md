# Izstrādes rīki

Omarchy ir radīts programmēšanai. Šajā nodaļā aplūkoti redaktori, valodu vides, Docker un Git rīki, kas jau ir instalēti vai ir viena izvēle attālumā Omarchy izvēlnē.

## Alternatīvi redaktori

Jaunās instalācijās Omarchy noklusējuma redaktors ir [Plain](20-guis.md#plain) un tam ir priekšinstalēts [Neovim](30-neovim.md), bet, ja vēlies ko mazliet ierastāku un pazīstamāku, atver Omarchy izvēlni (`Super + Space`) un apskati iespējas sadaļā _Instalēt > Redaktors_: VSCode, Grok Build (iepriekš Cursor), Zed, Sublime Text, Helix, Vim un Emacs.

Ja neatrodi to, ko meklē, pārbaudi _Instalēt > Pakotne_, vai tam ir Arch pakotne, un, ja nav, pamēģini _Instalēt > AUR_, lai pārbaudītu AUR — Arch User Repository ar kopienas veidotām pakotnēm. Skaties [citas pakotnes](17-other-packages.md).

Oriģinālais `vi` redaktors arī ir pieejams jau no kastes. Palaid `vi filename`, lai terminālī rediģētu failu.

Tēmu saskaņošana tiek piedāvāta `VSCode`, `Grok Build`, `VSCodium` un `Helix`.

Sistēmas mēroga noklusējuma redaktoru vari iestatīt sadaļā _Iestatījumi > Noklusējumi > Redaktors_.

## Vide

Omarchy atbalsta vesela lēruma izstrādes vižu iestatīšanu caur Omarchy izvēlnes (`Super + Space`) sadaļu _Instalēt > Izstrāde_. Protams, atradīsi _Ruby on Rails_, bet arī visus trīs galvenos JavaScript izpildlaikus (Node.js, Bun, Deno), kā arī populārus PHP ietvarus, piemēram, Laravel un Symfony. Ak, un ir arī Go, Rust, Python, Java, Elixir (ar Phoenix), .NET, OCaml, Zig, Clojure un Scala. Tā ir ļoti plaša izvēle!

Lielāko daļu šo vižu pārvalda [Mise](https://mise.jdx.dev/). Tas ir rīks, kas ļauj vienā datorā instalēt un darbināt vairākas programmēšanas valodas versijas. Tas ir kā rbenv vai rvm priekš Ruby vai virtualenv priekš Python, bet darbojas daudzām dažādām vidēm.

Lai pats instalētu, teiksim, Ruby, palaid `mise use -g ruby` — tas gan instalēs Ruby, gan iestatīs to kā globālo noklusējumu. Vai arī, ja tavam projektam ir `.ruby-version` fails, vienkārši palaid `mise i` šī projekta saknē.

Mise pārvalda tikai tos izpildlaikus, kurus iestati sadaļā _Instalēt > Izstrāde_ vai pats ar `mise use`; Omarchy pats caur to neko neinstalē. `omarchy update` tos atjaunina kopā ar pārējo Omarchy, bet `mup` aizstājvārds atjaunina tikai Mise pārvaldītos rīkus.

## Priekšinstalēti CLI rīki

`uv`, Node.js un `playwright-cli` (lai aģenti varētu vadīt pārlūku, izmantojot instalēto Chrome) ir instalēti kā pakotnes, un `omarchy update` uztur tos aktuālus kopā ar pārējo sistēmu. [Hunk](https://github.com/modem-dev/hunk) un GitHub, Basecamp, Cloudflare un HEY CLI ir viena izvēle attālumā sadaļā _Instalēt > CLI_, bet [kodēšanas aģenti](32-ai.md) — sadaļā _Instalēt > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) diez vai vajag īpaši iepazīstināt. Tas ļauj darbināt izolētus konteinerus, un Omarchy instalē visu, kas vajadzīgs, lai to labi darbinātu, tostarp pašu Docker un [Docker Compose](https://docs.docker.com/compose/).

Komandrindā Docker darbini ar `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafiskie rīki, kas sazinās ar Docker, piemēram, [Windows VM](24-windows-vm.md), lūdz autorizāciju, kad tā vajadzīga.

Tas ir tāpēc, ka pēc noklusējuma tavs lietotājs *nav* `docker` grupā. Šī grupa faktiski ir root bez paroles: jebkas tajā var palaist `docker run -v /:/host` un pārņemt datoru, tāpēc viens negants skripts vai atkarība, kas darbojas ar tavu lietotāju, citādi būtu vienas komandas attālumā no root.

Ja vēlies ērtību darbināt Docker bez `sudo` un saproti kompromisu, iespējo to sadaļā _Iestatījumi > Drošība > Sudoless Docker_ (vai palaid `omarchy security sudoless docker`) — pēc brīdinājuma tas pievienos tevi `docker` grupai. Tad parastais `docker` un `d` aizstājvārds darbojas bez `sudo`.

Izplatītākās datubāzes lokālai izstrādei Docker vari iestatīt Omarchy izvēlnē sadaļā _Instalēt > Izstrāde > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ir `gh` darbam ar repozitorijiem, problēmām un pull requests no termināļa. Sadaļa _Iestatījumi > Git_ to instalē, kad izvēlies tur pierakstīties GitHub: tā atver GitHub jauna tokena lapu ar jau aizpildītu tava datora nosaukumu un pareizajiem tvērumiem, tāpēc tev tikai jāģenerē tokens un jāielīmē tas atpakaļ. Vai instalē to atsevišķi sadaļā _Instalēt > CLI > GitHub_. Tad `gh repo clone org/repo` klonē repozitoriju; palaid `gh --help`, lai izpētītu tā komandas.

[Lazygit](29-tuis.md#lazygit) ir priekšinstalēts darbam ar pašu Git.
