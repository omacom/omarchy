# 보안

Omarchy는 보안을 극도로 진지하게 여긴다. 이것은 분실한 노트북이 보안 비상 사태로 이어질 수 없는 _현실 세계_에서 _진짜 일_을 하는 데 사용할 수 있는 운영 체제가 되도록 만들어졌다. 당신이 아무것도 설정하지 않아도, 처음부터 다음과 같다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화한다.** 이것은 표준 Linux 디스크 암호화인 LUKS를 사용한다. 컴퓨터를 분실하거나 도난당하면 디스크 비밀번호가 파일을 보호한다. 오래된 설치는 암호화 없이 설정되었을 수 있다.
- **방화벽이 켜져 있다.** 들어오는 모든 트래픽은 홈 네트워크에 필요한 약간의 트래픽을 제외하고 차단된다. [방화벽](#the-firewall)을 보라.
- **보안 수정이 빠르게 도착한다.** Omarchy가 기반으로 하는 배포판인 Arch는 롤링 배포판이므로, 모든 취약점에 대한 수정은 패키징되는 즉시 사용할 수 있다. `omarchy update`를 실행하면 바로 받는다.
- **소프트웨어는 짧은 출처 목록에서 온다.** [소프트웨어가 어디서 오는지](#where-your-software-comes-from)를 보라.

이 장의 나머지는 당신이 바꿀 수 있는 것이다: 비밀번호, 컴퓨터가 언제 비밀번호를 묻는지, 컴퓨터를 넘겨주는 방법, 그리고 Secure Boot이다. 지문 및 FIDO2 로그인에 대해서는 [하드웨어 인증](38-hardware-authentication.md)을 보라.

## 비밀번호 변경

암호화된 설치에는 비밀번호가 두 개 있다: 하나는 부팅 시 드라이브의 잠금을 해제하고, 다른 하나는 로그인과 `sudo`용이다. 설정에서는 이 둘을 같게 만들고, Omarchy 메뉴(`Super + Space`)의 _Update > Password_가 둘을 함께 변경하므로 계속 같게 유지된다. 이것은 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브의 비밀번호를 변경한 뒤, 로그인 비밀번호를 그에 맞게 설정한다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 변경한다.
- 변경이 중단되면 _Update > Password_를 다시 실행하라. 이것은 지금 드라이브의 잠금을 해제하는 비밀번호를 묻고, 변경을 마치고, 로그인 비밀번호를 그 비밀번호로 설정한다.
- 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy drive password`를 실행하라.

## 비밀번호 없는 sudo

가끔은 `sudo`가 묻는 것을 멈추기를 원할 때가 있는데, 가장 흔하게는 AI 에이전트가 당신을 대신해 긴 시간 동안 시스템 작업을 하고 있을 때이다. _Setup > Security > Passwordless Sudo_는 얼마나 오래 접근을 허용할지 묻는다: **15분**, **1시간**, **1일**, 또는 **영구적으로**. 접근이 활성화되어 있는 동안 상단 바의 다른 표시기 옆에 빨간색 경고 아이콘이 나타난다. 접근을 끄려면 그 아이콘을 클릭하거나 명령을 다시 실행하라. `omarchy security passwordless sudo 30`으로 자신만의 분 수(1부터 1440까지)를 전달할 수도 있고, `omarchy security passwordless sudo permanent`를 사용할 수도 있다.

시간 제한 접근은 자동으로 만료되며, 기한을 넘긴 일시 중단에서 복귀한 직후에도 마찬가지이다. 컴퓨터를 재시작하면 일찍 종료된다. 영구 접근은 재부팅 후에도 살아남고, 당신이 비활성화할 때까지 계속 활성화되어 있다.

Omarchy 업데이트는 시간 제한 접근을 일찍 종료시킬 수 있다. 그리고 명령이 권한 부여 또는 정리 오류를 보고하면, 다시 시도하기 전에 먼저 해결하라: 오류가 발생했다고 해서 비밀번호 없는 접근이 꺼진 것은 아니다.

이 점은 냉정하게 보라: 이것이 켜져 있는 동안, 당신의 사용자로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있다. 그것이 바로 목적이고, 또한 바로 위험이다.

## 비밀번호 없는 로그인

어떤 컴퓨터는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 한다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터이다. _Setup > Security > Passwordless Login_은 디스크의 잠금을 해제하는 키를 부팅 이미지에 넣어, 컴퓨터가 **다음 부팅**, **다음 3회 부팅**, 또는 **항상** 데스크톱으로 바로 부팅되게 한다. 잠자기에서 깨어날 때도 비밀번호를 묻지 않게 된다. 이것을 끄려면 다시 실행하라. 그러면 디스크에서 키가 제거된다.

이것이 켜져 있는 동안, 암호화는 컴퓨터를 가져간 사람으로부터 더 이상 컴퓨터를 보호하지 않는다: 키가 컴퓨터와 함께 이동하기 때문이다. 필요한 동안만 켜 두라. (그런 컴퓨터를 손대지 않고 설치하는 방법에 대해서는 [무인 설치](06-unattended-installs.md)를 보라.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는 그 칩에 묶인 자체 SSH 키를 가질 수 있다. 비밀인 것은 당신의 컴퓨터들 사이에 절대 복사되지 않으며, 노트북을 분실한다는 것은 키 하나를 제거한다는 뜻이다. 이 컴퓨터의 공개 키를 보려면 `omarchy security ssh key`를 실행하라. 처음 실행하면 키를 하나 만든다.

이 키는 암호 문구나 프롬프트 없이 작동하고, 그 파일은 다른 어떤 컴퓨터에서도 쓸모가 없으므로, 복사해서 다른 곳에서 사용할 수 없다. 이 컴퓨터에서 당신의 사용자로 실행되는 프로그램은 그것이 실행되는 동안 여전히 그 키를 사용할 수 있다. TPM 키는 Ed25519가 아니라 ECDSA이며, GitHub와 OpenSSH 모두 이를 허용한다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못한다. 암호 문구와 함께 직접 가져오라.

컴퓨터들 사이에서 키를 사용하려면, `gh auth login`으로 로그인하여 SSH 메뉴에 Publish와 Revoke가 나타나게 하라.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish SSH Key to GitHub_를 선택하거나, `omarchy security ssh publish`를 실행하라. 이것은 아직 키가 없으면 키를 만들고, 복사하고, 추가를 위한 GitHub 페이지를 연다. 컴퓨터 이름으로 제목을 붙여 서로 구분할 수 있게 하라. 그것이 SSH를 통한 `git push`도 가능하게 한다.
2. 로그인하려는 컴퓨터에서 _Setup > Security > SSH > Allow SSH Logins_를 선택하고 GitHub에서 키를 가져오도록 선택하라.
3. 컴퓨터를 추가하거나 퇴역시킬 때는, 로그인하는 컴퓨터들에서 _Setup > Security > SSH > Sync SSH Keys from GitHub_를 선택하거나 `omarchy security ssh sync`를 실행하라. 이것은 그 이후 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거한다. 직접 추가한 키는 그대로 둔다. 각 계정은 해당 GitHub 계정 ID에 고정되므로, 다른 누군가가 언젠가 당신의 사용자 이름을 차지하더라도 동기화는 그 사람의 키를 들이지 않고 거부한다. 자신의 계정 이름을 바꾼 뒤에는 새 이름으로 동기화하라.

컴퓨터를 퇴역시키거나 분실한 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke SSH Key on GitHub_를 선택하거나 `omarchy security ssh revoke`를 실행하라. 이것은 GitHub의 내 키 페이지를 열고 이 컴퓨터의 지문을 보여주므로 올바른 키를 삭제할 수 있게 하고, 그다음 3단계에서처럼 동기화하라. GitHub 계정의 마지막 키를 삭제하면 동기화는 당신을 잠그지 않기 위해 거부하므로, `~/.ssh/authorized_keys`에서 해당 `github:` 줄을 직접 제거하라.

동기화된 계정의 모든 키가 이미 로컬 SSH 제한을 가지고 있으면, 동기화는 해당 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록한다. 제한된 키를 유지하면서 동기화를 중단하려면 그 주석을 제거하라.

GitHub는 1년 동안 그 서비스와 함께 사용되지 않은 키를 제거한다. 다른 컴퓨터들에 로그인하기만 하는 컴퓨터는 그런 식으로 사라지게 되고, 다음 동기화에서 그 접근 권한이 제거된다.

## SSH 에이전트

TPM이 있는 컴퓨터에서는 Omarchy가 처음부터 SSH 에이전트를 실행한다: 이 컴퓨터의 키를 보관하는 TPM 에이전트이다. `ssh-add`로 추가하는 다른 키는 그 뒤의 OpenSSH 자체 에이전트로 이동하므로, 하나의 에이전트가 둘 다 제공하며, 로그인당 한 번만 키의 암호 문구를 입력한다.

이전에 오래된 gcr 에이전트를 설정했다면, Omarchy는 그것을 그대로 두었다. 이동하려면 _Setup > Security > SSH > Switch SSH to TPM_을 선택한 뒤 로그아웃했다가 다시 로그인하라. 이것은 이 컴퓨터의 키를 만들고, `~/.ssh/config`가 ssh를 gcr로 보내면 그 줄을 TPM 에이전트로 가리키게 하고, 오래된 파일을 `~/.ssh/config.bak`로 유지한다. gcr가 키링에서 잠금을 해제하곤 했던 키의 잠금을 해제하려면 각 로그인 뒤에 `ssh-add path/to/private-key`를 실행하라.

SSH에 1Password를 사용하면, `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 지나쳐 보내며, `omarchy security ssh key`가 그렇게 알려준다. TPM 키를 사용하려면 그 줄을 제거하거나 둘 다 유지하라: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트가 1Password의 키에도 도달하게 하는 방법을 보여준다.

## 방화벽

방화벽은 기본으로 켜져 있으며, 몇 가지 예외를 제외하고 들어오는 모든 트래픽을 차단한다:

| 들어올 수 있는 항목 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| 멀티캐스트 DNS (포트 5353) | 네트워크에 있는 프린터와 다른 기기가 서로를 찾을 수 있게 한다. 또한 그곳에 컴퓨터 이름을 알린다. |
| Ping, DHCP, 그리고 UPnP 검색 | 라우터에서 주소를 받는 것을 포함하는 UFW의 표준 허용 항목 |
| Docker 컨테이너의 DNS 쿼리 | Docker 브리지 주소 (172.17.0.1), 즉 컴퓨터 자체 리졸버에서만 허용되며, Docker가 컨테이너에 부여하는 사설 주소 범위에서 온 경우에만 허용된다 |

열려 있을 것으로 예상할 수 있는 두 가지가 더 잠겨 있다:

- **SSH가 꺼져 있다.** _Setup > Security > SSH > Allow SSH Logins_를 통해 켤 때까지 그렇다. 이것은 SSH 키를 승인하고, 비밀번호 로그인을 끄고, 그제서야 포트 22를 연다 (무차별 대입 공격에 대해 속도 제한이 적용된다). 같은 메뉴의 _Stop SSH Logins_는 이것을 다시 끈다.
- **Docker가 실수로 포트를 세상에 열 수 없다.** Omarchy는 컨테이너가 노출되지 않게 유지하기 위해 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용한다.

## 소프트웨어가 어디서 오는지

기본적으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지에만 의존한다. AUR에서 소프트웨어를 설치할 수 있지만, 기본 설치는 그러지 않는다. 타사 브라우저와 같은 몇 가지 선택적 설치만이 AUR에서 가져온다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 Cloudflare의 CDN에 호스팅되며, 그 DDoS 보호 뒤에 있어 계속 사용할 수 있게 유지된다. 모든 것은 서명되며, [서명 키](#signing-keys)를 보라.

## 이미 사용한 컴퓨터를 넘겨주기

컴퓨터를 다른 사람에게 넘겨준다면, 다시 설치할 필요가 없다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 요청하면 드라이브 암호화 비밀번호를 입력하고, 재부팅하라.

이것은 모든 사용자 계정과 `/home`의 모든 것을 지우고, 설치 이후 당신이 만든 모든 패키지와 시스템 변경을 버리고, 컴퓨터의 정체성을 지운다: 네트워크 연결, 호스트 키 등 모든 것이다. 다시 시작되는 것은 첫 부팅의 설정 마법사이며, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되어 있다. 그 비밀번호는 드라이브가 암호화되어 있으면 그 드라이브의 잠금도 해제한다.

먼저 알아야 할 세 가지:

- 이것은 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원함으로써 작동하므로, Omarchy ISO에서 설치한 컴퓨터에서만 사용할 수 있다.
- 공장 초기화는 보안 삭제가 아니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 그곳에 있던 것을 다시 암호화하지 않고 비밀번호를 변경한다. 데이터가 민감했다면, 다시 설치하고 컴퓨터를 넘겨주기 전에 드라이브 제조업체의 보안 삭제 절차를 사용하라.
- Secure Boot를 켰다면, 초기화 전에 [Secure Boot를 끄라](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 이동한 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자가 처음부터 Secure Boot를 설정한다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있다. 모든 ISO 서명과 Omarchy 저장소 패키지의 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다 ([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이 키가 들어 있으며, 앞으로의 모든 키 변경이 당신의 컴퓨터에 도달하는 방법이기도 하다.

모든 ISO 릴리스의 서명은 해당 URL에 `.sig`를 추가하여 찾을 수 있다. 예를 들면 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`이다. 중국판 ISO는 대신 `omarchy-cn`으로 시작한다. 예를 들면 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`이다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 그것들이 서명되었는지 확인하게 하므로, 변조된 어떤 것도 부팅 시 로드될 수 없다. 일상적인 사용에는 필요하지 않지만, [Fortnite](23-gaming.md#fortnite)와 같은 일부 게임에는 필요하다.

이것은 대부분의 Intel과 AMD PC에서 작동하고, TPM 2.0, ARM SMMU, 그리고 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북과 같은)이 있는 UEFI ARM64 컴퓨터에서도 작동한다. Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 사용할 수 없다. ZBook는 Secure Boot와 충돌하는 잠자기 해결 방법이 필요하다.

가장 쉽게 설정하는 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_이며, 아래의 모든 단계를 안내하고 각 재부팅 후 다시 열린다. 그 메뉴 항목이 없으면, Secure Boot는 이 설치에서 사용할 수 없다. 아래 단계는 같은 것을 직접 수행하는 것이다.

여러 단계는 예전에 BIOS라고 불렸던 펌웨어 설정 화면인 UEFI 설정에서 이루어진다. `systemctl reboot --firmware-setup`는 그 화면으로 바로 재시작한다.

### 시작하기 전에

포기해야 할 것을 알아두라:

- Secure Boot가 켜져 있는 동안 최대 절전 모드는 작동하지 않는다.
- 일부 오래된 스냅샷은 복원할 수 없다.

그다음 각각을 확인하라:

- **BitLocker를 사용하는 Windows인가?** UEFI 설정에서 무엇이든 변경하기 전에 [BitLocker를 일시 중단하라](#windows-and-bitlocker).
- **최신 상태인가?** `omarchy update`를 실행하고, 요청하면 재부팅하라.
- **TPM 2.0과 IOMMU가 켜져 있는가?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 불림)과, 기기가 메모리에서 도달할 수 있는 범위를 울타리로 제한하는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜라.
- **Secure Boot 키를 지울 수 있는가?** UEFI 설정이 그것을 허용해야 한다. 많은 Razer Blade와 같은 일부 노트북은 허용하지 않으며, 아직 Secure Boot를 사용할 수 없다.
- **MBR 디스크에서 여전히 Limine을 사용하고 있는가?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하기 전에, EFI 시스템 파티션을 보유한 디스크는 GPT를 사용해야 한다. 전환은 MBR(`dos`)을 발견하면 변경하기 전에 중단된다.
- **어떤 부트로더인가?** `omarchy boot backend`를 실행하라. `limine`이라고 하면, 아래 단계가 아니라 메뉴를 사용해야 한다. 메뉴는 먼저 컴퓨터를 Secure Boot에 필요한 부트로더인 systemd-boot로 이동시키기 때문이다. 이것은 재부팅이 두 번 필요하고 되돌릴 수 없다. 이 이동은 오래된 스냅샷을 삭제하고, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체의 부팅 메뉴가 Windows를 시작할 수 있는지 확인하라.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하라.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것이다. 문제가 보고되면, 수정하고([문제 해결](#troubleshooting)을 보라) 검사를 다시 실행하라.

2. 이미 Omarchy Secure Boot를 설정했고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰라. 다른 사용자 지정 Secure Boot 키에 의존한다면, 여기서 중단하고 그 키를 관리하는 사람에게 확인하라. 그 키들을 지우면 다른 운영 체제가 부팅되지 않을 수 있다. 그렇지 않다면, `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 뒤, 저장하고 종료하라.

3. Omarchy로 돌아와서 Secure Boot 키를 등록하라:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고 Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하라. **Clear All Secure Boot Keys** 직후의 첫 부팅에서는 HP 펌웨어가 새로 등록된 키를 한 번 지울 수 있다(UEFI에 직접 들어간 경우에도). UEFI에 여전히 **Platform Key: Not Enrolled**가 표시되면, 저장하지 않고 종료하고, 한 번 더 다시 등록한 뒤, UEFI에서 **Secure Boot**를 활성화하라. 다른 모델에서는 정상적으로 재부팅하라.

4. 대부분의 컴퓨터는 이 이후 스스로 Secure Boot를 켠다. 당신의 컴퓨터가 그러지 않으면, UEFI 설정에서 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라.

5. 작동하는지 확인하라. 모든 줄이 `PASS`라고 해야 한다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면, Windows로 부팅하여 [다시 켜라](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하라. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마라. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터 설명서를 확인하라.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤, **Delete All Keys**를 선택하라. Custom Mode는 켜 둔 채로 두라. InsydeH2O _Security_ 메뉴가 있는 모델(예: XPS 13 DX13260)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정하라; 재부팅 시 표시되는 모든 확인 코드를 수락하라. [문제 해결](#troubleshooting)을 보라. 이후 그래픽 카드가 있는 데스크톱에서 시작 시 화면이 검은 채로 남아 있으면, 모니터를 대신 마더보드에 연결하라. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**가 모두를 지우지 않는다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤, _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤, _Key Management > Delete All Secure Boot Variables_를 선택하라. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤, _Key Management > Reset to Setup Mode_를 선택하라. **Reset without saving**을 제안하면 아니요라고 답하라. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤, _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (또는 OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤, 재부팅할 때 확인하라. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 두라. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 변경되면 복구 키를 요구할 수 있다. 따라서 Windows와 BitLocker도 사용한다면, Secure Boot를 설정하는 동안 그것을 일시 중단하라. (여기에서는 일시 중단으로 충분하다. Windows 옆에 Omarchy를 설치하는 것은 다르다: 그 경우에는 BitLocker를 [완전히 꺼야 한다](04-dual-boot-install.md#bitlocker).)

먼저, 48자리 복구 키를 이 컴퓨터가 아닌 곳에 저장하라. 그다음, UEFI 설정을 변경하기 전에, Windows에서 관리자 터미널을 열고 다음을 실행하라:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면, 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하라.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용하면, 먼저 [일시 중단하라](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하라.
3. Omarchy로 돌아와서 다음을 실행하라:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면, Windows로 부팅하여 [다시 켜라](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급한다 | DKMS 모듈은 컴퓨터가 스스로 빌드한 드라이버이며, Secure Boot는 그것을 로드할 수 없다. 언급된 `-dkms` 패키지와 `/var/lib/dkms`의 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`과 같은 Omarchy의 서명된 버전으로 교체하라. Xbox 컨트롤러에 대해서는 `omarchy install gaming xbox-controllers`를 실행하라. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하며 업데이트에서 제외되어 있지 않아야 한다. |
| TPM 2.0이 없다 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜라. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하라. |
| IOMMU를 사용할 수 없다 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜라. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하라. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있다. 새 키로 설정 중이라면, **모든** Secure Boot 키를 지우는 옵션을 사용하라. |
| 설정이 계속 키를 지우라고 요구하거나, UEFI가 **Audit Mode**만 제공한다 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하라. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고, 재부팅 시 표시되는 확인 코드를 수락하라. 펌웨어가 Audit Mode에 있는 동안 Secure Boot 강제는 꺼진 상태로 유지된다. Omarchy를 부팅하고 _Setup > Security > Secure Boot_를 열어라. 제공되면 **Re-enroll Secure Boot keys**를 선택한 뒤, **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 지침을 따르라. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라. |
| `extra signature` 오류 | `sbctl sign`과 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하라. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하라. 오류가 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하라. 그다음 `sudo omarchy boot rebuild`를 실행하라. Omarchy 파일에 `sbctl sign`을 사용하지 마라. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부한다 | 먼저 [Secure Boot를 끄라](#turn-off-secure-boot). |
