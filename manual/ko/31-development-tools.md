# 개발 도구

Omarchy는 프로그래밍을 위해 만들어졌다. 이 장에서는 이미 설치되어 있거나 Omarchy 메뉴에서 한 번만 선택하면 설치할 수 있는 편집기, 언어 환경, Docker, Git 도구를 다룬다.

## 대체 편집기

Omarchy는 새 설치에서 기본 편집기로 [Plain](20-guis.md#plain)을 제공하고 [Neovim](30-neovim.md)이 사전 설치되어 함께 제공되지만, 좀 더 주류적이고 익숙한 것을 원한다면 Omarchy 메뉴(`Super + Space`)를 열고 _Install > Editor_ 아래의 옵션을 살펴보자: VSCode, Grok Build(구 Cursor), Zed, Sublime Text, Helix, Vim, Emacs가 있다.

찾는 것이 없으면 _Install > Package_에서 해당 Arch 패키지가 있는지 확인하고, 없으면 _Install > AUR_에서 커뮤니티가 만든 패키지 저장소인 AUR, 즉 Arch User Repository를 확인해 보자. [기타 패키지](17-other-packages.md)를 참조하자.

원조 `vi` 편집기도 기본으로 사용할 수 있다. 터미널에서 파일을 편집하려면 `vi filename`을 실행하자.

`VSCode`, `Grok Build`, `VSCodium`, `Helix`에는 테마 매칭이 제공된다.

시스템 전체 기본 편집기는 _Setup > Defaults > Editor_에서 설정할 수 있다.

## 환경

Omarchy는 Omarchy 메뉴(`Super + Space`)의 _Install > Development_ 섹션을 통해 온갖 개발 환경을 설정할 수 있게 지원한다. 물론 _Ruby on Rails_가 있지만, JavaScript의 주요 런타임 3종(Node.js, Bun, Deno)은 물론 Laravel과 Symfony 같은 인기 PHP 프레임워크도 있다. 아, 그리고 Go, Rust, Python, Java, Elixir(Phoenix 포함), .NET, OCaml, Zig, Clojure, Scala도 있다. 정말 폭넓은 선택지다!

이러한 환경 대부분은 [Mise](https://mise.jdx.dev/)로 관리된다. 하나의 머신에 프로그래밍 언어의 여러 버전을 설치하고 실행할 수 있게 해주는 도구다. Ruby용 rbenv나 rvm, Python용 virtualenv와 같지만, 다양한 환경에서 작동한다.

예를 들어 Ruby를 직접 설치하려면 `mise use -g ruby`를 실행하면 되는데, 그러면 Ruby가 설치되고 전역 기본값으로 설정된다. 또는 프로젝트에 `.ruby-version` 파일이 있으면 해당 프로젝트의 루트에서 `mise i`만 실행하면 된다.

Mise는 _Install > Development_에서 설정하거나 직접 `mise use`로 설정한 런타임만 관리한다; Omarchy가 자체적으로 이를 통해 설치하는 것은 없다. `omarchy update`는 Omarchy의 나머지 부분과 함께 그것들을 업데이트하고, `mup` 별칭은 Mise로 관리되는 도구만 업데이트한다.

## 사전 설치된 CLI 도구

`uv`, Node.js, `playwright-cli`(에이전트가 설치된 Chrome을 사용해 브라우저를 조작하기 위한 도구)는 패키지로 설치되어 제공되며, `omarchy update`가 시스템의 나머지 부분과 함께 최신 상태로 유지한다. [Hunk](https://github.com/modem-dev/hunk)와 GitHub, Basecamp, Cloudflare, HEY CLI는 _Install > CLI_에서 한 번만 선택하면 설치할 수 있고, [코딩 에이전트](32-ai.md)는 _Install > AI > CLI_에서 설치할 수 있다.

## Docker

[Docker](https://www.docker.com/)는 굳이 소개가 필요 없을 것이다. 격리된 컨테이너를 실행할 수 있게 해주며, Omarchy는 Docker 자체와 [Docker Compose](https://docs.docker.com/compose/)를 포함해 Docker를 잘 실행하는 데 필요한 모든 것을 설치한다.

명령줄에서는 `sudo`와 함께 Docker를 실행한다: `sudo docker ps`, `sudo docker compose up`. [Windows VM](24-windows-vm.md)처럼 Docker와 통신하는 그래픽 도구는 필요할 때 권한 부여를 요청한다.

이는 기본적으로 사용자의 계정이 `docker` 그룹에 *속해 있지* 않기 때문이다. 그 그룹은 사실상 비밀번호 없는 root다: 그 그룹에 속한 것은 무엇이든 `docker run -v /:/host`를 실행해 머신을 장악할 수 있으므로, 사용자로 실행되는 악성 스크립트나 의존성 하나가 그렇지 않았다면 root까지 단 한 번의 명령이면 도달할 수 있게 된다.

`sudo` 없이 Docker를 실행하는 편리함을 원하고 그 대가를 이해하고 있다면 _Setup > Security > Sudoless Docker_에서 활성화하거나(`omarchy setup security sudoless docker`를 실행해도 된다), 경고 후 `docker` 그룹에 사용자를 추가한다. 그러면 일반 `docker`와 `d` 별칭이 `sudo` 없이 작동한다.

Omarchy 메뉴의 _Install > Development > Docker DB_를 사용해 로컬 개발용 일반적인 데이터베이스를 Docker에 설정할 수 있다.

## GitHub CLI

[GitHub CLI](https://cli.github.com/)는 터미널에서 저장소, 이슈, 풀 리퀘스트를 다루기 위한 `gh`다. _Setup > Git_에서 GitHub에 로그인하기로 선택하면 설치되며, 컴퓨터 이름과 적절한 스코프가 채워진 상태로 GitHub의 새 토큰 페이지를 열어주므로 토큰을 생성해 다시 붙여넣기만 하면 된다. 또는 _Install > CLI > GitHub_에서 단독으로 설치할 수도 있다. 그러면 `gh repo clone org/repo`로 저장소를 클론할 수 있다; 명령을 탐색하려면 `gh --help`를 실행하자.

Git 자체를 다루기 위한 [Lazygit](29-tuis.md#lazygit)은 사전 설치되어 있다.
