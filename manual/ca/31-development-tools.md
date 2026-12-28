# Eines de desenvolupament

Omarchy està fet per programar. Aquest capítol cobreix els editors, els entorns de llenguatges, Docker i les eines de Git que ja estan instal·lades o que pots triar amb una sola selecció al menú d'Omarchy.

## Editors alternatius

Omarchy inclou [Plain](20-guis.md#plain) com a editor per defecte en les instal·lacions noves i [Neovim](30-neovim.md) preinstal·lat, però si vols alguna cosa una mica més convencional i familiar, obre el menú d'Omarchy (`Super + Space`) i mira les opcions a _Install > Editor_: VSCode, Grok Build (abans Cursor), Zed, Sublime Text, Helix, Vim i Emacs.

Si no hi trobes el que busques, consulta _Install > Package_ per veure si n'hi ha un paquet d'Arch, i si no, prova _Install > AUR_ per consultar l'AUR, el repositori de paquets creats per la comunitat Arch User Repository. Consulta [altres paquets](17-other-packages.md).

L'editor `vi` original també està disponible des del primer moment. Executa `vi filename` per editar un fitxer al terminal.

S'ofereix concordança de tema per a `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Pots definir l'editor per defecte per a tot el sistema a _Setup > Defaults > Editor_.

## Entorn

Omarchy permet configurar tota una colla d'entorns de desenvolupament des de la secció _Install > Development_ del menú d'Omarchy (`Super + Space`). Hi trobaràs, és clar, _Ruby on Rails_, però també els tres principals entorns d'execució per a JavaScript (Node.js, Bun, Deno), així com frameworks populars de PHP com Laravel i Symfony. Ah, i també hi ha Go, Rust, Python, Java, Elixir (amb Phoenix), .NET, OCaml, Zig, Clojure i Scala. És una selecció ben àmplia!

La majoria d'aquests entorns els gestiona [Mise](https://mise.jdx.dev/). És una eina que et permet instal·lar i executar diverses versions d'un llenguatge de programació a la mateixa màquina. És com rbenv o rvm per a Ruby o virtualenv per a Python, però funciona per a un munt d'entorns diferents.

Per instal·lar, posem per cas, Ruby tu mateix, executaries `mise use -g ruby`, que instal·larà Ruby i també el definirà com a valor per defecte global. O, si el teu projecte té un fitxer `.ruby-version`, pots executar simplement `mise i` a l'arrel d'aquest projecte.

Mise només gestiona els entorns d'execució que configures des d'_Install > Development_ o amb `mise use` tu mateix; Omarchy no instal·la res a través seu pel seu compte. `omarchy update` els actualitza amb la resta d'Omarchy, i l'àlies `mup` actualitza només les eines gestionades per Mise.

## Eines CLI preinstal·lades

`uv`, Node.js i `playwright-cli` (perquè els agents puguin controlar un navegador, amb el Chrome instal·lat) vénen instal·lats com a paquets, i `omarchy update` els manté actualitzats amb la resta del sistema. [Hunk](https://github.com/modem-dev/hunk) i les CLI de GitHub, Basecamp, Cloudflare i HEY es poden triar amb una sola selecció a _Install > CLI_, i els [agents de programació](32-ai.md) a _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) gairebé no necessita presentació. Et permet executar contenidors aïllats, i Omarchy instal·la tot el que cal perquè funcioni bé, incloent-hi el mateix Docker i [Docker Compose](https://docs.docker.com/compose/).

A la línia d'ordres executes Docker amb `sudo`: `sudo docker ps`, `sudo docker compose up`. Les eines gràfiques que es comuniquen amb Docker, com la [Windows VM](24-windows-vm.md), demanen autorització quan la necessiten.

Això és perquè, per defecte, el teu usuari *no* forma part del grup `docker`. Aquest grup és, a la pràctica, root sense contrasenya: qualsevol cosa que en formi part pot executar `docker run -v /:/host` i prendre el control de la màquina, de manera que un sol script o dependència maliciosa que s'executés com a tu estaria altrament a una sola ordre de ser root.

Si vols la comoditat d'executar Docker sense `sudo` i entens el compromís que suposa, activa-ho des d'_Setup > Security > Sudoless Docker_ (o executa `omarchy security sudoless docker`), que t'afegeix al grup `docker` després d'un avís. Aleshores `docker` a seques i l'àlies `d` funcionen sense `sudo`.

Pots configurar les bases de dades habituals per al desenvolupament local a Docker amb _Install > Development > Docker DB_ al menú d'Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) és `gh`, per treballar amb repositoris, incidències i pull requests des del terminal. _Setup > Git_ l'instal·la quan tries iniciar sessió a GitHub allà: obre la pàgina de nou token de GitHub amb el nom del teu ordinador i els permisos adequats ja emplenats, així que només has de generar el token i enganxar-lo de tornada. O instal·la-la per separat des d'_Install > CLI > GitHub_. Aleshores `gh repo clone org/repo` clona un repositori; executa `gh --help` per explorar-ne les ordres.

[Lazygit](29-tuis.md#lazygit) ve preinstal·lat per treballar amb el mateix Git.
