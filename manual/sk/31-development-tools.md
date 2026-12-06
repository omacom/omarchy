# Vývojárske nástroje

Omarchy je vytvorený na programovanie. Táto kapitola sa venuje editorom, jazykovým prostrediam, Dockeru a nástrojom pre Git, ktoré sú buď už nainštalované, alebo sú len o jeden výber ďalej v menu Omarchy.

## Alternatívne editory

Omarchy sa na nových inštaláciách dodáva s editorom [Plain](20-guis.md#plain) ako predvoleným editorom a s predinštalovaným editorom [Neovim](30-neovim.md), ale ak chcete niečo o niečo bežnejšie a známejšie, otvorte menu Omarchy (`Super + Space`) a pozrite si možnosti v časti _Inštalovať > Editor_: VSCode, Grok Build (predtým Cursor), Zed, Sublime Text, Helix, Vim a Emacs.

Ak nenájdete to, čo hľadáte, pozrite si _Inštalovať > Balík_ a skontrolujte, či pre to existuje balík Arch, a ak nie, skúste _Inštalovať > AUR_ a skontrolujte AUR, Arch User Repository s balíkmi vytvorenými komunitou. Pozrite si [ďalšie balíky](17-other-packages.md).

Pôvodný editor `vi` je tiež dostupný hneď po inštalácii. Spustením `vi filename` upravíte súbor v termináli.

Zladenie témy sa ponúka pre `VSCode`, `Grok Build`, `VSCodium` a `Helix`.

Predvolený editor pre celý systém môžete nastaviť v časti _Nastavenie > Predvolené > Editor_.

## Prostredie

Omarchy podporuje nastavenie celej škály vývojových prostredí prostredníctvom časti _Inštalovať > Vývoj_ v menu Omarchy (`Super + Space`). Samozrejme tam nájdete _Ruby on Rails_, ale aj všetky tri hlavné runtime prostredia pre JavaScript (Node.js, Bun, Deno), ako aj populárne PHP frameworky ako Laravel a Symfony. A áno, je tam aj Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure a Scala. Je to naozaj široký výber!

Väčšinu týchto prostredí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, ktorý vám umožňuje nainštalovať a spúšťať viacero verzií programovacieho jazyka na tom istom počítači. Je to ako rbenv alebo rvm pre Ruby alebo virtualenv pre Python, ale funguje pre množstvo rôznych prostredí.

Ak si chcete napríklad Ruby nainštalovať sami, spustíte `mise use -g ruby`, čím sa Ruby nainštaluje a zároveň nastaví ako globálne predvolený. Alebo, ak má váš projekt súbor `.ruby-version`, môžete jednoducho spustiť `mise i` v koreňovom adresári daného projektu.

Mise spravuje len tie runtime prostredia, ktoré si nastavíte v časti _Inštalovať > Vývoj_ alebo sami pomocou `mise use`; Omarchy cez neho sám osebe nič neinštaluje. Príkaz `omarchy update` ich aktualizuje spolu so zvyškom Omarchy a alias `mup` aktualizuje len nástroje spravované nástrojom Mise.

## Predinštalované nástroje CLI

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládať prehliadač pomocou nainštalovaného prehliadača Chrome) sa dodávajú nainštalované ako balíky a `omarchy update` ich udržiava aktuálne spolu so zvyškom systému. [Hunk](https://github.com/modem-dev/hunk) a CLI nástroje GitHub, Basecamp, Cloudflare a HEY sú len o jeden výber ďalej v časti _Inštalovať > CLI_ a [agenti na kódovanie](32-ai.md) v časti _Inštalovať > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) takmer nepotrebuje žiadne predstavovanie. Umožňuje vám spúšťať izolované kontajnery a Omarchy nainštaluje všetko potrebné na jeho dobré fungovanie vrátane samotného Dockera a [Docker Compose](https://docs.docker.com/compose/).

Na príkazovom riadku spúšťate Docker pomocou `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafické nástroje, ktoré komunikujú s Dockerom, ako napríklad [Windows VM](24-windows-vm.md), si v prípade potreby vyžiadajú autorizáciu.

Je to preto, lebo váš používateľ predvolene *nie je* v skupine `docker`. Táto skupina je v podstate root bez hesla: čokoľvek v nej môže spustiť `docker run -v /:/host` a prevziať kontrolu nad počítačom, takže jediný škodlivý skript alebo závislosť spustená pod vaším účtom by inak bola len jeden príkaz od používateľa root.

Ak chcete pohodlie spúšťania Dockera bez `sudo` a rozumiete tomuto kompromisu, povoľte ho v časti _Nastavenie > Zabezpečenie > Docker bez sudo_ (alebo spustite `omarchy setup security sudoless docker`), čím sa po zobrazení varovania pridáte do skupiny `docker`. Potom už obyčajný príkaz `docker` aj alias `d` fungujú bez `sudo`.

Bežné databázy na lokálny vývoj v Dockeri si môžete nastaviť pomocou _Inštalovať > Vývoj > Docker DB_ v menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh`, nástroj na prácu s repozitármi, issues a pull requestmi z terminálu. Časť _Nastavenie > Git_ ho nainštaluje, keď sa tam rozhodnete prihlásiť do služby GitHub: otvorí stránku GitHubu na vytvorenie nového tokenu s už vyplneným názvom vášho počítača a správnymi rozsahmi oprávnení, takže stačí token vygenerovať a vložiť ho späť. Alebo si ho nainštalujte samostatne v časti _Inštalovať > CLI > GitHub_. Potom príkaz `gh repo clone org/repo` naklonuje repozitár; spustením `gh --help` preskúmate jeho príkazy.

[Lazygit](29-tuis.md#lazygit) je predinštalovaný na prácu so samotným Gitom.
