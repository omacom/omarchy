# 보안

Omarchy는 보안을 극도로 진지하게 여긴다. 이것은 실제 세상에서 _진짜 일_을 하는 데 쓸 수 있는 운영체제로 만들어졌으며, 노트북을 잃어버리는 일이 보안 비상 사태로 이어져서는 안 된다. 아무것도 설정할 필요 없이, 처음부터 바로 이렇게 된다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화한다.** 표준 Linux 디스크 암호화인 LUKS를 사용한다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 보호한다. 오래된 설치는 암호화 없이 설정되었을 수 있다.
- **방화벽이 켜져 있다.** 집 네트워크에 필요한 최소한의 경우를 제외하고 들어오는 모든 트래픽이 차단된다. [방화벽](#the-firewall)을 보라.
- **보안 수정이 빠르게 도착한다.** Omarchy가 기반으로 하는 배포판인 Arch는 롤링 배포판이므로, 취약점에 대한 수정은 패키징되는 즉시 사용할 수 있다. `omarchy update`를 실행하면 바로 받는다.
- **소프트웨어는 짧은 출처 목록에서만 온다.** [소프트웨어가 어디에서 오는지](#where-your-software-comes-from)를 보라.

이 장의 나머지는 바꿀 수 있는 것들이다: 비밀번호, 컴퓨터가 비밀번호를 묻는 시점, 컴퓨터를 넘기는 방법, 그리고 Secure Boot. 지문 및 FIDO2 로그인은 [하드웨어 인증](38-hardware-authentication.md)을 보라.

## 비밀번호 변경

암호화된 설치에는 비밀번호가 두 개 있다: 하나는 부팅 시 드라이브 잠금을 풀고, 다른 하나는 로그인 및 `sudo`용이다. 설치 과정에서 둘을 같게 만들고, Omarchy 메뉴(`Super + Space`)의 _Update > Password_가 둘을 함께 바꾸므로 계속 같게 유지된다. 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브의 비밀번호를 바꾼 뒤 로그인 비밀번호를 그에 맞춰 설정한다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 바꾼다.
- 변경이 중간에 끊기면 _Update > Password_를 다시 실행하라. 지금 드라이브 잠금을 푸는 비밀번호를 묻고, 변경을 끝낸 뒤 로그인 비밀번호를 그 비밀번호로 설정한다.
- 다른 암호화된 드라이브의 비밀번호를 바꾸려면 터미널에서 `omarchy drive password`를 실행하라.

## 비밀번호 없는 sudo

가끔은 `sudo`가 더 이상 묻지 않기를 바랄 때가 있다. AI 에이전트가 긴 시간 동안 시스템 작업을 대신할 때가 가장 흔하다. _Setup > Security > Passwordless Sudo_를 켜면 재부팅해도 계속 켜져 있고, 끌 때까지 유지된다. 경고 아이콘이 대부분의 테마에서 빨간색으로 내내 상단 바의 다른 표시기 옆에 있다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 비밀번호 없는 sudo가 꺼진다. 터미널에서는 `omarchy security passwordless sudo`다.

명령이 권한 부여 또는 정리 오류를 보고하면 다시 시도하기 전에 해결하라: 오류가 났다고 해서 비밀번호 없는 sudo가 꺼진 것은 아니다.

이건 똑바로 봐야 한다: 켜져 있는 동안, 사용자 권한으로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있다. 그게 바로 목적이고, 바로 위험이기도 하다.

## 디스크 잠금

TPM 2.0 보안 칩이 있는 컴퓨터에서는 _Setup > Security > Disk Lock_이 암호화된 디스크를 이 컴퓨터에 묶는다. 시작할 때 같은 디스크 비밀번호를 여전히 입력하지만, 칩과 함께할 때만 작동하므로 누군가 디스크를 꺼내거나 복사해도 비밀번호만으로는 열 수 없다. 신규 설치는 보통 컴퓨터가 지원하면 스스로 이를 켜지만, 직접 준비한 암호화된 디스크에서는 꺼진 상태로 둔다.

이를 켜면 디스크에 이미 복구 키가 있지 않은 한 복구 키를 받는다. 비밀번호 관리자에 저장하라: 칩이 초기화되거나 교체되면 그 키로 디스크를 연다. 끄려면 Disk Lock을 다시 선택하라. 디스크를 다른 컴퓨터로 옮기거나 마더보드를 교체하기 전에 꺼야 한다. 터미널에서는 `omarchy security tpm`도 같은 일을 한다.

## 비밀번호 없는 로그인

어떤 컴퓨터는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 한다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇다. _Setup > Security > Passwordless Login_은 디스크 잠금을 푸는 키를 부팅 이미지에 넣어, 컴퓨터가 데스크톱까지 바로 부팅되게 한다. 절전 모드에서 깨어날 때도 비밀번호를 묻지 않는다. 상단 바의 경고 아이콘을 클릭하거나 다시 실행해 끌 때까지 켜진 상태로 유지되며, 끄면 디스크에서 키가 제거된다.

켜져 있는 동안에는 누군가 컴퓨터를 가져가도 암호화가 더 이상 컴퓨터를 보호하지 않는다: 키가 컴퓨터와 함께 이동한다. 필요한 동안만 켜라. (이런 컴퓨터의 무인 설치는 [무인 설치](06-unattended-installs.md)를 보라.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는 그 칩에 묶인 자체 SSH 키를 가질 수 있다. 비밀 정보는 컴퓨터 간에 절대 복사되지 않으며, 노트북을 잃어버리면 키 하나를 제거하면 된다. 이 컴퓨터의 공개 키를 보려면 `omarchy security ssh key`를 실행하라. 처음 실행하면 키를 만든다.

키는 패스프레이즈나 프롬프트 없이 작동하고, 그 파일은 다른 어떤 컴퓨터에서도 쓸모가 없으므로 복사해 가서 다른 곳에서 사용할 수 없다. 이 컴퓨터에서 사용자 권한으로 실행되는 프로그램은 실행되는 동안 여전히 그 키를 사용할 수 있다. TPM 키는 Ed25519가 아니라 ECDSA이며, GitHub와 OpenSSH 모두 이를 허용한다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못한다. 패스프레이즈와 함께 직접 가져와라.

컴퓨터 간에 키를 사용하려면 `gh auth login`으로 로그인해 SSH 메뉴에 Publish와 Revoke가 표시되게 하라.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish Key to GitHub_를 선택하거나 `omarchy security ssh publish`를 실행하라. 키가 아직 없으면 만들고, 키를 복사하고, 키를 추가할 GitHub 페이지를 연다. 컴퓨터 이름으로 제목을 붙여 서로 구분할 수 있게 하라. 그래야 SSH로 `git push`도 할 수 있다.
2. 로그인하려는 컴퓨터에서 _Setup > Security > SSH > Allow Logins_를 선택하고 GitHub에서 키를 가져오기를 선택하라.
3. 컴퓨터를 추가하거나 은퇴시킬 때, 로그인하는 컴퓨터에서 _Setup > Security > SSH > Sync Keys from GitHub_를 선택하거나 `omarchy security ssh sync`를 실행하라. 이후에 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거한다. 손으로 추가한 키는 그대로 둔다. 각 계정은 GitHub 계정 ID에 고정되므로, 다른 누군가 언젠가 당신의 사용자 이름을 차지해도 sync는 그 키를 들이지 않고 거부한다. 자신의 계정 이름을 바꾼 뒤에는 새 이름으로 동기화하라.

컴퓨터를 은퇴시키거나 잃어버린 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke Key on GitHub_를 선택하거나 `omarchy security ssh revoke`를 실행하라. GitHub의 키 페이지를 열고 이 컴퓨터의 지문을 보여주므로 올바른 키를 삭제할 수 있고, 그다음 3단계처럼 동기화하라. GitHub 계정의 마지막 키를 삭제하면 sync는 당신이 잠기지 않도록 거부하므로, `~/.ssh/authorized_keys`에서 `github:` 줄을 손으로 제거하라.

동기화된 계정의 모든 키에 이미 로컬 SSH 제한이 있으면, sync는 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록한다. 제한된 키는 유지하면서 동기화를 중단하려면 그 주석을 제거하라.

GitHub는 1년 동안 GitHub와 함께 사용되지 않은 키를 제거한다. 당신의 다른 컴퓨터에만 로그인하는 컴퓨터는 그렇게 떨어져 나가고, 다음 동기화에서 그 접근 권한이 제거된다.

## SSH 에이전트

TPM이 있는 컴퓨터에서는 Omarchy가 처음부터 SSH 에이전트를 실행한다: 이 컴퓨터의 키를 보유한 TPM 에이전트다. `ssh-add`로 추가하는 다른 키는 그 뒤에 있는 OpenSSH 자체 에이전트로 가므로, 하나의 에이전트가 둘 다 제공하고 키의 패스프레이즈는 로그인당 한 번만 입력한다.

이전에 오래된 gcr 에이전트를 설정했다면 Omarchy는 그것을 그대로 두었다. 넘어가려면 _Setup > Security > SSH > Switch to TPM_을 선택한 뒤 로그아웃했다가 다시 로그인하라. 이 컴퓨터의 키를 만들고, `~/.ssh/config`가 ssh를 gcr로 보내면 그 줄을 TPM 에이전트를 가리키게 바꾸고 기존 파일을 `~/.ssh/config.bak`로 유지한다. gcr가 키링에서 잠금을 풀어주던 키를 잠금 해제하려면 로그인할 때마다 `ssh-add path/to/private-key`를 실행하라.

1Password를 SSH에 사용하면, `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 지나쳐 보내며, `omarchy security ssh key`가 그렇게 알려준다. TPM 키를 사용하려면 그 줄을 제거하거나 둘 다 유지하라: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트가 1Password의 키에도 닿을 수 있게 하는 방법을 보여준다.

## 방화벽

방화벽은 기본적으로 켜져 있고 들어오는 모든 트래픽을 차단하며, 몇 가지 예외가 있다:

| 들어오도록 허용 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| 멀티캐스트 DNS (포트 5353) | 프린터 및 네트워크의 다른 기기가 서로를 찾게 한다. 거기에 컴퓨터 이름도 알린다. |
| Ping, DHCP, UPnP 검색 | 라우터에서 주소를 받는 것을 포함한 UFW의 표준 허용 |
| Docker 컨테이너의 DNS 쿼리 | Docker 브리지 주소(172.17.0.1), 즉 컴퓨터 자체 리졸버에서만 허용되며, Docker가 컨테이너에 주는 사설 주소 범위에서 온 것만 허용된다 |

열려 있을 것으로 예상할 수 있는 두 가지가 더 잠겨 있다:

- **SSH는 꺼져 있다.** _Setup > Security > SSH > Allow Logins_로 켤 때까지 그렇다. 켜면 SSH 키를 승인하고, 비밀번호 로그인을 끄고, 그제서야 포트 22를 연다(무차별 대입 공격에 대해 속도 제한이 걸린다). 같은 메뉴의 _Stop Logins_가 다시 끈다.
- **Docker는 실수로 전 세계에 포트를 열 수 없다.** Omarchy는 컨테이너가 노출되지 않도록 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용한다.

## 소프트웨어가 어디에서 오는지

기본적으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만에 의존한다. AUR에서 소프트웨어를 설치할 수는 있지만, 기본 설치는 그렇게 하지 않는다. 타사 브라우저 같은 몇 가지 선택 설치만 AUR에서 가져온다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 Cloudflare의 CDN에 호스팅되며 그 DDoS 보호 뒤에 있어 계속 사용할 수 있다. 모든 것은 서명되며, [서명 키](#signing-keys)를 보라.

## 이미 사용한 컴퓨터 넘기기

컴퓨터를 다른 사람에게 넘기는 경우 다시 설치할 필요가 없다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 묻는 경우 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하라.

그러면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 만든 모든 패키지와 시스템 변경이 버려지며, 컴퓨터의 신원이 지워진다: 네트워크 연결, 호스트 키 등 모든 것이 그렇다. 다시 올라오는 것은 첫 부팅 때의 설정 마법사로, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되어 있으며, 드라이브가 암호화되어 있으면 그 비밀번호로 드라이브 잠금도 풀린다.

먼저 알아야 할 세 가지:

- 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 작동하므로, Omarchy ISO로 설치한 컴퓨터에서만 사용할 수 있다.
- 공장 초기화는 보안 삭제가 아니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 기존 내용을 다시 암호화하지 않고 비밀번호를 바꾼다. 데이터가 민감했다면, 다시 설치하고 컴퓨터를 넘기기 전에 드라이브 제조업체의 보안 삭제 절차를 사용하라.
- Secure Boot를 켰다면 초기화 전에 [Secure Boot를 끄라](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 이동한 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자가 처음부터 Secure Boot를 설정한다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있다. 모든 ISO 서명과 Omarchy repo 패키지의 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 그 키가 들어 있으며, 향후 키 변경이 컴퓨터에 도달하는 방식이기도 하다.

모든 ISO 릴리스의 서명은 URL에 `.sig`를 붙여 찾을 수 있다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`가 있다. 중국판 ISO는 대신 `omarchy-cn`으로 시작한다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`가 있다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명되었는지 검사하게 하므로, 변조된 것은 부팅 시 로드될 수 없다. 일상적인 사용에는 필요 없지만, [Fortnite](23-gaming.md#fortnite) 같은 일부 게임에는 필요하다.

대부분의 Intel 및 AMD PC에서 작동하고, TPM 2.0, ARM SMMU, 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)이 있는 UEFI ARM64 컴퓨터에서도 작동한다. Mac, Raspberry Pi, Steam Deck, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 사용할 수 없다.

가장 쉬운 설정 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_로, 설정을 안내하고 재부팅할 때마다 다시 열린다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없다. 아래 단계는 같은 일을 손으로 하는 것이다. MSI 보드에서는 [Secure Boot 켜기](#turn-on-secure-boot) 4단계의 펌웨어 프리셋도 확인하라.

여러 단계는 UEFI 설정, 즉 예전에 BIOS라고 불리던 펌웨어 설정 화면에서 일어난다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 재시작한다.

### 시작하기 전에

포기해야 하는 것을 알라:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 작동하지 않는다.
- 일부 오래된 스냅샷은 복원할 수 없다.

그다음 다음 항목을 각각 확인하라:

- **BitLocker와 함께 Windows를 쓰나요?** UEFI 설정을 바꾸기 전에 [BitLocker를 일시 중단하라](#windows-and-bitlocker).
- **최신 상태인가요?** `omarchy update`를 실행하고 재부팅하라고 하면 재부팅하라.
- **TPM 2.0과 IOMMU가 켜져 있나요?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라 불린다)과, 기기가 메모리에 닿을 수 있는 범위를 막는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜라.
- **Secure Boot 키를 지울 수 있나요?** UEFI 설정이 허용해야 한다. 많은 Razer Blade 같은 일부 노트북은 허용하지 않아 아직 Secure Boot를 사용할 수 없다.
- **MBR 디스크에서 여전히 Limine을 쓰나요?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하기 전에, EFI 시스템 파티션이 있는 디스크는 GPT를 사용해야 한다. 전환은 MBR(`dos`)을 발견하면 변경을 하기 전에 중단된다.
- **어떤 부트로더인가요?** `omarchy boot backend`를 실행하라. `limine`이라고 나오면 아래 단계가 아니라 메뉴를 사용해야 한다. 먼저 컴퓨터를 Secure Boot가 필요로 하는 부트로더인 systemd-boot로 옮기기 때문이다. 이는 재부팅 두 번이 필요하고 되돌릴 수 없다. 이동하면 오래된 스냅샷이 삭제되고 Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체 부팅 메뉴로 Windows를 시작할 수 있는지 확인하라.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하라.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것이다. 문제를 보고하면 수정하고([문제 해결](#troubleshooting)을 보라) 검사를 다시 실행하라.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰라. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 멈추고 그 키를 관리하는 사람에게 확인하라. 그 키를 지우면 다른 운영체제가 부팅되지 않을 수 있다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 뒤 저장하고 종료하라.

3. Omarchy로 돌아와 Secure Boot 키를 등록하라:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고 Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하라. **Clear All Secure Boot Keys** 직후 첫 부팅에서는 HP 펌웨어가 새로 등록한 키를 한 번 지울 수 있다(UEFI로 직접 들어가도 그렇다); UEFI에 여전히 **Platform Key: Not Enrolled**가 표시되면 저장하지 않고 종료하고, 한 번 더 등록한 뒤 UEFI에서 **Secure Boot**를 활성화하라. 다른 모델에서는 정상적으로 재부팅하라.

4. 대부분의 컴퓨터는 이 뒤에 스스로 Secure Boot를 켠다. 그렇지 않다면 UEFI 설정에서 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라.

   MSI 보드에서 UEFI 설정에 **Secure Boot Preset** 옵션이 있으면, Secure Boot가 자동으로 켜졌더라도 **Maximum Security**로 설정되어 있는지 확인하라. BitLocker를 일시 중단했다면 다시 시작하기 전에 이를 하라. **Hardware/OS Compatibility** 프리셋은 서명 검사에 실패하는 부팅 구성 요소를 허용할 수 있다.

5. 작동하는지 확인하라. 모든 줄이 `PASS`라고 나와야 한다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하라. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마라. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터 설명서를 확인하라.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택하라. Custom Mode는 켜 둔 채로 두라. InsydeH2O _Security_ 메뉴가 있는 모델(예: XPS 13 DX13260)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정하라; 재부팅 시 표시되는 확인 코드가 있으면 수락하라. [문제 해결](#troubleshooting)을 보라. 그래픽 카드가 있는 데스크톱에서 이후 시작 시 화면이 검게 유지되면 모니터를 마더보드에 연결하라. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 모든 키가 지워지지 않는다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고 **Provision Factory Default Keys**를 끈 뒤 _Key Management > Delete All Secure Boot Variables_를 선택하라. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_를 선택하라. **Reset without saving**을 제안하면 아니요라고 답하라. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(또는 OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤 재부팅할 때 확인하라. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 두라. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 바뀌면 복구 키를 요구할 수 있다. 따라서 Windows와 BitLocker도 함께 사용한다면 Secure Boot를 설정하는 동안 이를 일시 중단하라. (여기서는 일시 중단으로 충분하다. Omarchy를 Windows 옆에 설치하는 것은 다르다: 그 경우에는 BitLocker를 [완전히 꺼야](04-dual-boot-install.md#bitlocker) 한다.)

먼저 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하라. 그다음 UEFI 설정을 바꾸기 전에 Windows에서 관리자로 터미널을 열고 다음을 실행하라:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하라.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 함께 사용한다면 [먼저 일시 중단하라](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하라.
3. Omarchy로 돌아와 다음을 실행하라:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급한다 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며 Secure Boot는 이를 로드할 수 없다. 이름이 나온 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하라. Xbox 컨트롤러는 `omarchy install gaming xbox-controllers`를 실행하라. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하고 업데이트가 보류되지 않아야 한다. |
| TPM 2.0이 없다 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜라. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하라. |
| IOMMU를 사용할 수 없다 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜라. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하라. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있다. 새 키로 설정하는 중이라면 **모든** Secure Boot 키를 지우는 옵션을 사용하라. |
| 설정이 계속 키를 지우라고 요구하거나, UEFI가 **Audit Mode**만 제공한다 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하라. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_ 아래에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고 재부팅 시 표시되는 확인 코드를 수락하라. 펌웨어가 Audit Mode에 있는 동안에는 Secure Boot 강제 적용이 꺼져 있다. Omarchy를 부팅하고 _Setup > Security > Secure Boot_를 열어라. 제안되면 **Re-enroll Secure Boot keys**를 선택한 뒤 **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 지시를 따르라. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일을 다시 서명했다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하라. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하라. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하라. 그다음 `sudo omarchy boot rebuild`를 실행하라. Omarchy 파일에 `sbctl sign`을 사용하지 마라. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부한다 | [Secure Boot를 먼저 끄라](#turn-off-secure-boot). |
