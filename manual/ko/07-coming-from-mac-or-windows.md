# Mac이나 Windows에서 오셨다면

macOS나 Windows를 수년간 써왔다면, 손가락은 뇌가 배웠다는 사실조차 잊은 백 가지 것들을 알고 있다. 이 장은 번역 레이어다: 그 본능들이 Omarchy에서 어디로 가는지. 기능 자체는 다른 곳에서 깊이 다룬다. 이건 그냥 지도다.

### Super가 모든 것의 중심이다

Cmd나 Windows 키를 중심으로 쌓아온 모든 근육 기억은 하나의 키로 옮겨간다: Super. PC 키보드의 Windows 키이며, Omarchy의 거의 모든 단축키의 기준점이다.

Spotlight나 Raycast나 시작 메뉴를 찾던 반사 신경은 `Super + Space`가 된다. Omarchy 메뉴가 열리며, 앱을 실행하고, 설정을 바꾸고, 소프트웨어를 설치하고, 화면을 캡처하고, 그 밖의 거의 모든 일을 한다. 입력하기 시작하면 필터링된다. `Super + Alt + Space`는 Launchpad처럼 모든 앱을 하나의 그리드에 보여준다. [창과 워크스페이스](08-navigation.md)를 보라.

### 바탕화면 아이콘은 없고, 독은 방해하지 않는다

