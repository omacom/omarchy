# 보안

Omarchy는 보안을 극도로 진지하게 다룬다. 이것은 잃어버리면 보안 비상사태로 이어질 수 없는 컴퓨터로, _진짜 세상_에서 _진짜 일_을 하는 데 사용할 수 있는 운영체제로 만들어졌다. 아무것도 설정할 필요 없이, 처음부터 바로 이런 상태다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화한다.** 표준 Linux 디스크 암호화인 LUKS를 사용한다. 컴퓨터를 잃어버리거나 도난당하면 디스크 비밀번호가 파일을 보호한다. 오래된 설치는 암호화 없이 설정되었을 수 있다.
- **방화벽이 켜져 있다.** 집 네트워크에 필요한 최소한을 제외한 모든 들어오는 트래픽이 차단된다. [방화벽](#the-firewall)을 참조하라.
- **보안 수정이 빠르게 도착한다.** Omarchy의 기반인 배포판 Arch는 롤링 배포판이므로, 모든 취약점에 대한 수정은 패키징되는 즉시 사용할 수 있다. `omarchy update`를 실행하면 바로 받는다.
- **소프트웨어는 짧은 출처 목록에서만 온다.** [소프트웨어가 어디서 오는지](#where-your-software-comes-from)를 참조하라.

이 장의 나머지는 당신이 바꿀 수 있는 것들에 관한 것이다: 비밀번호, 컴퓨터가 언제 비밀번호를 묻는지, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot. 지문 및 FIDO2 로그인은 [하드웨어 인증](38-hardware-authentication.md)을 참조하라.

## 비밀번호 변경

암호화된 설치에는 비밀번호가 두 개 있다: 하나는 부팅 시 드라이브를 잠금 해제하고, 다른 하나는 로그인과 `sudo`를 위한 것이다. 설정 과정에서 둘을 같게 만들고, Omarchy 메뉴(`Super + Space`)의 _Update > Password_가 둘을 함께 변경하므로 계속 같게 유지된다. 현재 드라이브 비밀번호를 먼저 묻고, 그다음 새 비밀번호를 묻고, 드라이브 비밀번호를 변경한 뒤 로그인 비밀번호를 그에 맞게 설정한다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 변경한다.
- 변경이 중단되면 _Update > Password_를 다시 실행하라. 지금 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 마무리한 뒤 로그인 비밀번호를 그것으로 설정한다.
- 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy drive password`를 실행하라.

## 비밀번호 없는 sudo

`sudo`가 묻는 것을 멈추기를 원할 때가 있다. AI 에이전트가 당신을 대신해 긴 시스템 작업을 하고 있을 때가 가장 흔하다. _Setup > Security > Passwordless Sudo_는 접근을 얼마나 오래 허용할지 묻는다: **15분**, **1시간**, **1일**, 또는 **영구적으로**. 접근이 활성화되어 있는 동안 상단 바의 다른 표시기 옆에 빨간 경고 아이콘이 나타난다. 그것을 클릭하거나 명령을 다시 실행하면 접근이 꺼진다. `omarchy security passwordless sudo 30`으로 자신만의 분 수(1부터 1440까지)를 전달할 수도 있고, `omarchy security passwordless sudo permanent`를 사용할 수도 있다.

시간 제한 접근은 자동으로 만료되며, 마감 기한을 넘긴 절전 모드에서 깨어난 직후에도 즉시 만료된다. 컴퓨터를 재시작하면 일찍 종료된다. 영구 접근은 재부팅 후에도 유지되며, 비활성화할 때까지 계속 켜져 있다.

Omarchy 업데이트가 시간 제한 접근을 일찍 종료시킬 수 있다. 그리고 명령이 권한 부여 또는 정리 오류를 보고하면, 다시 시도하기 전에 그 오류를 해결하라: 오류가 났다고 해서 비밀번호 없는 접근이 꺼졌다는 뜻은 아니다.

이 점은 냉정하게 봐야 한다: 켜져 있는 동안, 당신의 사용자로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있다. 그게 바로 목적이자, 바로 위험이다.

## 비밀번호 없는 로그인

디스크 비밀번호를 입력할 사람이 아무도 없이 시작해야 하는 컴퓨터도 있다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣어, 컴퓨터가 **다음 부팅**, **다음 3번의 부팅**, 또는 **항상** 데스크톱으로 바로 부팅하게 한다. 절전 모드에서 깨어날 때도 비밀번호를 더 이상 묻지 않는다. 다시 실행해 끄면 디스크에서 키가 제거된다.

켜져 있는 동안, 암호화는 컴퓨터를 가져가는 사람으로부터 더 이상 컴퓨터를 보호하지 않는다: 키가 함께 따라가기 때문이다. 필요한 동안만 켜 두어라. (그런 컴퓨터를 손대지 않고 설치하는 방법은 [무인 설치](06-unattended-installs.md)를 참조하라.)

## SSH 에이전트

SSH 키에 패스프레이즈가 있으면, `ssh`나 `git push`를 할 때마다 그것을 묻는다. SSH 에이전트는 잠금 해제된 키를 대신 보관하므로 패스프레이즈를 한 번만 입력하면 된다. Omarchy는 기본적으로 하나를 실행하지 않지만, 켜는 것은 한 단계면 된다:

1. Omarchy 메뉴에서 _Setup > Security > SSH Agent_를 선택한다.
2. 로그아웃했다가 다시 로그인한다. 그래야 모든 앱이 그것을 알 수 있다.

패스프레이즈가 있는 키를 처음 사용할 때 대화 상자가 그것을 묻고, 키링에 기억시켜 다시 묻지 않게 하는 선택지도 제공한다.

끄려면 _Remove > Services > SSH Agent_를 선택하고, 로그아웃했다가 다시 로그인한다.

SSH 키에 1Password를 사용한다면 이것은 필요 없다. 1Password에는 자체 에이전트가 있다.

## 방화벽

방화벽은 기본적으로 켜져 있고 모든 들어오는 트래픽을 차단하며, 몇 가지 예외가 있다:

| 들어올 수 있는 것 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| 멀티캐스트 DNS (포트 5353) | 네트워크의 프린터와 다른 기기가 서로를 찾을 수 있게 한다. 컴퓨터 이름도 거기에 알린다. |
| Ping, DHCP, UPnP 탐색 | 라우터에서 주소를 받는 것을 포함해 UFW의 표준 허용 항목 |
| Docker 컨테이너의 DNS 쿼리 | Docker가 컨테이너에 부여하는 사설 주소 범위에서 온 경우에만, 컴퓨터 자체 리졸버인 Docker 브리지 주소(172.17.0.1)에서만 허용된다 |

열려 있을 것으로 기대할 만한 두 가지가 더 잠겨 있다:

- **SSH는 꺼져 있다.** _Setup > Security > SSHD_로 켤 때까지 그렇다. 그것은 SSH 키를 승인하고, 비밀번호 로그인을 끄고, 그제야 포트 22를 연다(무차별 대입 공격에 대해 속도 제한이 적용된다).
- **Docker가 실수로 포트를 전 세계에 열 수 없다.** Omarchy는 컨테이너가 노출되지 않게 유지하기 위해 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용한다.

## 소프트웨어가 어디서 오는지

기본적으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만에 의존한다. AUR에서 소프트웨어를 설치할 수는 있지만 기본 설치는 그러지 않는다. 타사 브라우저 같은 소수의 선택적 설치만 AUR에서 가져온다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 DDoS 보호 뒤에 있는 Cloudflare의 CDN에 호스팅되어 있어 계속 사용할 수 있다. 모든 것은 서명되어 있다. [서명 키](#signing-keys)를 참조하라.

## 이미 사용한 컴퓨터 넘기기

컴퓨터를 다른 사람에게 넘긴다면 다시 설치할 필요가 없다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 요청하면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하라.

그러면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 추가한 모든 패키지와 시스템 변경이 버려지며, 컴퓨터의 신원이 지워진다: 네트워크 연결, 호스트 키 등 모든 것이 그렇다. 다시 올라오는 것은 첫 부팅 때의 설정 마법사로, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되어 있으며, 그 비밀번호는 드라이브가 암호화되어 있으면 드라이브도 잠금 해제한다.

먼저 알아야 할 세 가지가 있다:

- 이것은 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 작동하므로, Omarchy ISO로 설치한 컴퓨터에서만 사용할 수 있다.
- 공장 초기화는 보안 삭제가 아니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 그 자리에 있던 것을 다시 암호화하지 않고 비밀번호만 변경한다. 데이터가 민감했다면, 다시 설치하고 컴퓨터를 넘기기 전에 드라이브 제조업체의 보안 삭제 절차를 사용하라.
- Secure Boot를 켰다면, 초기화 전에 [그것을 꺼라](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 옮겨진 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자는 Secure Boot를 처음부터 설정한다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있다. 모든 ISO 서명과 Omarchy repo 패키지를 위한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 그것이 들어 있으며, 앞으로의 키 변경이 컴퓨터에 도달하는 방식이기도 하다.

모든 ISO 릴리스의 서명은 해당 URL에 `.sig`를 붙여 찾을 수 있다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`가 그렇다. 중국판 ISO는 대신 `omarchy-cn`으로 시작한다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`가 그렇다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 그것들이 서명되었는지 확인하게 하므로, 변조된 것은 부팅 시 로드될 수 없다. 일상적인 사용에는 필요 없지만, [Fortnite](23-gaming.md#fortnite) 같은 일부 게임에는 필요하다.

대부분의 Intel 및 AMD PC에서 작동하고, TPM 2.0, ARM SMMU, 그리고 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)이 있는 UEFI ARM64 컴퓨터에서도 작동한다. Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 사용할 수 없다. ZBook에는 Secure Boot와 충돌하는 절전 모드 우회 방법이 필요하다.

가장 쉽게 설정하는 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_로, 아래의 모든 과정을 안내하고 재부팅할 때마다 다시 열린다. 그 메뉴 항목이 없다면, 이 설치에서는 Secure Boot를 사용할 수 없다. 아래 단계는 같은 것을 손으로 하는 방법이다.

여러 단계는 예전에는 BIOS라고 불렸던 펌웨어 설정 화면인 UEFI 설정에서 이루어진다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 재시작한다.

### 시작하기 전에

포기해야 하는 것을 알아 두어라:

- Secure Boot가 켜져 있는 동안 최대 절전 모드는 작동하지 않는다.
- 일부 오래된 스냅샷은 복원할 수 없다.

그런 다음 다음 각각을 확인하라:

- **BitLocker가 있는 Windows인가?** UEFI 설정에서 무엇이든 변경하기 전에 [BitLocker를 일시 중단하라](#windows-and-bitlocker).
- **최신 상태인가?** `omarchy update`를 실행하고, 요청하면 재부팅하라.
- **TPM 2.0과 IOMMU가 켜져 있는가?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 불린다)과, 기기가 메모리에서 도달할 수 있는 범위를 막아 주는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜라.
- **Secure Boot 키를 지울 수 있는가?** UEFI 설정이 그것을 허용해야 한다. 많은 Razer Blades 같은 일부 노트북은 허용하지 않아 아직 Secure Boot를 사용할 수 없다.
- **MBR 디스크에서 여전히 Limine을 사용하고 있는가?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하려면, EFI 시스템 파티션을 담고 있는 디스크가 GPT를 사용해야 한다. 전환 과정은 MBR(`dos`)을 발견하면 변경을 하기 전에 중단한다.
- **어떤 부트로더인가?** `omarchy boot backend`를 실행하라. `limine`이라고 나오면 아래 단계가 아니라 메뉴를 사용해야 하는데, 그것은 먼저 컴퓨터를 Secure Boot가 필요한 부트로더인 systemd-boot로 옮기기 때문이다. 그것은 재부팅 두 번이 필요하고 되돌릴 수 없다. 이 이동은 오래된 스냅샷을 삭제하고, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하라.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인한다.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것이다. 문제를 보고하면 그것을 수정하고([문제 해결](#troubleshooting) 참조) 검사를 다시 실행하라.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰어라. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 중단하고 그 키를 관리하는 사람에게 확인하라. 그것들을 지우면 다른 운영체제가 부팅되지 않을 수 있다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 뒤 저장하고 종료하라.

3. Omarchy로 돌아와 Secure Boot 키를 등록한다:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고, Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하라. **Clear All Secure Boot Keys** 직후의 첫 부팅에서는 (UEFI로 직접 들어가도) HP 펌웨어가 새로 등록한 키를 한 번 지울 수 있다; UEFI에 여전히 **Platform Key: Not Enrolled**라고 표시되면 저장하지 않고 종료하고, 한 번 더 다시 등록한 뒤 UEFI에서 **Secure Boot**를 활성화하라. 다른 모델에서는 정상적으로 재부팅하라.

4. 대부분의 컴퓨터는 이 뒤에 스스로 Secure Boot를 켠다. 그렇지 않다면 UEFI 설정에서 그것을 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라.

5. 작동하는지 확인한다. 모든 줄이 `PASS`라고 나와야 한다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [그것을 다시 켜라](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 선택지를 선택하라. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마라. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터의 설명서를 확인하라.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택한다. Custom Mode는 켜 둔 채로 둔다. 이후 그래픽 카드가 있는 데스크톱에서 시작 시 화면이 검게 유지되면 모니터를 대신 마더보드에 연결하라. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**가 모든 키를 지우지 않는다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택한다. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤, _Key Management > Delete All Secure Boot Variables_를 선택한다. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_를 선택한다. **Reset without saving**을 제안하면 아니요라고 답하라. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택한다. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(또는 OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤 재부팅할 때 확인한다. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 둔다. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 변경되면 복구 키를 요구할 수 있다. 그래서 Windows와 BitLocker도 함께 사용한다면, Secure Boot를 설정하는 동안 그것을 일시 중단하라. (여기서는 일시 중단으로 충분하다. Windows 옆에 Omarchy를 설치하는 것은 다르다: 그 경우에는 BitLocker가 [완전히 꺼져 있어야 한다](04-dual-boot-install.md#bitlocker).)

먼저 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하라. 그런 다음 UEFI 설정을 변경하기 전에, Windows에서 관리자 권한으로 터미널을 열고 다음을 실행하라:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면, 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하라.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용한다면, 먼저 [그것을 일시 중단하라](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정한다.
3. Omarchy로 돌아와 다음을 실행한다:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [그것을 다시 켜라](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급함 | DKMS 모듈은 컴퓨터가 스스로 빌드한 드라이버이며, Secure Boot는 그것들을 로드할 수 없다. 이름이 나온 `-dkms` 패키지와 `/var/lib/dkms`에 남은 그 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하라. Xbox 컨트롤러는 `omarchy install gaming xbox-controllers`를 실행하라. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하며 업데이트에서 제외되어 있지 않아야 한다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜라. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하라. |
| IOMMU를 사용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜라. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하라. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있다. 새 키로 설정하고 있다면 **모든** Secure Boot 키를 지우는 선택지를 사용하라. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했다. `sudo omarchy boot secure status`를 실행하고, `sbctl tracking` 줄에 나열된 각 경로마다 `sudo sbctl remove-file <path>`를 사용하라. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 그것을 다시 설치하라. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하라. 그런 다음 `sudo omarchy boot rebuild`를 실행하라. Omarchy의 파일에는 `sbctl sign`을 사용하지 마라. |
| 공장 초기화나 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 꺼라](#turn-off-secure-boot). |
