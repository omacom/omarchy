# 보안

Omarchy는 보안을 극도로 진지하게 취급합니다. 이 운영체제는 _진짜 세상_에서 _진짜 일_을 하는 데 사용할 수 있도록 만들어졌으며, 노트북을 잃어버리는 일이 보안 비상사태로 이어져서는 안 됩니다. 아무것도 설정할 필요 없이, 처음부터 다음과 같이 동작합니다.

- **현재 Omarchy ISO는 시스템과 파일을 암호화합니다.** 표준 Linux 디스크 암호화인 LUKS를 사용합니다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 보호합니다. 이전 설치는 암호화 없이 설정되었을 수 있습니다.
- **방화벽이 켜져 있습니다.** 가정용 네트워크에 필요한 최소한의 경우를 제외하고 모든 들어오는 트래픽이 차단됩니다. [방화벽](#the-firewall)을 참고하세요.
- **보안 수정 사항이 빠르게 도착합니다.** Omarchy가 기반하는 배포판인 Arch는 롤링 배포판이므로, 취약점에 대한 수정 사항은 패키징되는 즉시 사용할 수 있습니다. `omarchy update`를 실행하면 바로 적용됩니다.
- **소프트웨어는 짧은 출처 목록에서 제공됩니다.** [소프트웨어가 제공되는 출처](#where-your-software-comes-from)를 참고하세요.

이 장의 나머지는 변경할 수 있는 것들에 관한 내용입니다. 비밀번호, 컴퓨터가 비밀번호를 묻는 시점, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot입니다. 지문 및 FIDO2 로그인은 [하드웨어 인증](38-hardware-authentication.md)을 참고하세요.

## 비밀번호 변경하기

암호화된 설치에는 비밀번호가 두 개 있습니다. 하나는 부팅 시 드라이브 잠금을 해제하고, 다른 하나는 로그인 및 `sudo`에 사용됩니다. 설정 과정에서 두 비밀번호는 동일하게 만들어지며, Omarchy 메뉴(`Super + Space`)의 _Update > Password_는 두 비밀번호를 함께 변경하므로 계속 동일하게 유지됩니다. 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브 비밀번호를 변경한 뒤 로그인 비밀번호를 그와 일치하게 설정합니다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 변경합니다.
- 변경이 중단되면 _Update > Password_를 다시 실행하세요. 현재 드라이브 잠금을 해제하는 비밀번호를 묻고, 변경을 완료한 뒤 로그인 비밀번호를 그 비밀번호로 설정합니다.
- 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy drive password`를 실행하세요.

## 비밀번호 없는 sudo

가끔은 `sudo`가 더 이상 묻지 않기를 원할 때가 있습니다. AI 에이전트가 여러분을 대신해 긴 시간 동안 시스템 작업을 하고 있을 때가 가장 흔합니다. _Setup > Security > Passwordless Sudo_는 접근을 얼마나 오래 허용할지 묻습니다. **15분**, **1시간**, **1일**, 또는 **영구적으로** 중에서 선택할 수 있습니다. 접근이 활성화되어 있는 동안 상단 바의 다른 표시들 옆에 빨간색 경고 아이콘이 나타납니다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 접근이 꺼집니다. `omarchy security passwordless sudo 30`처럼 1부터 1440 사이의 분 수를 직접 전달할 수도 있고, `omarchy security passwordless sudo permanent`를 사용할 수도 있습니다.

시간 제한 접근은 자동으로 만료되며, 마감 시한을 넘긴 일시 중단 상태에서 복귀한 직후에도 즉시 만료됩니다. 컴퓨터를 다시 시작하면 일찍 종료됩니다. 영구 접근은 재부팅 후에도 유지되며, 직접 비활성화할 때까지 계속 활성화됩니다.

Omarchy 업데이트로 인해 시간 제한 접근이 일찍 종료될 수 있습니다. 또한 명령이 권한 부여 또는 정리 오류를 보고하면 다시 시도하기 전에 먼저 해결하세요. 오류가 발생했다고 해서 비밀번호 없는 접근이 꺼진 것은 아닙니다.

이 기능은 눈을 똑바로 뜨고 판단하세요. 켜져 있는 동안 여러분의 사용자로 실행되는 모든 것은 묻지 않고 root 권한으로 무엇이든 할 수 있습니다. 그것이 이 기능의 목적 전체이며, 동시에 위험 전체입니다.

## 비밀번호 없는 로그인

어떤 컴퓨터는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 합니다. 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇습니다. _Setup > Security > Passwordless Login_은 디스크 잠금을 해제하는 키를 부팅 이미지에 넣으므로, 컴퓨터가 **다음 부팅**, **다음 3회 부팅**, 또는 **항상** 데스크톱으로 바로 부팅됩니다. 절전 상태에서 깨어날 때도 비밀번호를 묻지 않습니다. 다시 실행하면 꺼지며, 디스크에서 키가 제거됩니다.

켜져 있는 동안에는 누군가 컴퓨터를 가져가도 암호화가 더 이상 보호하지 못합니다. 키가 컴퓨터와 함께 이동하기 때문입니다. 필요한 동안에만 켜 두세요. (이러한 컴퓨터의 무인 설치는 [무인 설치](06-unattended-installs.md)를 참고하세요.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는 그 칩에 묶인 자체 SSH 키를 가질 수 있습니다. 비밀 정보는 컴퓨터 간에 절대 복사되지 않으며, 노트북을 잃어버리면 키 하나만 제거하면 됩니다. 이 컴퓨터의 공개 키를 보려면 `omarchy security ssh key`를 실행하세요. 처음 실행하면 키를 생성합니다.

키는 패스프레이즈나 프롬프트 없이 작동하며, 그 파일은 다른 어떤 컴퓨터에서도 쓸모가 없으므로 복사해서 다른 곳에서 사용할 수 없습니다. 이 컴퓨터에서 여러분의 사용자로 실행되는 프로그램은 실행 중일 때 여전히 그 키를 사용할 수 있습니다. TPM 키는 Ed25519가 아니라 ECDSA이며, GitHub와 OpenSSH 모두 이를 허용합니다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못합니다. 패스프레이즈와 함께 직접 키를 가져오세요.

컴퓨터 간에 키를 사용하려면 `gh auth login`으로 로그인하여 SSH 메뉴에 Publish와 Revoke가 표시되도록 하세요.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish SSH Key to GitHub_를 선택하거나 `omarchy security ssh publish`를 실행하세요. 키가 아직 없으면 생성하고, 키를 복사한 뒤, 키를 추가할 GitHub 페이지를 엽니다. 구분할 수 있도록 컴퓨터 이름으로 제목을 지정하세요. 이렇게 하면 SSH로 `git push`도 할 수 있습니다.
2. 로그인하려는 컴퓨터에서 _Setup > Security > SSH > Allow SSH Logins_를 선택하고 GitHub에서 키를 가져오도록 선택하세요.
3. 컴퓨터를 추가하거나 은퇴시킬 때는 로그인하는 컴퓨터에서 _Setup > Security > SSH > Sync SSH Keys from GitHub_를 선택하거나 `omarchy security ssh sync`를 실행하세요. 그 이후에 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거합니다. 직접 추가한 키는 그대로 둡니다. 각 계정은 해당 GitHub 계정 ID에 고정되므로, 다른 사람이 여러분의 사용자명을 차지하더라도 sync는 그 사람의 키를 들여보내는 대신 거부합니다. 본인 계정 이름을 변경한 뒤에는 새 이름으로 동기화하세요.

컴퓨터를 은퇴시키거나 잃어버린 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke SSH Key on GitHub_를 선택하거나 `omarchy security ssh revoke`를 실행하세요. GitHub의 키 페이지를 열고 이 컴퓨터의 지문을 보여주므로 올바른 키를 삭제할 수 있으며, 그다음 3단계와 같이 동기화하세요. GitHub 계정의 마지막 키를 삭제하면 sync는 잠기는 것을 방지하기 위해 거부하므로, `~/.ssh/authorized_keys`에서 해당 `github:` 줄을 직접 제거하세요.

동기화된 계정의 모든 키에 이미 로컬 SSH 제한이 있으면, sync는 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록합니다. 제한된 키는 유지하면서 동기화를 중단하려면 그 주석을 제거하세요.

GitHub는 1년 동안 GitHub와 함께 사용되지 않은 키를 제거합니다. 다른 컴퓨터에만 로그인하는 컴퓨터는 그렇게 사라지게 되며, 다음 동기화에서 그 접근 권한이 제거됩니다.

## SSH 에이전트

TPM이 있는 컴퓨터에서는 Omarchy가 기본적으로 SSH 에이전트를 실행합니다. 이 컴퓨터의 키를 보관하는 TPM 에이전트입니다. `ssh-add`로 추가하는 다른 키는 그 뒤에 있는 OpenSSH 자체 에이전트로 전달되므로 하나의 에이전트가 둘 다 처리하며, 로그인당 한 번만 키의 패스프레이즈를 입력하면 됩니다.

이전에 오래된 gcr 에이전트를 설정했다면 Omarchy는 그대로 두었습니다. _Setup > Security > SSH > Switch SSH to TPM_을 선택하여 전환한 뒤 로그아웃했다가 다시 로그인하세요. 이 컴퓨터의 키를 생성하고, `~/.ssh/config`가 ssh를 gcr로 보내고 있으면 그 줄이 TPM 에이전트를 가리키도록 바꾸며, 이전 파일은 `~/.ssh/config.bak`로 유지합니다. gcr이 키링에서 잠금 해제하던 키를 잠금 해제하려면 로그인할 때마다 `ssh-add path/to/private-key`를 실행하세요.

SSH에 1Password를 사용하면 `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 지나쳐 보내며, `omarchy security ssh key`가 그렇게 알려줍니다. TPM 키를 사용하려면 그 줄을 제거하거나, 둘 다 유지하세요. `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트가 1Password의 키에도 접근할 수 있게 하는 방법을 보여줍니다.

## 방화벽

방화벽은 기본적으로 켜져 있으며, 몇 가지 예외를 제외하고 모든 들어오는 트래픽을 차단합니다.

| 들어오는 연결 허용 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| 멀티캐스트 DNS(포트 5353) | 네트워크상의 프린터와 다른 장치가 서로를 찾을 수 있게 합니다. 또한 거기에 여러분의 컴퓨터 이름을 알립니다. |
| Ping, DHCP, UPnP 검색 | 라우터에서 주소를 받는 것을 포함하는 UFW의 표준 허용 항목 |
| Docker 컨테이너의 DNS 쿼리 | Docker 브리지 주소(172.17.0.1), 즉 컴퓨터 자체 리졸버에서만 허용되며, Docker가 컨테이너에 제공하는 사설 주소 범위에서 온 경우에만 허용됩니다 |

열려 있을 것으로 기대할 수 있는 두 가지가 더 잠겨 있습니다.

- **SSH는 꺼져 있습니다.** _Setup > Security > SSH > Allow SSH Logins_로 켤 때까지 꺼져 있으며, 이 메뉴는 SSH 키에 권한을 부여하고, 비밀번호 로그인을 끈 뒤, 그 후에만 포트 22를 엽니다(무차별 대입 공격에 대비해 속도 제한 적용). 같은 메뉴의 _Stop SSH Logins_는 다시 끕니다.
- **Docker가 실수로 포트를 전 세계에 열 수 없습니다.** Omarchy는 컨테이너가 노출되지 않도록 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용합니다.

## 소프트웨어가 제공되는 출처

기본적으로 Omarchy는 Arch 자체의 core/extra/multilib 리포지토리(ARM 컴퓨터에서는 Arch Linux ARM)와 자체 Omarchy Package Repository의 패키지에만 의존합니다. AUR에서 소프트웨어를 설치할 수는 있지만 기본 설치는 그렇게 하지 않습니다. 타사 브라우저 같은 몇 가지 선택 설치만 AUR에서 가져옵니다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 Cloudflare의 CDN에 호스팅되며 DDoS 보호 뒤에 있어 계속 사용할 수 있습니다. 모든 것은 서명되어 있으며, [서명 키](#signing-keys)를 참고하세요.

## 사용하던 컴퓨터를 다른 사람에게 넘기기

컴퓨터를 다른 사람에게 넘길 때 다시 설치할 필요는 없습니다. Omarchy 메뉴에서 _Remove > Factory Reset_를 실행하고, 확인을 위해 `reset`를 입력하고, 요구하면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하세요.

그러면 모든 사용자 계정과 `/home`의 모든 것이 지워지고, 설치 이후에 만든 모든 패키지와 시스템 변경 사항이 버려지며, 네트워크 연결, 호스트 키 등을 포함한 컴퓨터의 정체성이 지워집니다. 다시 부팅되는 것은 첫 부팅 때의 설정 마법사이며, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되어 있고, 암호화된 경우 그 비밀번호로 드라이브 잠금도 해제됩니다.

먼저 알아야 할 세 가지가 있습니다.

- 설치 프로그램이 찍은 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 작동하므로, Omarchy ISO로 설치한 컴퓨터에서만 사용할 수 있습니다.
- 공장 초기화는 보안 삭제가 아닙니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 기존 내용을 다시 암호화하지 않은 채 비밀번호만 변경합니다. 데이터가 민감했다면 컴퓨터를 넘기기 전에 드라이브 제조사의 보안 삭제 절차를 사용한 뒤 다시 설치하세요.
- Secure Boot를 켰다면 초기화 전에 [끄세요](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 이동한 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자는 Secure Boot를 처음부터 설정합니다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있으므로, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있습니다. 모든 ISO 서명과 Omarchy repo 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`입니다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 포함되어 있으며, 향후 키 변경이 여러분의 컴퓨터에 도달하는 방식이기도 합니다.

모든 ISO 릴리스의 서명은 URL에 `.sig`를 추가하여 찾을 수 있습니다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`와 같습니다. 중국판 ISO는 대신 `omarchy-cn`으로 시작합니다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`와 같습니다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명되었는지 확인하게 하므로, 변조된 것은 부팅 시 로드될 수 없습니다. 일상적인 사용에는 필요하지 않지만, [Fortnite](23-gaming.md#fortnite) 같은 일부 게임에는 필요합니다.

대부분의 Intel 및 AMD PC에서 작동하며, TPM 2.0, ARM SMMU, 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)이 있는 UEFI ARM64 컴퓨터에서도 작동합니다. Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16에서는 사용할 수 없으며, TPM 2.0 또는 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서도 사용할 수 없습니다. ZBook에는 Secure Boot와 충돌하는 절전 해결 방법이 필요합니다.

가장 쉽게 설정하는 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_이며, 아래의 모든 과정을 안내하고 재부팅할 때마다 다시 열립니다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없습니다. 아래 단계는 같은 작업을 직접 수행하는 방법입니다.

여러 단계는 예전에는 BIOS라고 불렸던 펌웨어 설정 화면인 UEFI 설정에서 이루어집니다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 다시 시작합니다.

### 시작하기 전에

포기해야 하는 것을 알아 두세요.

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 작동하지 않습니다.
- 일부 오래된 스냅샷은 복원할 수 없습니다.

그다음 다음 항목을 각각 확인하세요.

- **BitLocker를 쓰는 Windows가 있습니까?** UEFI 설정에서 무엇이든 변경하기 전에 [BitLocker를 일시 중단](#windows-and-bitlocker)하세요.
- **최신 상태입니까?** `omarchy update`를 실행하고 요구하면 재부팅하세요.
- **TPM 2.0과 IOMMU가 켜져 있습니까?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 함)과, 장치가 메모리에서 접근할 수 있는 범위를 제한하는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜세요.
- **Secure Boot 키를 지울 수 있습니까?** UEFI 설정에서 허용해야 합니다. 많은 Razer Blade 같은 일부 노트북은 허용하지 않아 아직 Secure Boot를 사용할 수 없습니다.
- **MBR 디스크에서 여전히 Limine을 사용하고 있습니까?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하기 전에, EFI 시스템 파티션이 있는 디스크는 GPT를 사용해야 합니다. 전환 과정은 MBR(`dos`)를 발견하면 변경하기 전에 중단됩니다.
- **어떤 부트로더입니까?** `omarchy boot backend`를 실행하세요. `limine`이라고 나오면 아래 단계가 아니라 메뉴를 사용해야 합니다. 먼저 컴퓨터를 Secure Boot에 필요한 systemd-boot로 이동시키기 때문입니다. 이 작업은 두 번 재부팅되며 되돌릴 수 없습니다. 이 이동으로 오래된 스냅샷이 삭제되고 Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체 부팅 메뉴로 Windows를 시작할 수 있는지 확인하세요.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하세요.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것입니다. 문제를 보고하면 수정하고([문제 해결](#troubleshooting) 참고) 검사를 다시 실행하세요.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리하고 있다면 3단계로 건너뛰세요. 다른 사용자 지정 Secure Boot 키에 의존하고 있다면 여기서 멈추고 그 키를 관리하는 사람과 확인하세요. 키를 지우면 다른 운영체제가 부팅되지 않을 수 있습니다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표와 같이 모든 Secure Boot 키를 지운 뒤 저장하고 종료하세요.

3. Omarchy로 돌아와 Secure Boot 키를 등록하세요.

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고 Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하세요. **Clear All Secure Boot Keys** 직후 첫 부팅에서는 HP 펌웨어가 새로 등록한 키를 한 번 지울 수 있습니다(UEFI로 직접 들어가는 경우에도 마찬가지). UEFI에 여전히 **Platform Key: Not Enrolled**가 표시되면 저장하지 않고 종료한 뒤 한 번 더 등록하고, 그다음 UEFI에서 **Secure Boot**를 활성화하세요. 다른 모델에서는 정상적으로 재부팅하세요.

4. 대부분의 컴퓨터는 이 과정 후 스스로 Secure Boot를 켭니다. 그렇지 않으면 UEFI 설정에서 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요.

5. 작동하는지 확인하세요. 모든 줄이 `PASS`라고 표시되어야 합니다.

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅하여 [다시 켜세요](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하세요. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마세요. 메뉴 이름은 모델마다 다르므로 찾을 수 없으면 컴퓨터 설명서를 확인하세요.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택하세요. Custom Mode는 켜 둔 채로 두세요. 그래픽 카드가 있는 데스크톱에서 이후 시작 시 화면이 검게 유지되면 모니터를 대신 마더보드에 연결하세요. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 모든 키가 지워지지 않습니다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하세요. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고 **Provision Factory Default Keys**를 끈 뒤 _Key Management > Delete All Secure Boot Variables_를 선택하세요. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_를 선택하세요. **Reset without saving**을 제안하면 아니요라고 답하세요. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하세요. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(또는 OmniBook의 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤 재부팅할 때 확인하세요. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 두세요. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 구성이 변경되면 복구 키를 요구할 수 있습니다. 따라서 Windows와 BitLocker도 함께 사용한다면 Secure Boot를 설정하는 동안 일시 중단하세요. (여기서는 일시 중단으로 충분합니다. Omarchy를 Windows 옆에 설치하는 것은 다릅니다. 그 경우에는 BitLocker를 [완전히 꺼야](04-dual-boot-install.md#bitlocker) 합니다.)

먼저 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하세요. 그다음 UEFI 설정을 변경하기 전에 Windows에서 관리자 권한으로 터미널을 열고 다음을 실행하세요.

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하세요.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용한다면 먼저 [일시 중단](#windows-and-bitlocker)하세요.
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하세요.
3. Omarchy로 돌아와 다음을 실행하세요.

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅하여 [다시 켜세요](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급함 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며, Secure Boot는 이를 로드할 수 없습니다. 이름이 지정된 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하세요. Xbox 컨트롤러는 `omarchy install gaming xbox-controllers`를 실행하세요. 서명된 드라이버를 사용하려면 `linux-omarchy`가 유일한 커널이어야 하며 업데이트가 보류되어서는 안 됩니다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜세요. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하세요. |
| IOMMU를 사용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜세요. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하세요. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있습니다. 새 키로 설정하는 경우 **모든** Secure Boot 키를 지우는 옵션을 사용하세요. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일을 다시 서명했습니다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하세요. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하세요. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하세요. 그다음 `sudo omarchy boot rebuild`를 실행하세요. Omarchy 파일에 `sbctl sign`을 사용하지 마세요. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot 끄기](#turn-off-secure-boot)를 하세요. |
