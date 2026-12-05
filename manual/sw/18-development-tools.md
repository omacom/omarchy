# Zana za Ukuzaji

## Wahariri Mbadala

Omarchy huja na Plain kama kihariri chaguo-msingi kwenye usakinishaji mpya na [Neovim](https://neovim.io/) ikiwa imesakinishwa awali, lakini kama ungependa kitu kilichozoeleka zaidi na cha kawaida, unaweza kuendesha Menyu ya Omarchy (`Super + Space`) na kuona chaguo zilizo chini ya _Install > Editor_. Tuna VSCode, Grok Build (awali Cursor), Zed, Sublime Text, Helix, Vim, na Emacs vilivyoorodheshwa hapo. Kama huoni unachokitafuta, angalia _Install > Package_, na uone kama hakipo kwenye kifurushi cha Arch (na kama hakipo, jaribu _Install > AUR_ kuangalia AUR).

Kihariri asilia cha `vi` pia kinapatikana moja kwa moja. Endesha `vi filename` kuhariri faili kwenye terminali.

Ulinganishaji wa mandhari hutolewa kwa `VSCode`, `Grok Build`, `VSCodium`, na `Helix`.

Unaweza kuweka kihariri chaguo-msingi cha mfumo mzima chini ya `Setup > Defaults > Editor`.

## Mazingira

Omarchy inasaidia kusanidi mazingira mengi kabisa ya ukuzaji kupitia sehemu ya _Install > Development_ ya Menyu ya Omarchy (`Super + Space`). Bila shaka utapata _Ruby on Rails_, lakini pia nyakati zote tatu kuu za uendeshaji za JavaScript (Node.js, Bun, Deno), pamoja na mifumo maarufu ya PHP kama Laravel na Symfony. Ah, na pia kuna Go, Rust, Python, Java, Elixir (pamoja na Phoenix), .NET, OCaml, Zig, Clojure, na Scala pia. Ni uteuzi mpana sana!

Nyingi ya mazingira haya husimamiwa na [Mise](https://mise.jdx.dev/). Ni zana inayokuwezesha kusakinisha na kuendesha matoleo mengi ya lugha ya programu kwenye mashine moja. Ni kama rbenv au rvm kwa Ruby au virtualenv kwa Python, lakini inafanya kazi kwa mazingira mengi tofauti.

Kusakinisha, kwa mfano, Ruby, ungeendesha `mise use -g ruby`, ambayo itasakinisha Ruby na kuiweka kama chaguo-msingi cha kimataifa. Au, kama mradi wako una faili ya .ruby-version, unaweza tu kuendesha `mise i` kwenye mzizi wa mradi huo.

## Zana za CLI zilizosakinishwa awali

`uv`, Node.js, na `playwright-cli` (kwa ajenti kuendesha kivinjari, kwa kutumia Chrome iliyosakinishwa) huja vikiwa vimesakinishwa kama vifurushi, na `omarchy update` huviweka vikiwa vya kisasa pamoja na mfumo mzima. [Hunk](https://github.com/modem-dev/hunk) na CLI za GitHub, Basecamp, Cloudflare na HEY ziko umbali wa chaguo moja tu chini ya _Install > CLI_, na [ajenti wa kuandika msimbo](17-ai.md) chini ya _Install > AI > CLI_.

mise husimamia tu nyakati za uendeshaji unazosanidi kutoka _Install > Development_; Omarchy haisakinishi chochote kupitia kwayo yenyewe. Endesha `omarchy update` kuzisasisha pamoja na Omarchy yote; lakabu ya `mup` husasisha zana zinazosimamiwa na mise pekee. Kuongeza zana nyingine kwenye usanidi wako mwenyewe, tumia `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) haihitaji utangulizi wowote. Inakuwezesha kuendesha kontena zilizotengwa, na Omarchy husakinisha kila kinachohitajika kuiendesha vizuri, ikiwemo Docker yenyewe na [Docker Compose](https://docs.docker.com/compose/).

Kwa chaguo-msingi mtumiaji wako *hayuko* kwenye kikundi cha `docker`. Kikundi hicho kwa vitendo ni root isiyohitaji nenosiri — chochote kilicho ndani yake kinaweza `docker run -v /:/host` na kuiteka mashine — kwa hivyo hati moja hasidi au tegemezi inayoendeshwa kama wewe vinginevyo ingekuwa amri moja tu kutoka kuwa root. Kwa hivyo kwenye mstari wa amri unaendesha Docker kwa `sudo` (`sudo docker ps`, `sudo docker compose up`), na zana za picha zinazowasiliana na daemon — Windows VM — huomba idhini zinapoihitaji. Kama unataka urahisi wa usanidi usio na kikundi tena na unaelewa mabadilishano yake, iwashe kutoka **Setup > Security > Sudoless Docker** (au endesha `omarchy-setup-security-sudoless-docker`), ambayo inakuongeza kwenye kikundi cha `docker` baada ya onyo; kisha `docker` ya kawaida na lakabu ya `d` hufanya kazi bila `sudo` tena.

Unaweza kusanidi hifadhidata za kawaida kwa ukuzaji wa ndani kwenye Docker kwa kutumia _Install > Development > Docker DB_ kwenye menyu ya Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ni `gh`, kwa kufanya kazi na hazina, masuala, na pull requests kutoka kwenye terminali. _Setup > Git_ huisakinisha unapochagua kuingia GitHub hapo: hufungua ukurasa mpya wa tokeni wa GitHub ukiwa na jina la kompyuta yako na wigo sahihi umejazwa, kwa hivyo unatengeneza tokeni tu na kuibandika tena. Au isakinishe peke yake kutoka _Install > CLI > GitHub_. Kisha `gh repo clone org/repo` hunakili hazina; endesha `gh --help` kuchunguza amri zake.

[Lazygit](https://github.com/jesseduffield/lazygit) imesakinishwa awali kwa kufanya kazi na Git yenyewe.
