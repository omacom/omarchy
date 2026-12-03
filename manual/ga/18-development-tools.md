# Uirlisí Forbartha

## Eagarthóirí Malartacha

Tagann Omarchy le Plain mar an t-eagarthóir réamhshocraithe ar shuiteálacha nua agus [Neovim](https://neovim.io/) réamhshuiteáilte, ach más mian leat rud éigin beagán níos príomhshrutha agus níos coitianta, is féidir leat Roghchlár Omarchy (`Super + Space`) a rith agus na roghanna faoi _Install > Editor_ a fheiceáil. Tá VSCode, Grok Build (Cursor roimhe seo), Zed, Sublime Text, Helix, Vim, agus Emacs liostaithe againn ansin. Mura bhfaighidh tú an rud atá á lorg agat, féach ar _Install > Package_, agus féach an bhfuil sé i bpacáiste Arch (agus mura bhfuil, bain triail as _Install > AUR_ chun an AUR a sheiceáil).

Tá an t-eagarthóir bunaidh `vi` ar fáil díreach as an mbosca freisin. Rith `vi filename` chun comhad a chur in eagar sa teirminéal.

Cuirtear meaitseáil téama ar fáil do `VSCode`, `Grok Build`, `VSCodium`, agus `Helix`.

Is féidir leat an t-eagarthóir réamhshocraithe ar fud an chórais a shocrú faoi `Setup > Defaults > Editor`.

## Timpeallacht

Tacaíonn Omarchy le réimse iomlán timpeallachtaí forbartha a shocrú tríd an gcuid _Install > Development_ de Roghchlár Omarchy (`Super + Space`). Gheobhaidh tú _Ruby on Rails_ ann ar ndóigh, ach freisin na trí phríomh-am rite do JavaScript (Node.js, Bun, Deno), chomh maith le creataí PHP a bhfuil tóir orthu mar Laravel agus Symfony. Ó, agus tá Go, Rust, Python, Java, Elixir (le Phoenix), .NET, OCaml, Zig, Clojure, agus Scala ann freisin. Rogha an-leathan atá ann!

Déanann [Mise](https://mise.jdx.dev/) an chuid is mó de na timpeallachtaí seo a bhainistiú. Uirlis atá ann a ligeann duit leaganacha éagsúla de theanga ríomhchlárúcháin a shuiteáil agus a rith ar an meaisín céanna. Tá sé cosúil le rbenv nó rvm do Ruby nó virtualenv do Python, ach oibríonn sé do chuid mhór timpeallachtaí éagsúla.

Chun Ruby a shuiteáil, mar shampla, rithfeá `mise use -g ruby`, rud a shuiteálfaidh Ruby agus a shocróidh é mar an réamhshocrú domhanda araon. Nó, má tá comhad .ruby-version ag do thionscadal, is féidir leat `mise i` a rith i bhfréamh an tionscadail sin.

## Uirlisí CLI réamhshuiteáilte

Tagann `uv`, Node.js, agus `playwright-cli` (do ghníomhairí chun brabhsálaí a thiomáint, ag úsáid an Chrome atá suiteáilte) suiteáilte mar phacáistí, agus coinníonn `omarchy update` suas chun dáta iad in éineacht leis an gcuid eile den chóras. Tá [Hunk](https://github.com/modem-dev/hunk) agus CLIanna GitHub, Basecamp, Cloudflare agus HEY rogha amháin ar shiúl faoi _Install > CLI_, agus [gníomhairí códaithe](17-ai.md) faoi _Install > AI > CLI_.

Ní bhainistíonn mise ach na hamanna rite a shocraíonn tú ó _Install > Development_; ní shuiteálann Omarchy aon rud tríd leis féin. Rith `omarchy update` chun iad a nuashonrú in éineacht leis an gcuid eile de Omarchy; ní nuashonraíonn an t-ailias `mup` ach uirlisí atá á mbainistiú ag mise. Chun uirlis eile a chur le do chumraíocht féin, úsáid `mise use -g <tool>`.

## Docker

Is ar éigean a theastaíonn aon réamhrá faoi [Docker](https://www.docker.com/). Ligeann sé duit coimeádáin iargúlta a rith, agus suiteálann Omarchy gach rud is gá chun é a rith go maith, lena n-áirítear Docker féin agus [Docker Compose](https://docs.docker.com/compose/).

De réir réamhshocraithe, *níl* d'úsáideoir sa ghrúpa `docker`. Is é atá sa ghrúpa sin, go bunúsach, ná root gan pasfhocal — is féidir le haon rud atá ann `docker run -v /:/host` a rith agus an meaisín a ghabháil — agus mar sin bheadh script nó spleáchas mailíseach amháin a ritheann mar tusa ordú amháin ó root murach sin. Mar sin, ar an líne ordaithe ritheann tú Docker le `sudo` (`sudo docker ps`, `sudo docker compose up`), agus iarrann na huirlisí grafacha a labhraíonn leis an deamhan — an Windows VM — údarú nuair is gá dóibh é. Más mian leat áisiúlacht an tsocraithe gan ghrúpa ar ais agus má thuigeann tú an chomhbhabhtáil, cumasaigh é ó **Setup > Security > Sudoless Docker** (nó rith `omarchy-setup-security-sudoless-docker`), rud a chuirfidh leis an ngrúpa `docker` thú tar éis rabhaidh; ansin oibreoidh `docker` lom agus an t-ailias `d` gan `sudo` arís.

Is féidir leat na bunachair shonraí choitianta le haghaidh forbartha logánta i Docker a shocrú ag baint úsáide as _Install > Development > Docker DB_ i roghchlár Omarchy.

## GitHub CLI

Is é [GitHub CLI](https://cli.github.com/) ná `gh`, chun oibriú le stórtha, le saincheisteanna, agus le hiarratais tarraingthe ón teirminéal. Suiteálann _Setup > Git_ é nuair a roghnaíonn tú síniú isteach ar GitHub ansin: osclaíonn sé leathanach comhartha nua GitHub le hainm do ríomhaire agus na scóipeanna cearta líonta isteach, mar sin ní gá duit ach an comhartha a ghiniúint agus é a ghreamú ar ais. Nó suiteáil leis féin é ó _Install > CLI > GitHub_. Ansin déanann `gh repo clone org/repo` stór a chlónáil; rith `gh --help` chun a chuid orduithe a fhiosrú.

Tá [Lazygit](https://github.com/jesseduffield/lazygit) réamhshuiteáilte chun oibriú le Git féin.
