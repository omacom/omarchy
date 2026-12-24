# 보안

Omarchy는 보안을 극도로 진지하게 여깁니다. 이는 _실제 세계_에서 _실제 업무_를 하는 데 사용할 수 있는 운영체제로 만들어졌으며, 노트북을 잃어버렸다고 해서 보안 비상사태로 이어져서는 안 됩니다. 별도로 설정할 필요 없이, 처음부터 다음과 같이 동작합니다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화합니다.** 표준 Linux 디스크 암호화인 LUKS를 사용합니다. 컴퓨터를 분실하거나 도난당해도 디스크 비밀번호가 파일을 보호합니다. 이전 설치는 암호화 없이 설정되었을 수 있습니다.
- **방화벽이 켜져 있습니다.** 가정용 네트워크에 필요한 최소한의 경우를 제외하고 모든 인바운드 트래픽이 차단됩니다. [방화벽](#the-firewall)을 참조하십시오.
- **보안 수정 사항이 빠르게 도착합니다.** Omarchy가 기반으로 하는 배포판인 Arch는 롤링 배포판이므로, 취약점에 대한 수정 사항은 패키징되는 즉시 사용할 수 있습니다. `omarchy update`를 실행하면 바로 적용됩니다.
- **소프트웨어는 짧은 출처 목록에서만 제공됩니다.** [소프트웨어가 제공되는 출처](#where-your-software-comes-from)를 참조하십시오.

이 장의 나머지 부분은 변경할 수 있는 사항, 즉 비밀번호, 컴퓨터가 비밀번호를 요청하는 시점, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot에 관한 내용입니다. 지문 및 FIDO2 로그인에 대해서는 [하드웨어 인증](38-hardware-authentication.md)을 참조하십시오.

## 비밀번호 변경

암호화된 설치에는 비밀번호가 두 개 있습니다. 하나는 부팅 시 드라이브를 잠금 해제하고, 다른 하나는 로그인 및 `sudo`용입니다. 설치 과정에서는 둘을 동일하게 설정하며, Omarchy 메뉴(`Super + Space`)의 _Update > Password_는 둘을 함께 변경하므로 계속 동일하게 유지됩니다. 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브 비밀번호를 변경한 뒤 로그인 비밀번호도 그에 맞게 설정합니다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 변경합니다.
- 변경이 중단되면 _Update > Password_를 다시 실행하십시오. 현재 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 완료한 뒤 로그인 비밀번호를 그 비밀번호로 설정합니다.
- 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy drive password`를 실행하십시오.

## 비밀번호 없는 sudo

때로는 `sudo`가 묻는 것을 멈추기를 원할 때가 있습니다. AI 에이전트가 긴 시스템 작업을 대신 수행할 때가 가장 흔합니다. _Setup > Security > Passwordless Sudo_를 사용하면 이 기능이 켜지고, 재부팅 후에도 끄기 전까지 계속 켜진 상태로 유지됩니다. 활성화되어 있는 내내 상단 바의 다른 표시기 옆에 빨간색 경고 아이콘이 나타납니다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 비밀번호 없는 sudo가 꺼집니다. 터미널에서는 `omarchy security passwordless sudo`입니다.

명령이 권한 부여 또는 정리 오류를 보고하면 다시 시도하기 전에 먼저 해결하십시오. 오류가 발생했다고 해서 비밀번호 없는 sudo가 꺼진 것은 아닙니다.

이 점은 분명히 이해하십시오. 활성화되어 있는 동안 사용자 계정으로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있습니다. 그게 바로 이 기능의 목적이며, 동시에 전체 위험이기도 합니다.

## 디스크 잠금

TPM 2.0 보안 칩이 있는 컴퓨터에서는 _Setup > Security > Disk Lock_이 암호화된 디스크를 이 컴퓨터에 묶습니다. 시작 시 여전히 같은 디스크 비밀번호를 입력하지만, 그 비밀번호는 칩과 함께 사용할 때만 동작하므로, 누군가 디스크를 꺼내거나 복사해도 비밀번호만으로는 열 수 없습니다. 새 설치에서는 컴퓨터가 지원하는 경우 보통 이 기능이 자동으로 켜지지만, 직접 준비한 암호화 디스크에서는 꺼진 상태로 둡니다.

이 기능을 켜면 디스크에 이미 복구 키가 있지 않은 한 복구 키가 제공됩니다. 비밀번호 관리기에 저장하십시오. 칩이 초기화되거나 교체될 경우 이 키로 디스크를 열 수 있습니다. Disk Lock을 다시 선택하면 꺼지며, 디스크를 다른 컴퓨터로 옮기거나 메인보드를 교체하기 전에는 꺼야 합니다. 터미널에서는 `omarchy security tpm`이 같은 작업을 수행합니다.

## 비밀번호 없는 로그인

일부 컴퓨터는 디스크 비밀번호를 입력할 사람이 곁에 없이 시작해야 합니다. 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇습니다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣으므로, 컴퓨터가 데스크톱까지 바로 부팅됩니다. 절전 모드에서 깨어날 때도 비밀번호를 묻지 않게 됩니다. 빨간색 경고 아이콘이 상단 바에 표시된 채로 계속 켜져 있으며, 그 아이콘을 클릭하거나 다시 실행하여 끄면 디스크에서 키가 제거됩니다.

활성화되어 있는 동안에는 누군가 컴퓨터를 가져가도 암호화가 더 이상 컴퓨터를 보호하지 못합니다. 키가 컴퓨터와 함께 이동하기 때문입니다. 필요한 동안에만 켜 두십시오. (이러한 컴퓨터의 무인 설치에 대해서는 [무인 설치](06-unattended-installs.md)를 참조하십시오.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는 그 칩에 묶인 자체 SSH 키를 가질 수 있습니다. 비밀 정보가 컴퓨터 간에 복사되는 일은 결코 없으며, 노트북을 분실하면 키 하나를 제거하면 됩니다. `omarchy security ssh key`를 실행하면 이 컴퓨터의 공개 키를 볼 수 있습니다. 처음 실행하면 키가 생성됩니다.

이 키는 암호 문구나 프롬프트 없이 동작하며, 그 파일은 다른 컴퓨터에서는 쓸모가 없으므로 복사해서 다른 곳에서 사용할 수 없습니다. 이 컴퓨터에서 사용자로 실행 중인 프로그램은 실행되는 동안 여전히 이 키를 사용할 수 있습니다. TPM 키는 Ed25519가 아닌 ECDSA이며, GitHub와 OpenSSH 모두 이를 허용합니다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못합니다. 암호 문구와 함께 직접 가져오십시오.

컴퓨터 간에 키를 사용하려면 `gh auth login`으로 로그인하여 SSH 메뉴에 Publish와 Revoke가 표시되도록 하십시오.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish SSH Key to GitHub_를 선택하거나 `omarchy security ssh publish`를 실행하십시오. 키가 아직 없으면 생성하고, 복사한 뒤, 추가할 수 있는 GitHub 페이지를 엽니다. 컴퓨터 이름으로 제목을 지정하면 서로 구분할 수 있습니다. 이를 통해 SSH로 `git push`도 할 수 있습니다.
2. 로그인하려는 컴퓨터에서 _Setup > Security > SSH > Allow SSH Logins_를 선택하고 GitHub에서 키를 가져오도록 선택하십시오.
3. 컴퓨터를 추가하거나 폐기할 때는 로그인하는 컴퓨터에서 _Setup > Security > SSH > Sync SSH Keys from GitHub_를 선택하거나 `omarchy security ssh sync`를 실행하십시오. 이후 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거합니다. 수동으로 추가한 키는 그대로 둡니다. 각 계정은 GitHub 계정 ID에 고정되므로, 다른 누군가 사용자 이름을 차지하더라도 동기화는 그 키를 들여보내는 대신 거부합니다. 자신의 계정 이름을 변경한 후에는 새 이름으로 동기화하십시오.

컴퓨터를 폐기하거나 분실한 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke SSH Key on GitHub_를 선택하거나 `omarchy security ssh revoke`를 실행하십시오. GitHub의 키 페이지를 열고 이 컴퓨터의 지문을 표시하므로 올바른 키를 삭제할 수 있으며, 그다음 3단계와 같이 동기화하십시오. GitHub 계정의 마지막 키를 삭제하면 동기화는 잠기는 것을 방지하기 위해 거부하므로, `~/.ssh/authorized_keys`에서 `github:` 줄을 수동으로 제거하십시오.

동기화된 계정의 모든 키에 이미 로컬 SSH 제한이 있는 경우, 동기화는 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록합니다. 제한된 키를 유지하면서 동기화를 중단하려면 그 주석을 제거하십시오.

GitHub는 1년 동안 사용되지 않은 키를 제거합니다. 다른 컴퓨터에만 로그인하는 컴퓨터는 그렇게 사라지게 되며, 다음 동기화에서 그 접근 권한이 제거됩니다.

## SSH 에이전트

TPM이 있는 컴퓨터에서는 Omarchy가 기본적으로 SSH 에이전트를 실행합니다. 바로 이 컴퓨터의 키를 보관하는 TPM 에이전트입니다. `ssh-add`로 추가한 다른 키는 그 뒤에 있는 OpenSSH 자체 에이전트로 전달되므로, 하나의 에이전트가 둘 다 처리하며 로그인당 한 번만 키의 암호 문구를 입력하면 됩니다.

이전에 구형 gcr 에이전트를 설정했다면 Omarchy는 그대로 두었습니다. _Setup > Security > SSH > Switch SSH to TPM_을 선택하여 전환한 뒤 로그아웃했다가 다시 로그인하십시오. 이 컴퓨터의 키가 생성되고, `~/.ssh/config`가 ssh를 gcr로 보내는 경우, 그 줄을 TPM 에이전트를 가리키도록 바꾸고 이전 파일을 `~/.ssh/config.bak`으로 보관합니다. gcr이 키링에서 잠금 해제하곤 했던 키를 잠금 해제하려면 로그인할 때마다 `ssh-add path/to/private-key`를 실행하십시오.

SSH용으로 1Password를 사용하면, `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 지나쳐 보내며, `omarchy security ssh key`가 이를 알려줍니다. TPM 키를 사용하려면 그 줄을 제거하거나 둘 다 유지하십시오. `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트가 1Password의 키에도 접근할 수 있도록 하는 방법을 보여줍니다.

## 방화벽

방화벽은 기본적으로 켜져 있으며 몇 가지 예외를 제외하고 모든 인바운드 트래픽을 차단합니다:

| 허용되는 인바운드 | 이유 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| Multicast DNS (port 5353) | 프린터 및 네트워크상의 다른 기기가 서로를 찾을 수 있게 합니다. 또한 거기에 컴퓨터 이름을 알립니다. |
| Ping, DHCP, and UPnP discovery | 라우터에서 주소를 받는 것을 포함한 UFW의 표준 허용 사항 |
| DNS queries from Docker containers | Docker 브리지 주소(172.17.0.1), 즉 컴퓨터 자체 리졸버에서만 허용되며, Docker가 컨테이너에 부여하는 사설 주소 범위에서만 허용됩니다 |

열려 있을 것으로 예상할 수 있지만 잠겨 있는 두 가지가 더 있습니다:

- **SSH는 꺼져 있습니다.** _Setup > Security > SSH > Allow SSH Logins_를 통해 켜기 전까지는 그렇습니다. 이 메뉴는 SSH 키를 인증하고, 비밀번호 로그인을 끄고, 그 다음에야 port 22를 엽니다(무차별 대입에 대해 속도 제한 적용). 같은 메뉴의 _Stop SSH Logins_를 사용하면 다시 꺼집니다.
- **Docker는 실수로 전 세계에 포트를 열 수 없습니다.** Omarchy는 컨테이너가 노출되지 않도록 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용합니다.

## 소프트웨어가 제공되는 출처

기본적으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만 신뢰합니다. AUR에서 소프트웨어를 설치할 수는 있지만, 기본 설치는 그렇게 하지 않습니다. 타사 브라우저와 같은 일부 선택적 설치만 AUR에서 가져옵니다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 DDoS 보호 뒤에 있는 Cloudflare의 CDN에 호스팅되어 가용성이 유지됩니다. 모든 것은 서명되며, [서명 키](#signing-keys)를 참조하십시오.

## 사용하던 컴퓨터를 다른 사람에게 넘기기

컴퓨터를 다른 사람에게 넘길 때 다시 설치할 필요는 없습니다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 요청하면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하십시오.

이렇게 하면 모든 사용자 계정과 `/home`의 모든 것이 지워지고, 설치 이후 추가한 모든 패키지와 시스템 변경 사항이 버려지며, 네트워크 연결, 호스트 키 등을 포함한 컴퓨터의 신원이 지워집니다. 다시 부팅되면 처음 부팅할 때의 설정 마법사가 나타나며, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 됩니다. 이 비밀번호는 드라이브가 암호화된 경우 그 잠금도 해제합니다.

먼저 알아야 할 세 가지는 다음과 같습니다:

- 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 동작하므로, Omarchy ISO에서 설치한 컴퓨터에서만 사용할 수 있습니다.
- 공장 초기화는 안전한 삭제가 아닙니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 기존 내용을 다시 암호화하지 않고 비밀번호만 변경합니다. 데이터가 민감했다면, 다시 설치하고 컴퓨터를 넘기기 전에 드라이브 제조업체의 안전한 삭제 절차를 사용하십시오.
- Secure Boot를 켰다면 초기화 전에 [끄십시오](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 이동한 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자가 처음부터 Secure Boot를 설정합니다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있습니다. 모든 ISO 서명과 Omarchy 저장소 패키지의 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`입니다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이 키가 포함되어 있으며, 향후 키 변경이 컴퓨터에 도달하는 방식이기도 합니다.

모든 ISO 릴리스의 서명은 URL에 `.sig`를 추가하여 찾을 수 있습니다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`입니다. China 에디션의 ISO는 대신 `omarchy-cn`으로 시작합니다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`입니다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명되었는지 확인하도록 하므로, 변조된 어떤 것도 부팅 시 로드될 수 없습니다. 일상적인 사용에는 필요하지 않지만, [Fortnite](23-gaming.md#fortnite)처럼 필요한 게임도 있습니다.

대부분의 Intel 및 AMD PC에서 동작하고, TPM 2.0, ARM SMMU, 그리고 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)이 있는 UEFI ARM64 컴퓨터에서도 동작합니다. Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 사용할 수 없습니다. ZBook에는 Secure Boot와 충돌하는 절전 해결 방법이 필요합니다.

가장 쉬운 설정 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_이며, 설정 과정을 안내하고 재부팅할 때마다 다시 열립니다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없습니다. 아래 단계는 수동으로 하는 동일한 방법입니다. MSI 보드에서는 [Secure Boot 켜기](#turn-on-secure-boot)의 4단계에 있는 펌웨어 프리셋도 확인하십시오.

여러 단계는 예전에는 BIOS라고 불렸던 펌웨어 설정 화면인 UEFI 설정에서 이루어집니다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 재시작합니다.

### 시작하기 전에

포기해야 할 것을 아십시오:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 동작하지 않습니다.
- 일부 오래된 스냅샷은 복원할 수 없습니다.

그런 다음 다음 각각을 확인하십시오:

- **BitLocker가 있는 Windows인가요?** UEFI 설정에서 무엇이든 변경하기 전에 [BitLocker를 일시 중단하십시오](#windows-and-bitlocker).
- **최신 상태인가요?** `omarchy update`를 실행하고 요청하면 재부팅하십시오.
- **TPM 2.0과 IOMMU가 켜져 있나요?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 불림)과, 기기가 메모리에 접근할 수 있는 범위를 차단하는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜십시오.
- **Secure Boot 키를 지울 수 있나요?** UEFI 설정에서 가능해야 합니다. 많은 Razer Blade와 같은 일부 노트북은 그렇지 않으며 아직 Secure Boot를 사용할 수 없습니다.
- **여전히 MBR 디스크에서 Limine을 사용 중인가요?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하기 전에, EFI 시스템 파티션이 있는 디스크는 GPT를 사용해야 합니다. 전환 과정에서 MBR(`dos`)이 발견되면 변경을 하기 전에 중단됩니다.
- **어떤 부트로더인가요?** `omarchy boot backend`를 실행하십시오. `limine`이라고 나오면 아래 단계가 아닌 메뉴를 사용해야 합니다. 이는 먼저 컴퓨터를 Secure Boot에 필요한 부트로더인 systemd-boot로 이동시키기 때문입니다. 이는 재부팅을 두 번 필요로 하고 되돌릴 수 없습니다. 이 이동으로 오래된 스냅샷이 삭제되고 Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하십시오.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하십시오.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것입니다. 문제가 보고되면 해결하고([문제 해결](#troubleshooting) 참조) 검사를 다시 실행하십시오.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰십시오. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 멈추고 그 키를 관리하는 사람에게 확인하십시오. 그 키를 지우면 다른 운영체제가 부팅되지 않을 수 있습니다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표와 같이 모든 Secure Boot 키를 지운 뒤 저장하고 종료하십시오.

3. Omarchy로 돌아와서 Secure Boot 키를 등록하십시오:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고, Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하십시오. **Clear All Secure Boot Keys** 직후 첫 부팅 시 HP 펌웨어는 새로 등록된 키를 한 번 지울 수 있습니다(UEFI로 직접 들어가도 마찬가지입니다). UEFI에 여전히 **Platform Key: Not Enrolled**가 표시되면 저장하지 않고 종료하고, 한 번 더 다시 등록한 뒤 UEFI에서 **Secure Boot**를 활성화하십시오. 다른 모델에서는 정상적으로 재부팅하십시오.

4. 대부분의 컴퓨터는 이 이후에 Secure Boot가 자동으로 켜집니다. 그렇지 않다면 UEFI 설정에서 켜십시오. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하십시오.

   MSI 보드에서 UEFI 설정에 **Secure Boot Preset** 옵션이 있다면, Secure Boot가 자동으로 켜졌더라도 반드시 **Maximum Security**로 설정하십시오. BitLocker를 일시 중단했다면 다시 시작하기 전에 이 작업을 수행하십시오. **Hardware/OS Compatibility** 프리셋은 서명 검사에 실패하는 부팅 구성 요소를 허용할 수 있습니다.

5. 제대로 동작하는지 확인하십시오. 모든 줄이 `PASS`라고 표시되어야 합니다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅하고 [다시 켜십시오](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하십시오. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마십시오. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터 설명서를 확인하십시오.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택합니다. Custom Mode는 켠 상태로 두십시오. InsydeH2O _Security_ 메뉴가 있는 모델(예: XPS 13 DX13260)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정합니다. 재부팅 시 표시되는 확인 코드를 수락하십시오. [문제 해결](#troubleshooting)을 참조하십시오. 이후 그래픽 카드가 있는 데스크톱에서 시작 시 화면이 검은 상태로 유지되면 모니터를 대신 메인보드에 연결하십시오. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 모든 키가 지워지지 않습니다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택합니다. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤, _Key Management > Delete All Secure Boot Variables_를 선택합니다. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_를 선택합니다. **Reset without saving**을 제안하면 아니요라고 답하십시오. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택합니다. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(또는 OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤 재부팅 시 확인합니다. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켠 상태로 두십시오. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 변경되면 복구 키를 요구할 수 있습니다. 따라서 Windows와 BitLocker를 함께 사용한다면 Secure Boot를 설정하는 동안 이를 일시 중단하십시오. (여기서는 일시 중단으로 충분합니다. Windows 옆에 Omarchy를 설치하는 경우는 다릅니다. 그 경우에는 BitLocker를 [완전히 꺼야 합니다](04-dual-boot-install.md#bitlocker).)

먼저 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하십시오. 그런 다음 UEFI 설정을 변경하기 전에 Windows에서 관리자 권한으로 터미널을 열고 다음을 실행하십시오:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하십시오.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용한다면 먼저 [일시 중단하십시오](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하십시오.
3. Omarchy로 돌아와서 다음을 실행하십시오:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅하고 [다시 켜십시오](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급함 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며, Secure Boot는 이를 로드할 수 없습니다. 이름이 지정된 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`과 같은 Omarchy의 서명된 버전으로 교체하십시오. Xbox 컨트롤러의 경우 `omarchy install gaming xbox-controllers`를 실행하십시오. 서명된 드라이버를 사용하려면 `linux-omarchy`가 유일한 커널이어야 하며 업데이트가 보류되어서는 안 됩니다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜십시오. PCR 뱅크 설정이 있다면 **SHA-256**을 선택하십시오. |
| IOMMU를 사용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜십시오. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하십시오. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있습니다. 새 키로 설정하는 경우 **모든** Secure Boot 키를 지우는 옵션을 사용하십시오. |
| 설정에서 계속 키를 지우라고 요구하거나, UEFI에서 **Audit Mode**만 제공함 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하십시오. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고, 재부팅 시 표시되는 확인 코드를 수락하십시오. 펌웨어가 Audit Mode에 있는 동안에는 Secure Boot 강제 적용이 꺼진 상태로 유지됩니다. Omarchy를 부팅하고 _Setup > Security > Secure Boot_를 여십시오. 제안되면 **Re-enroll Secure Boot keys**를 선택한 뒤 **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 지침을 따르십시오. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜십시오. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하십시오. |
| `extra signature` 오류 | `sbctl sign`과 같은 다른 도구가 Omarchy의 부팅 파일을 다시 서명했습니다. `sudo omarchy boot secure status`를 실행하고, `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하십시오. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하십시오. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하십시오. 그런 다음 `sudo omarchy boot rebuild`를 실행하십시오. Omarchy의 파일에는 `sbctl sign`을 사용하지 마십시오. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 끄십시오](#turn-off-secure-boot). |
