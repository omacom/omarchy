# 문제 해결

이 장은 뭔가 고장 났을 때를 위한 것입니다. 아래에서 해당 증상을 찾으세요. "어떻게 ... 하나요?"와 같은 질문은 [FAQ](51-faq.md)를 참조하세요.

여기에 해당 문제가 없으면 터미널에서 `omarchy debug`를 실행하세요. _Upload log_를 선택하고 [Discord](https://omarchy.org/discord)의 #omarchy-help에 링크를 공유하세요. 오프라인 상태라면 _Save in current directory_를 선택하고 온라인 상태로 돌아왔을 때 로그를 공유하세요.

## 설치 및 시작

### USB 스틱이 부팅되지 않음

스틱으로 부팅하기 전에 UEFI 설정(펌웨어 설정 화면, BIOS라고도 함)에서 **Secure Boot**를 끄되 **TPM 2.0**은 켜 둔 상태로 두세요. Secure Boot가 켜져 있으면 설치 프로그램이 시작되지 않습니다. Omarchy가 설치된 뒤에는 다시 [Secure Boot를 설정](49-security.md#secure-boot)합니다. [Omarchy 설치](02-getting-started.md)를 참조하세요.

### 시작 시 디스크 비밀번호를 입력할 수 없음

아마 Bluetooth 키보드를 사용하고 있을 것입니다. PC에서 Bluetooth 키보드로 BIOS에 들어갈 수 없는 것과 마찬가지로, 시작 시 Bluetooth 키보드로는 디스크 비밀번호를 입력할 수 없습니다. 케이블이 연결된 키보드나 2.4GHz 동글을 사용하는 키보드를 사용하세요. [Omarchy 설치](02-getting-started.md)를 참조하세요.

### 부팅 메뉴에서 Windows가 사라짐

`omarchy boot backend`를 실행해서 어떤 부트로더를 사용 중인지 확인하세요. `systemd-boot`를 사용 중이라면 컴퓨터가 시작될 때 `Space`를 길게 눌러 메뉴를 표시하고, Windows가 목록에 없으면 대신 컴퓨터 자체의 부팅 메뉴에서 Windows Boot Manager를 선택하세요. `limine`을 사용 중이라면 `limine-scan`을 실행해서 Windows를 추가하세요. [듀얼 부팅](04-dual-boot-install.md#choosing-your-os-at-boot)을 참조하세요.

### Windows에서 BitLocker 복구 키를 요구함

이는 BitLocker가 활성화된 Windows를 Omarchy의 부팅 메뉴에서 시작할 때 발생합니다. 대신 컴퓨터 자체의 부팅 메뉴에서 시작하세요. [듀얼 부팅](04-dual-boot-install.md#turning-bitlocker-back-on)을 참조하세요.

### Secure Boot 설정이 실패하거나 오류가 보고됨

[Secure Boot 문제 해결 표](49-security.md#troubleshooting)를 참조하세요.

## 업데이트

### 업데이트로 시스템이 망가짐

업데이트 직전에 찍힌 스냅샷으로 롤백하세요. [시스템 스냅샷](48-system-snapshots.md)을 참조하세요. 그래도 해결되지 않으면 `omarchy debug`를 실행하고 _Upload log_를 선택한 뒤 [Discord](https://omarchy.org/discord)의 #omarchy-help에 링크를 공유하세요. 최후의 수단으로 `omarchy reinstall`을 실행하면 모든 기본 패키지와 설정이 복원되며, 직접 변경한 설정은 덮어씌워집니다. [기본값으로 재설정](44-dotfiles.md#resetting-to-the-defaults)을 참조하세요.

## 로그인

### 로그인 또는 sudo에서 비밀번호가 거부됨

아마 비밀번호를 열 번 잘못 입력해서 잠겼을 것입니다. 잠금은 2분 뒤에 자동으로 해제됩니다.

다른 관리자 계정이 있으면 `Ctrl + Alt + F2`를 눌러 텍스트 콘솔에서 해당 계정으로 로그인한 뒤 `sudo faillock --reset --user <your-username>`을 실행하세요. 그렇지 않으면 잠금이 해제될 때까지 기다린 뒤 다시 시도하세요.

### 비밀번호는 맞는데 로그인 화면으로 돌아옴

비밀번호가 올바른데도 세션 환경 파일이 깨져 있으면 데스크톱이 시작되지 않을 수 있습니다. 특히 `~/.config/uwsm/env.d/`를 편집한 뒤라면 이를 확인해 볼 가치가 있습니다.

`Ctrl + Alt + F2`를 누르고 평소 사용하는 사용자 이름과 비밀번호로 로그인한 뒤, 현재 부팅의 사용자 저널을 검사하세요.

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

env 출력 표시를 찾을 수 없다는 메시지가 나타나기 직전에 `bad substitution`처럼 환경 파일 중 하나의 이름을 언급하는 오류를 찾으세요. 다시 로그인하기 전에 해당 파일을 `env.d` 밖으로 이동하세요. 예를 들어 오류에서 `99-custom`을 언급한다면 다음과 같이 하세요.

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

데스크톱을 시작하는 세션 관리자인 UWSM은 구문 오류가 있는 파일을 건너뛰지만, `bad substitution`처럼 파일이 실행될 때만 나타나는 치명적인 오류는 여전히 데스크톱 시작을 막을 수 있습니다. `/home`은 롤백되지 않으므로 시스템 스냅샷 롤백으로는 이러한 파일이 복구되지 않습니다.

로그인할 수 있게 되면 저장된 복사본을 고친 뒤 원래 위치로 되돌리세요. `sh -n`은 파일을 실행하지 않고 구문 오류를 잡아내지만, 파일을 source할 때 발생하는 모든 오류를 잡아낼 수는 없습니다. 변경 사항을 테스트하는 동안에는 작동하는 터미널을 열어 두세요.

### 데스크톱이 시작되지 않거나, 데스크톱을 실행하기에 컴퓨터의 메모리가 너무 부족함

Tiny는 창 관리자를 제외한 모든 것을 제거한 Omarchy입니다. 단축키와 실제 창을 사용할 수 있는 Hyprland, 작업 공간, 시계, 배터리를 표시하는 작은 상태 표시줄, 그리고 `Super + Space`로 앱을 열고 재부팅하거나 종료할 수 있는 작은 실행기가 제공됩니다. 상단 바, 패널, 알림, 애니메이션은 꺼진 상태로 유지됩니다.

Tiny가 필요한 경우는 두 가지입니다. 전체 데스크톱이 실행되지 않을 때 다시 진입하는 방법으로 사용하거나, 메모리가 매우 부족한 컴퓨터(2 GB 노트북, Raspberry Pi)에서 실행하거나, 로컬 모델처럼 하나의 작업에 모든 메모리를 할당해야 하는 컴퓨터에서 실행하는 경우입니다.

데스크톱이 고장 났을 때 한 번만 부팅해서 진입하려면 다음과 같이 하세요.

1. 컴퓨터가 시작될 때 부팅 메뉴를 불러오세요. systemd-boot에서는 `Space`를 길게 누르세요. Limine에서는 나타나는 즉시 아무 키나 누르세요. (`omarchy boot backend`는 시스템이 정상적으로 작동하던 시절에 어떤 부트로더를 사용하는지 알려줬습니다. 모른다면 둘 다 시도해 보세요.)
2. systemd-boot에서는 _Tiny Omarchy_를 선택하세요. Limine에서는 Omarchy 항목에서 `e`를 누르고 커널 명령줄 끝에 `omarchy.tiny`를 추가하세요.
3. 로그인하고 터미널을 열고 고장 난 부분을 고치세요. 다음 부팅에서는 다시 전체 데스크톱으로 돌아갑니다.

별도로 지시할 때까지 Tiny에 머무르려면 다음과 같이 하세요.

1. System 메뉴(`Super + Escape`)를 열고 `Ctrl`을 길게 누르면 _Reboot_가 _Reboot into Tiny_로 바뀝니다. 또는 `omarchy system tiny on`을 실행하세요.
2. 돌아오려면 `omarchy system tiny off`를 실행하세요. 그러면 전체 데스크톱으로 재부팅됩니다.

`omarchy system tiny status`는 현재 어떤 모드에 있는지, 다음 부팅 때는 어떤 모드가 될지 알려줍니다.

Tiny에서는 보통 이러한 기능을 담당하는 구성 요소가 실행되지 않기 때문에 몇 가지 사항이 다르게 작동합니다.

- `Super + Ctrl + L`로 잠그거나, 덮개를 닫거나, 절전하면 로그인 화면으로 로그아웃됩니다. 컴퓨터가 유휴 상태일 때는 아무것도 잠기지 않습니다.
- 알림이 없습니다.
- Wi-Fi와 Bluetooth는 터미널에서 설정합니다. Wi-Fi는 `nmtui`를 사용하고, Bluetooth는 `omarchy bluetooth`를 사용하기 전에 `omarchy bluetooth start`로 Bluetooth를 켜세요.
- 비밀번호 프롬프트를 띄울 만한 모든 작업은 대신 터미널에서 `sudo`가 필요합니다.
- 테마는 `omarchy theme set`으로 변경합니다.

## 키보드 및 디스플레이

### 모든 Super 단축키가 작동을 멈춤

일부 ASUS ROG 및 TUF 노트북에서는 `Fn + Super`가 실수로 누르기 쉬운 조합으로, 펌웨어 Windows 키 잠금을 켜고 끕니다(게임 중 실수로 게임을 나가는 것을 방지하기 위한 기능). 화면에는 아무런 표시도 나타나지 않습니다. 잠금이 켜져 있는 동안에는 Super가 아무 신호도 보내지 않으므로 Super를 사용하는 모든 Omarchy 단축키가 그냥 멈추고, Hyprland가 고장 난 것처럼 보입니다.

`~/.config/hypr/`를 파헤치기 전에 `Fn + Super`를 한 번 누르고, 그래도 Super가 돌아오지 않으면 잠금을 켠 상태로 두지 않도록 다시 한 번 누르세요. 이는 F키 행의 동작만 바꾸는 Fn-lock과는 다릅니다.

### 일부 앱이 화면에 너무 크게 표시됨

GTK 및 X11 앱은 처음에는 2x 디스플레이에 맞게 그려집니다. 1x 디스플레이를 사용 중이라면 디스플레이 패널(`Super + Ctrl + D`)에서 해당 디스플레이에 대해 1x를 선택한 뒤, 너무 크게 표시되는 앱을 다시 시작하세요. [모니터](34-monitors.md#when-some-apps-come-out-oversized)를 참조하세요.

Spotify에서는 `Ctrl + Minus`로 UI를 축소할 수 있고(`Ctrl + Plus`로 확대할 수 있습니다).

## 하드웨어

### 하드웨어가 모두 제대로 작동하고 있나요?

터미널에서 `omarchy rollcall`을 실행하세요. 새 하드웨어나 특이한 하드웨어에서 누락되기 쉬운 항목들을 검사하고, 각각에 대해 이유와 함께 pass, fail 또는 skip을 알려줍니다.

| 검사 | 통과 조건 |
| --- | --- |
| `wifi` | Wi-Fi 어댑터에 드라이버가 있고 NetworkManager가 이를 사용할 수 있음 |
| `bluetooth` | Bluetooth 컨트롤러에 드라이버가 있고 전원이 켜져 있음 |
| `audio-output` | 스피커나 헤드폰이 사운드 시스템에 도달함 |
| `audio-input` | 내장 마이크도 마찬가지임(노트북) |
| `panel` | 내장 화면이 연결되어 있음(노트북) |
| `backlight` | 내장 화면의 밝기를 설정할 수 있음(노트북) |
| `touchpad` | 내장 터치패드가 감지됨(노트북) |
| `graphics` | 데스크톱이 CPU가 아닌 GPU로 그려짐 |
| `battery` | 배터리 충전량과 상태를 읽을 수 있음 |
| `services` | 실패한 시스템 서비스가 없음 |

컴퓨터에 없는 하드웨어는 건너뛰고, 직접 끈 무선 장치도 건너뜁니다. 작동하는 드라이버 없이 하드웨어가 존재하면 실패입니다.

`omarchy rollcall wifi bluetooth`처럼 검사 이름을 지정하면 일부만 실행할 수 있습니다. 아무것도 변경하지 않으며 비밀번호도 필요 없습니다.

보고서에서는 네트워크 이름, 일련 번호, 사용자 이름처럼 개인적인 정보는 모두 제외하므로 [GitHub issue](https://github.com/omacom/omarchy/issues)나 Discord의 #omarchy-help에 바로 붙여넣을 수 있습니다.

### Wi-Fi, Bluetooth, 오디오 또는 트랙패드가 갑자기 작동을 멈춤

재부팅하기 전에, 문제가 있는 구성 요소만 따로 다시 시작해 보세요. Omarchy 메뉴(`Super + Space`)의 _Update > Hardware_에는 Wi-Fi, Bluetooth, Audio, Trackpad가 있으며, 이 중 하나를 다시 로드하면 "5분 전에는 됐는데" 하는 상황의 대부분이 해결됩니다. 다시 연결되지 않는 Bluetooth 헤드셋, 절전 후 작동하지 않는 트랙패드, 모니터를 분리했을 때 사라진 소리 같은 경우입니다.

### 외부 스피커에서 소리가 나지 않음

아마 기본 출력으로 설정되지 않았기 때문일 것입니다. 상단 바 오른쪽의 스피커 아이콘을 클릭하면 볼륨 패널이 열리고, 여기서 출력 장치를 선택할 수 있습니다(앱별 볼륨을 믹싱할 수도 있습니다).

### 노트북 스피커 소리가 이상함

일부 노트북에서는 Omarchy가 내장 스피커의 주파수 응답을 보정하는 스피커 튜닝을 자동으로 적용합니다. `omarchy audio tuning status`는 사용 중인 컴퓨터에서 튜닝이 활성화되어 있는지 알려주고, 스피커의 원래 소리를 듣고 싶다면 `omarchy audio tuning off`로 끌 수 있습니다.

### 절전 또는 최대 절전이 안정적으로 작동하지 않음

모든 하드웨어가 잘 자는 것은 아닙니다. `omarchy toggle suspend`로 절전을 숨길 수 있고 `omarchy hibernation remove`로 최대 절전을 제거할 수 있습니다. [전원, 절전 및 최대 절전](37-system-sleep.md)을 참조하세요.

### Intel Mac의 카메라가 나타나지 않음

Mac이 온라인 상태가 되면 펌웨어가 한 번 다운로드됩니다. [FaceTime HD 카메라](05-mac-support.md#the-facetime-hd-camera)를 참조하세요.

## 앱

### SSH agent 또는 CLI용 1Password 인증 프롬프트가 나타나지 않음

가능한 이유는 두 가지입니다.

1. 하드웨어 가속이 꺼져 있습니다. 풍부한 승인 프롬프트가 나타나려면 1Password에서 _Settings > Advanced > Use Hardware Acceleration_이 켜져 있어야 합니다. 이 설정이 작동하려면 재부팅이 필요합니다.
2. 부팅 후 1Password를 실행한 적이 없습니다. 이를 시작하면 프롬프트가 나타납니다.

![Use Hardware Acceleration이 선택된 1Password의 Advanced 설정](images/troubleshooting-1password.webp)
