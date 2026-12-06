# Eines de desenvolupament

Omarchy està fet per a programar. Aquest capítol cobreix els editors, els entorns de llenguatge, Docker i les eines de Git que o bé ja estan instal·lades o bé són a una sola tria al menú d'Omarchy.

## Editors alternatius

Omarchy inclou [Plain](20-guis.md#plain) com a editor per defecte a les instal·lacions noves i [Neovim](30-neovim.md) preinstal·lat, però si vols alguna cosa una mica més convencional i familiar, obre el menú d'Omarchy (`Super + Space`) i fes una ullada a les opcions d'_Instal·la > Editor_: VSCode, Grok Build (abans Cursor), Zed, Sublime Text, Helix, Vim i Emacs.

Si no trobes el que busques, consulta _Instal·la > Paquet_ per veure si hi ha un paquet d'Arch per a això i, si no, prova _Instal·la > AUR_ per consultar l'AUR, l'Arch User Repository de paquets fets per la comunitat. Mira [altres paquets](17-other-packages.md).

L'editor `vi` original també està disponible de sèrie. Executa `vi filename` per editar un fitxer al terminal.

S'ofereix la concordança de tema per a `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Pots definir l'editor per defecte de tot el sistema a _Configuració > Valors per defecte > Editor_.

## Entorn

Omarchy permet configurar un munt d'entorns de desenvolupament a través de la secció _Instal·la > Desenvolupament_ del menú d'Omarchy (`Super + Space`). És clar que hi trobaràs _Ruby on Rails_, però també els tres entorns d'execució principals per a JavaScript (Node.js, Bun, Deno), així com frameworks populars de PHP com Laravel i Symfony. Ah, i també hi ha Go, Rust, Python, Java, Elixir (amb Phoenix), .NET, OCaml, Zig, Clojure i Scala. És una selecció molt àmplia!

La majoria d'aquests entorns els gestiona [Mise](https://mise.jdx.dev/). És una eina que et permet instal·lar i executar diverses versions d'un llenguatge de programació a la mateixa màquina. És com rbenv o rvm per a Ruby o virtualenv per a Python, però funciona per a un munt d'entorns diferents.

Per instal·lar, posem per cas, Ruby tu mateix, executaries `mise use -g ruby`, que tant instal·larà Ruby com el definirà com a valor global per defecte. O, si el teu projecte té un fitxer `.ruby-version`, pots simplement executar `mise i` a l'arrel d'aquest projecte.

Mise només gestiona els entorns d'execució que configures des d'_Instal·la > Desenvolupament_ o amb `mise use` tu mateix; Omarchy no instal·la res a través d'ell pel seu compte. `omarchy update` els actualitza amb la resta d'Omarchy, i l'àlies `mup` actualitza només les eines gestionades per Mise.

## Eines CLI preinstal·lades

`uv`, Node.js i `playwright-cli` (perquè els agents puguin controlar un navegador, amb el Chrome instal·lat) vénen instal·lats com a paquets, i `omarchy update` els manté actualitzats amb la resta del sistema. [Hunk](https://github.com/modem-dev/hunk) i les CLI de GitHub, Basecamp, Cloudflare i HEY són a una sola tria a _Instal·la > CLI_, i els [agents de programació](32-ai.md) a _Instal·la > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) gairebé no necessita presentació. Et permet executar contenidors aïllats, i Omarchy instal·la tot el que cal perquè funcioni bé, incloent-hi el mateix Docker i [Docker Compose](https://docs.docker.com/compose/).

A la línia d'ordres executes Docker amb `sudo`: `sudo docker ps`, `sudo docker compose up`. Les eines gràfiques que es comuniquen amb Docker, com la [VM de Windows](24-windows-vm.md), demanen autorització quan la necessiten.

Això és perquè, per defecte, el teu usuari *no* és al grup `docker`. Aquest grup és, a la pràctica, root sense contrasenya: qualsevol que hi sigui pot fer `docker run -v /:/host` i apoderar-se de la màquina, de manera que un sol script o dependència malintencionada que s'executés com a tu estaria, altrament, a una sola ordre de ser root.

Si vols la comoditat d'executar Docker sense `sudo` i entens la contrapartida, activa-ho des de _Configuració > Seguretat > Sudoless Docker_ (o executa `omarchy setup security sudoless docker`), que t'afegeix al grup `docker` després d'un avís. Llavors el `docker` normal i l'àlies `d` funcionen sense `sudo`.

Pots configurar les bases de dades habituals per al desenvolupament local a Docker amb _Instal·la > Desenvolupament > Docker DB_ al menú d'Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) és `gh`, per treballar amb repositoris, incidències i pull requests des del terminal. _Configuració > Git_ l'instal·la quan tries iniciar sessió a GitHub allà: obre la pàgina de nou token de GitHub amb el nom del teu ordinador i els àmbits adequats ja emplenats, de manera que només has de generar el token i enganxar-lo. O instal·la'l pel seu compte des d'_Instal·la > CLI > GitHub_. Llavors `gh repo clone org/repo` clona un repositori; executa `gh --help` per explorar-ne les ordres.

[Lazygit](29-tuis.md#lazygit) ve preinstal·lat per treballar amb Git mateix.
