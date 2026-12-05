# 스크린샷 및 화면 녹화

화면에서 캡처할 수 있는 모든 것은 Print Screen 키 하나에 달려 있다. 키만 누르면 사진을 찍고, modifier와 함께 누르면 녹화, 색상, 또는 영역 안의 텍스트를 가져온다. 키보드에 Print Screen 키가 아예 없다면 `Super + Ctrl + Alt + C`로 같은 스크린샷을 찍고, `Super + Ctrl + C`로 전체 세트를 메뉴로 연다.

| 단축키 | 기능 |
| ------ | -------- |
| `Print Screen` | 스크린샷 |
| `Super + Ctrl + Alt + C` | 스크린샷 |
| `Alt + Print Screen` | 화면 녹화 (또는 실행 중인 녹화 중지) |
| `Super + Shift + Ctrl + Alt + C` | 오디오 없이 화면 녹화, 메뉴 건너뜀 (다시 누르면 중지) |
| `Super + Print Screen` | 색상 선택 도구 |
| `Super + Ctrl + Print Screen` | 영역에서 텍스트 추출 |
| `Super + Ctrl + C` | 캡처 메뉴 |
| `Super + Ctrl + .` | 사진 또는 동영상 트랜스코딩 |

## 스크린샷

`Print Screen` (또는 `Super + Ctrl + Alt + C`)을 누르면 Omasnap이 오버레이가 나타나기 전에 포커스가 있는 모니터를 캡처하므로, 조준하는 동안 그 아래에서 아무것도 움직이지 않는다. 자유형 영역을 드래그하거나, 창을 클릭해 해당 창을 캡처하거나, 빈 공간을 클릭해 모니터 전체를 캡처한다. 그리기 전에 `S`를 누르면 스크롤 영역을 캡처한다. 마음이 바뀌었는가? 같은 키를 다시 누르면 Omasnap이 닫힌다.

영역을 선택하면 Omasnap이 캡처를 저장하고, 클립보드에 복사하고, 저장된 화면 녹화가 그러하듯 썸네일이 있는 알림을 표시한다. Open을 선택하면 이미지 뷰어에서 저장된 촬영본을 보고, Edit를 선택하면 주석을 단다.

주석 편집기에서는 화살표, 선, 도형, 강조 표시, 번호 매긴 마커, 텍스트, 보안 편집을 그릴 수 있고, 이미지의 일부를 자르거나 잘라낼 수 있으며, 텍스트를 OCR하고, 배경을 추가할 수 있다. 편집기에서는 `Enter`를 눌러 완성된 PNG를 복사하고 저장하고, `Ctrl + C`를 눌러 저장하지 않고 복사하고, `Ctrl + S`를 눌러 복사하지 않고 저장한다.

저장된 스크린샷은 기본적으로 `~/Pictures/Screenshots`에 들어가며, 이름은 예를 들면 `screenshot-2026-08-13_14-22-05-firefox.png`이다. 다른 디렉터리를 사용하려면 `OMASNAP_SCREENSHOT_DIR`를 설정한다 — 세션 환경 변수를 어디에 넣어야 하는지는 [FAQ](46-faq.md)를 참조한다. Omasnap은 첫 촬영본을 저장할 때 디렉터리를 만든다. 자동 저장을 비활성화하려면 `~/.config/omasnap/omasnap.conf`에서 `[output] autosave = false`로 설정한다. 그러면 캡처는 복사만 되고, 핀 버튼이나 `Ctrl + P`로 화면에 유지할 수 있는 미리 보기가 7초 동안 표시된다.

터미널에서는 `omarchy screenshot`이 같은 오버레이를 열며, 시작 모드를 선택할 수 있다: `omarchy capture screenshot region`, `windows`, `fullscreen`, 또는 `scroll`. 두 번째 인자로 `copy` 또는 `save`를 주면 촬영본이 해당 대상으로 바로 전송된다. 출력 전에 편집하려면, 전체 화면 편집기에는 `omarchy screenshot --editor=overlay`를, 별도 창에는 `omarchy screenshot --editor=window`를 사용한다.

### 키보드로 선택 도구 조작하기

선택 화면이 떠 있는 동안에는 마우스를 전혀 사용하지 않아도 된다:

| 키 | 기능 |
| --- | -------- |
| `S` | 스크롤 영역 모드 전환 |
| `Super + Arrow keys` | Window 모드에서 창 사이 이동 |
| `Return` | 강조 표시된 창 캡처 |
| `Ctrl + A` | 포커스가 있는 모니터 전체 캡처 |
| `R` | 이 세션에서 마지막으로 그린 영역 복원 |
| `Esc` | Omasnap 닫기 |

이 바인딩은 Omasnap이 열려 있을 때만 존재하므로, 자신의 설정에 있는 어떤 것과도 충돌할 수 없다.

## 화면 녹화

`Alt + Print Screen`은 _Trigger > Capture > Screenrecord_를 여는데, 여기서는 사운드트랙에 무엇을 넣을지 묻는다: 오디오 없음, 데스크톱 오디오, 데스크톱과 마이크, 또는 데스크톱과 마이크와 웹캠. 마지막 옵션은 실제로 카메라가 연결되어 있을 때만 나타난다. 하나를 선택하면 Omarchy의 녹화 선택 도구가 영역을 드래그하거나 창이나 모니터를 클릭할 수 있게 해준다. 메뉴를 건너뛰고 오디오 없이 바로 녹화하려면 `Super + Shift + Ctrl + Alt + C`를 누른다.

