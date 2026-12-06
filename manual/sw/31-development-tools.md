# Zana za Uendelezaji

Omarchy imetengenezwa kwa ajili ya kupanga programu. Sura hii inashughulikia vihariri, mazingira ya lugha, Docker, na zana za Git ambazo ama tayari zimesakinishwa au ziko umbali wa chaguo moja tu katika menyu ya Omarchy.

## Vihariri Mbadala

Omarchy huja na [Plain](20-guis.md#plain) kama kihariri chaguo-msingi kwenye usakinishaji mpya na [Neovim](30-neovim.md) kikiwa kimesakinishwa awali, lakini kama ungependa kitu kilichozoeleka zaidi na kinachojulikana sana, fungua menyu ya Omarchy (`Super + Space`) na uone chaguo zilizo chini ya _Install > Editor_: VSCode, Grok Build (zamani Cursor), Zed, Sublime Text, Helix, Vim, na Emacs.

Kama hukipati unachokitafuta, angalia _Install > Package_ kuona kama kuna kifurushi cha Arch kwa ajili yake, na kama hakuna, jaribu _Install > AUR_ kuangalia AUR, Hifadhi ya Watumiaji wa Arch ya vifurushi vilivyotengenezwa na jamii. Tazama [vifurushi vingine](17-other-packages.md).

Kihariri asili cha `vi` pia kinapatikana mara tu unapoanza. Endesha `vi filename` kuhariri faili katika terminali.

Ulinganishaji wa mandhari hutolewa kwa `VSCode`, `Grok Build`, `VSCodium`, na `Helix`.

Unaweza kuweka kihariri chaguo-msingi cha mfumo mzima chini ya _Setup > Defaults > Editor_.

## Mazingira

Omarchy inasaidia kuweka mazingira mengi kabisa ya uendelezaji kupitia sehemu ya _Install > Development_ ya menyu ya Omarchy (`Super + Space`). Bila shaka utapata _Ruby on Rails_, lakini pia runtime tatu kuu za JavaScript (Node.js, Bun, Deno), pamoja na mifumo maarufu ya PHP kama Laravel na Symfony. Naam, na kuna pia Go, Rust, Python, Java, Elixir (pamoja na Phoenix), .NET, OCaml, Zig, Clojure, na Scala pia. Ni uteuzi mpana sana!

Nyingi ya mazingira haya husimamiwa na [Mise](https://mise.jdx.dev/). Ni zana inayokuwezesha kusakinisha na kuendesha matoleo mengi ya lugha ya programu kwenye mashine moja. Ni kama rbenv au rvm kwa Ruby au virtualenv kwa Python, lakini inafanya kazi kwa mazingira mengi tofauti.

Ili kusakinisha, tuseme, Ruby mwenyewe, ungeendesha `mise use -g ruby`, ambayo itasakinisha Ruby na kuiweka kama chaguo-msingi cha kimataifa. Au, kama mradi wako una faili ya `.ruby-version`, unaweza tu kuendesha `mise i` kwenye mzizi wa mradi huo.

Mise husimamia tu runtime unazoziweka kutoka _Install > Development_ au kwa `mise use` mwenyewe; Omarchy haisakinishi chochote kupitia hiyo yenyewe. `omarchy update` huzisasisha pamoja na Omarchy yote, na jina mbadala la `mup` husasisha zana zinazosimamiwa na Mise pekee.

## Zana za CLI Zilizosakinishwa Awali

`uv`, Node.js, na `playwright-cli` (ili mawakala waendeshe kivinjari, kwa kutumia Chrome iliyosakinishwa) huja zikiwa zimesakinishwa kama vifurushi, na `omarchy update` huziweka zikiwa za kisasa pamoja na mfumo mzima. [Hunk](https://github.com/modem-dev/hunk) na CLI za GitHub, Basecamp, Cloudflare na HEY ziko umbali wa chaguo moja tu chini ya _Install > CLI_, na [mawakala wa kuandika msimbo](32-ai.md) chini ya _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) haihitaji utangulizi wowote. Inakuwezesha kuendesha kontena zilizotengwa, na Omarchy husakinisha kila kinachohitajika kuiendesha vizuri, ikiwa ni pamoja na Docker yenyewe na [Docker Compose](https://docs.docker.com/compose/).

Kwenye mstari wa amri unaendesha Docker kwa `sudo`: `sudo docker ps`, `sudo docker compose up`. Zana za picha zinazowasiliana na Docker, kama [Windows VM](24-windows-vm.md), huomba idhini zinapoihitaji.

Hiyo ni kwa sababu kwa chaguo-msingi mtumiaji wako *hayuko* katika kikundi cha `docker`. Kikundi hicho kimsingi ni root isiyohitaji nenosiri: chochote kilicho ndani yake kinaweza `docker run -v /:/host` na kuchukua udhibiti wa mashine, kwa hivyo hati moja mbaya au tegemezi moja inayoendeshwa kama wewe vinginevyo ingekuwa amri moja tu mbali na root.

Kama unataka urahisi wa kuendesha Docker bila `sudo` na unaelewa mabadilishano hayo, iwashe kutoka _Setup > Security > Sudoless Docker_ (au endesha `omarchy setup security sudoless docker`), ambayo inakuongeza kwenye kikundi cha `docker` baada ya onyo. Kisha `docker` ya kawaida na jina mbadala la `d` hufanya kazi bila `sudo`.

Unaweza kuweka hifadhidata za kawaida kwa uendelezaji wa ndani katika Docker kwa kutumia _Install > Development > Docker DB_ katika menyu ya Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ni `gh`, kwa kufanya kazi na hazina, masuala, na pull requests kutoka kwenye terminali. _Setup > Git_ huisakinisha unapochagua kuingia GitHub huko: hufungua ukurasa mpya wa tokeni wa GitHub ukiwa na jina la kompyuta yako na wigo sahihi ukiwa umejazwa, kwa hivyo unatengeneza tokeni tu na kuibandika tena. Au isakinishe yenyewe kutoka _Install > CLI > GitHub_. Kisha `gh repo clone org/repo` hukloni hazina; endesha `gh --help` kuchunguza amri zake.

[Lazygit](29-tuis.md#lazygit) imesakinishwa awali kwa kufanya kazi na Git yenyewe.
