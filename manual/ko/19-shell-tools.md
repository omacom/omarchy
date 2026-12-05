# 셸 도구

표준 Linux 도구 외에도 Omarchy에는 향상된 셸 도구도 다수 함께 제공된다. 핵심 도구들은 다음과 같다.

## fzf

[fzf](https://junegunn.github.io/fzf/)는 `ff` 별칭을 통해 파일을 퍼지 검색할 수 있게 해준다. 아무 디렉터리로 이동해 `ff`를 입력하면, 오른쪽에 좁혀나가는 파일들의 미리보기를 보면서 해당 트리 안에 있는 어떤 파일이든 퍼지 검색으로 찾아갈 수 있다.

`Ctrl + R`을 사용하면 fzf로 명령 기록을 퍼지 검색할 수 있다.

Neovim에는 `Space Space`에 같은 종류의 퍼지 파일 찾기가 내장되어 있다.

전체 매뉴얼은 `man fzf`로 확인할 수 있다.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide)는 cd를 대체한다. 방문했던 디렉터리를 기억하므로, 다음에 더 쉽게 이동할 수 있다. 예를 들어 `cd ~/.config/omarchy`를 한 번 실행했다고 하자. 다음에는 그냥 `cd omarchy`(또는 `cd oma`만으로도) 하면 Zoxide가 바로 그곳으로 데려다준다.

전체 매뉴얼은 `man zoxide`로 확인할 수 있다.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep)는 `rg <pattern> <path>`를 사용해 파일 내용을 검색한다. 예를 들어 `rg Controller app/`라고 하면 app 디렉터리에서 `Controller`가 언급된 모든 곳을 찾는다.

이 도구는 Neovim에서 `Space S G`를 입력할 때도 사용된다.

전체 매뉴얼은 `man rg`로 확인할 수 있다.

## eza

[eza](https://eza.rocks/)는 ls를 대체한다. 더 많은 정보와 색상, 아이콘으로 디렉터리 목록을 보여준다. 기본적으로 eza는 ls로 별칭이 지정되어 있다. `lt`를 사용하면 두 단계 깊이의 중첩 목록을 볼 수 있다. `lsa`는 숨겨진 파일을 포함한 목록을 보여준다. 그리고 `lta`는 숨겨진 파일을 포함한 중첩 목록이다.

전체 매뉴얼은 `man eza`로 확인할 수 있다.

## fd

[fd](https://github.com/sharkdp/fd)는 `find`를 더 쉽게 사용할 수 있게 대체하는 도구이다. `fd person.rb`를 사용하면 현재 트리 안에서 `person.rb`라는 파일을 찾는다. `fd person.rb /`는 전체 파일 시스템을 검색한다. `fd person.rb / -H`는 숨겨진 디렉터리를 포함해 전체 파일 시스템을 검색한다.

전체 매뉴얼은 `man fd`로 확인할 수 있다.

## bat

[bat](https://github.com/sharkdp/bat)는 구문 강조, 줄 번호, 페이징을 갖춘 `cat`이다. `bat somefile.rb`를 실행하면 왜 다시 돌아가기 어려운지 알게 될 것이다. 조용히 다른 곳에서도 일하고 있다: man 페이지에 색상을 입히는 것이고, `ff`에서 미리보기를 렌더링하는 것이다.

전체 매뉴얼은 `man bat`로 확인할 수 있다.

## tldr

[tldr](https://tldr.sh/)는 예제 하나를 보여주기 전에 세 화면 분량의 역사부터 늘어놓는 man 페이지에 대한 해독제이다. `tldr tar`를 입력하면 실제로 원했던 몇 가지 호출법만 보여준다.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp)는 YouTube와 수백 개의 다른 사이트에서 비디오를 다운로드한다. `yt-dlp <url>`는 현재 디렉터리에 이용 가능한 최상의 품질을 가져온다.

전체 매뉴얼은 `man yt-dlp`로 확인할 수 있다.

## try

[try](https://github.com/tobi/try)는 날짜 스탬프가 찍힌 디렉터리로 프로그래밍 실험을 쉽게 관리할 수 있게 해준다. 모든 실험은 `~/Work/tries`에 위치하며 `try`를 통해 접근할 수 있다.

Omarchy는 프로젝트의 `bin/` 디렉터리를 자동으로 `PATH`에 추가하지 않는다. 신뢰할 수 있는 프로젝트 로컬 도구는 `bin/rails`나 `./bin/dev`처럼 명시적인 상대 경로로 실행하라.
