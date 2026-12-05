# 문제 해결

이 장은 뭔가 고장 났을 때를 위한 장이다. 아래에서 자신의 증상을 찾아보라. "어떻게 하면..." 같은 질문은 [FAQ](51-faq.md)를 보라.

여기에 없는 문제라면 터미널에서 `omarchy debug`를 실행하라. _Upload log_를 선택하고 그 링크를 [Discord](https://omarchy.org/discord)의 #omarchy-help에 공유하라. 오프라인 상태라면 _Save in current directory_를 선택하고, 다시 온라인이 되었을 때 로그를 공유하라.

## 설치 및 시작

### USB 스틱이 부팅되지 않는다

스틱으로 부팅하기 전에 UEFI 설정(펌웨어 설정 화면, BIOS라고도 한다)에서 **Secure Boot**를 끄되, **TPM 2.0**은 켜 둔 채로 두라. Secure Boot가 켜져 있으면 설치 프로그램이 시작될 수 없다. Omarchy가 설치된 뒤에는 다시 [Secure Boot를 설정](49-security.md#secure-boot)한다. [Omarchy 설치하기](02-getting-started.md)를 보라.

### 시작할 때 디스크 비밀번호를 입력할 수 없다

아마 Bluetooth 키보드를 쓰고 있을 것이다. PC에서 Bluetooth 키보드로 BIOS에 들어갈 수 없듯이, 시작할 때 디스크 비밀번호도 Bluetooth 키보드로는 입력할 수 없다. 케이블이 있는 키보드나 2.4GHz 동글을 쓰는 키보드를 사용하라. [Omarchy 설치하기](02-getting-started.md)를 보라.

### 부팅 메뉴에서 Windows가 사라졌다

`omarchy boot backend`를 실행해 어떤 부트로더를 쓰는지 확인하라. `systemd-boot`라면 컴퓨터가 시작될 때 `Space`를 누르고 있어 메뉴를 표시하고, Windows가 목록에 없으면 대신 컴퓨터 자체의 부팅 메뉴에서 Windows Boot Manager를 선택하라. `limine`이라면 `limine-scan`을 실행해 Windows를 추가하라. [듀얼 부팅](04-dual-boot-install.md#choosing-your-os-at-boot)을 보라.

### Windows가 BitLocker 복구 키를 요구한다

BitLocker가 켜진 Windows를 Omarchy의 부팅 메뉴에서 시작하면 그런 일이 생긴다. 대신 컴퓨터 자체의 부팅 메뉴에서 시작하라. [듀얼 부팅](04-dual-boot-install.md#turning-bitlocker-back-on)을 보라.

### Secure Boot 설정에 실패하거나 오류가 보고된다

[Secure Boot 문제 해결 표](49-security.md#troubleshooting)를 보라.

## 업데이트

### 업데이트로 시스템이 망가졌다

업데이트 직전에 찍힌 스냅샷으로 롤백하라: [시스템 스냅샷](48-system-snapshots.md)을 보라. 그래도 해결되지 않으면 `omarchy debug`를 실행하고, _Upload log_를 선택한 뒤 그 링크를 [Discord](https://omarchy.org/discord)의 #omarchy-help에 공유하라. 최후의 수단으로, `omarchy reinstall`은 모든 기본 패키지와 설정을 되돌리고 자신의 설정 변경 사항을 덮어쓴다. [기본값으로 재설정하기](44-dotfiles.md#resetting-to-the-defaults)를 보라.

## 로그인

### 로그인이나 sudo에서 비밀번호가 거부된다

아마 비밀번호를 열 번 틀리게 입력해 잠겼을 것이다. 잠금은 2분이 지나면 저절로 풀린다.

다른 관리자 계정이 있다면 `Ctrl + Alt + F2`를 눌러 텍스트 콘솔에서 그 계정으로 로그인하고 `sudo faillock --reset --user <your-username>`을 실행하라. 그렇지 않다면 잠금이 풀릴 때까지 기다린 뒤 다시 시도하라.

### 비밀번호는 맞는데 로그인 화면으로 돌아온다

비밀번호가 맞아도 세션 환경 파일이 깨져 있으면 데스크톱이 시작되지 않을 수 있다. 특히 `~/.config/uwsm/env.d/`를 편집한 뒤라면 이를 확인할 가치가 있다.

`Ctrl + Alt + F2`를 누르고, 평소 쓰는 사용자 이름과 비밀번호로 로그인한 뒤, 현재 부팅의 사용자 저널을 살펴보라:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

env 출력 표시를 찾지 못했다는 메시지 바로 앞에서, `bad substitution`처럼 자신의 환경 파일 중 하나를 지목하는 오류를 찾아보라. 다시 로그인하기 전에 그 파일을 `env.d` 밖으로 옮겨라. 예를 들어 오류가 `99-custom`을 지목한다면:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

데스크톱을 시작하는 세션 관리자인 UWSM은 구문 오류가 있는 파일을 건너뛰지만, `bad substitution`처럼 파일이 실행될 때만 드러나는 치명적인 오류는 여전히 데스크톱 시작을 막을 수 있다. 시스템 스냅샷 롤백으로는 이 파일들이 복구되지 않는다. `/home`은 롤백되지 않기 때문이다.

로그인할 수 있게 되면, 저장해 둔 복사본을 고친 뒤에야 다시 옮겨라. `sh -n`은 파일을 실행하지 않고 구문 오류를 잡아내지만, 파일을 소싱할 때 발생하는 모든 오류를 잡아낼 수는 없다. 변경 사항을 테스트하는 동안에는 작동하는 터미널을 열어 두라.

### 데스크톱이 시작되지 않거나, 컴퓨터 메모리가 너무 적어 데스크톱을 실행할 수 없다

Tiny는 창 관리자를 제외한 모든 것을 덜어 낸 Omarchy다. 단축키와 실제 창을 갖춘 Hyprland, 작업 공간과 시계, 배터리를 보여주는 작은 상태 표시줄, 그리고 `Super + Space`로 앱을 열고 재부팅하거나 종료할 수 있는 작은 런처를 얻는다. 상단 바, 패널, 알림, 애니메이션은 꺼진 상태로 유지된다.

Tiny가 필요한 경우는 두 가지다: 전체 데스크톱이 뜨지 않을 때 다시 들어갈 방법으로, 또는 메모리가 매우 적은 컴퓨터(2 GB 노트북, Raspberry Pi)에서 실행하거나, 로컬 모델처럼 하나의 작업에 모든 메모리를 내줘야 하는 컴퓨터에서 실행할 때다.

데스크톱이 깨졌을 때 한 번의 부팅 동안만 들어가려면:

1. 컴퓨터가 시작될 때 부팅 메뉴를 띄워라. systemd-boot에서는 `Space`를 누르고 있어라. Limine에서는 나타나자마자 아무 키나 눌러라. (`omarchy boot backend`가 모든 것이 잘 돌아가던 시절에 어떤 것을 쓰는지 알려 주었을 것이다; 모른다면 둘 다 시도해 보라.)
2. systemd-boot에서는 _Tiny Omarchy_를 선택하라. Limine에서는 Omarchy 항목에서 `e`를 누르고 커널 명령줄 끝에 `omarchy.tiny`를 추가하라.
3. 로그인하고, 터미널을 열고, 깨진 것을 고쳐라. 다음 부팅에서는 다시 전체 데스크톱이 뜬다.

달리 말할 때까지 Tiny에 머물려면:

1. System 메뉴(`Super + Escape`)를 열고, `Ctrl`을 누르고 있으면 _Reboot_가 _Reboot into Tiny_로 바뀐다. 또는 `omarchy system tiny on`을 실행하라.
2. 돌아오려면 `omarchy system tiny off`를 실행하라. 그러면 전체 데스크톱으로 재부팅된다.

`omarchy system tiny status`는 지금 어느 쪽에 있는지, 그리고 다음 부팅에서 어느 쪽이 될지를 알려 준다.

Tiny에서는 보통 그 일을 하는 부품들이 실행되고 있지 않기 때문에 몇 가지가 다르게 작동한다:

- `Super + Ctrl + L`로 잠그거나, 덮개를 닫거나, 절전하면 로그인 화면으로 로그아웃된다. 컴퓨터가 유휴 상태로 앉아 있을 때는 아무것도 잠기지 않지만, 노트북에서는 입력하거나 포인터를 움직이지 않고(스크롤, 클릭, 터치만으로는 안 된다) 10분이 지나면 화면이 꺼지고, 아무 키나 누르면 다시 켜진다. 동영상과 게임은 화면을 켜 둔 채로 유지한다.
- 알림이 없다.
- Wi-Fi와 Bluetooth는 터미널에서 설정한다: Wi-Fi는 `nmtui`로, Bluetooth는 `omarchy bluetooth`를 사용하기 전에 `omarchy bluetooth start`로 Bluetooth를 켜서 설정한다.
- 비밀번호 프롬프트를 띄울 만한 모든 것은 대신 터미널에서 `sudo`가 필요하다.
- 테마는 `omarchy theme set`으로 바꾼다.

## 키보드와 디스플레이

### 모든 Super 단축키가 작동을 멈췄다

일부 ASUS ROG 및 TUF 노트북에서는 `Fn + Super`가 놓치기 쉬운 조합으로, 펌웨어의 Windows 키 잠금을 토글한다(게임 중에 실수로 게임에서 나가지 않도록 하기 위한 것이다). 화면에는 아무것도 그 사실을 알려 주지 않는다. 잠금이 켜져 있는 동안 Super는 아무것도 내보내지 않으므로, Super를 쓰는 모든 Omarchy 단축키가 그냥 멈추고, Hyprland가 깨진 것처럼 보인다.

`~/.config/hypr/`를 파고들기 전에 `Fn + Super`를 한 번 눌러 보고, 그래도 Super가 돌아오지 않으면 잠금을 켜 둔 채로 두지 않도록 다시 한 번 눌러라. 이것은 F 키 행의 동작만 바꾸는 Fn 잠금과는 다르다.

### 일부 앱이 화면에 엄청 크게 나온다

GTK 및 X11 앱은 처음에는 2x 디스플레이용으로 그려져서 시작한다. 1x 디스플레이를 쓰고 있다면 디스플레이 패널(`Super + Ctrl + D`)에서 1x를 선택한 뒤, 너무 크게 나온 앱을 다시 시작하라. [모니터](34-monitors.md#when-some-apps-come-out-oversized)를 보라.

Spotify에서는 `Ctrl + Minus`로 UI를 줄일 수 있고(`Ctrl + Plus`로 더 크게 만들 수 있다).

## 하드웨어

### 내 하드웨어가 전부 제대로 작동하는가?

터미널에서 `omarchy rollcall`을 실행하라. 새 하드웨어나 특이한 하드웨어에서 빠지기 쉬운 것들을 검사하고, 각각에 대해 이유와 함께 통과, 실패, 또는 건너뜀을 말한다:

| 검사 | 통과 조건 |
| --- | --- |
| `wifi` | Wi-Fi 어댑터에 드라이버가 있고 NetworkManager가 그것을 사용할 수 있을 때 |
| `bluetooth` | Bluetooth 컨트롤러에 드라이버가 있고 전원이 켜져 있을 때 |
| `audio-output` | 스피커나 헤드폰이 사운드 시스템에 닿을 때 |
| `audio-input` | 내장 마이크도 그럴 때 (노트북) |
| `panel` | 내장 화면이 연결되어 있을 때 (노트북) |
| `backlight` | 내장 화면의 밝기를 설정할 수 있을 때 (노트북) |
| `touchpad` | 내장 터치패드가 감지될 때 (노트북) |
| `graphics` | 데스크톱이 CPU가 아닌 GPU로 그려질 때 |
| `battery` | 배터리 충전량과 상태를 읽을 수 있을 때 |
| `services` | 실패한 시스템 서비스가 없을 때 |

자신의 컴퓨터에 없는 하드웨어는 건너뛰고, 자신이 직접 끈 무선 장치도 마찬가지다. 작동하는 드라이버 없이 하드웨어가 있으면 실패다.

일부 검사만 실행하려면 검사 이름을 지정하라. 예: `omarchy rollcall wifi bluetooth`. 아무것도 바꾸지 않으며 비밀번호도 필요 없다.

이 보고서에는 네트워크 이름, 일련번호, 사용자 이름 같은 개인적인 정보는 빠져 있으므로, [GitHub issue](https://github.com/omacom/omarchy/issues)나 Discord의 #omarchy-help에 그대로 붙여 넣을 수 있다.

### Wi-Fi, Bluetooth, 오디오 또는 트랙패드가 갑자기 작동을 멈췄다

재부팅하기 전에, 문제가 있는 부품만 따로 다시 시작해 보라. Omarchy 메뉴(`Super + Space`)의 _Update > Hardware_에는 Wi-Fi, Bluetooth, Audio, Trackpad가 있고, 이 중 하나를 다시 불러오면 "5분 전만 해도 됐는데" 하는 상황의 대다수가 해결된다: 다시 연결되지 않는 Bluetooth 헤드셋, 절전 뒤에 죽어 버린 트랙패드, 모니터를 뽑았을 때 사라진 소리 같은 경우다.

### 외장 스피커에서 소리가 나지 않는다

아마 기본 출력으로 설정되어 있지 않기 때문일 것이다. 상단 바 오른쪽의 스피커 아이콘을 클릭하면 볼륨 패널이 열리고, 거기서 출력 장치를 선택할 수 있다(앱별 볼륨을 섞을 수도 있다).

### 노트북 스피커 소리가 이상하다

일부 노트북에서는 Omarchy가 내장 스피커의 주파수 응답을 보정하는 스피커 튜닝을 자동으로 적용한다. `omarchy audio tuning status`는 자신의 컴퓨터에서 튜닝이 활성화되어 있는지 알려 주고, 스피커의 날것 그대로의 소리를 듣고 싶다면 `omarchy audio tuning off`로 끌 수 있다.

### 절전이나 최대 절전 모드가 안정적으로 작동하지 않는다

모든 하드웨어가 잘 자는 것은 아니다. `omarchy toggle suspend`로 절전을 숨길 수 있고 `omarchy hibernation remove`로 최대 절전 모드를 제거할 수 있다. [전원, 절전 및 최대 절전 모드](37-system-sleep.md)를 보라.

### Intel Mac의 카메라가 나타나지 않는다

그 펌웨어는 Mac이 온라인이 된 뒤 한 번 다운로드된다. [FaceTime HD 카메라](05-mac-support.md#the-facetime-hd-camera)를 보라.

## 앱

### 1Password의 SSH agent나 CLI용 인증 프롬프트가 나타나지 않는다

가능한 이유는 두 가지다:

1. 하드웨어 가속이 꺼져 있다. 풍부한 승인 프롬프트가 나타나려면 1Password에서 _Settings > Advanced > Use Hardware Acceleration_이 켜져 있어야 한다. 이것이 작동하기 시작하려면 재부팅이 필요하다.
2. 부팅한 뒤 1Password를 실행한 적이 없다. 실행하면 프롬프트가 나타난다.

![Use Hardware Acceleration에 체크된 1Password의 Advanced 설정](images/troubleshooting-1password.webp)
