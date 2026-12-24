# 데스크톱 앱

Omarchy에 포함된 그래픽 앱들이다. 터미널에서 하고 싶지 않은 일을 위한 앱들이다. 대부분은 Omarchy 메뉴(`Super + Space`를 누른 뒤 이름 입력)에서 실행하고, 매일 쓰는 앱에는 전용 단축키가 따로 있다. 브라우저에는 [자체 챕터](18-browsers.md)가 있고, [웹 앱](19-web-apps.md)과 [터미널 앱](29-tuis.md)도 마찬가지다.

## 파일과 디스크

### Files

Files(Folio)는 그래픽 파일 관리자다. `Super + Shift + F`로 열고, `Super + Shift + Alt + F`를 누르면 터미널이 현재 머물러 있는 디렉터리에서 열리므로 클릭을 많이 아낄 수 있다. `Ctrl + L`을 누르면 경로를 직접 입력할 수 있고, 파일에서 `Space`를 누르면 열지 않고도 전체 크기로 미리 볼 수 있다.

![열로 표시된 Pictures 폴더와 선택한 이미지의 미리보기와 세부 정보를 보여주는 Files](images/guis-folio.webp)

USB 메모리나 SD 카드를 꽂으면 자동으로 마운트되어 사이드바에 바로 나타난다. 드라이브 포맷, SMART 상태 확인, 파티션 만들기처럼 더 복잡한 작업은 Omarchy 메뉴(`Super + Space`)에서 _Disks_를 실행하라. SMART는 드라이브 자체의 상태 보고서다.

암호화된 드라이브는 꽂으면 비밀번호를 묻는다. 저절로 잠금 해제되게 하려면:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`로 키파일을 추가한다.
2. `lsblk -dno UUID /dev/sdX1`로 암호화된 파티션의 UUID를 찾는다.
3. 키파일을 `~/.config/omarchy/drive-keys/<UUID>`에 두고, 본인만 읽을 수 있게 한다(`chmod 600`).

그 키파일이 없거나 거부되면 평소대로 비밀번호를 묻는다.

두 번 클릭하면 합리적인 기본값에 따라 동작한다: 사진, 동영상, 음악은 Omaview에서 열리고, PDF는 Document Viewer에서, Markdown은 Omawrite에서, 일반 텍스트는 편집기에서 열린다. 기본 편집기는 Plain이며, _Setup > Defaults > Editor_에서 다른 편집기를 고르면 바뀐다.

#### 다른 컴퓨터, 네트워크 공유, 휴대폰

[Tailscale](36-networking.md#tailscale) 네트워크에 있는 컴퓨터는 Files의 사이드바에 저절로 나타나고 SFTP로 열린다. 내 컴퓨터에 접근하는 가장 쉬운 방법이다.

Windows 공유나 NAS는 먼저 터미널에서 명령 하나가 필요하다. Omarchy에는 마운트에 필요한 것이 들어 있지만 Files에는 그 버튼이 없다:

```
gio mount smb://nas.local/photos
```

공유에서 요구하면 사용자 이름과 비밀번호를 묻는다. 그러면 공유가 `/run/user/$UID/gvfs/` 아래 폴더로 나타나며, Files에서 `Ctrl + L`을 눌러 그 경로를 입력해 열 수 있고, `Ctrl + P`로 고정하면 다음에는 한 번의 클릭으로 열 수 있다. NFS도 `nfs://server/path`로 같은 방식으로 동작한다. `gio mount -u smb://nas.local/photos`로 연결을 끊는다.

Android 휴대폰도 USB 케이블로 같은 방식으로 동작한다. 케이블 용도를 물으면 휴대폰을 _File transfer_로 설정한 뒤, `gio mount -li`를 실행해 주소를 확인하고(`mtp://`로 시작한다), `gio mount`로 그 주소를 마운트하면 저장 공간이 같은 폴더에 나타난다.

