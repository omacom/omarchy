# Uirlisí Forbartha

Tá Omarchy déanta do ríomhchlárú. Clúdaíonn an chaibidil seo na heagarthóirí, na timpeallachtaí teanga, Docker, agus na huirlisí Git atá suiteáilte cheana féin nó nach bhfuil iontu ach rogha amháin ó roghchlár Omarchy.

## Eagarthóirí Malartacha

Tagann Omarchy le [Plain](20-guis.md#plain) mar an eagarthóir réamhshocraithe ar shuiteálacha nua agus le [Neovim](30-neovim.md) réamhshuiteáilte, ach más mian leat rud éigin beagán níos príomhshrutha agus níos eolaíche, oscail roghchlár Omarchy (`Super + Space`) agus féach na roghanna faoi _Suiteáil > Eagarthóir_: VSCode, Grok Build (Cursor roimhe seo), Zed, Sublime Text, Helix, Vim, agus Emacs.

Mura bhfaighidh tú an rud atá á lorg agat, seiceáil _Suiteáil > Pacáiste_ féachaint an bhfuil pacáiste Arch ann dó, agus mura bhfuil, bain triail as _Suiteáil > AUR_ chun an AUR, stóras pacáistí de chuid úsáideoirí Arch arna ndéanamh ag an bpobal, a sheiceáil. Féach [pacáistí eile](17-other-packages.md).

Tá an bun-eagarthóir `vi` ar fáil díreach as an mbosca freisin. Rith `vi filename` chun comhad a chur in eagar sa teirminéal.

Cuirtear meaitseáil téama ar fáil do `VSCode`, `Grok Build`, `VSCodium`, agus `Helix`.

Is féidir leat an t-eagarthóir réamhshocraithe ar fud an chórais a shocrú faoi _Socruithe > Réamhshocruithe > Eagarthóir_.

## Timpeallacht

Tacaíonn Omarchy le raon iomlán timpeallachtaí forbartha a chur ar bun tríd an gcuid _Suiteáil > Forbairt_ de roghchlár Omarchy (`Super + Space`). Gheobhaidh tú _Ruby on Rails_, ar ndóigh, ach freisin na trí phríomh-rithimeanna ar fad do JavaScript (Node.js, Bun, Deno), chomh maith le creataí PHP a bhfuil tóir orthu amhail Laravel agus Symfony. Ó, agus tá Go, Rust, Python, Java, Elixir (le Phoenix), .NET, OCaml, Zig, Clojure, agus Scala ann freisin. Rogha an-leathan é!

Déanann [Mise](https://mise.jdx.dev/) bainistiú ar thromlach na dtimpeallachtaí seo. Uirlis é a ligeann duit leaganacha éagsúla de theanga ríomhchlárúcháin a shuiteáil agus a rith ar an meaisín céanna. Tá sé cosúil le rbenv nó rvm do Ruby nó virtualenv do Python, ach oibríonn sé do chuid mhaith timpeallachtaí éagsúla.

Chun Ruby a shuiteáil tú féin, mar shampla, rithfeá `mise use -g ruby`, rud a shuiteálfaidh Ruby agus a shocróidh mar an réamhshocrú domhanda é freisin. Nó, má tá comhad `.ruby-version` ag do thionscadal, is féidir leat `mise i` a rith i bhfréamh an tionscadail sin.

Ní bhainistíonn Mise ach na rithimeanna a chuireann tú ar bun ó _Suiteáil > Forbairt_ nó le `mise use` tú féin; ní shuiteálann Omarchy aon rud tríd leis féin. Nuashonraíonn `omarchy update` iad in éineacht leis an gcuid eile de Omarchy, agus ní nuashonraíonn an ailias `mup` ach uirlisí atá á mbainistiú ag Mise.

## Uirlisí CLI réamhshuiteáilte

Tagann `uv`, Node.js, agus `playwright-cli` (do gníomhairí chun brabhsálaí a thiomáint, ag úsáid Chrome atá suiteáilte) suiteáilte mar phacáistí, agus coinníonn `omarchy update` cothrom le dáta iad in éineacht leis an gcuid eile den chóras. Níl [Hunk](https://github.com/modem-dev/hunk) agus CLIanna GitHub, Basecamp, Cloudflare agus HEY ach rogha amháin uait faoi _Suiteáil > CLI_, agus [gníomhairí códaithe](32-ai.md) faoi _Suiteáil > AI > CLI_.

## Docker

Is ar éigean a theastaíonn réamhrá ar bith ó [Docker](https://www.docker.com/). Ligeann sé duit coimeádáin iargúlta a rith, agus suiteálann Omarchy gach rud is gá chun é a rith go maith, lena n-áirítear Docker féin agus [Docker Compose](https://docs.docker.com/compose/).

Ar an líne ordaithe, ritheann tú Docker le `sudo`: `sudo docker ps`, `sudo docker compose up`. Iarrann na huirlisí grafacha a labhraíonn le Docker, amhail an [Windows VM](24-windows-vm.md), údarú nuair is gá dóibh é.

Is é an fáth leis sin ná nach bhfuil d'úsáideoir sa ghrúpa `docker` de réir réamhshocraithe. Go bunúsach, root gan phasfhocal atá sa ghrúpa sin: is féidir le haon rud ann `docker run -v /:/host` a rith agus an meaisín a ghabháil, mar sin bheadh script nó spleáchas fánach amháin a bheadh ag rith mar thusa ordú amháin ar shiúl ó root.

Más mian leat an áisiúlacht Docker a rith gan `sudo` agus má thuigeann tú an chomhbhabhtáil, cumasaigh é ó _Socruithe > Slándáil > Sudoless Docker_ (nó rith `omarchy setup security sudoless docker`), rud a chuirfidh leis an ngrúpa `docker` thú tar éis rabhaidh. Ansin oibreoidh `docker` lom agus an ailias `d` gan `sudo`.

Is féidir leat na bunachair shonraí choitianta le haghaidh forbartha áitiúla a chur ar bun in Docker ag úsáid _Suiteáil > Forbairt > Docker DB_ i roghchlár Omarchy.

## GitHub CLI

Is é [GitHub CLI](https://cli.github.com/) ná `gh`, chun oibriú le stórtha, le saincheisteanna, agus le hiarratais tarraingthe ón teirminéal. Suiteálann _Socruithe > Git_ é nuair a roghnaíonn tú síniú isteach chuig GitHub ansin: osclaíonn sé leathanach comhartha nua GitHub agus ainm do ríomhaire agus na scóipeanna cearta líonta isteach ann, mar sin ní gá duit ach an comhartha a ghiniúint agus é a ghreamú ar ais. Nó suiteáil leis féin é ó _Suiteáil > CLI > GitHub_. Ansin clónálann `gh repo clone org/repo` stór; rith `gh --help` chun a chuid ordaithe a iniúchadh.

Tá [Lazygit](29-tuis.md#lazygit) réamhshuiteáilte chun oibriú le Git féin.
