# Eines de desenvolupament

## Editors alternatius

Omarchy inclou Plain com a editor per defecte en les instal·lacions noves i [Neovim](https://neovim.io/) preinstal·lat, però si vols alguna cosa una mica més convencional i familiar, pots obrir el menú d'Omarchy (`Super + Space`) i veure les opcions a _Install > Editor_. Hi tenim VSCode, Cursor, Zed, Sublime Text, Helix, Vim i Emacs. Si no hi trobes el que busques, fes una ullada a _Install > Package_ i mira si no hi és en un paquet d'Arch (i, si no hi és, prova _Install > AUR_ per comprovar l'AUR).

L'editor `vi` original també hi és disponible des del primer moment. Executa `vi filename` per editar un fitxer al terminal.

S'ofereix l'adaptació del tema per a `VSCode`, `Cursor`, `VSCodium` i `Helix`.

Pots definir l'editor per defecte de tot el sistema a `Setup > Defaults > Editor`.

## Entorn

Omarchy permet configurar tota una pila d'entorns de desenvolupament des de la secció _Install > Development_ del menú d'Omarchy (`Super + Space`). Hi trobaràs, és clar, _Ruby on Rails_, però també els tres entorns d'execució principals de JavaScript (Node.js, Bun, Deno), així com frameworks populars de PHP com Laravel i Symfony. Ah, i també hi ha Go, Rust, Python, Java, Elixir (amb Phoenix), .NET, OCaml, Zig, Clojure i Scala. És una selecció molt àmplia!

La majoria d'aquests entorns els gestiona [Mise](https://mise.jdx.dev/). És una eina que et permet instal·lar i executar diverses versions d'un llenguatge de programació a la mateixa màquina. És com rbenv o rvm per a Ruby o virtualenv per a Python, però funciona per a un munt d'entorns diferents.

Per instal·lar, posem per cas, Ruby, executaries `mise use -g ruby`, que instal·larà Ruby i el definirà com a valor per defecte global. O bé, si el projecte té un fitxer .ruby-version, pots simplement executar `mise i` a l'arrel d'aquest projecte.

## Eines CLI preinstal·lades

`uv`, Node.js i `playwright-cli` (perquè els agents controlin un navegador mitjançant el Chrome instal·lat) venen instal·lats com a paquets, i `omarchy update` els manté actualitzats amb la resta del sistema. [Hunk](https://github.com/modem-dev/hunk) i les CLI de GitHub, Basecamp, Cloudflare i HEY els tens a una tria de distància a _Install > CLI_, i els [agents de programació](17-ai.md) a _Install > AI > CLI_.

mise només gestiona els entorns d'execució que configureu des d'_Install > Development_; Omarchy no hi instal·la res per si mateix. Executa `omarchy update` per actualitzar-los amb la resta d'Omarchy; l'àlies `mup` actualitza només les eines gestionades per mise. Per afegir una altra eina a la teva pròpia configuració, fes servir `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) pràcticament no necessita presentació. Et permet executar contenidors aïllats, i Omarchy instal·la tot el que cal per fer-lo funcionar bé, incloent-hi Docker mateix i [Docker Compose](https://docs.docker.com/compose/).

Per defecte, el teu usuari *no* pertany al grup `docker`. Aquest grup és, a la pràctica, root sense contrasenya —qualsevol cosa que en formi part pot fer `docker run -v /:/host` i apoderar-se de la màquina—, de manera que un únic script o dependència malintencionats que s'executessin com a tu estarien altrament a una sola ordre de distància de ser root. Així doncs, a la línia d'ordres executes Docker amb `sudo` (`sudo docker ps`, `sudo docker compose up`), i les eines gràfiques que parlen amb el dimoni —la VM de Windows— demanen autorització quan la necessiten. Si vols recuperar la comoditat de fer-lo servir sense grup i entens el compromís, activa-ho des de **Setup > Security > Sudoless Docker** (o executa `omarchy-setup-security-sudoless-docker`), que t'afegeix al grup `docker` després d'un avís; aleshores `docker` a seques i l'àlies `d` tornaran a funcionar sense `sudo`.

Pots configurar les bases de dades habituals per al desenvolupament local a Docker mitjançant _Install > Development > Docker DB_ al menú d'Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) és `gh`, per treballar amb repositoris, incidències i pull requests des del terminal. _Setup > Git_ l'instal·la quan decideixes iniciar sessió a GitHub allà: obre la pàgina de creació de tokens de GitHub amb el nom del teu ordinador i els àmbits adequats ja omplerts, de manera que només has de generar el token i enganxar-lo. O instal·la'l per separat des d'_Install > CLI > GitHub_. Aleshores `gh repo clone org/repo` clona un repositori; executa `gh --help` per explorar-ne les ordres.

[Lazygit](https://github.com/jesseduffield/lazygit) ve preinstal·lat per treballar amb Git pròpiament dit.
