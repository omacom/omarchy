# Vývojárske nástroje

## Alternatívne editory

Omarchy sa na nových inštaláciách dodáva s editorom Plain ako predvoleným editorom a s predinštalovaným [Neovim](https://neovim.io/), ale ak chcete niečo bežnejšie a známejšie, môžete spustiť Omarchy Menu (`Super + Space`) a pozrieť si možnosti v časti _Install > Editor_. Nájdete tam VSCode, Grok Build (predtým Cursor), Zed, Sublime Text, Helix, Vim a Emacs. Ak nenájdete, čo hľadáte, pozrite sa do _Install > Package_ a skontrolujte, či to nie je v niektorom balíku Archu (a ak nie, skúste _Install > AUR_ a skontrolujte AUR).

Pôvodný editor `vi` je tiež k dispozícii hneď po inštalácii. Spustením `vi filename` upravíte súbor v termináli.

Prispôsobenie témy sa ponúka pre `VSCode`, `Grok Build`, `VSCodium` a `Helix`.

Systémovo predvolený editor môžete nastaviť v časti `Setup > Defaults > Editor`.

## Prostredie

Omarchy podporuje nastavenie celej škály vývojových prostredí prostredníctvom časti _Install > Development_ v Omarchy Menu (`Super + Space`). Samozrejme tam nájdete _Ruby on Rails_, ale aj všetky tri hlavné runtime prostredia pre JavaScript (Node.js, Bun, Deno), ako aj populárne PHP frameworky ako Laravel a Symfony. Aha, a je tam aj Go, Rust, Python, Java, Elixir (s Phoenixom), .NET, OCaml, Zig, Clojure a Scala. Je to naozaj široký výber!

Väčšinu týchto prostredí spravuje [Mise](https://mise.jdx.dev/). Je to nástroj, ktorý vám umožňuje nainštalovať a spúšťať viacero verzií programovacieho jazyka na tom istom počítači. Je to ako rbenv alebo rvm pre Ruby alebo virtualenv pre Python, ale funguje pre množstvo rôznych prostredí.

Ak chcete nainštalovať napríklad Ruby, spustite `mise use -g ruby`, čím sa Ruby nainštaluje a zároveň nastaví ako globálne predvolené. Alebo, ak má váš projekt súbor .ruby-version, môžete jednoducho spustiť `mise i` v koreňovom adresári daného projektu.

## Predinštalované nástroje CLI

`uv`, Node.js a `playwright-cli` (aby agenti mohli ovládať prehliadač pomocou nainštalovaného Chromu) sa dodávajú nainštalované ako balíky a `omarchy update` ich udržiava aktuálne spolu so zvyškom systému. [Hunk](https://github.com/modem-dev/hunk) a CLI nástroje pre GitHub, Basecamp, Cloudflare a HEY sú na dosah jedného výberu v časti _Install > CLI_ a [kódovací agenti](17-ai.md) v časti _Install > AI > CLI_.

mise spravuje len runtime prostredia, ktoré si nastavíte v časti _Install > Development_; Omarchy cez neho sám osebe nič neinštaluje. Spustením `omarchy update` ich aktualizujete spolu so zvyškom Omarchy; alias `mup` aktualizuje len nástroje spravované cez mise. Ak chcete do svojej konfigurácie pridať ďalší nástroj, použite `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) takmer nepotrebuje žiadne predstavovanie. Umožňuje vám spúšťať izolované kontajnery a Omarchy nainštaluje všetko potrebné na jeho bezproblémové používanie vrátane samotného Dockera a [Docker Compose](https://docs.docker.com/compose/).

V predvolenom nastavení váš používateľ *nie* je v skupine `docker`. Táto skupina je v podstate root bez hesla — čokoľvek v nej môže spustiť `docker run -v /:/host` a prevziať kontrolu nad počítačom — takže jediný škodlivý skript alebo závislosť spustená pod vaším používateľom by inak od roota delil len jeden príkaz. V príkazovom riadku preto Docker spúšťate pomocou `sudo` (`sudo docker ps`, `sudo docker compose up`) a grafické nástroje, ktoré komunikujú s démonom — Windows VM — si v prípade potreby vyžiadajú autorizáciu. Ak chcete späť pohodlie používania bez `sudo` a rozumiete kompromisu, povoľte ho v časti **Setup > Security > Sudoless Docker** (alebo spustite `omarchy-setup-security-sudoless-docker`), čím sa po varovaní pridáte do skupiny `docker`; potom bude obyčajné `docker` aj alias `d` opäť fungovať bez `sudo`.

Bežné databázy pre lokálny vývoj v Dockeri si môžete nastaviť pomocou _Install > Development > Docker DB_ v menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh` na prácu s repozitármi, issues a pull requestmi z terminálu. Časť _Setup > Git_ ho nainštaluje, keď sa tam rozhodnete prihlásiť do GitHubu: otvorí stránku GitHubu na vytvorenie nového tokenu s vyplneným názvom vášho počítača a správnymi oprávneniami, takže token len vygenerujete a vložíte späť. Alebo si ho nainštalujte samostatne v časti _Install > CLI > GitHub_. Potom `gh repo clone org/repo` naklonuje repozitár; spustením `gh --help` preskúmate jeho príkazy.

[Lazygit](https://github.com/jesseduffield/lazygit) je predinštalovaný na prácu so samotným Gitom.
