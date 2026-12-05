# 보안

Omarchy는 보안을 극도로 진지하게 취급한다. 이것은 _실제 세상_에서 _실제 업무_를 하는 데 쓸 수 있는 운영체제를 지향하며, 노트북을 잃어버리는 일이 보안 비상사태로 이어져서는 안 된다. 아무것도 직접 설정하지 않아도 처음부터 다음과 같다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화한다.** 표준 Linux 디스크 암호화인 LUKS를 사용한다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 지켜준다. 오래된 설치는 암호화 없이 설정되었을 수 있다.
- **방화벽이 켜져 있다.** 가정용 네트워크에 필요한 최소한의 것을 제외하고 들어오는 모든 트래픽이 차단된다. [방화벽](#the-firewall)을 보라.
- **보안 수정이 빠르게 도착한다.** Omarchy가 기반으로 삼는 배포판 Arch는 롤링 배포판이라, 취약점에 대한 수정이 패키지로 나오자마자 이용할 수 있다. `omarchy update`를 실행하면 바로 적용된다.
- **소프트웨어는 짧은 출처 목록에서만 온다.** [소프트웨어가 어디서 오는지](#where-your-software-comes-from)를 보라.

이 장의 나머지는 바꿀 수 있는 것들에 관한 것이다: 비밀번호, 컴퓨터가 언제 비밀번호를 묻는지, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot. 지문 및 FIDO2 로그인에 대해서는 [하드웨어 인증](38-hardware-authentication.md)을 보라.

## 비밀번호 변경하기

암호화된 설치에는 비밀번호가 두 개 있다: 하나는 부팅 시 드라이브를 잠금 해제하고, 다른 하나는 로그인과 `sudo`에 쓴다. 설정 과정에서 둘을 같게 만들며, Omarchy 메뉴(`Super + Space`)의 _Update > Password_는 둘을 함께 바꿔 계속 같게 유지한다. 현재 드라이브 비밀번호를 묻고, 이어서 새 비밀번호를 물은 뒤, 드라이브 비밀번호를 바꾸고 로그인 비밀번호를 그에 맞게 설정한다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 바꾼다.
- 변경이 중단되면 _Update > Password_를 다시 실행하라. 지금 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 끝낸 뒤, 로그인 비밀번호를 그 비밀번호로 설정한다.
- 다른 암호화 드라이브의 비밀번호를 바꾸려면 터미널에서 `omarchy drive password`를 실행하라.

## 비밀번호 없는 sudo

때로는 `sudo`가 묻는 것을 멈추길 바랄 때가 있는데, 가장 흔한 경우는 AI 에이전트가 긴 시간 동안 대신 시스템 작업을 할 때다. _Setup > Security > Passwordless Sudo_는 접근을 얼마나 허용할지 묻는다: **15분**, **1시간**, **1일**, 또는 **영구**. 접근이 활성화되어 있는 동안 상단 바의 다른 표시기 옆에 빨간 경고 아이콘이 나타난다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 접근이 꺼진다. `omarchy sudo passwordless 30`처럼 1부터 1440 사이의 분 수를 직접 넘길 수도 있고, `omarchy sudo passwordless permanent`를 쓸 수도 있다.

시간 제한 접근은 자동으로 만료되며, 마감 시한을 넘겨 절전 상태에서 깨어난 직후에도 마찬가지다. 컴퓨터를 재시작하면 일찍 종료된다. 영구 접근은 재부팅 후에도 유지되며 직접 끌 때까지 활성화 상태로 남는다.

Omarchy 업데이트로 시간 제한 접근이 일찍 종료될 수 있다. 그리고 명령이 권한 부여 또는 정리 오류를 보고하면 다시 시도하기 전에 그 오류를 해결하라: 오류가 났다고 해서 비밀번호 없는 접근이 꺼진 것은 아니다.

이 점은 냉정하게 봐야 한다: 켜져 있는 동안에는 사용자 계정으로 실행되는 모든 것이 묻지도 않고 root로서 무엇이든 할 수 있다. 그것이 바로 이 기능의 목적이며, 동시에 바로 그 위험이다.

## 비밀번호 없는 로그인

어떤 컴퓨터는 디스크 비밀번호를 입력할 사람이 그 자리에 없어도 시작해야 한다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣어, 컴퓨터가 **다음 부팅**, **다음 3회 부팅**, 또는 **항상** 데스크톱까지 바로 부팅되게 한다. 잠자기에서 깨어날 때도 비밀번호를 더 이상 묻지 않는다. 다시 실행하면 꺼지며, 디스크에서 키가 제거된다.

켜져 있는 동안에는 누군가 컴퓨터를 가져가도 암호화가 더 이상 컴퓨터를 지켜주지 않는다: 키가 컴퓨터와 함께 이동하기 때문이다. 필요한 동안에만 켜 두라. (그런 컴퓨터를 손대지 않고 설치하는 방법은 [무인 설치](06-unattended-installs.md)를 보라.)

## SSH 에이전트

SSH 키에 암호 문구가 있으면 `ssh`나 `git push`를 할 때마다 묻는다. SSH 에이전트는 잠금 해제된 키를 대신 들고 있어 암호 문구를 한 번만 입력하면 된다. Omarchy는 기본으로 에이전트를 실행하지 않지만, 켜는 것은 한 단계면 된다:

1. Omarchy 메뉴에서 _Setup > Security > SSH Agent_를 선택한다.
2. 로그아웃했다가 다시 로그인해 모든 앱이 이를 알게 한다.

암호 문구가 있는 키를 처음 쓸 때는 암호 문구를 묻는 대화상자가 나타나며, 키링에 기억해 두어 다시 묻지 않게 하는 선택지도 함께 나타난다.

끄려면 _Remove > Services > SSH Agent_를 선택하고 로그아웃했다가 다시 로그인하라.

SSH 키에 1Password를 쓴다면 이것은 필요 없다. 1Password에는 자체 에이전트가 있다.

## 방화벽

방화벽은 기본으로 켜져 있어 들어오는 모든 트래픽을 차단하되, 몇 가지 예외가 있다:

| 들어올 수 있는 것 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| Multicast DNS (포트 5353) | 네트워크상의 프린터와 다른 기기들이 서로를 찾을 수 있게 한다. 그곳에 컴퓨터 이름도 알린다. |
| Ping, DHCP, UPnP 탐색 | 라우터에서 주소를 받는 것을 포함하는 UFW의 표준 허용 항목 |
| Docker 컨테이너의 DNS 쿼리 | Docker가 컨테이너에 부여하는 사설 주소 범위에서, Docker 브리지 주소(172.17.0.1)에 있는 컴퓨터 자체의 리졸버에서만 허용됨 |

열려 있을 것으로 기대할 수 있지만 잠겨 있는 것이 두 가지 더 있다:

- **SSH는 꺼져 있다.** _Setup > Security > SSHD_로 켜기 전까지는 그렇다. 그 메뉴는 SSH 키를 승인하고, 비밀번호 로그인을 끄고, 그제야 포트 22를 연다(무차별 대입에 대비해 속도 제한이 걸린다).
- **Docker가 실수로 포트를 전 세계에 열 수 없다.** Omarchy는 컨테이너가 노출되지 않게 하는 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용한다.

## 소프트웨어가 어디서 오는지

기본으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지에만 의존한다. AUR에서 소프트웨어를 설치할 수는 있지만 기본 설치는 그러지 않는다. 타사 브라우저 같은 몇 가지 선택 설치만 AUR에서 가져온다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 Cloudflare의 CDN에 호스팅되며 DDoS 보호 뒤에 있어 계속 이용할 수 있다. 모든 것은 서명되며, [서명 키](#signing-keys)를 보라.

## 이미 사용한 컴퓨터를 다른 사람에게 넘기기

컴퓨터를 다른 사람에게 넘긴다고 해서 다시 설치할 필요는 없다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 묻는다면 드라이브 암호화 비밀번호를 입력한 뒤, 재부팅하라.

그렇게 하면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 추가한 모든 패키지와 시스템 변경이 버려지며, 컴퓨터의 정체성이 지워진다: 네트워크 연결, 호스트 키 등 모든 것이 그렇다. 다시 올라오는 것은 첫 부팅 때의 설정 마법사로, 새 소유자가 자기 이름과 비밀번호를 입력할 준비가 되어 있으며, 드라이브가 암호화되어 있으면 그 비밀번호로 드라이브도 잠금 해제된다.

먼저 알아 둘 세 가지:

- 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 동작하므로, Omarchy ISO로 설치한 컴퓨터에서만 이용할 수 있다.
- 공장 초기화는 보안 삭제가 아니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 재암호화 없이 비밀번호만 바꾼다. 데이터가 민감했다면 다시 설치해 컴퓨터를 넘기기 전에 드라이브 제조업체의 보안 삭제 절차를 사용하라.
- Secure Boot를 켰다면 초기화 전에 [끄라](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 옮긴 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자가 Secure Boot를 처음부터 설정한다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있다. 모든 ISO 서명과 Omarchy 저장소 패키지의 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 들어 있으며, 앞으로 키가 바뀔 때 컴퓨터에 도달하는 경로가 바로 그 패키지다.

어떤 ISO 릴리스의 서명이든 그 URL에 `.sig`를 붙이면 찾을 수 있다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`와 같다. 중국판 ISO는 대신 `omarchy-cn`으로 시작한다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`와 같다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명되었는지 확인하게 하여, 변조된 것은 부팅 시 로드될 수 없게 한다. 일상적인 사용에는 필요 없지만, [Fortnite](23-gaming.md#fortnite) 같은 일부 게임에는 필요하다.

대부분의 Intel 및 AMD PC에서 동작한다. ARM 컴퓨터(RTX Spark 노트북, DGX Spark, Snapdragon 노트북, Raspberry Pi), Mac, Steam Deck, HP ZBook Ultra G3a 16에서는 이용할 수 없다. ZBook에는 Secure Boot와 충돌하는 잠자기 우회 방법이 필요하다.

가장 쉽게 설정하는 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_로, 아래의 모든 과정을 안내하고 재부팅할 때마다 다시 열린다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 이용할 수 없다. 아래 단계는 같은 과정을 손으로 하는 것이다.

여러 단계는 예전에 BIOS라고 불리던 펌웨어 설정 화면인 UEFI 설정에서 일어난다. `systemctl reboot --firmware-setup`는 그 화면으로 바로 재시작한다.

### 시작하기 전에

포기하게 되는 것을 알라:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 동작하지 않는다.
- 일부 오래된 스냅샷은 복원할 수 없다.

그런 다음 다음을 각각 확인하라:

- **BitLocker를 쓰는 Windows가 있는가?** UEFI 설정에서 무엇이든 바꾸기 전에 [BitLocker를 일시 중단](#windows-and-bitlocker)하라.
- **최신 상태인가?** `omarchy update`를 실행하고 요청하면 재부팅하라.
- **TPM 2.0과 IOMMU가 켜져 있는가?** UEFI 설정에서 컴퓨터 안의 보안 칩인 **TPM 2.0**(흔히 Intel PTT 또는 AMD fTPM이라고 부른다)과, 기기가 메모리에서 도달할 수 있는 범위를 차단하는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜라.
- **Secure Boot 키를 지울 수 있는가?** UEFI 설정이 허용해야 한다. 많은 Razer Blade 같은 일부 노트북은 허용하지 않아 아직 Secure Boot를 쓸 수 없다.
- **어떤 부트로더인가?** `omarchy boot backend`를 실행하라. `limine`이라고 나오면 아래 단계가 아니라 메뉴를 써야 한다. Secure Boot에 필요한 부트로더인 systemd-boot로 컴퓨터를 먼저 옮기기 때문이다. 그 과정에는 재부팅이 두 번 필요하고 되돌릴 수 없다. 이 이동은 오래된 스냅샷을 삭제하고, Windows가 부팅 메뉴에서 사라질 수 있으니, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하라.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인한다.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것이다. 문제를 보고하면 고치고([문제 해결](#troubleshooting) 참고) 검사를 다시 실행하라.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰라. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 멈추고 그 키를 관리하는 사람과 확인하라. 그 키를 지우면 다른 운영체제가 부팅되지 않을 수 있다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 뒤, 저장하고 나가라.

3. Omarchy로 돌아와 Secure Boot를 켜고 재부팅한다:

   ```bash
   sudo omarchy boot secure enable
   ```

4. 대부분의 컴퓨터는 이 뒤에 스스로 Secure Boot를 켠다. 그렇지 않다면 UEFI 설정에서 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라.

5. 동작하는지 확인한다. 모든 줄이 `PASS`라고 나와야 한다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 선택지를 고르라. **Restore Factory Keys**, **Reset All Keys**, **Reset BIOS Defaults**는 고르지 마라. 메뉴 이름은 모델마다 다르니, 찾지 못하겠으면 컴퓨터 설명서를 확인하라.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**. Custom Mode는 켜 둔 채로 둬라. 그래픽 카드가 있는 데스크톱에서 이후 시작 시 화면이 검게 유지되면 모니터를 대신 마더보드에 꽂아라. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**가 모두를 지우지 않는다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤, _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_. **Reset without saving**을 제안하면 아니요라고 답하라. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, 그런 뒤 재부팅할 때 확인하라. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 둬라. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화로, 부팅 설정이 바뀌면 복구 키를 요구할 수 있다. 그러니 BitLocker를 쓰는 Windows도 함께 쓴다면 Secure Boot를 설정하는 동안 일시 중단하라. (여기서는 일시 중단으로 충분하다. Omarchy를 Windows 옆에 설치하는 것은 다르다: 그 경우에는 BitLocker를 [완전히 꺼야](04-dual-boot-install.md#bitlocker) 한다.)

먼저 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하라. 그런 다음 UEFI 설정을 바꾸기 전에 Windows에서 관리자로 터미널을 열고 다음을 실행하라:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 이것을 실행하라.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. BitLocker를 쓰는 Windows를 쓴다면 먼저 [일시 중단](#windows-and-bitlocker)하라.
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정한다.
3. Omarchy로 돌아와 다음을 실행한다:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사가 DKMS 모듈을 언급함 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버로, Secure Boot는 그런 드라이버를 로드할 수 없다. 이름이 나온 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하라. Xbox 컨트롤러에 대해서는 `omarchy install gaming xbox-controllers`를 실행하라. 서명된 드라이버에는 `linux-omarchy`가 유일한 커널이어야 하며 업데이트에서 제외되어 있어서도 안 된다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜라. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하라. |
| IOMMU를 이용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜라. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하라. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있다. 새 키로 설정한다면 **모든** Secure Boot 키를 지우는 선택지를 사용하라. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하라. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하라. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하라. 그런 다음 `sudo omarchy boot rebuild`를 실행하라. Omarchy 파일에는 `sbctl sign`을 쓰지 마라. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 꺼라](#turn-off-secure-boot). |
