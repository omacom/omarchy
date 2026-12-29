# GUI

## Files

Files(Folio)는 그래픽 파일 관리자다. `Super + Shift + F`로 열고, `Super + Shift + Alt + F`로 터미널이 현재 있는 디렉터리에서 열 수 있어 클릭을 많이 아낄 수 있다. `Ctrl + L`로 경로를 입력할 수 있고, 어떤 파일에서든 `Space`를 누르면 열지 않고 전체 크기로 미리 볼 수 있다.

USB 스틱이나 SD 카드를 꽂으면 자동으로 마운트되어 사이드바에 바로 나타난다. 드라이브 포맷, SMART 상태 확인, 파티션 만들기처럼 더 손이 가는 작업은 앱 런처(`Super + Space`)에서 _Disks_를 실행해라.

암호화된 드라이브는 꽂을 때 비밀번호를 묻는다. 스스로 잠금 해제되게 하려면 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`로 키파일을 추가하고, 그 키파일을 `~/.config/omarchy/drive-keys/<UUID>`에 넣어라. 파일 이름은 암호화된 파티션에 대해 `lsblk -dno UUID /dev/sdX1`가 출력하는 UUID로 하고, 너만 읽을 수 있게 해라(`chmod 600`). 그 키파일이 없거나 거부되면 평소대로 비밀번호를 묻는다.

더블클릭은 합리적인 기본값을 따른다: 사진, 동영상, 음악은 Omaview에서, PDF는 Document Viewer에서, Markdown은 Omawrite에서, 일반 텍스트는 네 편집기에서 열린다. _Setup > Defaults > Editor_에서 다른 편집기를 고르지 않았다면 Plain이다.

## Disktree

드라이브가 가득 찼는데 뭐가 잡아먹는지 모를 때는 앱 런처(`Super + Space`)에서 [Disktree](https://github.com/tobi/disktree)를 실행해라. 홈 디렉터리를 그래픽 트리맵으로 보여준다. 큰 블록일수록 더 많은 공간을 차지한다; 키보드나 마우스로 디렉터리를 들어가고, 지울 것을 표시한 뒤, 무엇도 지우기 전에 선택한 항목을 검토해라. 전체 디스크를 스캔하려면 `disktree --disk`를 실행해라.

## Obsidian

[Obsidian](https://obsidian.md/)은 단순한 Markdown 파일을 저장소로 쓰는 무료의 확장성 높은 노트 앱이다.

Obsidian은 개인, 상업, 비영리 등 모든 용도로 무료다.

Obsidian은 iOS와 Android 모바일 앱과 동기화하는 [상용 애드온](https://obsidian.md/sync)도 제공한다. (https://obsidian.md/pricing).

Obsidian은 `Super + Shift + O`로 시작한다. 테마 동기화를 쓰려면 설정에서 `Omarchy` 테마를 선택해야 한다.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite)는 Omarchy 자체의 아주 단순한 Markdown 글쓰기 앱이다. 볼트도 없고, 플러그인도 없고, 그냥 너와 글만 있다.

Omawrite는 `Super + Shift + W`로 시작한다.

## Plain

[Plain](https://github.com/omacom/plain)은 설정 파일을 위한 Omarchy 자체의 아주 단순한 텍스트 편집기로, `Ctrl + S`, `Ctrl + Z`, `Ctrl + F` 같은 일반 키를 쓴다. 새 설치에서 기본 편집기라서, _Setup > Defaults > Editor_에서 다른 편집기를 고르지 않는 한 설정 파일과 텍스트 파일은 이 앱으로 열린다.

Plain은 `Super + Shift + N`으로 시작하거나, 앱 런처(`Super + Space`)에서 _Text Editor_로 시작한다.

## Fantasi

[Fantasi](https://github.com/omacom/fantasi)는 Omarchy의 [로컬 모델](17-ai.md#local-models)을 이용해 네 컴퓨터에서 직접 사진, 동영상 클립, 노래를 만든다. 사진을 설명하면 나타나는 것을 지켜보고, 뭐가 바뀌어야 하는지 말해서 수정해라.

Fantasi는 앱 런처(`Super + Space`)로 시작한다.

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes)는 네가 고른 장르의 음악을 끝없이 재생하며, 로컬 음악 모델이 네 컴퓨터에서 직접 만든다.

Flowtunes는 앱 런처(`Super + Space`)로 시작한다.

## Pinta

[Pinta](https://www.pinta-project.com/)는 자르기, 크기 조절 같은 기본 조작에 좋은 기본 이미지 편집 도구다. Photoshop 대체품을 기대하지는 마라. 그래도 Magic Wand와 레이어는 있다!

Pinta는 앱 런처(`Super + Space`)로 시작한다.

## Aether

[Aether](https://github.com/bjarneo/aether)는 배경 이미지에서 색을 추출해 완전하고 조화로운 테마로 바꿔주는 테마 앱이다. [나만의 테마를 만드는](43-making-your-own-theme.md) 가장 쉬운 방법이다.

Aether는 앱 런처(`Super + Space`)로 시작한다.

## LocalSend

[LocalSend](https://localsend.org/)를 이용하면 Apple의 AirDrop처럼 같은 네트워크에서 앱을 실행 중인 다른 기기에 파일을 보낼 수 있다. 다만 크로스 플랫폼이라 Windows, macOS, Android, iOS는 물론 Linux와도 파일을 주고받을 수 있다.

공유 메뉴는 `Super + Ctrl + S`로 열거나 Omarchy 메뉴의 _Trigger > Share_에서 열 수 있다. 네 가지 선택지가 있다:

- **Clipboard**는 복사한 것을 텍스트 파일로 보낸다. 스스로에게 이메일을 보내지 않고 링크나 코드 조각을 휴대폰으로 옮기기에 좋다.
- **File**은 한 번에 여러 개를 고를 수 있는 파일 선택기를 연다.
- **Folder**는 디렉터리 전체를 보낸다.
- **Receive**는 다른 기기가 너에게 뭔가를 보낼 수 있도록 LocalSend 본 앱을 연다.

터미널에서도 `omarchy share clipboard`, `omarchy share file [path]`, `omarchy share folder [path]`로 똑같이 할 수 있다. 경로를 빼면 선택기가 뜬다.

파일 관리자에서도 바로 보낼 수 있다: Files에서 선택한 항목을 우클릭해 LocalSend로 공유해라.

Omarchy의 방화벽은 기본적으로 닫혀 있지만 LocalSend의 포트는 예외라서, 새 설치에서도 바로 된다. [보안](48-security.md)을 봐라.

## LibreOffice

[LibreOffice](https://www.libreoffice.org/)는 워드 프로세서, 스프레드시트, 프레젠테이션, 드로잉 앱 등을 갖춘 완전한 오피스 패키지다. Microsoft Office 파일과 호환되므로, 그 Word 문서를 열 좋은 방법이다.

LibreOffice는 앱 런처(`Super + Space`)로 시작한다.

## Hype

[Hype](https://github.com/omacom/hype)는 Omarchy 자체의 아주 단순한 프레젠테이션 앱이다. 덱은 이미지와 동영상을 옆에 둔 단일 Markdown 파일 하나다: 실시간 미리보기 아래에 각 슬라이드를 쓰고, 슬라이드를 드래그해 순서를 정한 뒤, 전체 화면으로 발표하거나 PDF와 PowerPoint로 내보내라. 네 Omarchy 테마까지 반영한다.

Hype는 앱 런처(`Super + Space`)로 시작한다. 안에서 `?`를 누르면 모든 단축키를 볼 수 있다.

## Signed

[Signed](https://github.com/omacom/signed)는 PDF에 서명하고 채워 넣는 Omarchy 자체의 아주 단순한 방법이다. 저장한 서명, 텍스트, 오늘 날짜를 페이지 어디에든 놓고, 원본 옆에 서명한 사본을 저장해라. 방법은 [PDF 채우기](27-filling-out-pdfs.md)를 봐라.

Signed는 앱 런처(`Super + Space`)로 시작하거나, 파일 관리자에서 PDF를 이 앱으로 열 수 있다.

## Game Vibes

앱 런처(`Super + Space`)에 있는 Game Vibes는 Omarchy의 작은 게임들이 사는 곳이다: 친구나 내장 상대와 대결하는 3D 체스 게임 Checkmate; Klondike 솔리테어 Cards; 가시와 톱으로 가득한 열 개 방의 픽셀 단위 정밀 플랫폼 게임 Death Wish; 그리고 아케이드 슈팅 게임 Neon Swarm. 각각 네 테마를 따르는 웹 페이지 하나다. 화살표와 `Enter`로 하나를 고르고, 게임 타이틀 화면에서는 `Esc`로, 일시정지 중에는 `Q`로 목록으로 돌아와라. 전체 화면으로 열린다: `Super + F`로 창 모드로 만들고, `Super + W`로 닫는다. 목록에서 `N`을 누르면 에이전트와 새 게임을 시작하고, 게임에서 `V`를 누르면 옆에 에이전트 채팅을 두고 열어 실시간으로 계속 작업할 수 있다.

에이전트와 만든 게임도 여기에 나타난다: 에이전트 패널에서 _Make something cool → Game_을 고르고 게임을 설명하거나, Game Vibes에 이미 있는 게임 이름을 대서 계속 작업해라. 에이전트가 게임을 `~/Games/vibes`로 복사하면 네 것이 되어 바꿀 수 있고, 끝나면 열어준다. `omarchy games vibes copy <game>`으로 직접 복사할 수도 있다. 다른 사람이 공유한 게임은 테마처럼 설치한다: _Install > Gaming > Game Vibes_를 고르고 git 주소를 붙여넣거나, `omarchy games vibes install <git-repo-url>`를 실행해라. _Remove > Gaming_에서 다시 제거하고, _Update > Game Vibes Games_에서 새 버전을 가져온다. 게임은 Omarchy에 포함된 three.js 사본을 쓰므로 연결 없이도 플레이할 수 있다.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc)는 떠 있는 창으로 열리는 Omarchy 자체의 아주 단순한 계산기다.

Omacalc는 `Super + Shift + Q`로 시작한다(또는 키보드에 계산기 키가 있으면 그 키로).

## Signal

[Signal](https://signal.org/)은 E2E 암호화 메시징의 선구자이며, 거대 기술 대기업을 거치고 싶지 않은 누구에게나 좋은 커뮤니케이션 선택지다.

Signal은 `Super + Shift + G`로 시작한다. 기본 설치에는 포함되어 있지 않아서 처음 그 키를 누르면 Omarchy가 설치할지 제안한다(Omarchy 메뉴의 _Install > Service_에도 있다).

## Omaview

[Omaview](https://github.com/omacom/omaview)는 사진, 동영상, 음악을 한 창에서 보는 Omarchy 자체의 아주 단순한 사진 뷰어이자 미디어 플레이어다: 사진을 열면 화살표 키로 그 폴더의 나머지를 차례로 볼 수 있고, `N`과 `P`는 무엇에서든 그렇게 하며, `Ctrl + M`은 폴더 전체를 그리드로 보여준다. HEIC, AVIF, JPEG XL 사진도 보여주고, 긴 재생은 멈췄던 곳에서 이어준다.

`F`는 전체 화면, `E`는 Omasnap에서 사진을 편집하거나 Omacut에서 동영상을 자르기, `Ctrl + P`는 사진 인쇄, `Delete`는 파일을 Trash로 이동(`Ctrl + Z`로 되돌린다)이다. 안에서 `?`를 누르면 모든 단축키를 볼 수 있다.

Omaview는 앱 런처(`Super + Space`)에서 _Media Viewer_로 시작하거나, 파일 관리자에서 사진, 동영상, 노래를 더블클릭하면 된다.

## Omacut

[Omacut](https://github.com/omacom-io/omacut)은 Omarchy 자체의 아주 단순한 동영상 트리머다. 클립의 시작과 끝만 잘라내면 될 때는 본격적인 동영상 편집기를 켜는 것보다 낫다.

Omacut은 앱 런처(`Super + Space`)로 시작한다.

## Monologue

[Monologue](https://github.com/omacom/monologue)는 Omarchy 자체의 아주 단순한 웹캠 레코더다. 카메라와 마이크를 한 번 고른 뒤, `Space`를 눌러 녹화하고, 다시 눌러 같은 촬영을 일시정지했다가 재개해라. 항상 카메라의 최고 해상도로 녹화하며, 시작 전에 레벨을 확인할 수 있는 실시간 마이크 미터가 있다.

촬영을 멈추면 내장 편집기에서 바로 열린다. 클립을 더블클릭해 나누고, 핸들을 드래그해 각 조각을 다듬고, 원하지 않는 부분을 제거해라. 그런 뒤 MP4로 저장해라. 원본 녹화는 버리기 전까지 보관되므로, 언제든 돌아와 다르게 잘라낼 수 있다.

Monologue는 앱 런처(`Super + Space`)로 시작한다.
