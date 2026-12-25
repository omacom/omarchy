# Zana za Ukuzaji

Omarchy imetengenezwa kwa ajili ya kupanga programu. Sura hii inashughulikia vihariri, mazingira ya lugha, Docker, na zana za Git ambazo ama tayari zimesakinishwa au ziko umbali wa chaguo moja tu katika menyu ya Omarchy.

## Vihariri Mbadala

Omarchy huja na [Plain](20-guis.md#plain) kama kihariri chaguomsingi kwenye usakinishaji mpya na [Neovim](30-neovim.md) kikiwa kimesakinishwa awali, lakini kama ungependa kitu kilichozoeleka zaidi na cha kawaida, fungua menyu ya Omarchy (`Super + Space`) na uone chaguo zilizo chini ya _Install > Editor_: VSCode, Grok Build (hapo awali Cursor), Zed, Sublime Text, Helix, Vim, na Emacs.

Kama huoni unachokitafuta, angalia _Install > Package_ kuona kama kuna kifurushi cha Arch kwa ajili yake, na kama hakuna, jaribu _Install > AUR_ kuangalia AUR, hazina ya vifurushi vilivyotengenezwa na jumuiya ya Arch User Repository. Tazama [vifurushi vingine](17-other-packages.md).

Kihariri asili cha `vi` pia kinapatikana mara moja. Endesha `vi filename` kuhariri faili katika terminal.

Ulinganishaji wa mandhari hutolewa kwa `VSCode`, `Grok Build`, `VSCodium`, na `Helix`.

Unaweza kuweka kihariri chaguomsingi cha mfumo mzima chini ya _Setup > Defaults > Editor_.

## Mazingira

Omarchy inasaidia kuweka mazingira mengi kabisa ya ukuzaji kupitia sehemu ya _Install > Development_ ya menyu ya Omarchy (`Super + Space`). Bila shaka utapata _Ruby on Rails_, lakini pia runtimes zote tatu kuu za JavaScript (Node.js, Bun, Deno), pamoja na frameworks maarufu za PHP kama Laravel na Symfony. Oh, na pia kuna Go, Rust, Python, Java, Elixir (pamoja na Phoenix), .NET, OCaml, Zig, Clojure, na Scala pia. Ni uteuzi mpana sana!

Mengi ya mazingira haya yanasimamiwa na [Mise](https://mise.jdx.dev/). Ni zana inayokuwezesha kusakinisha na kuendesha matoleo mengi ya lugha ya kupanga programu kwenye mashine moja. Ni kama rbenv au rvm kwa Ruby au virtualenv kwa Python, lakini inafanya kazi kwa mazingira mengi tofauti.

Kwa mfano, kusakinisha Ruby mwenyewe, ungeendesha `mise use -g ruby`, ambayo itasakinisha Ruby na kuiweka kama chaguomsingi ya kimataifa. Au, kama mradi wako una faili ya `.ruby-version`, unaweza kuendesha tu `mise i` katika mzizi wa mradi huo.

Mise inasimamia tu runtimes unazoziweka kutoka _Install > Development_ au kwa `mise use` mwenyewe; Omarchy haisakinishi chochote kupitia hiyo yenyewe. `omarchy update` huzisasisha pamoja na sehemu nyingine ya Omarchy, na alias ya `mup` husasisha zana zinazosimamiwa na Mise pekee.

## Zana za CLI zilizosakinishwa awali

`uv`, Node.js, na `playwright-cli` (kwa ajili ya mawakala kuendesha kivinjari, kwa kutumia Chrome iliyosakinishwa) huja zikiwa zimesakinishwa kama vifurushi, na `omarchy update` huziweka za kisasa pamoja na mfumo mzima. [Hunk](https://github.com/modem-dev/hunk) na CLI za GitHub, Basecamp, Cloudflare na HEY ziko umbali wa chaguo moja chini ya _Install > CLI_, na [mawakala wa kupanga programu](32-ai.md) chini ya _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) haihitaji utangulizi wowote. Inakuwezesha kuendesha containers zilizotengwa, na Omarchy husakinisha kila kinachohitajika kuiendesha vizuri, ikiwa ni pamoja na Docker yenyewe na [Docker Compose](https://docs.docker.com/compose/).

Kwenye mstari wa amri unaendesha Docker kwa `sudo`: `sudo docker ps`, `sudo docker compose up`. Zana za picha zinazowasiliana na Docker, kama [Windows VM](24-windows-vm.md), huomba idhini zinapoihitaji.

Hiyo ni kwa sababu kwa chaguomsingi mtumiaji wako *hayuko* katika kikundi cha `docker`. Kikundi hicho kwa vitendo ni root isiyohitaji nywila: chochote kilicho ndani yake kinaweza `docker run -v /:/host` na kuteka mashine, kwa hivyo script moja mbaya au tegemezi inayoendeshwa kama wewe vinginevyo ingekuwa amri moja tu mbali na root.

Kama unataka urahisi wa kuendesha Docker bila `sudo` na unaelewa mabadilishano yake, iwashie kutoka _Setup > Security > Sudoless Docker_ (au endesha `omarchy security sudoless docker`), ambayo itakuongeza kwenye kikundi cha `docker` baada ya onyo. Kisha `docker` ya kawaida na alias ya `d` zitafanya kazi bila `sudo`.

Unaweza kuweka hifadhidata za kawaida kwa ukuzaji wa ndani katika Docker kwa kutumia _Install > Development > Docker DB_ katika menyu ya Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) ni `gh`, kwa ajili ya kufanya kazi na hazina, issues, na pull requests kutoka terminal. _Setup > Git_ huisakinisha unapochagua kuingia katika GitHub huko: hufungua ukurasa mpya wa token wa GitHub ukiwa na jina la kompyuta yako na wigo sahihi ukijazwa, kwa hivyo unatengeneza token pekee na kuibandika tena. Au isakinishe yenyewe kutoka _Install > CLI > GitHub_. Kisha `gh repo clone org/repo` hukloni hazina; endesha `gh --help` kuchunguza amri zake.

[Lazygit](29-tuis.md#lazygit) imesakinishwa awali kwa ajili ya kufanya kazi na Git yenyewe.
