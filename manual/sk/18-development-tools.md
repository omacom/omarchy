# Vývojárske nástroje

## Alternatívne editory

Omarchy sa pri nových inštaláciách dodáva s editorom Plain ako predvoleným editorom a s predinštalovaným editorom [Neovim](https://neovim.io/), ale ak by ste chceli niečo trochu mainstreamovejšie a známejšie, môžete spustiť Omarchy Menu (`Super + Space`) a pozrieť si možnosti v časti _Install > Editor_. Nájdete tam VSCode, Cursor, Zed, Sublime Text, Helix, Vim a Emacs. Ak nenájdete, čo hľadáte, pozrite si _Install > Package_ a skontrolujte, či to nie je v niektorom balíku Arch (a ak nie, skúste _Install > AUR_ a skontrolujte AUR).

Pôvodný editor `vi` je tiež k dispozícii hneď po inštalácii. Spustením `vi filename` upravíte súbor v termináli.

Prispôsobenie témy sa ponúka pre `VSCode`, `Cursor`, `VSCodium` a `Helix`.

Celosystémový predvolený editor môžete nastaviť v časti `Setup > Defaults > Editor`.

## Vývojové prostredia

Omarchy podporuje nastavenie celého radu vývojových prostredí prostredníctvom časti _Install > Development_ v Omarchy Menu (`Super + Space`). Samozrejme tam nájdete _Ruby on Rails_, ale aj všetky tri hlavné runtime prostredia pre JavaScript (Node.js, Bun, Deno), ako aj populárne PHP frameworky ako Laravel a Symfony. A navyše je tam aj Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure a Scala. Je to veľmi široký výber!

Väčšinu týchto prostredí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, ktorý vám umožňuje nainštalovať a spúšťať viacero verzií programovacieho jazyka na tom istom počítači. Je to ako rbenv alebo rvm pre Ruby alebo virtualenv pre Python, ale funguje pre množstvo rôznych prostredí.

Ak chcete nainštalovať napríklad Ruby, spustíte `mise use -g ruby`, čím sa Ruby nainštaluje a zároveň nastaví ako globálna predvolená verzia. Alebo, ak má váš projekt súbor .ruby-version, môžete jednoducho spustiť `mise i` v koreňovom adresári daného projektu.

## Predinštalované CLI nástroje

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládať prehliadač pomocou nainštalovaného prehliadača Chrome) sa dodávajú nainštalované ako balíky a príkaz `omarchy update` ich udržiava aktuálne spolu so zvyškom systému. [Hunk](https://github.com/modem-dev/hunk) a CLI nástroje pre GitHub, Basecamp, Cloudflare a HEY máte na dosah v časti _Install > CLI_ a [agentov na programovanie](17-ai.md) v časti _Install > AI > CLI_.

mise spravuje iba runtime prostredia, ktoré si nastavíte v časti _Install > Development_; Omarchy cez neho sám nič neinštaluje. Spustením `omarchy update` ich aktualizujete spolu so zvyškom Omarchy; alias `mup` aktualizuje iba nástroje spravované nástrojom mise. Ak chcete do svojej konfigurácie pridať ďalší nástroj, použite `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) takmer nepotrebuje žiadne predstavovanie. Umožňuje vám spúšťať izolované kontajnery a Omarchy nainštaluje všetko potrebné na to, aby dobre fungoval, vrátane samotného Dockeru a [Docker Compose](https://docs.docker.com/compose/).

V predvolenom nastavení váš používateľ *nie* je v skupine `docker`. Táto skupina je v podstate root bez hesla — čokoľvek v nej môže spustiť `docker run -v /:/host` a prevziať kontrolu nad počítačom — takže jediný škodlivý skript alebo závislosť spustená pod vaším používateľom by inak bola len jeden príkaz od práv root. Na príkazovom riadku preto Docker spúšťate pomocou `sudo` (`sudo docker ps`, `sudo docker compose up`) a grafické nástroje, ktoré komunikujú s démonom — Windows VM — si v prípade potreby vyžiadajú autorizáciu. Ak chcete späť pohodlie nastavenia bez skupiny a rozumiete kompromisu, povoľte ho v časti **Setup > Security > Sudoless Docker** (alebo spustite `omarchy-setup-security-sudoless-docker`), čím vás po varovaní pridá do skupiny `docker`; potom opäť funguje obyčajné `docker` a alias `d` bez `sudo`.

Bežné databázy pre lokálny vývoj v Dockeri si môžete nastaviť pomocou _Install > Development > Docker DB_ v ponuke Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` na prácu s repozitármi, issues a pull requestmi z terminálu. _Setup > Git_ ho nainštaluje, keď sa tam rozhodnete prihlásiť do GitHubu: otvorí stránku GitHubu na vytvorenie nového tokenu s názvom vášho počítača a správnymi oprávneniami už vyplnenými, takže token len vygenerujete a vložíte späť. Alebo si ho nainštalujte samostatne v časti _Install > CLI > GitHub_. Potom príkaz `gh repo clone org/repo` naklonuje repozitár; spustením `gh --help` preskúmate jeho príkazy.

[Lazygit](https://github.com/jesseduffield/lazygit) je predinštalovaný na prácu so samotným Gitom.