바탕화면에 배열할 아이콘은 없다. 독은 있지만, 워크스페이스에 창이 생기면 숨으며, 포인터를 화면의 해당 가장자리(옮기지 않았다면 아래쪽)로 밀 때만 나타난다. [독](08-navigation.md#the-dock)을 보라.

앱은 단축키나 메뉴에서 시작한다: 터미널은 `Super + Return`, 브라우저는 `Super + Shift + Return`, 매핑된 모든 것의 목록은 `Super + K`다.

유일하게 계속 남아 있는 UI는 [상단 바](09-the-top-bar.md)로, 예전에 메뉴 막대, 시스템 트레이, Notification Center가 해주던 일을 맡는다. 그 위의 거의 모든 위젯은 왼쪽 클릭, 오른쪽 클릭, 가운데 클릭마다 뭔가를 한다.

### 창은 스스로 자리를 잡는다

가장 큰 사고방식의 전환: 창을 끌어다 놓거나 화면 절반에 붙이지 않는다. 창을 열면 화면 전체를 차지한다. 두 번째를 열면 화면을 나눈다. 창이 겹치지 않으니 다른 창 밑에서 창을 끄집어낼 일도 없다.

정말로 떠 있는 창이 필요할 때는 `Super + T`로 활성 창을 타일링에서 빼낸다(다시 넣기도 한다). 하지만 먼저 타일링에 진짜 기회를 줘보라. 이 전체의 핵심이다. [창과 워크스페이스](08-navigation.md)가 안내해준다.

워크스페이스는 익숙하게 느껴질 것이다: macOS Spaces나 Windows 가상 데스크톱과 같지만, 실제로 쓰게 될 것이다. `Super + 1/2/3/4`로 바로 이동하고 `Super + Shift + 1/2/3/4`로 활성 창을 그곳으로 보내기 때문이다. 애니메이션 지연 없이, 그냥 즉각적인 이동이다. 예전에 익숙했던 방식이었다면, 모니터가 여러 대 필요 없을지도 모른다는 뜻이다.

### 복사하고 붙여넣으면 그냥 된다

Mac에서는 어디서나 Cmd + C를 썼다. Windows에서는 어디서나 Ctrl + C를 썼지만, 터미널에서는 프로그램을 죽였다. Omarchy는 `Super + C`, `Super + X`, `Super + V`를 제공하며, 터미널을 포함해 어디서나 작동한다. 셸용으로 따로 익힐 반사 신경은 없다.

Windows 사용자들: Win + V 클립보드 기록은 `Super + Ctrl + V`에 있으며, 텍스트뿐 아니라 이미지도 보관한다. [클립보드](11-unified-clipboard-history.md)를 보라.

### 번역표

| 당신이 찾는 것 | Omarchy에서는 |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, Omarchy 메뉴 |
| AirDrop | LocalSend, `Super + Ctrl + S`로. [데스크톱 앱](20-guis.md#localsend)을 보라 |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` 또는 `Print Screen`. [스크린샷과 녹화](14-screenshots-recording.md)를 보라 |
| 통화에서 화면 공유 | 통화에서 시작하고, 화면, 창, 영역 중 하나를 고른다. [화면 공유](14-screenshots-recording.md#sharing-your-screen-in-a-call)를 보라 |
| 프린터와 스캐너 | 앱 그리드(`Super + Alt + Space`)의 _Print Settings_. [프린터는 어떻게 추가하나요?](51-faq.md#how-do-i-add-a-printer)를 보라 |
| Notification Center | `Super + Shift + Alt + ,`의 알림 기록 |
| Time Machine (시스템용) | 업데이트할 때마다 자동 [시스템 스냅샷](48-system-snapshots.md) |
| App Store / 설치 프로그램 다운로드 | 메뉴의 _Install_, 또는 `omarchy pkg add`. [기타 패키지](17-other-packages.md)를 보라 |
| System Settings / Control Panel | 일반 설정 파일을 편집하는 메뉴의 _Setup_. [dotfiles](44-dotfiles.md)를 보라 |
| Finder / File Explorer | `Super + Shift + F`의 Files. [데스크톱 앱](20-guis.md#files)을 보라 |
| Safari / Edge | `Super + Shift + Return`의 Google Chrome; 다른 브라우저는 _Setup > Defaults > Browser_에서 고른다. [브라우저](18-browsers.md)를 보라 |
| Preview / Photos | 사진, 동영상, 음악용 Omaview, PDF용 Document Viewer. [데스크톱 앱](20-guis.md#omaview)을 보라 |
| TextEdit / Notepad | `Super + Shift + N`의 Plain; 다른 편집기는 _Setup > Defaults > Editor_에서 고른다 |

### 어떤 것들은 정말 다르다

많은 설정은 클릭해 들어가는 패널이 아니라, 직접 편집하는 텍스트 파일에 있다. 원시적으로 들리겠지만, 모든 조정을 눈으로 볼 수 있고, 다음 컴퓨터에 복사할 수 있고, 버전 관리에 넣을 수 있다는 뜻임을 깨닫게 된다. _Setup_ 메뉴는 바로 올바른 파일로 데려다주며, 끝나면 재시작이 필요한 것을 재시작해준다.

업데이트는 하나의 명령 _Update > Omarchy_로 이뤄지며, 먼저 스냅샷을 만든 뒤 Omarchy 자체와 시스템의 모든 패키지를 업데이트한다. 제멋대로 잔소리하는 앱별 업데이터는 없다. [업데이트](47-updates.md)를 보라.

소프트웨어는 다운로드한 설치 프로그램이 아니라 패키지 관리자에서 온다. [기타 패키지](17-other-packages.md)를 보라.

그리고 창을 닫으면 앱이 실제로 종료된다. 창이 없는데도 프로그램이 계속 실행되는 macOS식 애매한 상태는 없다. `Super + W`(또는 가지고 온 손가락 기억이 그쪽이라면 `Super + Q`)는 사라진다는 뜻이다.

### Mac 하드웨어에서

Omarchy는 Intel Mac에서 잘 돌아가고, M1, M2, M3 Mac에서는 Omarchy for Apple Silicon으로 잘 돌아간다. [Mac 지원](05-mac-support.md)을 보라. 그리고 키보드는 친절하다: Omarchy는 아무것도 다시 매핑하지 않으며, Linux는 Command 키를 Super로 취급하므로, Super는 Cmd가 늘 있던 바로 그 자리에 있다. 엄지손가락은 이동을 눈치채지 못할 것이다.

### 2주만 써보라

본능은 생각보다 빠르게 옮겨간다. [단축키](10-hotkeys.md) 장을 한 번 훑어보고, 바인딩이 떠오르지 않을 때마다 `Super + K`를 누르라. 모든 바인딩을 보여준다. 실제로 외워야 할 단축키는 그것뿐이다.
