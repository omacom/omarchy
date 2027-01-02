# 스크린샷과 화면 녹화

화면에서 캡처할 수 있는 모든 기능은 `Print Screen` 키에 달려 있습니다. 이 키를 단독으로 누르면 사진을 찍고, 수정자 키와 함께 누르면 녹화, 색상, 또는 영역 안의 텍스트를 가져옵니다. 키보드에 `Print Screen` 키가 아예 없다면 `Super + Ctrl + Alt + C`로 같은 스크린샷을 찍을 수 있고, `Super + Ctrl + C`를 누르면 전체 기능을 메뉴로 열 수 있습니다.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Screenshot |
| `Super + Ctrl + Alt + C` | Screenshot |
| `Alt + Print Screen` | Screenrecord (or stop the one that's running) |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord with no audio, skipping the menu (hit again to stop) |
| `Super + Print Screen` | Color picker |
| `Super + Ctrl + Print Screen` | Extract text from a region |
| `Super + Ctrl + C` | Capture menu |
| `Super + Ctrl + .` | Transcode a picture or video |

## 스크린샷

`Print Screen`(또는 `Super + Ctrl + Alt + C`)을 누르면 Omarchy의 스크린샷 도구인 Omasnap이 오버레이가 나타나기 전에 포커스된 모니터를 캡처하므로, 조준하는 동안 화면 아래의 어떤 것도 움직이지 않습니다. 자유로운 형태의 영역을 드래그하거나, 창을 클릭해 해당 창을 캡처하거나, 빈 공간을 클릭해 모니터 전체를 캡처하세요. 그리기 전에 `S`를 누르면 스크롤 영역을 캡처할 수 있습니다. 마음이 바뀌었나요? 같은 키를 다시 눌러 Omasnap을 닫으세요.

영역을 선택하면 Omasnap은 캡처를 저장하고 클립보드에 복사한 뒤, 저장된 화면 녹화처럼 썸네일이 포함된 알림을 표시합니다. Open을 선택하면 이미지 뷰어에서 저장된 사진을 볼 수 있고, Edit를 선택하면 주석을 달 수 있습니다.

주석 편집기에서는 화살표, 선, 도형, 강조 표시, 번호가 매겨진 마커, 텍스트, 보안 삭제 표시를 그릴 수 있습니다. 이미지를 자르거나 일부를 잘라낼 수도 있고, 텍스트를 추출하거나 배경을 추가할 수도 있습니다. 편집기에서 `Return`을 누르면 완성된 PNG를 복사하고 저장하고, `Ctrl + C`를 누르면 저장하지 않고 복사하며, `Ctrl + S`를 누르면 복사하지 않고 저장합니다.

저장된 스크린샷은 기본적으로 `~/Pictures/Screenshots`에 저장되며, 이름은 `screenshot-2026-08-13_14-22-05-firefox.png`와 같습니다. 다른 디렉터리를 사용하려면 `OMASNAP_SCREENSHOT_DIR` 환경 변수를 설정하세요. 환경 변수를 어디에 넣어야 하는지는 [FAQ](51-faq.md)를 참조하세요. Omasnap은 첫 번째 사진을 저장할 때 디렉터리를 만듭니다. 자동 저장을 비활성화하려면 `~/.config/omasnap/omasnap.conf`에서 `[output] autosave = false`로 설정하세요. 그러면 캡처는 복사만 되고, 핀 버튼이나 `Ctrl + P`로 화면에 유지할 수 있는 미리보기가 7초 동안 표시됩니다.

터미널에서는 `omarchy screenshot`을 실행하면 같은 오버레이가 열리고, 시작 모드를 선택할 수 있습니다: `omarchy capture screenshot region`, `windows`, `fullscreen`, 또는 `scroll`. 두 번째 인수로 `copy` 또는 `save`를 지정하면 사진을 해당 대상으로 바로 보냅니다. 출력 전에 편집하려면 전체 화면 편집기에는 `omarchy screenshot --editor=overlay`를, 별도의 창에는 `omarchy screenshot --editor=window`를 사용하세요.

### 키보드로 선택기 조작하기

선택 화면이 떠 있는 동안에는 마우스를 전혀 사용하지 않아도 됩니다:

| Key | Function |
| --- | -------- |
| `S` | Toggle scrolling-region mode |
| `Super + Arrow keys` | Move among windows in Window mode |
| `Return` | Capture the highlighted window |
| `Ctrl + A` | Capture the full focused monitor |
| `R` | Restore the last region drawn in this session |
| `Esc` | Dismiss Omasnap |

이 바인딩은 Omasnap이 열려 있을 때만 존재하므로, 사용자 자신의 설정과 충돌할 수 없습니다.

## 화면 녹화

`Alt + Print Screen`을 누르면 _Trigger > Capture > Screenrecord_가 열리고, 사운드트랙에 무엇을 넣을지 묻습니다: 오디오 없음, 데스크톱 오디오, 데스크톱과 마이크, 또는 데스크톱과 마이크와 웹캠. 마지막 항목은 실제로 카메라가 연결되어 있을 때만 나타납니다. 하나를 선택하면 Omarchy의 녹화 선택기에서 영역을 드래그하거나 창이나 모니터를 클릭할 수 있습니다. 메뉴를 건너뛰고 오디오 없이 바로 녹화하려면 `Super + Shift + Ctrl + Alt + C`를 누르세요.

결과물은 `~/Videos`에 있는 MP4 파일이며, 이름은 `screenrecording-2026-08-13_14-22-05.mp4`와 같습니다. 이를 변경하려면 `OMARCHY_SCREENRECORD_DIR`을 설정하세요. 다만 스크린샷 디렉터리와 달리 이 디렉터리는 이미 존재해야 하며, 그렇지 않으면 녹화가 시작을 거부합니다.

녹화는 gpu-screen-recorder로 실행되며, GPU에서 60fps로 인코딩하고 필요하면 CPU로 대체합니다. 4K보다 큰 화면은 4K로 녹화되므로 파일이 어디서든 재생됩니다. Apple Silicon처럼 지원되지 않는 GPU에서는 Omarchy가 대신 wf-recorder로 녹화합니다.

녹화 중에는 상단 바에 작은 표시기가 나타납니다. 클릭하면 중지됩니다. `Alt + Print Screen`을 다시 눌러 중지할 수도 있고, 실제로 녹화 중일 때만 나타나는 _Trigger > Capture > Screenrecord_ 아래의 _Stop Screenrecording_ 항목으로 중지할 수도 있습니다.

중지하면 파일을 건네기 전에 약간의 정리 작업을 합니다: 첫 번째 프레임이 잘리고, 오디오가 있으면 음량이 균일하게 조정되며(-14 LUFS로) 맨 처음의 팝 노이즈가 음소거됩니다. 그런 다음 녹화에서 가져온 썸네일과 함께 알림이 나타납니다. _Open_을 선택하면 Omaview에서 파일을 재생하고, _Cut_을 선택하면 Omacut에서 잘라낼 수 있습니다.

### 표시되는 단축키

스크린캐스트를 만드시나요? _Trigger > Toggle > Visible Hotkeys On_을 켜거나(또는 `omarchy toggle visible-hotkeys`를 실행하면) 누르는 모든 단축키가 키 행 형태로 화면에 표시됩니다. `Super`, `Ctrl`, `Alt`와 조합된 단축키만 표시되고 입력하는 내용은 절대 표시되지 않으므로, 비밀번호가 녹화에 나오지 않습니다. 같은 위치의 _Visible Hotkeys Off_를 선택하면 다시 꺼집니다.

### 웹캠 오버레이

웹캠과 함께 녹화하면 카메라가 녹화 중인 화면의 오른쪽 하단 모서리에 고정되고 잘린 인물 사진 창 형태로 나타납니다. 필요한 내용 위에 겹쳐 있다면 즉시 크기를 조정하세요:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Make the webcam overlay smaller |
| `Super + Alt + ]` | Make the webcam overlay larger |

크기는 세 가지(작게, 중간, 크게)이며 단축키로 단계별로 전환할 수 있습니다. 중간이 기본값입니다. 크기는 녹화에 비례하므로, 1080p 모니터를 녹화하든 6K 모니터를 녹화하든 카메라가 프레임에서 차지하는 비율은 같습니다. 전체 디스플레이가 아닌 영역을 녹화한 경우, 오버레이는 모니터가 아닌 해당 영역의 모서리에 고정되므로 화면 안에 계속 들어갑니다.

`omarchy capture webcam resize small`로 직접 호출할 수도 있고, `reset`으로 중간 크기로 돌아갈 수도 있습니다.

## 통화에서 화면 공유하기

브라우저나 웹 앱에서 Google Meet, Zoom, Teams, Slack 등 화상 통화의 공유 버튼을 누르면 Omarchy가 자체 선택기를 열고 상대방에게 무엇을 보여줄지 묻습니다. 테마를 따르며, 모든 선택 항목의 미리보기를 보여줍니다.

1. 다른 시스템에서 하듯이 통화에서 공유를 시작하세요.
2. 공유할 대상을 선택하세요: 화면 중 하나(선택기가 열리는 탭입니다), 단일 창, 또는 드래그해서 지정한 영역.
3. 미리보기를 클릭하세요. 한 번의 클릭으로 충분합니다.

공유 중지는 통화 자체에서 하세요.

화면 캡처를 요청하는 다른 모든 앱에서도 같은 선택기가 나타납니다.

## 텍스트, QR 코드, 색상

`Super + Ctrl + Print Screen`을 누르면 영역을 선택하고 그 안의 텍스트를 클립보드에 넣습니다. 이는 [텍스트 추출](15-text-extraction-dictation.md#text-extraction)에서 다룹니다.

_Trigger > Capture > QR Code_는 QR 코드에 대해 같은 기능을 합니다. 코드가 포함된 영역을 선택하면 디코딩된 값이 클립보드로 이동합니다. 다른 바코드가 아닌 QR 코드만 찾습니다.

디코딩된 값은 클립보드로만 이동하고 다른 곳으로는 가지 않습니다. 출력되지 않고, 알림에도 표시되지 않으며, [클립보드 기록](11-unified-clipboard-history.md#clipboard-history)에도 남지 않습니다. QR 코드에는 2단계 인증 설정 코드처럼 비밀이 routinely 포함되며, 그런 정보가 로그에 남는 것은 원치 않을 것입니다. 붙여넣기는 여전히 정상적으로 작동합니다.

`Super + Print Screen`(또는 _Trigger > Capture > Color_)을 누르면 커서가 스포이드로 바뀝니다. 화면의 아무 곳이나 클릭하면 색상이 클립보드에 들어갑니다. 단축키를 다시 누르면 선택하지 않고 취소할 수 있습니다.

## 공유하기 전에 트랜스코딩하기

4K 화면 녹화나 휴대폰에서 가져온 원본 HEIC 파일은 그냥 보내기에는 너무 큰 경우가 많습니다. `Super + Ctrl + .`(또는 _Trigger > Transcode_)를 누르면 이 문제를 해결할 수 있습니다. `~/Pictures`와 `~/Videos`에 대한 퍼지 파일 선택기를 제공한 뒤, 형식과 크기를 묻습니다.

사진은 너비가 최대 3160, 2160, 1080 픽셀로 제한되는 high, medium, low 중 하나의 jpg 또는 png로 변환됩니다. 동영상은 4k, 1080p, 720p 중 하나의 mp4 또는 애니메이션 gif로 변환됩니다. 변환된 파일은 해상도가 이름에 포함된 채(예: `demo-1080p.mp4`) 원본 옆에 기록되며, 경로는 파일 URI로 클립보드에 복사되므로 파일 드롭을 지원하는 앱에 직접 붙여넣을 수 있습니다.

원하는 내용을 이미 알고 있다면 터미널에서도 작동합니다: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. 이미지를 ASCII 아트로 변환하는 `omarchy transcode ascii`도 있습니다. 이는 주로 [브랜딩](42-branding.md)에 사용됩니다.

### 업스케일링과 전사

두 가지 명령이 더 있는데, 이는 [로컬 모델](32-ai.md#local-models)을 사용하므로 아무것도 컴퓨터 밖으로 나가지 않습니다:

- `omarchy media upscale photo.png --5k`는 사진을 더 크게 만들고 원본 옆에 저장합니다. 먼저 `omarchy models use best upscale`로 모델을 설정하세요.
- `omarchy media transcribe meeting.m4a`는 녹음이나 동영상에서 말한 내용을 출력하고, `omarchy media transcribe talk.mp4 -o talk.srt`는 자막을 만듭니다. 먼저 `omarchy models use best voice`로 모델을 설정하세요.

## 어딘가로 보내기

파일이 준비되면 `Super + Ctrl + S`를 눌러 Share 메뉴를 열고 LocalSend를 통해 네트워크상의 다른 기기로 보낼 수 있습니다. 이에 대해서는 [LocalSend](20-guis.md#localsend)를 참조하세요.
