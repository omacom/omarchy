# 보안

Omarchy는 보안을 극도로 진지하게 여깁니다. 이것은 노트북을 잃어버리는 일이 보안 비상사태로 이어질 수 없는 곳에서, _현실 세상_에서 _실제 업무_를 하는 데 사용할 수 있는 운영체제로 만들어졌습니다. 아무것도 설정할 필요가 없이, 설치 직후부터 다음이 적용됩니다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화합니다.** 표준 Linux 디스크 암호화인 LUKS를 사용합니다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 보호합니다. 이전 설치는 암호화 없이 설정되었을 수 있습니다.
- **방화벽이 켜져 있습니다.** 가정용 네트워크에 필요한 최소한을 제외하고 모든 수신 트래픽이 차단됩니다. [방화벽](#the-firewall)을 참조하세요.
- **보안 수정이 빠르게 도착합니다.** Omarchy가 기반으로 하는 배포판인 Arch는 롤링 배포판이므로, 모든 취약점에 대한 수정을 패키징되는 즉시 이용할 수 있습니다. `omarchy update`를 실행하면 바로 적용됩니다.
- **소프트웨어는 짧은 출처 목록에서만 옵니다.** [소프트웨어가 어디에서 오는지](#where-your-software-comes-from)를 참조하세요.

이 장의 나머지는 변경할 수 있는 것들에 관한 내용입니다: 비밀번호, 컴퓨터가 비밀번호를 묻는 시점, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot입니다. 지문 및 FIDO2 로그인에 대해서는 [하드웨어 인증](38-hardware-authentication.md)을 참조하세요.

## 비밀번호 변경하기

암호화된 설치에는 비밀번호가 두 개 있습니다: 하나는 부팅 시 드라이브 잠금을 해제하고, 다른 하나는 로그인 및 `sudo`용입니다. 설치 과정에서 둘은 동일하게 설정되며, Omarchy 메뉴(`Super + Space`)의 _Update > Password_가 둘을 함께 변경하므로 계속 동일하게 유지됩니다. 현재 드라이브 비밀번호를 먼저 묻고, 이어서 새 비밀번호를 묻고, 드라이브 비밀번호를 변경한 뒤, 로그인 비밀번호를 그에 맞게 설정합니다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 변경합니다.
- 변경이 중단된 경우 _Update > Password_를 다시 실행하세요. 지금 드라이브 잠금을 해제하는 비밀번호를 묻고, 변경을 마무리한 뒤, 로그인 비밀번호를 그 비밀번호로 설정합니다.
- 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy drive password`를 실행하세요.

## 비밀번호 없는 sudo

가끔은 `sudo`가 묻는 것을 멈추기를 원할 때가 있는데, 가장 흔한 경우는 AI 에이전트가 오랜 시간 시스템 작업을 대신하고 있을 때입니다. _Setup > Security > Passwordless Sudo_를 이용하면 이를 켤 수 있으며, 직접 끌 때까지 재부팅 후에도 계속 켜진 상태를 유지합니다. 켜져 있는 동안 내내 상단 바의 다른 표시기 옆에 빨간색 경고 아이콘이 나타납니다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 비밀번호 없는 sudo를 끌 수 있습니다. 터미널에서는 `omarchy security passwordless sudo`입니다.

명령이 권한 또는 정리 오류를 보고하면, 다시 시도하기 전에 먼저 해결하세요: 오류가 발생했다는 것은 비밀번호 없는 sudo가 꺼졌다는 뜻이 아닙니다.

이 점은 똑똑히 알아두세요: 켜져 있는 동안, 사용자로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있습니다. 그것이 바로 목적이며, 동시에 바로 그 위험입니다.

## 디스크 잠금

TPM 2.0 보안 칩이 있는 컴퓨터에서는 _Setup > Security > Disk Lock_이 암호화된 디스크를 이 컴퓨터에 묶습니다. 시작 시 여전히 동일한 디스크 비밀번호를 입력하지만, 그 비밀번호는 칩과 함께 사용할 때만 작동하므로, 누군가 디스크를 꺼내거나 복사해도 비밀번호만으로는 열 수 없습니다. 새 설치는 보통 컴퓨터가 지원할 때 이를 자동으로 켜지만, 직접 준비한 암호화된 디스크에서는 끈 상태로 둡니다.

이를 켜면 디스크에 이미 복구 키가 있지 않는 한 복구 키가 제공됩니다. 비밀번호 관리자에 저장하세요: 칩이 초기화되거나 교체될 경우 그 키로 디스크를 열 수 있습니다. 끄려면 Disk Lock을 다시 선택하세요. 디스크를 다른 컴퓨터로 옮기거나 마더보드를 교체하기 전에는 그렇게 해야 합니다. 터미널에서는 `omarchy security tpm`이 같은 일을 합니다.

## 비밀번호 없는 로그인

어떤 컴퓨터는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 합니다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇습니다. _Setup > Security > Passwordless Login_은 디스크 잠금을 해제하는 키를 부팅 이미지에 넣으므로, 컴퓨터가 데스크톱으로 바로 부팅됩니다. 절전 모드에서 깨어날 때도 비밀번호를 더 이상 묻지 않습니다. 그 아이콘을 클릭하거나 다시 실행해 끌 때까지 계속 켜진 상태를 유지하며 상단 바에 빨간색 경고 아이콘이 표시되고, 끄면 디스크에서 키가 제거됩니다.

켜져 있는 동안에는 누군가 컴퓨터를 가져가도 암호화가 더 이상 컴퓨터를 보호하지 않습니다: 키가 컴퓨터와 함께 이동합니다. 필요한 동안만 켜두세요. (그런 컴퓨터를 손대지 않고 설치하는 방법은 [무인 설치](06-unattended-installs.md)를 참조하세요.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는 그 칩에 묶인 자체 SSH 키를 가질 수 있습니다. 비밀 정보가 컴퓨터 간에 복사되는 일은 절대 없으며, 노트북을 잃어버리면 키 하나를 제거하면 됩니다. 이 컴퓨터의 공개 키를 보려면 `omarchy security ssh key`를 실행하세요. 처음 실행할 때 키가 생성됩니다.

그 키는 암호 문구나 프롬프트 없이 작동하며, 그 파일은 다른 어떤 컴퓨터에서도 쓸모가 없으므로, 복사해 가서 다른 곳에서 사용할 수 없습니다. 이 컴퓨터에서 사용자로 실행되는 프로그램은 실행되는 동안 여전히 그 키를 사용할 수 있습니다. TPM 키는 Ed25519가 아닌 ECDSA인데, GitHub와 OpenSSH 둘 다 이를 허용합니다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못합니다. 암호 문구를 걸어 직접 가져오세요.

컴퓨터 간에 키를 사용하려면 `gh auth login`으로 로그인해 SSH 메뉴에 Publish와 Revoke가 표시되게 하세요.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish Key to GitHub_를 선택하거나, `omarchy security ssh publish`를 실행하세요. 아직 키가 없으면 키를 생성하고, 키를 복사한 뒤, GitHub의 키 추가 페이지를 엽니다. 컴퓨터 이름으로 제목을 붙이세요. 그래야 서로 구분할 수 있습니다. 이는 SSH를 통해 `git push`를 할 수 있게도 합니다.
2. 로그인하려는 컴퓨터에서 _Setup > Security > SSH > Allow Logins_를 선택하고 GitHub에서 키를 가져오는 쪽을 선택하세요.
3. 컴퓨터를 추가하거나 은퇴시킬 때는, 로그인하는 컴퓨터들에서 _Setup > Security > SSH > Sync Keys from GitHub_를 선택하거나(또는 `omarchy security ssh sync`를 실행) 하세요. 그 이후 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거합니다. 직접 추가한 키는 그대로 둡니다. 각 계정은 해당 GitHub 계정 ID에 고정되므로, 언젠가 다른 사람이 사용자 이름을 차지해도 동기화는 그 사람의 키를 들이지 않고 거부합니다. 자신의 계정 이름을 변경한 후에는 새 이름을 동기화하세요.

컴퓨터를 은퇴시키거나 잃어버린 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke Key on GitHub_를 선택하거나(`omarchy security ssh revoke`를 실행) 하세요. GitHub의 키 페이지를 열고 이 컴퓨터의 지문을 보여주므로 올바른 키를 삭제할 수 있게 하며, 그 뒤 3단계와 같이 동기화하세요. GitHub 계정의 마지막 키를 삭제하면 동기화는 사용자를 잠그지 않기 위해 거부하므로, `~/.ssh/authorized_keys`에서 그 `github:` 줄을 직접 제거하세요.

동기화된 계정의 모든 키에 이미 로컬 SSH 제한이 걸려 있으면, 동기화는 그 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록합니다. 제한된 키는 유지한 채 동기화를 중단하려면 그 주석을 제거하세요.

GitHub는 1년 동안 GitHub에서 사용되지 않은 키를 제거합니다. 다른 컴퓨터들에만 로그인하는 컴퓨터는 그렇게 떨어져 나가며, 다음 동기화에서 그 접근 권한이 제거됩니다.

## SSH 에이전트

TPM이 있는 컴퓨터에서는 Omarchy가 설치 직후부터 SSH 에이전트를 실행합니다: 이 컴퓨터의 키를 보유하는 TPM 에이전트입니다. `ssh-add`로 추가하는 다른 키들은 그 뒤에 있는 OpenSSH 자체 에이전트로 넘어가므로, 하나의 에이전트가 둘 다 처리하며, 로그인당 한 번만 키의 암호 문구를 입력하면 됩니다.

이전에 오래된 gcr 에이전트를 설정했다면 Omarchy는 그대로 두었습니다. 넘어가려면 _Setup > Security > SSH > Switch to TPM_을 선택한 뒤 로그아웃했다가 다시 로그인하세요. 이 컴퓨터의 키를 생성하고, `~/.ssh/config`가 ssh를 gcr로 보내는 경우 그 줄을 TPM 에이전트를 가리키도록 바꾸며, 이전 파일은 `~/.ssh/config.bak`로 유지합니다. gcr이 키링에서 잠금을 해제해주던 키를 잠금 해제하려면 로그인할 때마다 `ssh-add path/to/private-key`를 실행하세요.

SSH에 1Password를 사용하는 경우, `~/.ssh/config`의 `IdentityAgent` 줄은 ssh를 이 컴퓨터의 키를 지나쳐 보내며, `omarchy security ssh key`가 그렇게 알려줍니다. TPM 키를 사용하려면 그 줄을 제거하거나, 둘 다 유지하세요: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트도 1Password의 키에 접근하게 하는 방법을 보여줍니다.

## 방화벽

방화벽은 기본으로 켜져 있으며 몇 가지 예외를 제외하고 모든 수신 트래픽을 차단합니다:

| 허용되는 항목 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| 멀티캐스트 DNS (포트 5353) | 프린터 및 네트워크상의 다른 기기가 서로를 찾을 수 있게 합니다. 또한 거기에 컴퓨터 이름을 알립니다. |
| Ping, DHCP, UPnP 탐색 | 라우터에서 주소를 받는 것을 포함하는 UFW의 표준 허용 항목 |
| Docker 컨테이너의 DNS 쿼리 | Docker가 컨테이너에 제공하는 사설 주소 범위에서, Docker 브리지 주소(172.17.0.1)에 있는 컴퓨터 자체 리졸버에서만 허용됨 |

열려 있을 것으로 예상할 수 있는 두 가지가 더 잠겨 있습니다:

- **SSH는 꺼져 있습니다.** _Setup > Security > SSH > Allow Logins_를 통해 켤 때까지는 그렇습니다. 이는 SSH 키를 인증하고, 비밀번호 로그인을 끈 뒤, 그 후에야 포트 22를 엽니다(무차별 대입에 대해 속도 제한 적용). 같은 메뉴의 _Stop Logins_를 이용하면 다시 끌 수 있습니다.
- **Docker는 실수로 포트를 전 세계에 열 수 없습니다.** Omarchy는 컨테이너가 노출되지 않도록 유지하기 위해 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용합니다.

## 소프트웨어가 어디에서 오는지

기본적으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지에만 의존합니다. AUR에서 소프트웨어를 설치할 수 있지만, 기본 설치는 그렇게 하지 않습니다. 타사 브라우저 같은 몇 가지 선택 설치만이 AUR에서 가져옵니다.

Omarchy의 배포 인프라는(ISO, Omarchy 패키지, Arch 미러) Cloudflare의 CDN에 호스팅되며 DDoS 보호 뒤에 있어 계속 이용할 수 있게 유지됩니다. 모든 것이 서명되어 있습니다. [서명 키](#signing-keys)를 참조하세요.

## 사용하던 컴퓨터 넘겨주기

컴퓨터를 다른 사람에게 넘기는 경우 재설치할 필요가 없습니다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 요청받으면 드라이브 암호화 비밀번호를 입력한 뒤, 재부팅하세요.

이는 모든 사용자 계정과 `/home`의 모든 것을 지우고, 설치 이후 추가한 모든 패키지와 시스템 변경을 버리며, 컴퓨터의 정체성을 지웁니다: 네트워크 연결, 호스트 키 등 모든 것입니다. 다시 부팅되면 첫 부팅 시의 설정 마법사가 나타나며, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되고, 드라이브가 암호화된 경우 그 비밀번호로 잠금도 해제됩니다.

먼저 알아둘 세 가지:

- 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 작동하므로, Omarchy ISO로 설치된 컴퓨터에서만 이용할 수 있습니다.
- 공장 초기화는 안전한 삭제가 아닙니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 거기에 있던 것을 다시 암호화하지 않고 비밀번호를 변경합니다. 데이터가 민감했다면, 재설치하고 컴퓨터를 넘기기 전에 드라이브 제조업체의 안전한 삭제 절차를 사용하세요.
- Secure Boot를 켰다면, 초기화 전에 [Secure Boot를 끄세요](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 옮겨진 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자는 처음부터 Secure Boot를 설정합니다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있습니다. 모든 ISO 서명과 Omarchy 저장소 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`입니다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 그 키가 들어 있으며, 향후 키 변경이 컴퓨터에 도달하는 방식이기도 합니다.

모든 ISO 릴리스의 서명은 그 URL에 `.sig`를 추가해 찾을 수 있습니다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`입니다. 중국판 ISO는 대신 `omarchy-cn`으로 시작합니다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`입니다.

## Secure Boot

Secure Boot는 컴퓨터가 시작하기 전에 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널이 서명되었는지 확인하게 하므로, 변조된 어떤 것도 부팅 시 로드될 수 없습니다. 일상적인 사용에는 필요하지 않지만, [Fortnite](23-gaming.md#fortnite) 같은 일부 게임에는 필요합니다.

대부분의 Intel 및 AMD PC에서 작동하며, TPM 2.0, ARM SMMU, 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 같은)이 있는 UEFI ARM64 컴퓨터에서도 작동합니다. Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 이용할 수 없습니다. ZBook는 Secure Boot와 충돌하는 절전 해결책이 필요합니다.

가장 쉬운 설정 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_로, 설정을 안내하고 재부팅할 때마다 다시 열립니다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 이용할 수 없습니다. 아래 단계는 직접 수행하는 동일한 작업입니다. MSI 보드에서는 [Secure Boot 켜기](#turn-on-secure-boot)의 4단계에서 펌웨어 프리셋도 확인하세요.

여러 단계는 예전에는 BIOS라고 불리던 펌웨어 설정 화면인 UEFI 설정에서 이뤄집니다. `systemctl reboot --firmware-setup`는 그곳으로 바로 재시작합니다.

### 시작하기 전에

포기해야 할 것을 알아두세요:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 작동하지 않습니다.
- 일부 오래된 스냅샷은 복원할 수 없습니다.

그런 다음 다음 각각을 확인하세요:

- **BitLocker를 사용하는 Windows가 있습니까?** UEFI 설정을 변경하기 전에 [BitLocker를 일시 중단](#windows-and-bitlocker)하세요.
- **최신 상태입니까?** `omarchy update`를 실행하고 요청받으면 재부팅하세요.
- **TPM 2.0과 IOMMU가 켜져 있습니까?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 함)과, 기기가 메모리의 어디에 접근할 수 있는지를 차단하는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜세요.
- **Secure Boot 키를 지울 수 있습니까?** UEFI 설정이 이를 허용해야 합니다. 많은 Razer Blade 같은 일부 노트북은 허용하지 않으며 아직 Secure Boot를 사용할 수 없습니다.
- **여전히 MBR 디스크에서 Limine을 사용 중입니까?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하기 전에, EFI 시스템 파티션을 보유한 디스크는 GPT를 사용해야 합니다. 전환은 MBR(`dos`)를 발견하면 변경을 가하기 전에 중단됩니다.
- **어느 부트로더입니까?** `omarchy boot backend`를 실행하세요. `limine`이라고 하면, 아래 단계가 아닌 메뉴를 사용해야 하는데, 이는 먼저 컴퓨터를 Secure Boot가 필요로 하는 부트로더인 systemd-boot로 옮기기 때문입니다. 이는 재부팅 두 번이 걸리며 되돌릴 수 없습니다. 이동하면 오래된 스냅샷이 삭제되며, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체 부팅 메뉴로 Windows를 시작할 수 있는지 확인하세요.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하세요.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것입니다. 문제가 보고되면, 수정하고([문제 해결](#troubleshooting) 참조) 검사를 다시 실행하세요.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰세요. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 중단하고 그 키를 관리하는 사람에게 확인하세요. 그 키들을 지우면 다른 운영체제가 부팅되지 않을 수 있습니다. 그렇지 않다면, `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표에 표시된 대로 모든 Secure Boot 키를 지운 뒤, 저장하고 종료하세요.

3. Omarchy로 돌아와서 Secure Boot 키를 등록하세요:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고 Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하세요. **Clear All Secure Boot Keys** 직후의 첫 부팅에서는 (UEFI로 직접 진입할 때도) HP 펌웨어가 새로 등록된 키를 한 번 지울 수 있습니다. UEFI에 여전히 **Platform Key: Not Enrolled**가 표시되면 저장하지 않고 종료하고, 한 번 더 다시 등록한 뒤, UEFI에서 **Secure Boot**를 활성화하세요. 다른 모델에서는 정상적으로 재부팅하세요.

4. 대부분의 컴퓨터는 이 이후에 스스로 Secure Boot를 켭니다. 그렇지 않다면 UEFI 설정에서 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요.

   MSI 보드에서 UEFI 설정에 **Secure Boot Preset** 옵션이 있다면, Secure Boot가 자동으로 켜졌더라도 반드시 **Maximum Security**로 설정하세요. BitLocker를 일시 중단했다면 이를 다시 시작하기 전에 이 작업을 하세요. **Hardware/OS Compatibility** 프리셋은 서명 검사가 실패하는 부팅 구성 요소를 허용할 수 있습니다.

5. 작동하는지 확인하세요. 모든 줄이 `PASS`라고 해야 합니다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅하고 [다시 켜세요](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하세요. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마세요. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터의 설명서를 확인하세요.

| 브랜드 | 찾을 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택하세요. Custom Mode는 켠 상태로 두세요. InsydeH2O _Security_ 메뉴가 있는 모델(XPS 13 DX13260 같은)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정하세요. 재부팅 시 표시되는 확인 코드를 수락하세요. [문제 해결](#troubleshooting)을 참조하세요. 이후 데스크톱에 그래픽 카드가 있는 상태에서 시작 시 화면이 검은 상태로 유지되면, 모니터를 대신 마더보드에 연결하세요. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**를 선택하세요. 일부 모델에서는 **Reset to Setup Mode**가 모든 키를 지우지 않습니다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤, _Key Management > Clear Secure Boot Keys_를 선택하세요. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤, _Key Management > Delete All Secure Boot Variables_를 선택하세요. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤, _Key Management > Reset to Setup Mode_를 선택하세요. **Reset without saving**을 제안하면 아니요라고 답하세요. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤, _Key Management > Clear Secure Boot Keys_를 선택하세요. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(또는 OmniBook의 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤, 재부팅할 때 확인하세요. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_를 선택하세요. **Enforce Secure Boot**는 켠 상태로 두세요. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 변경되면 복구 키를 요구할 수 있습니다. 그래서 Windows와 BitLocker를 함께 사용한다면 Secure Boot를 설정하는 동안 이를 일시 중단하세요. (여기서는 일시 중단만으로 충분합니다. Omarchy를 Windows 옆에 설치하는 것은 다릅니다: 그 경우에는 BitLocker를 [완전히 꺼야](04-dual-boot-install.md#bitlocker) 합니다.)

먼저, 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하세요. 그런 다음, UEFI 설정을 변경하기 전에, Windows에서 관리자 터미널을 열고 다음을 실행하세요:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면, 컴퓨터 자체 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하세요.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용한다면 먼저 [일시 중단](#windows-and-bitlocker)하세요.
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하세요.
3. Omarchy로 돌아와서 다음을 실행하세요:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅하고 [다시 켜세요](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사가 DKMS 모듈을 언급함 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며, Secure Boot는 이를 로드할 수 없습니다. 이름이 언급된 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하세요. Xbox 컨트롤러에 대해서는 `omarchy install gaming xbox-controllers`를 실행하세요. 서명된 드라이버를 사용하려면 `linux-omarchy`가 유일한 커널이어야 하며 업데이트가 보류되어서는 안 됩니다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜세요. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하세요. |
| IOMMU를 이용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜세요. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하세요. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있습니다. 새 키로 설정하는 경우 **모든** Secure Boot 키를 지우는 옵션을 사용하세요. |
| 설정이 계속 키를 지우라고 요구하거나, UEFI가 **Audit Mode**만 제공함 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하세요. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고, 재부팅 시 표시되는 확인 코드를 수락하세요. 펌웨어가 Audit Mode에 있는 동안 Secure Boot 강제는 꺼진 상태로 유지됩니다. Omarchy를 부팅하고 _Setup > Security > Secure Boot_를 여세요. 제안되면 **Re-enroll Secure Boot keys**를 선택한 뒤 **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 지침을 따르세요. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일을 다시 서명했습니다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하세요. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 재설치하세요. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하세요. 그런 다음 `sudo omarchy boot rebuild`를 실행하세요. Omarchy의 파일에 `sbctl sign`을 사용하지 마세요. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 끄세요](#turn-off-secure-boot). |
