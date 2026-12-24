# 보안

Omarchy는 보안을 극도로 진지하게 여긴다. 이것은 _실제 세상_에서 _실제 업무_를 하는 데 사용할 수 있는 운영체제로 만들어졌으며, 노트북을 잃어버리는 일이 보안 비상사태로 이어져서는 안 된다. 기본 상태에서 직접 설정할 것은 아무것도 없다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화한다.** 표준 Linux 디스크 암호화인 LUKS를 사용한다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 보호한다. 이전 설치는 암호화 없이 설정되었을 수 있다.
- **방화벽이 켜져 있다.** 가정용 네트워크에 필요한 약간의 경우를 제외한 모든 인바운드 트래픽이 차단된다. [방화벽](#the-firewall)을 참조하라.
- **보안 수정이 빠르게 도착한다.** Omarchy가 기반을 둔 배포판인 Arch는 롤링 배포판이므로, 어떤 취약점에 대한 수정이든 패키징되는 즉시 사용할 수 있다. `omarchy update`를 실행하면 바로 적용된다.
- **소프트웨어는 짧은 출처 목록에서 온다.** [소프트웨어 출처](#where-your-software-comes-from)를 참조하라.

이 장의 나머지는 바꿀 수 있는 것들에 관한 것이다: 비밀번호, 기기가 언제 비밀번호를 묻는지, 기기를 다른 사람에게 넘기는 방법, 그리고 Secure Boot. 지문 및 FIDO2 로그인에 대해서는 [하드웨어 인증](38-hardware-authentication.md)을 참조하라.

## 비밀번호 변경

암호화된 설치에는 두 개의 비밀번호가 있다: 하나는 부팅 시 드라이브를 잠금 해제하고, 다른 하나는 로그인 및 `sudo`용이다. 설치 과정에서는 둘을 같게 만들며, Omarchy 메뉴(`Super + Space`)의 _Update > Password_가 둘을 함께 변경하므로 계속 같게 유지된다. 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 물은 뒤, 드라이브 비밀번호를 변경하고 로그인 비밀번호를 그에 맞게 설정한다.

- 드라이브 암호화가 없는 기기에서는 로그인 비밀번호만 변경한다.
- 변경이 중단되면 _Update > Password_를 다시 실행하라. 현재 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 마무리한 뒤, 로그인 비밀번호를 그 비밀번호로 설정한다.
- 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy drive password`를 실행하라.

## 비밀번호 없는 sudo

때로는 `sudo`가 묻는 것을 멈추길 원할 때가 있는데, 가장 흔한 경우는 AI 에이전트가 당신을 대신해 긴 시스템 작업을 하고 있을 때다. _Setup > Security > Passwordless Sudo_를 켜면 그 상태가 유지되며, 재부팅해도 유지되고, 끌 때까지 계속된다. 켜져 있는 내내 상단 바의 다른 표시기 옆에 빨간색 경고 아이콘이 앉아 있다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 비밀번호 없는 sudo를 끈다. 터미널에서는 `omarchy security passwordless sudo`다.

명령이 권한 부여 또는 정리 오류를 보고하면 다시 시도하기 전에 해결하라: 오류가 발생했다고 해서 비밀번호 없는 sudo가 꺼졌다는 뜻은 아니다.

이 기능에 대해서는 눈을 똑바로 뜨고 있어야 한다: 켜져 있는 동안 당신의 사용자로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있다. 그것이 바로 이 기능의 목적이며, 동시에 바로 그 위험이다.

## 비밀번호 없는 로그인

어떤 기기는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 한다: 원격 기기, 홈 서버, 또는 에이전트에게 맡긴 기기다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣으므로, 기기가 곧바로 데스크톱으로 부팅된다. 절전 상태에서 깨어날 때도 비밀번호를 묻지 않게 된다. 빨간색 경고 아이콘이 상단 바에 표시된 채로 켜져 있으며, 그 아이콘을 클릭하거나 다시 실행해 끌 때까지 유지되고, 끄면 디스크에서 키가 제거된다.

켜져 있는 동안에는 누군가 기기를 가져가도 암호화가 더 이상 기기를 보호하지 않는다: 키가 기기와 함께 이동한다. 필요한 기간에만 켜 두라. (이러한 기기를 손대지 않고 설치하는 방법에 대해서는 [무인 설치](06-unattended-installs.md)를 참조하라.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는 그 칩에 묶인 자체 SSH 키를 가질 수 있다. 비밀 정보가 컴퓨터 사이에 복사되는 일은 결코 없으며, 노트북을 잃어버리면 키 하나를 제거하면 된다. 이 컴퓨터의 공개 키를 보려면 `omarchy security ssh key`를 실행하라. 처음 실행하면 하나가 생성된다.

키는 패스프레이즈나 프롬프트 없이 작동하며, 그 파일은 다른 어떤 기기에서도 쓸모가 없으므로 복사해 가서 다른 곳에서 사용할 수 없다. 이 컴퓨터에서 당신의 사용자로 실행 중인 프로그램은 실행되는 동안 여전히 그 키를 사용할 수 있다. TPM 키는 Ed25519가 아니라 ECDSA이며, GitHub와 OpenSSH 모두 이를 허용한다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못한다. 패스프레이즈와 함께 직접 가져와야 한다.

컴퓨터 사이에서 키를 사용하려면 `gh auth login`으로 로그인해 SSH 메뉴에 Publish와 Revoke가 표시되게 하라.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish SSH Key to GitHub_를 선택하거나 `omarchy security ssh publish`를 실행하라. 아직 키가 없으면 생성하고, 복사한 뒤, 추가할 수 있는 GitHub 페이지를 연다. 컴퓨터 이름으로 제목을 붙여 구분할 수 있게 하라. 이렇게 하면 SSH를 통해 `git push`도 할 수 있다.
2. 로그인하려는 컴퓨터에서는 _Setup > Security > SSH > Allow SSH Logins_를 선택하고 GitHub에서 키를 가져오는 것을 선택하라.
3. 컴퓨터를 추가하거나 은퇴시킬 때는 로그인하는 컴퓨터들에서 _Setup > Security > SSH > Sync SSH Keys from GitHub_를 선택하거나 `omarchy security ssh sync`를 실행하라. 그동안 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거한다. 직접 추가한 키는 그대로 둔다. 각 계정은 GitHub 계정 ID에 고정되므로, 다른 누군가가 당신의 사용자 이름을 차지하더라도 동기화는 그 사람의 키를 들여보내는 대신 거부한다. 자신의 계정 이름을 바꾼 뒤에는 새 이름으로 동기화하라.

컴퓨터를 은퇴시키거나 잃어버린 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke SSH Key on GitHub_를 선택하거나 `omarchy security ssh revoke`를 실행하라. GitHub의 내 키 페이지를 열고 이 컴퓨터의 지문을 보여주므로 올바른 것을 삭제할 수 있으며, 그다음 3단계와 같이 동기화하라. GitHub 계정의 마지막 키를 삭제하면 동기화는 당신을 잠가 버리는 대신 거부하므로, `~/.ssh/authorized_keys`에서 해당 `github:` 줄을 직접 제거하라.

동기화된 계정의 모든 키에 이미 로컬 SSH 제한이 있으면, 동기화는 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록한다. 제한된 키를 유지하면서 동기화를 중단하려면 그 주석을 제거하라.

GitHub는 1년 동안 사용되지 않은 키를 제거한다. 오직 다른 컴퓨터들에만 로그인하는 컴퓨터는 그렇게 떨어져 나가며, 다음 동기화에서 그 접근 권한이 제거된다.

## SSH 에이전트

TPM이 있는 컴퓨터에서는 Omarchy가 기본 상태에서 SSH 에이전트를 실행한다: 이 컴퓨터의 키를 보관하는 TPM 에이전트다. `ssh-add`로 추가하는 다른 키들은 그 뒤에 있는 OpenSSH 자체 에이전트로 넘어가므로, 하나의 에이전트가 둘 다 제공하며, 로그인당 한 번만 키의 패스프레이즈를 입력하면 된다.

이전 gcr 에이전트를 설정했다면 Omarchy는 그대로 두었다. 전환하려면 _Setup > Security > SSH > Switch SSH to TPM_을 선택한 뒤 로그아웃했다가 다시 로그인하라. 이 컴퓨터의 키를 생성하며, `~/.ssh/config`가 ssh를 gcr로 보낸다면 그 줄을 TPM 에이전트를 가리키도록 바꾸고 이전 파일을 `~/.ssh/config.bak`로 보관한다. 각 로그인 후에는 gcr이 키링에서 잠금 해제하던 키를 잠금 해제하기 위해 `ssh-add path/to/private-key`를 실행하라.

SSH에 1Password를 사용한다면, `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 건너뛰어 보내며, `omarchy security ssh key`가 그렇게 알려준다. TPM 키를 사용하려면 그 줄을 제거하거나 둘 다 유지하라: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트가 1Password의 키에도 닿을 수 있게 하는 방법을 보여준다.

## 방화벽

방화벽은 기본적으로 켜져 있으며 몇 가지 예외를 제외하고 모든 인바운드 트래픽을 차단한다:

| 허용되는 인바운드 | 이유 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| Multicast DNS (port 5353) | 네트워크의 프린터와 다른 기기들이 서로를 찾을 수 있게 한다. 또한 거기에 컴퓨터 이름을 알린다. |
| Ping, DHCP, and UPnP discovery | 라우터에서 주소를 받는 것을 포함하는 UFW의 표준 허용 항목 |
| Docker 컨테이너에서 오는 DNS 쿼리 | Docker 브리지 주소(172.17.0.1), 즉 컴퓨터 자체 리졸버에서만 허용되며, Docker가 컨테이너에 부여하는 사설 주소 범위에서 온 것만 허용된다 |

열려 있을 것으로 예상할 수 있는 두 가지가 더 잠겨 있다:

- **SSH가 꺼져 있다.** _Setup > Security > SSH > Allow SSH Logins_를 통해 켜기 전까지는 꺼져 있으며, 이 메뉴는 SSH 키를 승인하고, 비밀번호 로그인을 끈 뒤에야 port 22를 연다(무차별 대입 공격에 대해 속도 제한이 적용된다). 같은 메뉴의 _Stop SSH Logins_를 선택하면 다시 꺼진다.
- **Docker가 실수로 포트를 전 세계에 열 수 없다.** Omarchy는 컨테이너가 노출되지 않도록 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용한다.

## 소프트웨어 출처

기본적으로 Omarchy는 Arch 자체 core/extra/multilib 저장소(ARM 기기에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지에만 의존한다. AUR에서 소프트웨어를 설치할 수는 있지만 기본 설치는 그렇게 하지 않는다. 타사 브라우저 같은 몇 가지 선택 설치만이 AUR에서 가져온다.

Omarchy의 배포 인프라는(ISO, Omarchy 패키지, Arch 미러) Cloudflare의 CDN에 호스팅되며, DDoS 보호 뒤에 있어 가용성을 유지한다. 모든 것이 서명되어 있으니 [서명 키](#signing-keys)를 참조하라.

## 이미 사용한 기기 넘기기

기기를 다른 사람에게 넘긴다면 재설치할 필요가 없다. Omarchy 메뉴에서 _Remove > Factory Reset_를 실행하고, 확인을 위해 `reset`을 입력하고, 요청받으면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하라.

그러면 모든 사용자 계정과 `/home`의 모든 것이 지워지고, 설치 이후 만든 모든 패키지와 시스템 변경이 버려지며, 기기의 신원이 지워진다: 네트워크 연결, 호스트 키 등 모든 것이 그렇다. 다시 부팅되는 것은 첫 부팅 때의 설정 마법사이며, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되어 있고, 드라이브가 암호화되어 있으면 그 비밀번호로 잠금도 해제된다.

먼저 알아야 할 세 가지:

- 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 작동하므로, Omarchy ISO로 설치한 기기에서만 사용할 수 있다.
- 공장 초기화는 보안 삭제가 아니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 기존 내용을 다시 암호화하지 않고 비밀번호만 변경한다. 데이터가 민감했다면 재설치하고 기기를 넘기기 전에 드라이브 제조업체의 보안 삭제 절차를 사용하라.
- Secure Boot를 켰다면 초기화 전에 [끄라](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 옮겨진 기기는 원래 부트로더로 돌아가므로, 다음 소유자는 Secure Boot를 처음부터 설정한다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있으므로, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있다. 모든 ISO 서명과 Omarchy 저장소 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 들어 있으며, 향후 키 변경이 기기에 도달하는 방식이기도 하다.

모든 ISO 릴리스의 서명은 URL에 `.sig`를 붙이면 찾을 수 있는데, 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`와 같다. 중국판 ISO는 대신 `omarchy-cn`으로 시작하며, 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`와 같다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명되었는지 확인하게 하므로, 변조된 것은 부팅 시 로드될 수 없다. 일상적인 사용에는 필요 없지만, 일부 게임에는 필요한데, 예를 들어 [Fortnite](23-gaming.md#fortnite)가 그렇다.

대부분의 Intel 및 AMD PC에서 작동하며, TPM 2.0, ARM SMMU, 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)을 갖춘 UEFI ARM64 기기에서도 작동한다. Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 기기에서는 사용할 수 없다. ZBook에는 Secure Boot와 충돌하는 절전 해결 방법이 필요하다.

가장 쉽게 설정하는 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_이며, 설정을 안내하고 각 재부팅 후 다시 열린다. 그 메뉴 항목이 없다면 이 설치에서는 Secure Boot를 사용할 수 없다. 아래 단계는 같은 일을 직접 수행하는 것이다. MSI 보드에서는 [Secure Boot 켜기](#turn-on-secure-boot)의 4단계에 있는 펌웨어 프리셋도 확인하라.

여러 단계는 UEFI 설정, 과거에 BIOS라고 불리던 펌웨어 설정 화면에서 이루어진다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 재시작한다.

### 시작하기 전에

무엇을 포기하는지 알아 두라:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 작동하지 않는다.
- 일부 오래된 스냅샷은 복원할 수 없다.

그다음 다음 항목들을 각각 확인하라:

- **BitLocker가 있는 Windows인가?** UEFI 설정을 변경하기 전에 [BitLocker를 일시 중단](#windows-and-bitlocker)하라.
- **최신 상태인가?** `omarchy update`를 실행하고 요청하면 재부팅하라.
- **TPM 2.0과 IOMMU가 켜져 있는가?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 불린다)과, 기기가 메모리에서 닿을 수 있는 범위를 차단하는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜라.
- **Secure Boot 키를 지울 수 있는가?** UEFI 설정이 허용해야 한다. 많은 Razer Blade처럼 일부 노트북은 허용하지 않으며 아직 Secure Boot를 사용할 수 없다.
- **MBR 디스크에서 여전히 Limine을 사용 중인가?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하기 전에 EFI 시스템 파티션을 보유한 디스크는 GPT를 사용해야 한다. 전환 과정은 MBR(`dos`)을 발견하면 변경을 하기 전에 중단한다.
- **어떤 부트로더인가?** `omarchy boot backend`를 실행하라. `limine`이라고 나오면 아래 단계가 아니라 메뉴를 사용해야 하는데, 이는 먼저 컴퓨터를 Secure Boot가 필요한 부트로더인 systemd-boot로 옮기기 때문이다. 이는 두 번의 재부팅이 필요하고 되돌릴 수 없다. 이 이동은 오래된 스냅샷을 삭제하며, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체 부팅 메뉴로 Windows를 시작할 수 있는지 확인하라.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하라.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것이다. 문제를 보고하면 해결하고([문제 해결](#troubleshooting) 참조) 다시 확인을 실행하라.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰라. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 중단하고 그 키를 관리하는 사람과 확인하라. 키를 지우면 다른 운영체제가 부팅되지 않을 수 있다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표와 같이 모든 Secure Boot 키를 지운 뒤 저장하고 종료하라.

3. Omarchy로 돌아와 Secure Boot 키를 등록하라:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고 Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하라. **Clear All Secure Boot Keys** 직후의 첫 부팅에서는 HP 펌웨어가 새로 등록된 키를 한 번 지울 수 있는데(UEFI에 직접 들어간 경우에도 그렇다); UEFI에 여전히 **Platform Key: Not Enrolled**가 표시되면 저장하지 않고 종료하고, 한 번 더 등록한 뒤 UEFI에서 **Secure Boot**를 활성화하라. 다른 모델에서는 정상적으로 재부팅하라.

4. 대부분의 컴퓨터는 이 이후 스스로 Secure Boot를 켠다. 그렇지 않다면 UEFI 설정에서 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라.

   MSI 보드에서 UEFI 설정에 **Secure Boot Preset** 옵션이 있다면, Secure Boot가 자동으로 켜졌더라도 반드시 **Maximum Security**로 설정되어 있는지 확인하라. BitLocker를 일시 중단했다면 다시 시작하기 전에 이 작업을 하라. **Hardware/OS Compatibility** 프리셋은 서명 확인에 실패하는 부팅 구성 요소를 허용할 수 있다.

5. 작동하는지 확인하라. 모든 줄이 `PASS`라고 나와야 한다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅하고 [다시 켜라](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하라. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마라. 메뉴 이름은 모델마다 다르므로 찾을 수 없으면 컴퓨터 설명서를 확인하라.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택하라. Custom Mode는 켜 둔 채로 두라. InsydeH2O _Security_ 메뉴가 있는 모델(예: XPS 13 DX13260)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정하라; 재부팅 시 표시되는 확인 코드를 수락하라. [문제 해결](#troubleshooting)을 참조하라. 이후 그래픽 카드가 있는 데스크톱에서 시작 시 화면이 검게 유지되면 모니터를 마더보드 대신 마더보드에 연결하라. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 모든 키가 지워지지 않는다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤, _Key Management > Delete All Secure Boot Variables_를 선택하라. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_를 선택하라. **Reset without saving**을 제안하면 아니요라고 답하라. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(또는 OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤 재부팅할 때 확인하라. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 두라. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 변경되면 복구 키를 요구할 수 있다. 따라서 Windows와 BitLocker도 함께 사용한다면 Secure Boot를 설정하는 동안 이를 일시 중단하라. (여기서는 일시 중단으로 충분하다. Windows 옆에 Omarchy를 설치하는 것은 다르다: 그 경우에는 BitLocker를 [완전히 꺼야 한다](04-dual-boot-install.md#bitlocker).)

먼저 48자리 복구 키를 이 컴퓨터가 아닌 곳에 저장하라. 그다음 UEFI 설정을 변경하기 전에 Windows에서 관리자 권한으로 터미널을 열고 다음을 실행하라:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하라.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용한다면 먼저 [일시 중단](#windows-and-bitlocker)하라.
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하라.
3. Omarchy로 돌아와 다음을 실행하라:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅하고 [다시 켜라](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 확인 과정에서 DKMS 모듈이 언급된다 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며, Secure Boot는 이를 로드할 수 없다. 이름이 지정된 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하라. Xbox 컨트롤러에 대해서는 `omarchy install gaming xbox-controllers`를 실행하라. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하며 업데이트가 보류되어서는 안 된다. |
| TPM 2.0이 없다 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜라. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하라. |
| IOMMU를 사용할 수 없다 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜라. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하라. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있다. 새 키로 설정하는 중이라면 **모든** Secure Boot 키를 지우는 옵션을 사용하라. |
| 설정이 계속 키를 지우라고 요구하거나 UEFI가 **Audit Mode**만 제공한다 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하라. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고 재부팅 시 표시되는 확인 코드를 수락하라. 펌웨어가 Audit Mode에 있는 동안에는 Secure Boot 강제 적용이 꺼져 있다. Omarchy를 부팅하고 _Setup > Security > Secure Boot_를 열어라. 제공되면 **Re-enroll Secure Boot keys**를 선택한 뒤 **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 안내를 따르라. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하라. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 재설치하라. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하라. 그다음 `sudo omarchy boot rebuild`를 실행하라. Omarchy 파일에는 `sbctl sign`을 사용하지 마라. |
| 공장 초기화나 스냅샷 복원이 실행을 거부한다 | 먼저 [Secure Boot를 꺼라](#turn-off-secure-boot). |
