# 보안

Omarchy는 보안을 극도로 심각하게 받아들입니다. 이 운영체제는 _실제 세상_에서 _실제 작업_을 하는 데 사용할 수 있는 운영체제로 만들어졌으며, 노트북을 잃어버렸다고 해서 보안 비상사태가 되어서는 안 됩니다. 별도로 설정할 필요 없이, 처음부터 다음과 같이 제공됩니다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화합니다.** 표준 Linux 디스크 암호화인 LUKS를 사용합니다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 보호합니다. 오래된 설치는 암호화 없이 설정되었을 수 있습니다.
- **방화벽이 켜져 있습니다.** 가정용 네트워크에 필요한 최소한의 항목을 제외한 모든 들어오는 트래픽이 차단됩니다. [방화벽](#the-firewall)을 참조하세요.
- **보안 수정 사항이 빠르게 도착합니다.** Omarchy가 기반으로 하는 배포판인 Arch는 롤링 배포판이므로, 취약점에 대한 수정 사항은 패키징되는 즉시 사용할 수 있습니다. `omarchy update`를 실행하면 바로 적용됩니다.
- **소프트웨어는 짧은 출처 목록에서 가져옵니다.** [소프트웨어를 가져오는 곳](#where-your-software-comes-from)을 참조하세요.

이 장의 나머지 부분은 변경할 수 있는 항목입니다: 비밀번호, 컴퓨터가 비밀번호를 묻는 시점, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot입니다. 지문 및 FIDO2 로그인에 대해서는 [하드웨어 인증](38-hardware-authentication.md)을 참조하세요.

## 비밀번호 변경하기

암호화된 설치에는 두 개의 비밀번호가 있습니다: 하나는 부팅 시 드라이브의 잠금을 해제하고, 다른 하나는 로그인 및 `sudo`용입니다. 설치 과정에서는 둘을 동일하게 설정하며, Omarchy 메뉴(`Super + Space`)의 _업데이트 > 비밀번호_는 둘을 함께 변경하므로 계속 동일하게 유지됩니다. 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브의 비밀번호를 변경한 뒤 로그인 비밀번호도 그에 맞춰 설정합니다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 변경합니다.
- 변경이 중단되면 _업데이트 > 비밀번호_를 다시 실행하세요. 지금 드라이브의 잠금을 해제하는 비밀번호를 묻고, 변경을 완료한 뒤 로그인 비밀번호를 그 비밀번호로 설정합니다.
- 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy drive password`를 실행하세요.

## 비밀번호 없는 sudo

`sudo`가 묻지 않기를 바랄 때가 있는데, 가장 흔한 경우는 AI 에이전트가 당신을 대신해 긴 시스템 작업을 하고 있을 때입니다. _설정 > 보안 > 비밀번호 없는 Sudo_를 사용하면 이 기능을 켤 수 있으며, 재부팅 후에도 끄기 전까지 계속 켜져 있습니다. 켜져 있는 내내 상단 바의 다른 표시기 옆에 대부분의 테마에서 빨간색으로 표시되는 경고 아이콘이 나타납니다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 비밀번호 없는 sudo를 끌 수 있습니다. 터미널에서는 `omarchy security passwordless sudo`입니다.

명령에서 권한 부여 또는 정리 오류가 보고되면 다시 시도하기 전에 해결하세요: 오류가 발생했다고 해서 비밀번호 없는 sudo가 꺼진 것은 아닙니다.

이 점은 분명히 알아두세요: 이 기능이 켜져 있는 동안에는 당신의 사용자로 실행되는 모든 것이 묻지 않고 root로서 무엇이든 할 수 있습니다. 그게 바로 이 기능의 목적이며, 동시에 그게 바로 위험입니다.

## 디스크 잠금

TPM 2.0 보안 칩이 있는 컴퓨터에서는 _설정 > 보안 > 디스크 잠금_을 사용하면 암호화된 디스크를 이 컴퓨터에 묶을 수 있습니다. 시작할 때 여전히 같은 디스크 비밀번호를 입력하지만, 그 비밀번호는 칩과 함께 사용할 때만 작동하므로, 누군가가 디스크를 꺼내거나 복사하더라도 비밀번호만으로는 열 수 없습니다. 새 설치에서는 일반적으로 컴퓨터가 이를 지원하면 자동으로 이 기능을 켜지만, 직접 준비한 암호화된 디스크에서는 꺼진 상태로 둡니다.

이 기능을 켜면 디스크에 아직 복구 키가 없는 경우 복구 키를 제공합니다. 비밀번호 관리자에 저장하세요: 칩이 초기화되거나 교체될 경우 이 키로 디스크를 열 수 있습니다. 디스크 잠금을 다시 선택하면 이 기능을 끌 수 있으며, 디스크를 다른 컴퓨터로 옮기거나 메인보드를 교체하기 전에 꺼야 합니다. 터미널에서는 `omarchy security tpm`도 같은 작업을 합니다.

## 비밀번호 없는 로그인

일부 컴퓨터는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 합니다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇습니다. _설정 > 보안 > 비밀번호 없는 로그인_은 디스크의 잠금을 해제하는 키를 부팅 이미지에 넣어, 컴퓨터가 데스크톱으로 바로 부팅되게 합니다. 절전 모드에서 깨어날 때도 비밀번호를 묻지 않습니다. 이 기능은 켜져 있는 동안 상단 바에 경고 아이콘이 표시되며, 그 아이콘을 클릭하거나 다시 실행해 끄기 전까지 계속 켜져 있습니다. 끄면 디스크에서 키가 제거됩니다.

이 기능이 켜져 있는 동안에는 누군가가 컴퓨터를 가져가도 암호화가 더 이상 컴퓨터를 보호하지 않습니다: 키가 컴퓨터와 함께 이동하기 때문입니다. 필요한 기간 동안만 켜 두세요. (이런 컴퓨터를 사람이 직접 다루지 않고 설치하는 방법은 [무인 설치](06-unattended-installs.md)를 참조하세요.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는 그 칩에 묶인 자체 SSH 키를 가질 수 있습니다. 비밀 정보는 컴퓨터 간에 복사되는 일이 없으며, 노트북을 잃어버리면 키 하나만 제거하면 됩니다. `omarchy security ssh key`를 실행하면 이 컴퓨터의 공개 키를 볼 수 있습니다. 처음 실행하면 키가 생성됩니다.

이 키는 비밀번호 문구나 프롬프트 없이 작동하며, 그 파일은 다른 어떤 컴퓨터에서도 쓸모가 없으므로 복사해 가서 다른 곳에서 사용할 수 없습니다. 당신이 이 컴퓨터에서 실행 중인 프로그램은 실행되는 동안 여전히 그 키를 사용할 수 있습니다. TPM 키는 Ed25519가 아니라 ECDSA이며, GitHub와 OpenSSH 모두 이를 허용합니다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못합니다. 비밀번호 문구를 설정해 직접 가져오세요.

컴퓨터 간에 키를 사용하려면 `gh auth login`으로 로그인해 SSH 메뉴에 Publish와 Revoke가 표시되도록 하세요.

1. 각 컴퓨터에서 _설정 > 보안 > SSH > GitHub에 키 게시_를 선택하거나 `omarchy security ssh publish`를 실행하세요. 키가 아직 없으면 생성하고, 복사한 뒤, 키를 추가할 GitHub 페이지를 엽니다. 컴퓨터 이름으로 제목을 지정하면 서로 구분할 수 있습니다. 이렇게 하면 SSH를 통해 `git push`도 할 수 있습니다.
2. 로그인하려는 컴퓨터에서 _설정 > 보안 > SSH > 로그인 허용_을 선택하고 GitHub에서 키를 가져오는 옵션을 선택하세요.
3. 컴퓨터를 추가하거나 은퇴시킬 때는 로그인하는 컴퓨터에서 _설정 > 보안 > SSH > GitHub에서 키 동기화_를 선택하거나 `omarchy security ssh sync`를 실행하세요. 그 이후 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거합니다. 직접 추가한 키는 그대로 둡니다. 각 계정은 GitHub 계정 ID에 고정되므로, 다른 누군가가 당신의 사용자 이름을 차지하더라도 동기화는 그 사람의 키를 들여오는 대신 거부합니다. 자신의 계정 이름을 바꾼 뒤에는 새 이름으로 동기화하세요.

컴퓨터를 은퇴시키거나 잃어버린 컴퓨터를 차단하려면 _설정 > 보안 > SSH > GitHub에서 키 취소_를 선택하거나 `omarchy security ssh revoke`를 실행하세요. GitHub의 키 페이지를 열고 이 컴퓨터의 지문을 보여주므로 올바른 키를 삭제할 수 있고, 그 뒤에는 3단계와 같이 동기화하세요. GitHub 계정의 마지막 키를 삭제하면 동기화는 당신을 잠가 버리는 대신 거부하므로, `~/.ssh/authorized_keys`에서 해당 `github:` 줄을 직접 제거하세요.

동기화된 계정의 모든 키에 이미 로컬 SSH 제한이 있으면, 동기화는 그 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록합니다. 제한된 키는 유지하면서 동기화를 중단하려면 그 주석을 제거하세요.

GitHub는 1년 동안 사용되지 않은 키를 제거합니다. 다른 컴퓨터에 로그인하는 데만 사용하는 컴퓨터는 이런 식으로 사라지게 되고, 다음 동기화에서 그 컴퓨터의 액세스가 제거됩니다.

## SSH 에이전트

TPM이 있는 컴퓨터에서는 Omarchy가 처음부터 SSH 에이전트를 실행합니다: 이 컴퓨터의 키를 보유한 TPM 에이전트입니다. `ssh-add`로 추가하는 다른 키는 그 뒤에 있는 OpenSSH 자체 에이전트로 전달되므로, 하나의 에이전트가 둘 다 처리하고 키의 비밀번호 문구는 로그인당 한 번만 입력합니다.

이전 gcr 에이전트를 설정한 적이 있으면 Omarchy는 이를 그대로 두었습니다. _설정 > 보안 > SSH > TPM으로 전환_을 선택해 전환한 뒤 로그아웃했다가 다시 로그인하세요. 이 컴퓨터의 키를 생성하고, `~/.ssh/config`가 ssh를 gcr로 보내는 경우 그 줄을 TPM 에이전트로 가리키도록 바꾸며, 이전 파일을 `~/.ssh/config.bak`로 보관합니다. gcr이 키링에서 잠금을 해제하던 키를 잠금 해제하려면 로그인할 때마다 `ssh-add path/to/private-key`를 실행하세요.

1Password를 SSH에 사용하는 경우, `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 지나쳐 보내며, `omarchy security ssh key`가 이를 알려줍니다. TPM 키를 사용하려면 그 줄을 제거하거나 둘 다 유지하세요: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`에 TPM 에이전트가 1Password의 키에도 접근할 수 있게 하는 방법이 나와 있습니다.

## 방화벽

방화벽은 기본으로 켜져 있으며 몇 가지 예외를 제외하고 들어오는 모든 트래픽을 차단합니다:

| 허용되는 항목 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| Multicast DNS (포트 5353) | 네트워크상의 프린터와 다른 장치가 서로를 찾을 수 있게 합니다. 또한 거기에 컴퓨터 이름을 알립니다. |
| Ping, DHCP 및 UPnP 검색 | 라우터에서 주소를 받는 것을 포함해 UFW의 표준 허용 항목 |
| Docker 컨테이너의 DNS 쿼리 | Docker가 컨테이너에 제공하는 개인 주소 범위에서, 컴퓨터 자체의 리졸버인 Docker 브리지 주소(172.17.0.1)에서만 허용됨 |

열려 있을 것으로 예상할 수 있는 두 가지가 더 잠겨 있습니다:

- **SSH는 꺼져 있습니다** _설정 > 보안 > SSH > 로그인 허용_을 통해 켜기 전까지는 그렇습니다. 이 옵션은 SSH 키를 승인하고, 비밀번호 로그인을 끄며, 그다음에야 포트 22를 엽니다(무차별 대입 공격에 대비해 속도 제한 적용). 같은 메뉴의 _로그인 중지_를 사용하면 다시 끌 수 있습니다.
- **Docker는 실수로 전 세계에 포트를 열 수 없습니다.** Omarchy는 컨테이너가 노출되지 않도록 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용합니다.

## 소프트웨어를 가져오는 곳

기본으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만 사용합니다. AUR에서 소프트웨어를 설치할 수는 있지만 기본 설치에서는 그렇게 하지 않습니다. 타사 브라우저 같은 몇 가지 선택 설치 항목만 AUR에서 가져옵니다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 Cloudflare의 CDN에서 호스팅되며, DDoS 보호 뒤에 있어 계속 사용할 수 있습니다. 모든 항목은 서명되어 있으며, [서명 키](#signing-keys)를 참조하세요.

## 사용하던 컴퓨터를 다른 사람에게 넘기기

컴퓨터를 다른 사람에게 넘기는 경우 재설치할 필요는 없습니다. Omarchy 메뉴에서 _제거 > 공장 초기화_를 실행하고, 확인을 위해 `reset`을 입력하고, 요청하면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하세요.

그러면 모든 사용자 계정과 `/home`에 있는 모든 것이 지워지고, 설치 이후 추가한 모든 패키지와 시스템 변경 사항이 버려지며, 컴퓨터의 신원이 지워집니다: 네트워크 연결, 호스트 키 등 모든 것이 지워집니다. 다시 부팅되면 첫 부팅 때의 설정 마법사가 나타나 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되며, 드라이브가 암호화된 경우 그 비밀번호로 드라이브의 잠금도 해제됩니다.

먼저 알아둘 세 가지:

- 이 기능은 설치 프로그램이 찍는 기본 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 작동하므로, Omarchy ISO로 설치한 컴퓨터에서만 사용할 수 있습니다.
- 공장 초기화는 보안 삭제가 아닙니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 재암호화하지 않고 비밀번호를 변경합니다. 데이터가 민감했다면 컴퓨터를 넘기기 전에 드라이브 제조업체의 보안 삭제 절차를 사용한 뒤 재설치하세요.
- Secure Boot를 켰다면 초기화하기 전에 [끄세요](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 이동한 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자는 Secure Boot를 처음부터 설정합니다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있습니다. 모든 ISO 서명과 Omarchy 저장소 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`입니다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이 키가 포함되어 있으며, 향후 키 변경 사항이 컴퓨터에 도달하는 방식도 이 패키지를 통해서입니다.

ISO 릴리스의 서명은 해당 URL에 `.sig`를 추가하면 찾을 수 있습니다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`입니다. 중국판 ISO는 대신 `omarchy-cn`으로 시작합니다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`입니다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명되었는지 확인하게 하므로, 변조된 항목은 부팅 시 로드될 수 없습니다. 일상적인 사용에는 필요하지 않지만, [Fortnite](23-gaming.md#fortnite) 같은 일부 게임에는 필요합니다.

대부분의 Intel 및 AMD PC에서 작동하며, TPM 2.0, ARM SMMU, 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)이 있는 UEFI ARM64 컴퓨터에서도 작동합니다. Mac, Raspberry Pi, Steam Deck, 또는 TPM 2.0 또는 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 사용할 수 없습니다.

가장 쉬운 설정 방법은 Omarchy 메뉴(`Super + Space`)의 _설정 > 보안 > Secure Boot_이며, 설정 과정을 안내하고 재부팅할 때마다 다시 열립니다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없습니다. 아래 단계는 같은 작업을 직접 하는 방법입니다. MSI 보드에서는 [Secure Boot 켜기](#turn-on-secure-boot)의 4단계에 있는 펌웨어 프리셋도 확인하세요.

여러 단계가 UEFI 설정, 과거에 BIOS라고 불리던 펌웨어 설정 화면에서 진행됩니다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 재부팅됩니다.

### 시작하기 전에

포기하게 되는 항목을 알아두세요:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 작동하지 않습니다.
- 일부 오래된 스냅샷은 복원할 수 없습니다.

그런 다음 다음 각 항목을 확인하세요:

- **BitLocker가 있는 Windows?** UEFI 설정을 변경하기 전에 [BitLocker를 일시 중단하세요](#windows-and-bitlocker).
- **최신 상태입니까?** `omarchy update`를 실행하고 요청하면 재부팅하세요.
- **TPM 2.0 및 IOMMU가 켜져 있습니까?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 함)과, 장치가 메모리에서 접근할 수 있는 범위를 차단하는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜세요.
- **Secure Boot 키를 지울 수 있습니까?** UEFI 설정에서 이를 허용해야 합니다. 많은 Razer Blade 같은 일부 노트북은 허용하지 않아 아직 Secure Boot를 사용할 수 없습니다.
- **MBR 디스크에서 여전히 Limine을 사용하고 있습니까?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하려면 EFI 시스템 파티션이 있는 디스크가 GPT를 사용해야 합니다. 전환 과정은 MBR(`dos`)을 발견하면 변경하기 전에 중단됩니다.
- **어떤 부트로더입니까?** `omarchy boot backend`를 실행하세요. `limine`이라고 나오면 아래 단계가 아니라 메뉴를 사용해야 합니다. 메뉴는 먼저 컴퓨터를 Secure Boot에 필요한 부트로더인 systemd-boot로 이동시키기 때문입니다. 이 작업에는 재부팅이 두 번 필요하며 되돌릴 수 없습니다. 이동하면 오래된 스냅샷이 삭제되고, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하세요.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하세요.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것입니다. 문제가 보고되면 ([문제 해결](#troubleshooting)을 참조해) 수정한 뒤 검사를 다시 실행하세요.

2. Omarchy Secure Boot를 이미 설정하고 그 키를 보관했거나, `sbctl`로 키를 관리하는 경우 3단계로 건너뛰세요. 다른 사용자 지정 Secure Boot 키에 의존하는 경우 여기서 중단하고 해당 키를 관리하는 사람에게 확인하세요. 키를 변경하면 다른 운영체제가 부팅되지 않을 수 있습니다. 그렇지 않은 경우 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래의 해당 펌웨어용 단계를 따라 Setup Mode에 들어가세요. 최종 변경 사항을 저장하고 Omarchy를 부팅하세요.

3. Omarchy로 돌아와 Secure Boot 키를 등록하세요:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고, Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하세요. **Clear All Secure Boot Keys** 직후 첫 부팅 시 HP 펌웨어는 새로 등록된 키를 한 번 지울 수 있습니다(UEFI에 직접 들어간 경우에도). UEFI에 여전히 **Platform Key: Not Enrolled**가 표시되면 저장하지 않고 종료하고, 한 번 더 등록한 뒤 UEFI에서 **Secure Boot**를 활성화하세요. 다른 모델에서는 정상적으로 재부팅하세요.

4. 대부분의 컴퓨터는 이 작업 후 스스로 Secure Boot를 켭니다. 그렇지 않은 경우 UEFI 설정에서 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요.

   MSI 보드에서는 UEFI 설정에 **Secure Boot Preset** 옵션이 있으면 Secure Boot가 자동으로 켜졌더라도 반드시 **Maximum Security**로 설정되어 있는지 확인하세요. BitLocker를 일시 중단했다면 다시 시작하기 전에 이 작업을 하세요. **Hardware/OS Compatibility** 프리셋은 서명 검사에 실패하는 부팅 구성 요소를 허용할 수 있습니다.

5. 작동하는지 확인하세요. 모든 줄에 `PASS`라고 표시되어야 합니다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜세요](#windows-and-bitlocker).

### Secure Boot 키 지우기

해당 펌웨어용 단계를 사용해 Setup Mode에 들어가세요. 다른 브랜드에서는 **모든** Secure Boot 키를 지우는 옵션을 선택하세요. 해당 단계에서 요구할 때만 **Restore Factory Keys**를 선택하세요. **Reset All Keys**와 **Reset BIOS Defaults**는 피하세요. 메뉴 이름은 모델마다 다르므로 옵션을 찾을 수 없으면 컴퓨터 설명서를 확인하세요.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택하세요. Custom Mode는 켜 둔 상태로 두세요. InsydeH2O _Security_ 메뉴가 있는 모델(XPS 13 DX13260 등)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정하세요. 재부팅 시 표시되는 확인 코드를 수락하세요. [문제 해결](#troubleshooting)을 참조하세요. 이후 그래픽 카드가 있는 데스크톱에서 시작 시 화면이 검게 유지되면 모니터를 대신 메인보드에 연결하세요. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 모든 키가 지워지지 않습니다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤 _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_. **Reset without saving**을 제안하면 아니요라고 답하세요. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (또는 OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**, 그다음 재부팅할 때 확인하세요. |
| **Framework** | _Security > Secure Boot > PK Options_: **Platform Key (PK)**만 삭제하세요. PK를 삭제하는 동안 **Enforce Secure Boot**는 그대로 두세요. **Erase all Secure Boot Settings**는 피하세요. 영향을 받는 펌웨어에서는 Linux에서 Secure Boot 상태를 숨길 수 있습니다. 이미 키를 지웠다면 **Enforce Secure Boot**를 끄고 **Restore Secure Boot to Factory Settings**를 선택한 뒤 저장하고 Omarchy를 한 번 부팅하세요. 펌웨어로 돌아가 PK를 삭제하고, Omarchy가 키를 등록할 때까지 **Enforce Secure Boot**를 꺼 둔 상태로 두세요. 등록하고 재부팅한 뒤 Secure Boot가 꺼져 있으면 UEFI에서 **Enforce Secure Boot**를 다시 켜세요. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 변경되면 복구 키를 요구할 수 있습니다. 따라서 BitLocker가 있는 Windows도 사용하는 경우 Secure Boot를 설정하는 동안 이를 일시 중단하세요. (여기서는 일시 중단으로 충분합니다. Omarchy를 Windows 옆에 설치하는 것은 다릅니다: 그 경우에는 BitLocker를 [완전히 꺼야](04-dual-boot-install.md#bitlocker) 합니다.)

먼저 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하세요. 그런 다음 UEFI 설정을 변경하기 전에 Windows에서 관리자로 터미널을 열고 다음을 실행하세요:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하세요.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. BitLocker가 있는 Windows를 사용하는 경우 먼저 [일시 중단하세요](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하세요.
3. Omarchy로 돌아와 다음을 실행하세요:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜세요](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급함 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며, Secure Boot는 이를 로드할 수 없습니다. 이름이 지정된 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open` 같은 Omarchy의 서명된 버전으로 교체하세요. Xbox 컨트롤러의 경우 `omarchy install gaming xbox-controllers`를 실행하세요. 서명된 드라이버를 사용하려면 `linux-omarchy`가 유일한 커널이어야 하며 업데이트에서 제외되어서는 안 됩니다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜세요. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하세요. |
| IOMMU를 사용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜세요. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하세요. |
| 등록 중 `immutable` 키 오류 | 기존 펌웨어 키가 등록을 막고 있을 수 있습니다. 새 키로 설정하는 경우 [해당 펌웨어용 지침](#clearing-secure-boot-keys)을 따라 Setup Mode에 들어가세요. |
| 설정에서 계속 키를 지우라고 하거나 UEFI에서 **Audit Mode**만 제공함 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하세요. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고 재부팅 시 표시되는 확인 코드를 수락하세요. 펌웨어가 Audit Mode에 있는 동안에는 Secure Boot 강제 적용이 꺼져 있습니다. Omarchy를 부팅하고 _설정 > 보안 > Secure Boot_를 여세요. **Re-enroll Secure Boot keys**가 제공되면 선택한 뒤 **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 지침을 따르세요. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일을 다시 서명했습니다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하세요. 오류에서 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하세요. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하세요. 그런 다음 `sudo omarchy boot rebuild`를 실행하세요. Omarchy의 파일에 `sbctl sign`을 사용하지 마세요. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 끄세요](#turn-off-secure-boot). |
