# 셸 도구

표준 Linux 도구 외에도, Omarchy에는 터미널에서 입력하는 명령줄인 셸을 위한 향상된 도구가 잔뜩 포함되어 있습니다. 핵심 도구는 다음과 같습니다.

| 도구 | 기능 |
| --- | --- |
| `ff` (fzf) | 파일을 퍼지 검색 |
| `cd` (Zoxide) | 이전에 방문한 디렉터리로 이동 |
| `rg` (ripgrep) | 파일 내용 검색 |
| `ls` (eza) | 디렉터리 목록 표시 |
| `fd` | 이름으로 파일 찾기 |
| `bat` | 구문 강조와 함께 파일 표시 |
| `tldr` | 모든 명령어에 대한 짧은 예시 |
| `yt-dlp` | 동영상 다운로드 |
| `try` | 프로그래밍 실험을 체계적으로 정리 |

## fzf

[fzf](https://junegunn.github.io/fzf/)는 `ff` 별칭을 통해 파일을 퍼지 검색할 수 있게 해줍니다. 아무 디렉터리로 이동해 `ff`를 입력하면, 오른쪽에서 좁혀 가고 있는 파일의 미리보기를 보면서 그 트리 안에 있는 어떤 파일에도 퍼지 검색으로 찾아갈 수 있습니다.

`Ctrl + R`을 사용하면 fzf로 명령어 기록을 퍼지 검색할 수 있습니다.

Neovim에도 `Space Space`에 같은 종류의 퍼지 파일 찾기가 내장되어 있습니다.

전체 매뉴얼은 `man fzf`로 확인할 수 있습니다.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide)는 cd를 대체합니다. 이전에 방문한 디렉터리를 기억하므로, 다음번에는 더 쉽게 이동할 수 있습니다. `cd ~/.config/omarchy`를 한 번 했다고 해 봅시다. 다음번에는 그냥 `cd omarchy`(심지어 그냥 `cd oma`)만 해도 Zoxide가 곧바로 그곳으로 데려다줍니다.

전체 매뉴얼은 `man zoxide`로 확인할 수 있습니다.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep)은 `rg <pattern> <path>`를 사용해 파일 내용을 검색합니다. 예를 들어 `rg Controller app/`를 입력하면 app 디렉터리에서 `Controller`가 언급된 모든 곳을 찾습니다.

이 도구는 Neovim에서 `Space S G`를 입력할 때도 사용됩니다.

전체 매뉴얼은 `man rg`로 확인할 수 있습니다.

## eza

[eza](https://eza.rocks/)는 ls를 대체합니다. 더 많은 정보와 색상, 아이콘이 있는 디렉터리 목록을 보여줍니다. 기본적으로 eza는 ls로 별칭이 지정되어 있습니다. `lt`를 사용하면 두 단계 깊이까지 중첩된 목록을 볼 수 있습니다. `lsa`는 숨겨진 파일을 포함한 목록을 보여줍니다. 그리고 `lta`는 숨겨진 파일을 포함한 중첩 목록을 보여줍니다.

전체 매뉴얼은 `man eza`로 확인할 수 있습니다.

## fd

[fd](https://github.com/sharkdp/fd)는 `find`를 더 쉽게 사용할 수 있게 대체한 도구입니다. `fd person.rb`를 사용하면 현재 트리 안에서 `person.rb`라는 파일을 찾습니다. `fd person.rb /`는 전체 파일 시스템을 검색합니다. `fd person.rb / -H`는 숨겨진 디렉터리를 포함해 전체 파일 시스템을 검색합니다.

전체 매뉴얼은 `man fd`로 확인할 수 있습니다.

## bat

[bat](https://github.com/sharkdp/bat)는 구문 강조, 줄 번호, 페이징 기능을 갖춘 `cat`입니다. `bat somefile.rb`를 실행해 보면 왜 다시 돌아가기 힘든지 알게 될 것입니다. 다른 곳에서도 조용히 일을 하고 있습니다. man 페이지(`man`으로 여는 매뉴얼)에 색을 입히는 것도, `ff`에서 미리보기를 렌더링하는 것도 바로 이 도구입니다.

전체 매뉴얼은 `man bat`로 확인할 수 있습니다.

## tldr

[tldr](https://tldr.sh/)는 예시를 단 하나 보여주기 전에 세 화면 분량의 역사부터 늘어놓는 man 페이지에 대한 해독제입니다. `tldr tar`를 입력하면 실제로 원했던 몇 가지 호출 방법만 볼 수 있습니다.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp)는 YouTube와 수백 개의 다른 사이트에서 동영상을 다운로드합니다. `yt-dlp <url>`는 현재 디렉터리에 사용 가능한 최상의 품질로 가져옵니다.

전체 매뉴얼은 `man yt-dlp`로 확인할 수 있습니다.

## try

[try](https://github.com/tobi/try)는 날짜가 찍힌 디렉터리로 프로그래밍 실험을 쉽게 관리할 수 있게 해줍니다. 모든 실험은 `~/Work/tries`에 있으며, `try`를 통해 액세스할 수 있습니다.

## 프로젝트 bin 디렉터리

Omarchy는 프로젝트의 `bin/` 디렉터리를 `PATH`에 자동으로 추가하지 않습니다. 신뢰할 수 있는 프로젝트 로컬 도구는 `bin/rails`나 `./bin/dev`처럼 명시적인 상대 경로로 실행하십시오.
