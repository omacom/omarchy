# Uirlisí Forbartha

## Eagarthóirí Malartacha

Tagann Omarchy le Plain mar an t-eagarthóir réamhshocraithe ar shuiteálacha nua agus le [Neovim](https://neovim.io/) réamhshuiteáilte, ach más mian leat rud éigin beagán níos príomhshrutha agus níos eolaí, is féidir leat Roghchlár Omarchy (`Super + Space`) a rith agus na roghanna faoi _Install > Editor_ a fheiceáil. Tá VSCode, Cursor, Zed, Sublime Text, Helix, Vim, agus Emacs liostaithe againn ansin. Mura bhfaighidh tú an rud atá á lorg agat, féach ar _Install > Package_, agus féach an bhfuil sé i bpacáiste Arch (agus mura bhfuil, bain triail as _Install > AUR_ chun an AUR a sheiceáil).

Tá an bun-eagarthóir `vi` ar fáil freisin díreach as an mbosca. Rith `vi filename` chun comhad a chur in eagar sa teirminéal.

Cuirtear meaitseáil téama ar fáil do `VSCode`, `Cursor`, `VSCodium`, agus `Helix`.

Is féidir leat an t-eagarthóir réamhshocraithe ar fud an chórais a shocrú faoi `Setup > Defaults > Editor`.

## Timpeallacht

Tacaíonn Omarchy le raon iomlán timpeallachtaí forbartha a chur ar bun tríd an gcuid _Install > Development_ de Roghchlár Omarchy (`Super + Space`). Gheobhaidh tú _Ruby on Rails_ ann ar ndóigh, ach na trí phríomh-rithime ar fad do JavaScript freisin (Node.js, Bun, Deno), chomh maith le creataí PHP a bhfuil an-tóir orthu ar nós Laravel agus Symfony. Ó, agus tá Go, Rust, Python, Java, Elixir (le Phoenix), .NET, OCaml, Zig, Clojure, agus Scala ann freisin. Is rogha an-leathan í!

Déanann [Mise](https://mise.jdx.dev/) formhór na dtimpeallachtaí seo a bhainistiú. Is uirlis í a ligeann duit leaganacha éagsúla de theanga ríomhchlárúcháin a shuiteáil agus a rith ar an meaisín céanna. Tá sí cosúil le rbenv nó rvm do Ruby nó virtualenv do Python, ach oibríonn sí do chuid mhaith timpeallachtaí éagsúla.

Chun, abair, Ruby a shuiteáil, rithfeá `mise use -g ruby`, lena ndéanfar Ruby a shuiteáil agus a shocrú mar an réamhshocrú domhanda araon. Nó, má tá comhad .ruby-version ag do thionscadal, is féidir leat `mise i` a rith i bhfréamh an tionscadail sin.

## Uirlisí CLI réamhshuiteáilte

Tagann `uv`, Node.js, agus `playwright-cli` (do ghníomhairí chun brabhsálaí a thiomáint, ag úsáid an Chrome suiteáilte) suiteáilte mar phacáistí, agus coinníonn `omarchy update` cothrom le dáta iad leis an gcuid eile den chóras. Tá [Hunk](https://github.com/modem-dev/hunk) agus CLIanna GitHub, Basecamp, Cloudflare agus HEY ar fáil le rogha amháin faoi _Install > CLI_, agus [gníomhairí códúcháin](17-ai.md) faoi _Install > AI > CLI_.

Ní bhainistíonn mise ach na rithimeanna a chuireann tú ar bun ó _Install > Development_; ní shuiteálann Omarchy aon rud tríd leis féin. Rith `omarchy update` chun iad a nuashonrú leis an gcuid eile de Omarchy; ní nuashonraíonn an t-ailias `mup` ach uirlisí atá á mbainistiú ag mise. Chun uirlis eile a chur le do chumraíocht féin, úsáid `mise use -g <tool>`.

## Docker

Is ar éigean a theastaíonn aon réamhrá do [Docker](https://www.docker.com/). Ligeann sé duit coimeádáin leithlisithe a rith, agus suiteálann Omarchy gach rud is gá chun é a rith go maith, lena n-áirítear Docker féin agus [Docker Compose](https://docs.docker.com/compose/).

De réir réamhshocraithe, *níl* d'úsáideoir sa ghrúpa `docker`. Is root gan phasfhocal an grúpa sin go bunúsach — is féidir le haon rud ann `docker run -v /:/host` a rith agus smacht a ghlacadh ar an meaisín — mar sin bheadh script nó spleáchas mailíseach amháin a ritheann mar tusa ar shiúl ordú amháin ó root murach sin. Mar sin ar líne na n-orduithe ritheann tú Docker le `sudo` (`sudo docker ps`, `sudo docker compose up`), agus iarrann na huirlisí grafacha a labhraíonn leis an deamhan — an Windows VM — údarú nuair a bhíonn sé de dhíth orthu. Más mian leat áisiúlacht na socraithe gan grúpa ar ais agus go dtuigeann tú an comhbhabhtáil, cumasaigh é ó **Setup > Security > Sudoless Docker** (nó rith `omarchy-setup-security-sudoless-docker`), a chuireann leis an ngrúpa `docker` thú tar éis rabhaidh; ansin oibríonn `docker` lom agus an t-ailias `d` gan `sudo` arís.

Is féidir leat na bunachair shonraí choitianta le haghaidh forbartha áitiúla a chur ar bun i Docker ag úsáid _Install > Development > Docker DB_ i roghchlár Omarchy.

## GitHub CLI

Is é [GitHub CLI](https://cli.github.com/) ná `gh`, chun oibriú le stórtha, saincheisteanna, agus iarratais tarraingthe ón teirminéal. Suiteálann _Setup > Git_ é nuair a roghnaíonn tú síniú isteach ar GitHub ansin: osclaíonn sé leathanach tóicin nua GitHub le hainm do ríomhaire agus na scóipeanna cearta líonta isteach, mar sin ní gá duit ach an tócan a ghiniúint agus é a ghreamú ar ais. Nó suiteáil i d'aonar é ó _Install > CLI > GitHub_. Ansin clónálann `gh repo clone org/repo` stór; rith `gh --help` chun a chuid orduithe a fhiosrú.

Tá [Lazygit](https://github.com/jesseduffield/lazygit) réamhshuiteáilte chun oibriú le Git féin.
