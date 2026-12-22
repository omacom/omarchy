# Neovim

[Neovim](https://neovim.io/)은 터미널에서 실행되는 키보드 중심의 텍스트 편집기입니다. 신규 설치 시 기본 편집기는 아니지만(그것은 [Plain](20-guis.md#plain)입니다), `omarchy-nvim` 패키지를 통해 완성된 설정과 함께 설치되며, 별도의 설정 없이 바로 사용할 수 있는 최상의 모습을 보여주도록 정성껏 다듬어져 있습니다. 설정 파일을 단 한 줄도 직접 작성할 필요가 없습니다! Neovim 플러그인과 설정을 모아 둔 배포판인 [LazyVim](https://www.lazyvim.org/)을 기반으로 합니다. 정말 훌륭합니다.

Neovim은 1976년에 Bill Joy가 만든 [vi 편집기](<https://en.wikipedia.org/wiki/Vi_(text_editor)>)의 현대적인 구현입니다. 삽입 모드와 명령 모드가 분리된 모달 편집기이며, 믿을 수 없을 만큼 방대한 키 명령 세트 중 일부만 익혀도 일종의 초능력처럼 느껴집니다. 하지만 그만큼 배우는 과정도 만만치 않습니다!

## Neovim 시작하기

일반적으로 Neovim은 터미널에서 작업하려는 디렉터리로 이동한 뒤 `n`을 입력해 실행하는 것이 가장 쉽습니다. `n`은 `nvim`의 별칭으로, 기본적으로 현재 디렉터리를 엽니다. `n myfile.txt`처럼 입력하면 단일 파일을 열 수 있습니다.

`Super + Shift + N`은 기본 편집기를 실행하는데, 신규 설치 시 Plain입니다. 대신 Neovim이 실행되게 하려면 _설정 > 기본값 > 편집기_에서 Neovim을 선택하세요.

## vim 배우기

vim 스타일 편집이 완전히 처음이라면, YouTube에서 [ThePrimeagen의 Vim As Your Editor 시리즈](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R)를 확인해 보시길 추천합니다. 기본기를 배울 수 있을 것입니다. 다만 더 익숙한 주류 편집기와 달리, vim의 기본 숙련도를 갖추는 데는 시간이 더 걸린다는 점은 알아 두세요. 하지만 일단 익히면, 그만큼 보상은 더 큽니다.

기본적인 vim 언어를 배우고 싶다면, 제가 쓴 [세 부분으로 이루어진 구문](https://world.hey.com/dhh/wonderful-vi-a1d034d3)에 관한 글과 멋진 콤보 기술을 구사하는 방법을 참고하세요!

Neovim은 기본적으로 무한히 설정할 수 있습니다. 정말 제대로 파고들고 싶다면, 나만의 Neovim 설정을 처음부터 직접 만들 수도 있습니다. [Typecraft의 Neovim을 처음부터 설정하는 훌륭한 강좌](https://www.youtube.com/watch?v=zHTeCSVAFNY)가 있습니다. 그리고 [ThePrimeagen의 강좌](https://www.youtube.com/watch?v=w7i4amO_zaE)도 있습니다.

## LazyVim 기본기

이 짧은 소개에서 vim을 가르쳐 드리지는 않겠지만, LazyVim의 기본기 몇 가지와 이동하는 방법은 보여드릴 수 있습니다.

먼저, Neovim에는 리더 키라는 개념이 있습니다. 기본적으로 모든 명령으로 통하는 관문입니다. LazyVim에서는 이를 `Space`로 설정했습니다. 그러니 그 키를 누르고 1초만 기다리면, 여러 옵션이 그 자리에서 설명과 함께 표시되는 것을 볼 수 있습니다.

다음은 제가 항상 사용하는 기본 명령 몇 가지입니다:

- `Space Space` - 현재 디렉터리에서 모든 파일을 퍼지 검색으로 찾습니다.
- `Space S G` - 미리보기와 함께 grep을 사용해 모든 파일을 검색합니다.
- `Space E` - 파일 트리를 켜고 끕니다.
- `Ctrl + W W` - 파일 트리와 편집기 사이를 오갑니다.
- `Shift + H` - 열려 있는 탭 사이에서 왼쪽으로 이동합니다(vim에서는 이를 버퍼라고 부릅니다).
- `Shift + L` - 열려 있는 탭 사이에서 오른쪽으로 이동합니다.
- `Space B D` - 탭을 닫습니다.
- `Space B O` - 현재 탭을 제외한 다른 모든 탭을 닫습니다.
- `Space G G` - 현재 디렉터리에서 LazyGit을 플로팅 창에서 실행합니다.
- `Space U W` - 소프트 랩을 켜고 끕니다.

파일 트리에 있는 동안(`Space E`로 표시하고, `Ctrl + W W`로 그쪽으로 이동합니다), `a`로 새 파일을 추가하거나 `A`로 새 디렉터리를 추가할 수 있습니다. 트리에 있는 동안 `?`를 누르면 모든 명령을 볼 수 있습니다.

모든 가능한 명령은 [LazyVim Keymaps 페이지](https://www.lazyvim.org/keymaps)에서 볼 수 있으며, 위에 나온 명령들은 [단축키](10-hotkeys.md#neovim-w-lazyvim) 참고 자료에도 있습니다.

## sudo 편집에 Neovim 사용하기

관리자(root)로서만 변경할 수 있는 파일을 편집해야 한다면, `sudoedit /etc/sudoers.d/00-sudo-only-file`을 실행하세요. 기본 편집기가 열리므로, 모든 플러그인과 함께 Neovim을 사용하고 싶다면 _설정 > 기본값 > 편집기_에서 Neovim으로 설정하세요.
