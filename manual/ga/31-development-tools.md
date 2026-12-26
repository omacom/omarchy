# Uirlisí Forbartha

Tá Omarchy déanta le haghaidh ríomhchlárúcháin. Clúdaíonn an chaibidil seo na heagarthóirí, na timpeallachtaí teanga, Docker, agus uirlisí Git atá suiteáilte cheana nó rogha amháin ar shiúl i roghchlár Omarchy.

## Eagarthóirí Malartacha

Tagann Omarchy le [Plain](20-guis.md#plain) mar an eagarthóir réamhshocraithe ar shuiteálacha nua agus [Neovim](30-neovim.md) réamhshuiteáilte, ach más mian leat rud éigin beagán níos príomhshrutha agus níos eolaíche, oscail roghchlár Omarchy (`Super + Space`) agus féach na roghanna faoi _Install > Editor_: VSCode, Grok Build (Cursor roimhe seo), Zed, Sublime Text, Helix, Vim, agus Emacs.

Mura bhfaigheann tú an rud atá á lorg agat, seiceáil _Install > Package_ féachaint an bhfuil pacáiste Arch ann dó, agus mura bhfuil, bain triail as _Install > AUR_ chun an AUR a sheiceáil, Stór Úsáideora Arch de phacáistí a rinne an pobal. Féach [pacáistí eile](17-other-packages.md).

Tá an bunchóras eagarthóra `vi` ar fáil as an mbosca freisin. Rith `vi filename` chun comhad a chur in eagar sa teirminéal.

Cuirtear meaitseáil téama ar fáil do `VSCode`, `Grok Build`, `VSCodium`, agus `Helix`.

Is féidir leat an t-eagarthóir réamhshocraithe ar fud an chórais a shocrú faoi _Setup > Defaults > Editor_.

## Timpeallacht

Tacaíonn Omarchy le raon iomlán timpeallachtaí forbartha a shocrú tríd an rannóg _Install > Development_ de roghchlár Omarchy (`Super + Space`). Gheobhaidh tú _Ruby on Rails_ ar ndóigh, ach freisin na trí phríomh-am rite do JavaScript (Node.js, Bun, Deno), chomh maith le creataí PHP a bhfuil tóir orthu mar Laravel agus Symfony. Ó, agus tá Go, Rust, Python, Java, Elixir (le Phoenix), .NET, OCaml, Zig, Clojure, agus Scala ann freisin. Is rogha an-leathan é!

Bainistíonn [Mise](https://mise.jdx.dev/) formhór na dtimpeallachtaí seo. Is uirlis é a ligeann duit leaganacha éagsúla de theanga ríomhchlárúcháin a shuiteáil agus a rith ar an meaisín céanna. Tá sé cosúil le rbenv nó rvm do Ruby nó virtualenv do Python, ach oibríonn sé do chuid mhaith timpeallachtaí éagsúla.

Chun Ruby a shuiteáil tú féin, mar shampla, rithfeá `mise use -g ruby`, rud a shuiteálfaidh Ruby agus a shocróidh mar an réamhshocrú domhanda é. Nó, má tá comhad `.ruby-version` ag do thionscadal, is féidir leat `mise i` a rith i bhfréamh an tionscadail sin.

Ní bhainistíonn Mise ach na hamanna rite a shocraíonn tú ó _Install > Development_ nó le `mise use` tú féin; ní shuiteálann Omarchy aon rud tríd leis féin. Nuashonraíonn `omarchy update` iad leis an gcuid eile de Omarchy, agus nuashonraíonn an t-ailias `mup` uirlisí arna mbainistiú ag Mise amháin.

## Uirlisí CLI réamhshuiteáilte

Tagann `uv`, Node.js, agus `playwright-cli` (d'ghníomhairí chun brabhsálaí a thiomáint, ag úsáid Chrome atá suiteáilte) suiteáilte mar phacáistí, agus coinníonn `omarchy update` cothrom le dáta iad leis an gcuid eile den chóras. Tá [Hunk](https://github.com/modem-dev/hunk) agus CLInna GitHub, Basecamp, Cloudflare agus HEY rogha amháin ar shiúl faoi _Install > CLI_, agus [gníomhairí códaithe](32-ai.md) faoi _Install > AI > CLI_.

## Docker

Is ar éigean a theastaíonn aon réamhrá ó [Docker](https://www.docker.com/). Ligeann sé duit coimeádáin iargúlta a rith, agus suiteálann Omarchy gach rud atá de dhíth chun é a rith go maith, lena n-áirítear Docker féin agus [Docker Compose](https://docs.docker.com/compose/).

Ar an líne ordaithe ritheann tú Docker le `sudo`: `sudo docker ps`, `sudo docker compose up`. Iarrann na huirlisí grafacha a labhraíonn le Docker, cosúil leis an [Windows VM](24-windows-vm.md), údarú nuair a theastaíonn sé uathu.

Is é an fáth atá leis sin ná nach bhfuil d'úsáideoir sa ghrúpa `docker` de réir réamhshocraithe. Is root gan phasfhocal an grúpa sin go bunúsach: is féidir le haon rud ann `docker run -v /:/host` a rith agus an meaisín a ghabháil, mar sin bheadh script nó spleáchas mailíseach amháin a ritheann mar tú féin ordú amháin ar shiúl ó root murach sin.

Más mian leat an áisiúlacht Docker a rith gan `sudo` agus má thuigeann tú an comhbhabhtáil, cumasaigh é ó _Setup > Security > Sudoless Docker_ (nó rith `omarchy security sudoless docker`), rud a chuireann leis an ngrúpa `docker` thú tar éis rabhaidh. Ansin oibríonn `docker` díreach agus an t-ailias `d` gan `sudo`.

Is féidir leat na bunachair sonraí coitianta d'fhorbairt áitiúil a shocrú in Docker ag úsáid _Install > Development > Docker DB_ i roghchlár Omarchy.

## GitHub CLI

Is é [GitHub CLI](https://cli.github.com/) ná `gh`, chun oibriú le stórtha, fadhbanna, agus iarratais tarraingthe ón teirminéal. Suiteálann _Setup > Git_ é nuair a roghnaíonn tú síniú isteach i GitHub ann: osclaíonn sé leathanach comharthan nua GitHub le hainm do ríomhaire agus na scóipeanna cearta líonta isteach, mar sin níl le déanamh agat ach an comhartha a ghiniúint agus é a ghreamú ar ais. Nó suiteáil é leis féin ó _Install > CLI > GitHub_. Ansin clónálann `gh repo clone org/repo` stór; rith `gh --help` chun a chuid ordaithe a fhiosrú.

Tá [Lazygit](29-tuis.md#lazygit) réamhshuiteáilte chun oibriú le Git féin.
