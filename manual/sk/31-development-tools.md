# Vývojárske nástroje

Omarchy je stvorený na programovanie. Táto kapitola sa venuje editorom, jazykovým prostrediam, Dockeru a nástrojom pre Git, ktoré sú buď už nainštalované, alebo ich máte v menu Omarchy na jeden výber.

## Alternatívne editory

Omarchy sa dodáva s [Plain](20-guis.md#plain) ako predvoleným editorom v nových inštaláciách a s predinštalovaným [Neovim](30-neovim.md), ale ak chcete niečo bežnejšie a známejšie, otvorte menu Omarchy (`Super + Space`) a pozrite si možnosti v časti _Install > Editor_: VSCode, Grok Build (predtým Cursor), Zed, Sublime Text, Helix, Vim a Emacs.

Ak nenájdete, čo hľadáte, pozrite si _Install > Package_, či pre to existuje balíček Arch, a ak nie, skúste _Install > AUR_ a skontrolujte AUR, Arch User Repository s balíčkami od komunity. Pozrite si [ďalšie balíčky](17-other-packages.md).

Pôvodný editor `vi` je tiež k dispozícii hneď po inštalácii. Súbor v termináli upravíte spustením `vi filename`.

Zladenie tém sa ponúka pre `VSCode`, `Grok Build`, `VSCodium` a `Helix`.

Predvolený editor pre celý systém nastavíte v časti _Setup > Defaults > Editor_.

## Prostredie

Omarchy podporuje nastavenie celého radu vývojových prostredí cez časť _Install > Development_ v menu Omarchy (`Super + Space`). Samozrejme tam nájdete _Ruby on Rails_, ale aj všetky tri hlavné runtime prostredia pre JavaScript (Node.js, Bun, Deno), ako aj populárne PHP frameworky ako Laravel a Symfony. Aha, a je tam aj Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure a Scala. Je to veľmi široký výber!

Väčšinu týchto prostredí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, ktorý vám umožňuje nainštalovať a spúšťať viacero verzií programovacieho jazyka na tom istom počítači. Je to ako rbenv alebo rvm pre Ruby alebo virtualenv pre Python, ale funguje pre množstvo rôznych prostredí.

Ak si chcete napríklad sami nainštalovať Ruby, spustíte `mise use -g ruby`, čím sa Ruby nainštaluje a zároveň nastaví ako globálne predvolené. Alebo, ak má váš projekt súbor `.ruby-version`, môžete v koreňovom adresári daného projektu jednoducho spustiť `mise i`.

Mise spravuje iba runtime prostredia, ktoré si nastavíte z _Install > Development_ alebo sami pomocou `mise use`; Omarchy cez neho sám nič neinštaluje. `omarchy update` ich aktualizuje spolu so zvyškom Omarchy a alias `mup` aktualizuje iba nástroje spravované cez Mise.

## Predinštalované nástroje CLI

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládať prehliadač pomocou nainštalovaného Chrome) sú nainštalované ako balíčky a `omarchy update` ich udržiava aktuálne spolu so zvyškom systému. [Hunk](https://github.com/modem-dev/hunk) a CLI pre GitHub, Basecamp, Cloudflare a HEY máte na jeden výber v časti _Install > CLI_ a [kódovacích agentov](32-ai.md) v časti _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) sotva potrebuje predstavovať. Umožňuje vám spúšťať izolované kontajnery a Omarchy nainštaluje všetko potrebné na to, aby dobre fungoval, vrátane samotného Dockeru a [Docker Compose](https://docs.docker.com/compose/).

Na príkazovom riadku spúšťate Docker pomocou `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafické nástroje, ktoré komunikujú s Dockerom, ako napríklad [Windows VM](24-windows-vm.md), si vyžiadajú autorizáciu, keď ju potrebujú.

Je to preto, lebo váš používateľ predvolene *nie je* v skupine `docker`. Táto skupina je v podstate root bez hesla: čokoľvek v nej môže spustiť `docker run -v /:/host` a prevziať kontrolu nad počítačom, takže jediný nepoctivý skript alebo závislosť bežiaca pod vaším používateľom by inak bola jeden príkaz od roota.

Ak chcete pohodlie spúšťať Docker bez `sudo` a rozumiete kompromisu, zapnite ho v časti _Setup > Security > Sudoless Docker_ (alebo spustite `omarchy security sudoless docker`), čím sa po upozornení pridáte do skupiny `docker`. Potom funguje jednoduché `docker` a alias `d` bez `sudo`.

Bežné databázy pre lokálny vývoj v Dockeri si môžete nastaviť pomocou _Install > Development > Docker DB_ v menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` na prácu s repozitármi, issues a pull requestmi z terminálu. _Setup > Git_ ho nainštaluje, keď sa tam rozhodnete prihlásiť do GitHubu: otvorí novú stránku tokenu GitHubu s názvom vášho počítača a správnymi oprávneniami už vyplnenými, takže token iba vygenerujete a vložíte späť. Alebo si ho nainštalujte samostatne z _Install > CLI > GitHub_. Potom `gh repo clone org/repo` naklonuje repozitár; spustite `gh --help` a preskúmajte jeho príkazy.

[Lazygit](29-tuis.md#lazygit) je predinštalovaný na prácu so samotným Gitom.
