# 개발 도구

## 대체 편집기

Omarchy는 새 설치에서 기본 편집기로 Plain을 제공하고 [Neovim](https://neovim.io/)도 미리 설치되어 있지만, 좀 더 대중적이고 익숙한 것을 원한다면 Omarchy Menu(`Super + Space`)를 실행해 _Install > Editor_ 아래의 옵션을 확인하세요. VSCode, Grok Build(구 Cursor), Zed, Sublime Text, Helix, Vim, Emacs가 거기에 나열되어 있습니다. 원하는 것이 없으면 _Install > Package_를 확인해 Arch 패키지에 있는지 살펴보고(없다면 _Install > AUR_에서 AUR를 확인해 보세요).

원래의 `vi` 편집기도 기본으로 사용할 수 있습니다. 터미널에서 `vi filename`을 실행해 파일을 편집하세요.

테마 맞춤은 `VSCode`, `Grok Build`, `VSCodium`, `Helix`에 제공됩니다.

시스템 전체 기본 편집기는 `Setup > Defaults > Editor`에서 설정할 수 있습니다.

## 환경

Omarchy는 Omarchy Menu(`Super + Space`)의 _Install > Development_ 섹션을 통해 온갖 개발 환경을 설정할 수 있게 지원합니다. 당연히 _Ruby on Rails_도 있지만, JavaScript용 주요 런타임 세 가지(Node.js, Bun, Deno)는 물론 Laravel과 Symfony 같은 인기 PHP 프레임워크도 있습니다. 아, Go, Rust, Python, Java, Elixir(Phoenix 포함), .NET, OCaml, Zig, Clojure, Scala도 있습니다. 정말 폭넓은 선택지입니다!

이 환경 대부분은 [Mise](https://mise.jdx.dev/)로 관리됩니다. 같은 컴퓨터에 프로그래밍 언어의 여러 버전을 설치하고 실행할 수 있게 해주는 도구입니다. Ruby용 rbenv나 rvm, Python용 virtualenv 같은 것이지만, 온갖 다양한 환경에서 작동합니다.

예를 들어 Ruby를 설치하려면 `mise use -g ruby`를 실행하면 Ruby가 설치되고 전역 기본값으로 설정됩니다. 또는 프로젝트에 .ruby-version 파일이 있다면, 그 프로젝트의 루트에서 `mise i`만 실행하면 됩니다.

## 미리 설치된 CLI 도구

`uv`, Node.js, `playwright-cli`(에이전트가 설치된 Chrome을 사용해 브라우저를 조작하기 위한 도구)는 패키지로 설치되어 제공되며, `omarchy update`가 시스템의 나머지와 함께 이들을 최신 상태로 유지합니다. [Hunk](https://github.com/modem-dev/hunk)와 GitHub, Basecamp, Cloudflare, HEY CLI는 _Install > CLI_에서 한 번만 선택하면 되고, [코딩 에이전트](17-ai.md)는 _Install > AI > CLI_에 있습니다.

mise는 _Install > Development_에서 설정한 런타임만 관리합니다. Omarchy가 자체적으로 이를 통해 설치하는 것은 없습니다. Omarchy의 나머지와 함께 이들을 업데이트하려면 `omarchy update`를 실행하세요. `mup` 별칭은 mise가 관리하는 도구만 업데이트합니다. 자신의 구성에 다른 도구를 추가하려면 `mise use -g <tool>`을 사용하세요.

## Docker

[Docker](https://www.docker.com/)는 굳이 소개할 필요가 거의 없습니다. 격리된 컨테이너를 실행할 수 있게 해주며, Omarchy는 Docker 자체와 [Docker Compose](https://docs.docker.com/compose/)를 포함해 이를 잘 실행하는 데 필요한 모든 것을 설치합니다.

기본적으로 사용자는 `docker` 그룹에 *속해 있지 않습니다*. 그 그룹은 사실상 비밀번호 없는 root나 마찬가지입니다. 그 그룹에 속한 것은 무엇이든 `docker run -v /:/host`를 실행해 컴퓨터를 장악할 수 있습니다. 따라서 사용자로 실행되는 단 하나의 악성 스크립트나 의존성도 root 권한까지 명령 하나만 남겨두게 됩니다. 그래서 명령줄에서는 `sudo`로 Docker를 실행하고(`sudo docker ps`, `sudo docker compose up`), 데몬과 통신하는 그래픽 도구인 Windows VM은 필요할 때 인증을 요청합니다. 그룹 없는 설정의 편의성을 되찾고 싶고 그 대가를 이해하고 있다면, **Setup > Security > Sudoless Docker**에서 활성화하세요(또는 `omarchy-setup-security-sudoless-docker`를 실행하세요). 경고 후 사용자를 `docker` 그룹에 추가합니다. 그러면 일반 `docker`와 `d` 별칭이 다시 `sudo` 없이 작동합니다.

Omarchy 메뉴의 _Install > Development > Docker DB_를 사용해 로컬 개발용 일반적인 데이터베이스를 Docker에 설정할 수 있습니다.

## GitHub CLI

[GitHub CLI](https://cli.github.com/)는 `gh`로, 터미널에서 저장소, 이슈, pull request를 다룰 수 있습니다. 거기서 GitHub에 로그인하기로 선택하면 _Setup > Git_이 이를 설치합니다. 컴퓨터 이름과 올바른 범위가 채워진 상태로 GitHub의 새 토큰 페이지를 열기 때문에, 토큰을 생성해 다시 붙여넣기만 하면 됩니다. 또는 _Install > CLI > GitHub_에서 단독으로 설치할 수도 있습니다. 그러면 `gh repo clone org/repo`로 저장소를 복제할 수 있습니다. 명령을 살펴보려면 `gh --help`를 실행하세요.

[Lazygit](https://github.com/jesseduffield/lazygit)는 Git 자체를 다루기 위해 미리 설치되어 있습니다.
