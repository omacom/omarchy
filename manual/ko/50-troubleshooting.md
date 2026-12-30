# 문제 해결

이 장은 뭔가 고장 났을 때를 위한 장이다. 아래에서 증상을 찾아라. "어떻게 … 하나요?" 같은 질문은 [FAQ](51-faq.md)를 보라.

여기에 없는 문제라면 터미널에서 `omarchy debug`를 실행하라. _Upload log_를 선택하고 [Discord](https://omarchy.org/discord)의 #omarchy-help에 링크를 공유하라. 오프라인이라면 _Save in current directory_를 선택하고, 다시 온라인이 되면 로그를 공유하라.

## 설치와 시작

### USB 스틱이 부팅되지 않음

스틱으로 부팅하기 전에 UEFI 설정(펌웨어 설정 화면, BIOS라고도 한다)에서 **Secure Boot**를 끄되, **TPM 2.0**은 켜 둔 채로 두라. Secure Boot가 켜져 있으면 설치 프로그램이 시작되지 않는다. Omarchy 설치가 끝나면 다시 [Secure Boot를 설정](49-security.md#secure-boot)하면 된다. [Omarchy 설치하기](02-getting-started.md)를 보라.

### 시작할 때 디스크 비밀번호를 입력할 수 없음

아마 Bluetooth 키보드를 쓰고 있을 것이다. PC에서 Bluetooth 키보드로 BIOS에 들어갈 수 없듯이, 시작할 때는 Bluetooth 키보드로 디스크 비밀번호를 입력할 수 없다. 케이블이 있는 키보드나 2.4GHz 동글이 있는 키보드를 사용하라. [Omarchy 설치하기](02-getting-started.md)를 보라.

### 부팅 메뉴에서 Windows가 사라짐

`omarchy boot backend`를 실행해 어떤 부트로더를 쓰는지 확인하라. `systemd-boot`라면 컴퓨터가 시작될 때 `Space`를 누르고 있어 부팅 메뉴를 표시하라. Windows가 목록에 없으면 대신 컴퓨터 자체 부팅 메뉴에서 Windows Boot Manager를 선택하라. `limine`이라면 `limine-scan`을 실행해 Windows를 추가하라. [듀얼 부팅](04-dual-boot-install.md#choosing-your-os-at-boot)을 보라.

### Windows가 BitLocker 복구 키를 요구함

Omarchy 부팅 메뉴에서 BitLocker가 켜진 Windows를 시작하면 그런 일이 생긴다. 대신 컴퓨터 자체 부팅 메뉴에서 시작하라. [듀얼 부팅](04-dual-boot-install.md#turning-bitlocker-back-on)을 보라.

### Secure Boot 설정이 실패하거나 오류를 보고함

[Secure Boot 문제 해결 표](49-security.md#troubleshooting)를 보라.

## 업데이트

### 업데이트로 시스템이 망가짐

업데이트 직전에 찍힌 스냅샷으로 롤백하라: [시스템 스냅샷](48-system-snapshots.md)을 보라. 그래도 고쳐지지 않으면 `omarchy debug`를 실행하고 _Upload log_를 선택한 뒤 [Discord](https://omarchy.org/discord)의 #omarchy-help에 링크를 공유하라. 최후의 수단으로 `omarchy reinstall`은 모든 기본 패키지와 설정을 되돌리고, 직접 바꾼 설정은 덮어쓴다. [기본값으로 초기화하기](44-dotfiles.md#resetting-to-the-defaults)를 보라.

## 로그인

### 로그인이나 sudo에서 비밀번호가 거부됨

아마 비밀번호를 열 번 잘못 입력해서 잠겼을 것이다. 잠금은 2분이 지나면 저절로 풀린다.

다른 관리자 계정이 있다면 `Ctrl + Alt + F2`를 눌러 텍스트 콘솔에서 그 계정으로 로그인하고 `sudo faillock --reset --user <your-username>`를 실행하라. 그렇지 않다면 잠금이 풀릴 때까지 기다린 뒤 다시 시도하라.

### 비밀번호는 맞는데 로그인 화면으로 돌아옴

세션 환경 파일이 깨지면 비밀번호가 맞아도 데스크톱이 시작되지 않을 수 있다. `~/.config/uwsm/env.d/`를 편집한 뒤라면 특히 확인해 볼 만하다.

`Ctrl + Alt + F2`를 누르고 평소 쓰는 사용자 이름과 비밀번호로 로그인한 뒤, 현재 부팅의 사용자 저널을 살펴보라:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

환경 파일 중 하나를 지목하는 오류를 찾고, 다시 로그인을 시도하기 전에 그 파일을 `env.d` 밖으로 옮겨라. 예를 들어 오류가 `99-custom`을 지목한다면:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

오버라이드가 실행되는 동안 치명적인 오류가 나면 데스크톱이 시작되지 않을 수 있다. 시스템 스냅샷 롤백은 `/home`에 있는 이 파일들을 그대로 둔다.

로그인할 수 있게 되면, 저장된 복사본을 고친 뒤에야 다시 옮겨라. `bash -n`은 파일을 실행하지 않고 구문 오류를 잡아낸다. 변경 사항을 테스트하는 동안에는 작동하는 터미널을 열어 두라.

### 데스크톱이 시작되지 않거나, 컴퓨터 메모리가 데스크톱을 돌리기에 너무 적음

Tiny는 창 관리자를 뺀 나머지를 모두 덜어 낸 Omarchy다. 단축키와 실제 창을 갖춘 Hyprland, 작업 공간과 시계와 배터리를 보여 주는 작은 상태 표시줄, 그리고 `Super + Space`로 앱을 열고 재부팅하거나 종료할 수 있는 작은 런처가 제공된다. 상단 바, 패널, 알림, 애니메이션은 꺼진 상태로 유지된다.

Tiny가 필요한 경우는 두 가지다: 전체 데스크톱이 뜨지 않을 때 다시 들어갈 방법으로서, 또는 메모리가 아주 적은 컴퓨터(2 GB 노트북, Raspberry Pi)나 로컬 모델처럼 메모리 전부를 한 작업에 내줘야 하는 컴퓨터를 돌릴 때다.

데스크톱이 고장 났을 때 한 번만 부팅해서 들어가려면:

1. 컴퓨터가 시작될 때 부팅 메뉴를 띄워라. systemd-boot에서는 `Space`를 누르고 있어라. Limine에서는 나타나자마자 아무 키나 눌러라. (모든 것이 잘 돌아갈 때 `omarchy boot backend`가 어느 쪽인지 알려 줬을 것이다. 모른다면 둘 다 해 봐라.)
2. systemd-boot에서는 _Tiny Omarchy_를 선택하라. Limine에서는 Omarchy 항목에서 `e`를 누르고 커널 명령줄 끝에 `omarchy.tiny`를 추가하라.
3. 로그인하고 터미널을 열어 고장 난 것을 고쳐라. 다음 부팅에서는 다시 전체 데스크톱이 뜬다.

달리 말할 때까지 Tiny에 머물려면:

1. System 메뉴(`Super + Escape`)를 열고 `Ctrl`을 누르고 있으면 _Reboot_가 _Reboot into Tiny_로 바뀐다. 또는 `omarchy system tiny on`을 실행하라.
2. 돌아오려면 `omarchy system tiny off`를 실행하라. 전체 데스크톱으로 재부팅된다.

`omarchy system tiny status`는 지금 어느 쪽에 있는지, 다음 부팅에서 어느 쪽이 뜰지를 알려 준다.

평소에 그 일을 하는 부품들이 돌아가지 않기 때문에, Tiny에서는 몇 가지가 다르게 동작한다:

- `Super + Ctrl + L`로 잠그거나, 덮개를 닫거나, 절전하면 로그인 화면으로 로그아웃된다. 컴퓨터가 가만히 있을 때는 아무것도 잠기지 않지만, 노트북에서는 입력하거나 포인터를 움직이지 않으면 10분 뒤에 화면이 꺼지고(스크롤, 클릭, 터치만으로는 셈에 들어가지 않는다), 아무 키나 누르면 다시 켜진다. 동영상과 게임은 화면을 켜 둔 채로 둔다.
- 알림이 없다.
- Wi-Fi와 Bluetooth는 터미널에서 설정한다: Wi-Fi는 `nmtui`, Bluetooth는 `omarchy bluetooth`를 쓰기 전에 `omarchy bluetooth start`로 Bluetooth를 켠다.
- 비밀번호 프롬프트를 띄울 일은 대신 터미널에서 `sudo`가 필요하다.
- 테마는 `omarchy theme set`으로 바꾼다.

## 키보드와 디스플레이

### Super 단축키가 전부 작동을 멈춤

일부 ASUS ROG 및 TUF 노트북에서는 `Fn + Super`가 놓치기 쉬운 조합인데, 펌웨어 Windows 키 잠금을 켜고 끈다(게임 중에 실수로 게임을 나가지 않도록 만든 것이다). 화면에는 아무 표시도 나오지 않는다. 잠금이 켜져 있는 동안 Super는 아무것도 내보내지 않으므로, Super를 쓰는 Omarchy 단축키는 전부 그냥 멈추고, Hyprland가 고장 난 것처럼 보인다.

`~/.config/hypr/`를 뒤지기 전에 `Fn + Super`를 한 번 눌러라. 그래도 Super가 돌아오지 않으면, 잠금을 켠 채로 두지 않도록 한 번 더 눌러라. 이는 F 키 줄이 하는 일만 바꾸는 Fn-lock과는 다르다.

### 일부 앱이 디스플레이에서 너무 크거나 너무 작음

GTK와 X11 앱은 모든 디스플레이에 걸쳐 하나의 배율을 공유한다. 화면을 여러 개 연결하면 밀도가 더 높은 화면에서 앱이 작아 보일 수 있다. 앱이 너무 크다면 `~/.config/hypr/monitors.lua`에 `GDK_SCALE` 오버라이드가 있는지 확인하라. 디스플레이 패널(`Super + Ctrl + D`)에서 디스플레이에 맞는 배율을 고르고 해당 앱을 다시 시작하라. [모니터](34-monitors.md#when-some-apps-come-out-oversized)를 보라.

Spotify에서는 `Ctrl + Minus`로 UI를 줄일 수 있고(`Ctrl + Plus`로 더 크게 만들 수 있다).

## 하드웨어

### 내 하드웨어가 전부 제대로 작동하는가?

터미널에서 `omarchy rollcall`을 실행하라. 새롭거나 특이한 하드웨어에서 빠지기 쉬운 것들을 검사하고, 각각에 대해 이유와 함께 pass, fail, skip 중 하나를 알려 준다:

| 검사 | 통과 조건 |
| --- | --- |
| `wifi` | Wi-Fi 어댑터에 드라이버가 있고 NetworkManager가 그것을 사용할 수 있음 |
| `bluetooth` | Bluetooth 컨트롤러에 드라이버가 있고 전원이 켜져 있음 |
| `audio-output` | 스피커나 헤드폰이 사운드 시스템에 닿음 |
| `audio-input` | 내장 마이크도 마찬가지임 (노트북) |
| `panel` | 내장 화면이 연결되어 있음 (노트북) |
| `backlight` | 내장 화면의 밝기를 설정할 수 있음 (노트북) |
| `touchpad` | 내장 터치패드가 감지됨 (노트북) |
| `graphics` | 데스크톱을 CPU가 아니라 GPU가 그림 |
| `battery` | 배터리 충전량과 상태를 읽을 수 있음 |
| `services` | 실패한 시스템 서비스가 없음 |

컴퓨터에 없는 하드웨어는 건너뛰고, 직접 끈 무선 장치도 건너뛴다. 있는데 작동하는 드라이버가 없는 하드웨어는 실패다.

일부만 실행하려면 검사 이름을 지정하라. 예를 들어 `omarchy rollcall wifi bluetooth`처럼 한다. 아무것도 바꾸지 않고 비밀번호도 필요 없다.

보고서에는 네트워크 이름, 일련번호, 사용자 이름 같은 개인적인 것은 빠지므로, [GitHub issue](https://github.com/omacom/omarchy/issues)나 Discord의 #omarchy-help에 그대로 붙여 넣을 수 있다.

### Wi-Fi, Bluetooth, 오디오 또는 트랙패드가 갑자기 작동을 멈춤

재부팅하기 전에, 문제가 있는 부분만 따로 다시 시작해 봐라. Omarchy 메뉴(`Super + Space`)의 _Update > Hardware_에는 Wi-Fi, Bluetooth, Audio, Trackpad가 있고, 그중 하나를 다시 불러오면 "5분 전에는 됐는데" 하는 상황의 대다수가 해결된다: 다시 연결되지 않는 Bluetooth 헤드셋, 절전 뒤에 죽은 트랙패드, 모니터를 뽑았을 때 사라진 소리 같은 것들이다.

### 외장 스피커에서 소리가 나지 않음

아마 기본 출력으로 설정되어 있지 않기 때문일 것이다. 상단 바 오른쪽에 있는 스피커 아이콘을 클릭하면 볼륨 패널이 열리고, 거기서 출력 장치를 고를 수 있다(앱별 볼륨을 섞을 수도 있다).

### 노트북 스피커 소리가 이상함

일부 노트북에서는 Omarchy가 내장 스피커의 주파수 응답을 보정하는 스피커 튜닝을 자동으로 적용한다. `omarchy audio tuning status`는 컴퓨터에서 튜닝이 활성화되어 있는지 알려 주고, 스피커 소리를 가공 없이 듣고 싶다면 `omarchy audio tuning off`로 끌 수 있다.

### 절전이나 최대 절전이 안정적으로 작동하지 않음

모든 하드웨어가 잘 자는 것은 아니다. `omarchy toggle suspend`로 절전을 숨길 수 있고 `omarchy hibernation remove`로 최대 절전을 제거할 수 있다. [전원, 절전 및 최대 절전](37-system-sleep.md)을 보라.

### Intel Mac의 카메라가 나타나지 않음

Mac이 온라인 상태가 되면 펌웨어가 한 번 다운로드된다. [FaceTime HD 카메라](05-mac-support.md#the-facetime-hd-camera)를 보라.

## 앱

### SSH 에이전트나 CLI에 대한 1Password의 승인 프롬프트가 나타나지 않음

가능한 이유는 두 가지다:

1. 하드웨어 가속이 꺼져 있다. 풍부한 승인 프롬프트가 나타나려면 1Password에서 _Settings > Advanced > Use Hardware Acceleration_이 켜져 있어야 한다. 이는 재부팅해야 작동하기 시작한다.
2. 부팅한 뒤 1Password를 실행한 적이 없다. 실행하면 프롬프트가 나타난다.

![Use Hardware Acceleration이 체크된 1Password의 Advanced 설정](images/troubleshooting-1password.webp)