iPhone은 케이블로는 지원되지 않는다. 대신 [LocalSend](#localsend)를 사용하라. 같은 Wi-Fi에 있는 모든 휴대폰에서 동작하고 케이블이 전혀 필요 없다.

#### 다른 앱으로 파일 열기

파일 하나를 기본 앱이 아닌 다른 앱으로 열려면 Files에서 파일을 마우스 오른쪽 버튼으로 클릭하거나 `Alt + Enter`를 눌러 다른 앱으로 열기를 선택하라.

브라우저, 터미널, 편집기는 Omarchy 메뉴의 _Setup > Defaults_에서 고르며, 모든 앱이 그 선택을 따른다.

다른 종류의 파일은 터미널에서 기본값을 바꾼다. PDF를 Document Viewer 대신 Chrome에서 열고 싶다고 하자:

1. 파일 종류를 확인한다: `xdg-mime query filetype ~/Documents/report.pdf`는 `application/pdf`라고 답한다.
2. 앱 이름을 찾는다: `ls /usr/share/applications ~/.local/share/applications`는 모든 앱을 `.desktop` 파일로 나열하며, Chrome의 파일은 `google-chrome.desktop`이다.
3. 둘을 합친다: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf`는 지금 설정된 것을 보여준다.

### Disktree

드라이브가 가득 찼는데 무엇이 공간을 먹는지 모르겠으면 Omarchy 메뉴(`Super + Space`)에서 [Disktree](https://github.com/tobi/disktree)를 실행하라. 홈 디렉터리를 그래픽 트리맵으로 보여준다. 큰 블록일수록 더 많은 공간을 차지한다. 키보드나 마우스로 디렉터리를 돌아다니며 지울 것을 표시하고, 무엇도 제거하기 전에 선택 항목을 검토하라. 전체 디스크를 검사하려면 `disktree --disk`를 실행하라.

## 글쓰기와 오피스

### Plain

[Plain](https://github.com/omacom/plain)은 설정 파일을 위한 Omarchy 자체의 지극히 단순한 텍스트 편집기이며, `Ctrl + S`, `Ctrl + Z`, `Ctrl + F` 같은 일반적인 키를 쓴다. 새 설치에서는 기본 편집기이므로, _Setup > Defaults > Editor_에서 다른 편집기를 고르지 않는 한 설정 파일과 텍스트 파일은 이 앱으로 열린다.

![사이드바에 파일 목록을 두고 Lua 설정 파일을 편집하는 Plain](images/guis-plain.webp)

Plain은 `Super + Shift + N`으로 실행하거나, Omarchy 메뉴(`Super + Space`)에서 _Text Editor_로 실행한다.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite)는 Omarchy 자체의 지극히 단순한 Markdown 글쓰기 앱이다. 볼트도, 플러그인도 없다. 오직 당신과 단어뿐이다.

Omawrite는 `Super + Shift + W`로 실행한다.

### Obsidian

[Obsidian](https://obsidian.md/)은 저장에 단순한 Markdown 파일을 사용하는, 무료이고 확장성이 매우 높은 노트 작성 애플리케이션이다.

Obsidian은 개인, 상업, 비영리 등 모든 용도로 무료다. iOS와 Android의 모바일 앱과 동기화하는 [상용 부가 기능](https://obsidian.md/sync)도 제공한다([가격](https://obsidian.md/pricing) 참조).

Obsidian은 `Super + Shift + O`로 실행한다. Omarchy 테마를 따르게 하려면 앱 안에서 _Appearance > Themes_를 통해 Omarchy 테마를 선택하라.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/)는 워드 프로세서, 스프레드시트, 프레젠테이션, 드로잉 애플리케이션 등을 갖춘 완전한 오피스 패키지다. Microsoft Office 파일과 호환되므로, 그 Word 문서를 열 수 있는 좋은 방법이다.

LibreOffice는 Omarchy 메뉴(`Super + Space`)에서 실행한다.

### Hype

[Hype](https://github.com/omacom/hype)는 Omarchy 자체의 프레젠테이션 앱이다. 덱은 이미지와 동영상이 옆에 있는 단일 Markdown 파일 하나다: 실시간 미리보기 아래에 각 슬라이드를 쓰고, 슬라이드를 드래그해 순서대로 놓고, 전체 화면으로 발표하거나 PDF와 PowerPoint로 내보낸다. Omarchy 테마까지 반영한다.

![왼쪽에 슬라이드 썸네일이 있고 미리보기 아래에 슬라이드의 Markdown이 있는 Hype의 슬라이드 편집 화면](images/guis-hype.webp)

Hype는 Omarchy 메뉴(`Super + Space`)에서 실행한다. 앱 안에서 `?`를 누르면 모든 단축키를 볼 수 있다.

### Signed

[Signed](https://github.com/omacom/signed)는 PDF에 서명하고 채워 넣는 Omarchy 자체의 방법이다. 저장해 둔 서명, 텍스트, 오늘 날짜를 페이지 어디에든 놓고, 원본 옆에 서명한 사본을 저장한다. 방법은 [PDF 채우기](21-filling-out-pdfs.md)를 보라.

![날짜와 서명으로 채워진 임대 계약서가 있는 Signed](images/guis-signed.webp)

Signed는 Omarchy 메뉴(`Super + Space`)에서 실행하거나, 파일 관리자에서 PDF를 이 앱으로 연다.

## 사진, 동영상과 음악

### Omaview

[Omaview](https://github.com/omacom/omaview)는 Omarchy 자체의 사진 뷰어이자 미디어 플레이어다: 사진, 동영상, 음악을 한 창에서 본다. 사진을 열면 화살표 키로 같은 폴더의 나머지를 차례로 볼 수 있고, `N`과 `P`는 모든 파일에서 그렇게 하며, `Ctrl + M`은 전체 폴더를 격자로 보여준다. HEIC, AVIF, JPEG XL 사진도 보여주고, 긴 파일에서는 중단한 지점부터 이어서 재생한다.

![썸네일 격자로 사진 폴더를 보여주는 Omaview](images/guis-omaview.webp)

`F`는 전체 화면, `E`는 Omasnap에서 사진을 편집하거나 Omacut에서 동영상을 다듬기, `Ctrl + P`는 사진 인쇄, `Delete`는 파일을 Trash로 이동(`Ctrl + Z`로 되돌린다)이다. 앱 안에서 `?`를 누르면 모든 단축키를 볼 수 있다.

Omaview는 Omarchy 메뉴(`Super + Space`)에서 _Media Viewer_로 실행하거나, 파일 관리자에서 사진, 동영상, 노래를 두 번 클릭하면 된다.

### Omacut

[Omacut](https://github.com/omacom-io/omacut)은 Omarchy 자체의 동영상 트리머다. 클립의 시작과 끝을 잘라내는 것만 필요할 때, 본격적인 동영상 편집기를 띄우는 것보다 낫다.

Omacut은 Omarchy 메뉴(`Super + Space`)에서 실행한다.

### Monologue

[Monologue](https://github.com/omacom/monologue)는 Omarchy 자체의 웹캠 레코더다. 카메라와 마이크를 한 번 고른 뒤 `Space`를 눌러 녹화하고, 다시 눌러 같은 테이크를 일시 정지했다가 재개한다. 항상 카메라의 최고 해상도로 녹화하며, 시작 전에 레벨을 확인할 수 있도록 실시간 마이크 미터가 있다.

테이크를 중지하면 내장 편집기에서 바로 열린다. 클립을 두 번 클릭해 나누고, 핸들을 드래그해 각 조각을 다듬고, 원하지 않는 부분을 제거한다. 그런 다음 MP4로 저장한다. 원본 녹화는 버리기 전까지 보관되므로, 언제든 돌아와 다르게 잘라낼 수 있다.

Monologue는 Omarchy 메뉴(`Super + Space`)에서 실행한다.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi)는 Omarchy의 [로컬 모델](32-ai.md#local-models)로 내 컴퓨터에서 사진, 동영상 클립, 노래를 만든다. 사진을 묘사하면 나타나는 것을 지켜보고, 무엇이 바뀌어야 하는지 말해 바꾼다.

![옆에 이전 결과가 나열된 생성 이미지를 보여주는 Fantasi](images/guis-fantasi.webp)

Fantasi는 Omarchy 메뉴(`Super + Space`)에서 실행한다.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes)는 고른 장르의 음악을 끝없이 재생하며, 로컬 음악 모델이 내 컴퓨터에서 만든다.

![파형과 재생 컨트롤과 함께 lo-fi 곡을 재생하는 Flowtunes](images/guis-flowtunes.webp)

Flowtunes는 Omarchy 메뉴(`Super + Space`)에서 실행한다.

## 공유와 메시징

### LocalSend

[LocalSend](https://localsend.org/)를 이용하면 Apple의 AirDrop처럼 같은 네트워크에서 앱을 실행 중인 다른 기기로 파일을 보낼 수 있다. 다만 크로스 플랫폼이므로 Windows, macOS, Android, iOS는 물론 Linux와도 파일을 주고받을 수 있다.

Share 메뉴는 `Super + Ctrl + S`로 열거나 Omarchy 메뉴의 _Trigger > Share_에서 열 수 있다. 네 가지 옵션을 제공한다:

- **Clipboard**는 복사한 것을 텍스트 파일로 보낸다. 링크나 코드 조각을 자신에게 이메일로 보내지 않고 휴대폰으로 옮기기에 좋다.
- **File**은 한 번에 여러 개를 선택할 수 있는 파일 선택기를 연다.
- **Folder**는 디렉터리 전체를 보낸다.
- **Receive**는 LocalSend 본체를 열어 다른 기기가 당신에게 무언가를 보낼 수 있게 한다.

터미널에서도 `omarchy share clipboard`, `omarchy share file [path]`, `omarchy share folder [path]`로 같은 일을 할 수 있다. 경로를 생략하면 선택기가 열린다.

파일 관리자에서도 바로 보낼 수 있다: Files에서 선택 항목을 마우스 오른쪽 버튼으로 클릭해 LocalSend로 공유하라.

Omarchy의 방화벽은 LocalSend의 포트를 제외하고 기본적으로 닫혀 있으므로, 새로 설치해도 바로 동작한다. [보안](49-security.md)을 보라.

### Signal

[Signal](https://signal.org/)은 종단 간 암호화 메시징의 선구자이며, 거대 기술 대기업 중 하나를 거치고 싶지 않은 누구에게나 훌륭한 커뮤니케이션 선택지다.

Signal은 `Super + Shift + G`로 실행한다. 기본 설치에는 포함되어 있지 않으므로 처음 그 키를 누르면 Omarchy가 설치할지 제안한다(Omarchy 메뉴의 _Install > Service_에도 있다).

## 유틸리티와 게임

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc)는 떠 있는 창에서 열리는 Omarchy 자체의 계산기다.

Omacalc는 `Super + Shift + Q`로 실행한다(키보드에 계산기 키가 있으면 그 키로도 된다).

### Aether

[Aether](https://github.com/bjarneo/aether)는 배경 이미지에서 색상을 추출해 완전하고 조화로운 테마로 바꿀 수 있는 테마 애플리케이션이다. [자신만의 테마 만들기](43-making-your-own-theme.md)를 하는 가장 쉬운 방법이다.

Aether는 Omarchy 메뉴(`Super + Space`)에서 실행한다.

### Game Vibes

Omarchy 메뉴(`Super + Space`)의 Game Vibes는 Omarchy의 작은 게임들이 있는 곳이다. 각 게임은 테마를 따르는 웹 페이지 하나다:

![Cards가 선택되고 오른쪽에 더 많은 게임이 있는 Game Vibes 실행기](images/guis-game-vibes.webp)

- **Checkmate**는 친구나 내장 상대와 대결하는 3D 체스 게임이다.
- **Cards**는 Klondike 솔리테어다.
- **Death Wish**는 가시와 톱으로 가득한 열 개의 방으로 이루어진 픽셀 단위 정밀 플랫폼 게임이다.
- **Neon Swarm**은 아케이드 슈팅 게임이다.

Game Vibes는 전체 화면으로 열린다: `Super + F`를 누르면 창이 되고, `Super + W`를 누르면 닫힌다.

| 키 | 기능 |
| --- | --- |
| 화살표 키와 `Return` | 게임 고르기 |
| 게임의 타이틀 화면에서 `Esc`, 또는 일시 정지 중에 `Q` | 목록으로 돌아오기 |
| 목록에서 `N` | [에이전트](32-ai.md)와 새 게임 시작하기 |
| 목록에서 `T` | 실행기의 테마 바꾸기: Cracktro, Synthwave, Arcade, 또는 Terminal |
| 게임에서 `V` | 에이전트 채팅을 옆에 두고 열어 실시간으로 계속 작업하기 |

에이전트와 함께 만든 게임도 여기에 나타난다: 에이전트 패널에서 _Make something cool > Game_을 선택하고 게임을 묘사하거나, Game Vibes에 이미 있는 게임의 이름을 대어 계속 작업하라. 에이전트가 게임을 `~/Games/vibes`로 복사해 당신 것으로 만들고, 완료되면 연다. `omarchy games vibes copy <game>`으로 직접 그 사본을 만들 수도 있다.

다른 사람이 공유한 게임은 테마처럼 설치된다: _Install > Gaming > Game Vibes_를 선택하고 git 주소를 붙여 넣거나, `omarchy games vibes install <git-repo-url>`를 실행하라. _Remove > Gaming_으로 다시 제거하고, _Update > Game Vibes Games_로 새 버전을 가져온다. 게임은 Omarchy에 포함된 three.js 사본을 사용하므로 연결 없이도 플레이할 수 있다.