녹화는 gpu-screen-recorder로 실행되며, GPU에서 60fps로 인코딩하고 필요하면 CPU로 대체한다. 4K보다 큰 것은 4K로 녹화되므로 파일이 어디서든 재생된다. Apple Silicon과 같이 지원하지 않는 GPU에서는 Omarchy가 대신 wf-recorder로 녹화한다. 결과물은 `~/Videos`에 있는 MP4이며, 이름은 `screenrecording-2026-08-13_14-22-05.mp4`이다. 이를 변경하려면 `OMARCHY_SCREENRECORD_DIR`를 설정한다 — 단, 스크린샷 디렉터리와 달리 이 디렉터리는 이미 존재해야 하며, 그렇지 않으면 녹화가 시작을 거부한다는 점에 유의한다.

녹화 중에는 바에 작은 표시기가 나타난다. 이를 클릭하면 중지된다. `Alt + Print Screen`을 다시 눌러 중지할 수도 있고, 실제로 녹화 중일 때만 나타나는 _Trigger > Capture > Screenrecord_ 아래의 _Stop Screenrecording_ 항목으로 중지할 수도 있다.

중지하면 파일을 건네기 전에 약간의 정리 작업을 한다: 첫 프레임이 잘리고, 오디오가 있으면 -14 LUFS로 정규화되며 맨 처음의 PipeWire 캡처 팝음이 음소거된다. 그런 다음 녹화에서 가져온 썸네일이 있는 알림이 나타난다. _Open_을 선택하면 Omaview에서 파일을 재생하고, _Cut_을 선택하면 Omacut에서 다듬는다.

### 웹캠 오버레이

웹캠과 함께 녹화하면 카메라는 녹화 중인 화면의 오른쪽 하단 모서리에 고정되고 잘린 세로 창 형태로 나타난다. 필요한 무언가의 위에 겹쳐 있다면, 즉석에서 크기를 조정한다:

| 단축키 | 기능 |
| ------ | -------- |
| `Super + Alt + [` | 웹캠 오버레이를 작게 만들기 |
| `Super + Alt + ]` | 웹캠 오버레이를 크게 만들기 |

크기는 small, medium, large의 세 가지이며, 단축키는 그 사이를 단계별로 이동한다. Medium이 기본값이다. 이는 녹화에 비례하므로, 1080p 모니터를 녹화하든 6K 모니터를 녹화하든 카메라가 프레임에서 차지하는 비율은 같다. 그리고 전체 디스플레이가 아닌 영역을 녹화한 경우, 오버레이는 모니터의 모서리가 아닌 해당 영역의 모서리에 고정되므로 촬영 범위 안에 그대로 들어간다.

`omarchy-capture-webcam-resize small`로 직접 호출할 수도 있고, medium으로 돌아가려면 `reset`을 사용한다.

## 텍스트, QR 코드 및 색상

`Super + Ctrl + Print Screen`은 영역을 선택하고 그 내용을 OCR해 클립보드로 보낸다. 이는 [텍스트 추출 및 받아쓰기](11-text-extraction-dictation.md)에서 제대로 다룬다.

_Trigger > Capture > QR Code_는 QR 코드에 대해 같은 요령을 부린다. 코드가 있는 영역을 선택하면, 디코딩된 값이 클립보드로 간다. QR 코드만 찾는다 — 화면 콘텐츠가 빽빽하면 그렇지 않아도 바코드로 오인되는 일이 잦기 때문이다. 알아둘 만한 점: 디코딩된 값은 클립보드로만 가고 다른 어디에도 가지 않는다. 출력되지 않고, 알림에도 없으며, 민감한 것으로 표시되어 [클립보드 기록](08-unified-clipboard-history.md)에 남아 있지 않는다. QR 코드는 일상적으로 비밀을 담는다 — 예를 들어 2FA 설정 코드 뒤에 있는 `otpauth://` URI가 그렇다 — 그리고 이를 로그에 남기고 싶지는 않을 것이다. 붙여넣기는 여전히 문제없이 작동한다.

`Super + Print Screen` (또는 _Trigger > Capture > Color_)은 커서를 스포이드로 바꾼다. 화면의 아무 곳이나 클릭하면 색상이 클립보드에 들어간다. 선택하지 않고 빠져나가려면 단축키를 다시 누른다.

## 공유하기 전에 트랜스코딩하기

4K 화면 녹화나 휴대폰에서 가져온 원본 HEIC는 그냥 보내기에는 너무 큰 경우가 많다. `Super + Ctrl + .` (또는 _Trigger > Transcode_)가 이를 해결한다. `~/Pictures`와 `~/Videos`를 대상으로 하는 퍼지 파일 선택 도구를 제공한 다음, 형식과 크기를 묻는다.

사진은 high, medium, 또는 low로 jpg나 png가 되며, 너비는 각각 3160, 2160, 1080픽셀로 제한된다. 동영상은 4k, 1080p, 또는 720p로 mp4나 애니메이션 gif가 된다. 변환된 파일은 해상도가 이름에 포함된 채 원본 옆에 기록된다 — `demo-1080p.mp4` — 그리고 경로는 파일 URI로 클립보드에 복사되므로, 파일 드롭을 받는 앱에 직접 붙여넣을 수 있다.

이미 원하는 바를 알고 있다면 터미널에서도 작동한다: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. 이미지를 ASCII 아트로 바꾸는 `omarchy transcode ascii`도 있는데, 이는 주로 [브랜딩](41-branding.md)을 위한 것이다.

## 어딘가로 보내기

파일을 확보하면 `Super + Ctrl + S`가 Share 메뉴를 열어 파일을 LocalSend를 통해 네트워크상의 다른 기기로 보낸다. 이에 대해서는 [GUI](22-guis.md)를 참조한다.
