# Zana za Uendelezaji

## Wahariri Mbadala

Omarchy huja na Plain kama kihariri chaguo-msingi kwenye usakinishaji mpya na [Neovim](https://neovim.io/) kikiwa kimesakinishwa awali, lakini kama ungependa kitu cha kawaida zaidi na kinachofahamika zaidi, unaweza kuendesha Menyu ya Omarchy (`Super + Space`) na kuona chaguo zilizo chini ya _Install > Editor_. Tuna VSCode, Cursor, Zed, Sublime Text, Helix, Vim, na Emacs vimeorodheshwa hapo. Kama hupati unachokitafuta, angalia _Install > Package_, na uone kama hakipo katika kifurushi cha Arch (na kama hakipo, jaribu _Install > AUR_ kuangalia AUR).

Kihariri asili cha `vi` pia kinapatikana mara moja. Endesha `vi filename` ili kuhariri faili kwenye terminali.

Ulinganishaji wa mandhari unatolewa kwa `VSCode`, `Cursor`, `VSCodium`, na `Helix`.

Unaweza kuweka kihariri chaguo-msingi cha mfumo mzima chini ya `Setup > Defaults > Editor`.

## Mazingira

Omarchy inaunga mkono kusanidi mazingira mengi kabisa ya uendelezaji kupitia sehemu ya _Install > Development_ ya Menyu ya Omarchy (`Super + Space`). Bila shaka utapata _Ruby on Rails_, lakini pia runtimes tatu kuu za JavaScript (Node.js, Bun, Deno), pamoja na frameworks maarufu za PHP kama Laravel na Symfony. Naam, na pia kuna Go, Rust, Python, Java, Elixir (pamoja na Phoenix), .NET, OCaml, Zig, Clojure, na Scala pia. Ni uteuzi mpana sana!

Idadi kubwa ya mazingira haya inasimamiwa na [Mise](https://mise.jdx.dev/). Ni zana inayokuwezesha kusakinisha na kuendesha matoleo mengi ya lugha ya programu kwenye mashine moja. Ni kama rbenv au rvm kwa ajili ya Ruby au virtualenv kwa ajili ya Python, lakini inafanya kazi kwa mazingira mengi tofauti.

Ili kusakinisha, kwa mfano, Ruby, unaendesha `mise use -g ruby`, ambayo itasakinisha Ruby na kuiweka kama chaguo-msingi cha kimataifa. Au, kama mradi wako una faili ya .ruby-version, unaweza tu kuendesha `mise i` kwenye mzizi wa mradi huo.

## Zana za CLI zilizosakinishwa awali

`uv`, Node.js, na `playwright-cli` (kwa ajili ya ajenti kuendesha kivinjari, kwa kutumia Chrome iliyosakinishwa) huja vikiwa vimesakinishwa kama vifurushi, na `omarchy update` huviweka vya kisasa pamoja na mfumo wote uliobaki. [Hunk](https://github.com/modem-dev/hunk) na CLI za GitHub, Basecamp, Cloudflare na HEY ziko umbali wa chaguo moja tu chini ya _Install > CLI_, na [ajenti wa uandishi wa msimbo](17-ai.md) chini ya _Install > AI > CLI_.

mise inasimamia tu runtimes unazozisanidi kutoka _Install > Development_; Omarchy haisakinishi chochote kupitia hiyo yenyewe. Endesha `omarchy update` ili kuzisasisha pamoja na Omarchy yote iliyobaki; alias ya `mup` husasisha zana zinazosimamiwa na mise pekee. Ili kuongeza zana nyingine kwenye usanidi wako mwenyewe, tumia `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) haihitaji utangulizi wowote. Inakuwezesha kuendesha containers zilizotengwa, na Omarchy husakinisha kila kinachohitajika kuiendesha vizuri, ikiwa ni pamoja na Docker yenyewe na [Docker Compose](https://docs.docker.com/compose/).

Kwa chaguo-msingi mtumiaji wako *hayupo* katika kikundi cha `docker`. Kikundi hicho kwa ufanisi ni root isiyohitaji nenosiri — chochote kilicho ndani yake kinaweza `docker run -v /:/host` na kuchukua udhibiti wa mashine — kwa hiyo script moja hatari au tegemezi inayoendeshwa kama wewe vinginevyo ingekuwa amri moja tu mbali na root. Kwa hiyo kwenye mstari wa amri unaendesha Docker kwa `sudo` (`sudo docker ps`, `sudo docker compose up`), na zana za michoro zinazowasiliana na daemon — Windows VM — huomba idhini zinapoihitaji. Kama unataka urahisi wa mpangilio usiohitaji kikundi tena na unaelewa mabadilishano yake, uwashe kutoka **Setup > Security > Sudoless Docker** (au endesha `omarchy-setup-security-sudoless-docker`), ambayo inakuongeza kwenye kikundi cha `docker` baada ya onyo; kisha `docker` ya kawaida na alias ya `d` hufanya kazi bila `sudo` tena.

Unaweza kusanidi hifadhidata za kawaida kwa ajili ya uendelezaji wa ndani katika Docker kwa kutumia _Install > Development > Docker DB_ katika menyu ya Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ni `gh`, kwa ajili ya kufanya kazi na repositories, issues, na pull requests kutoka kwenye terminali. _Setup > Git_ inaisakinisha unapochagua kuingia kwenye GitHub hapo: inafungua ukurasa mpya wa tokeni wa GitHub ukiwa na jina la kompyuta yako na scopes sahihi zimejazwa, kwa hiyo unatengeneza tokeni tu na kuibandika tena. Au isakinishe yenyewe kutoka _Install > CLI > GitHub_. Kisha `gh repo clone org/repo` hu-clone repository; endesha `gh --help` ili kuchunguza amri zake.

[Lazygit](https://github.com/jesseduffield/lazygit) imesakinishwa awali kwa ajili ya kufanya kazi na Git yenyewe.
