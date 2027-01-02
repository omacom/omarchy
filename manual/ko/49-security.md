# 보안

Omarchy는 보안을 극도로 심각하게 여긴다. 이 운영체제는 _Real Work_를 _Real World_에서 하는 데 쓸 수 있어야 하며, 노트북을 잃어버렸다고 보안 비상사태가 되어서는 안 된다. 따로 설정할 것 없이, 설치 직후부터:

- **현재 Omarchy ISO는 시스템과 파일을 암호화한다.** 표준 Linux 디스크 암호화인 LUKS를 사용한다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 지켜준다. 오래된 설치는 암호화 없이 설정되었을 수 있다.
- **방화벽이 켜져 있다.** 들어오는 트래픽은 가정용 네트워크에 필요한 최소한만 빼고 모두 차단된다. [방화벽](#the-firewall)을 보라.
- **보안 수정이 빠르게 도착한다.** Omarchy의 기반인 Arch는 롤링 배포판이라, 어떤 취약점에 대한 수정도 패키징되는 즉시 사용할 수 있다. `omarchy update`를 실행하면 바로 적용된다.
- **소프트웨어는 짧은 출처 목록에서만 온다.** [소프트웨어 출처](#where-your-software-comes-from)를 보라.

이 장의 나머지는 바꿀 수 있는 것들이다: 비밀번호, 컴퓨터가 비밀번호를 묻는 시점, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot. 지문 및 FIDO2 로그인에 대해서는 [하드웨어 인증](38-hardware-authentication.md)을 보라.

## 비밀번호 변경하기

암호화된 설치에는 비밀번호가 두 개 있다: 하나는 부팅 시 드라이브 잠금을 풀고, 다른 하나는 로그인과 `sudo`용이다. 설정 과정에서 둘을 같게 만들며, Omarchy 메뉴(`Super + Space`)의 _Update > Password_가 둘을 함께 바꿔 주므로 계속 같게 유지된다. 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 물은 뒤, 드라이브 비밀번호를 바꾸고 로그인 비밀번호도 그에 맞게 설정한다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 바뀐다.
- 변경이 중단되면 _Update > Password_를 다시 실행하라. 지금 드라이브 잠금을 푸는 비밀번호를 묻고, 변경을 마무리한 뒤 로그인 비밀번호를 그 비밀번호로 설정한다.
- 다른 암호화된 드라이브의 비밀번호를 바꾸려면 터미널에서 `omarchy drive password`를 실행하라.

## 컴퓨터 공유하기

_Setup > Users > Add_를 이용하면 다른 사람에게 이 컴퓨터의 계정을 만들어 줄 수 있다. 각자 자기 비밀번호를 정하며, 그 비밀번호만으로 본인이 누구인지 증명된다: 컴퓨터가 시작될 때 자기 비밀번호를 입력하면 자기 데스크톱이 열리고, 다른 사람 비밀번호를 입력하면 그 사람 데스크톱이 열린다. 로그인 화면도 같은 방식으로 동작한다.

사용자를 바꾸려면 화면을 잠그고 그 사람이 자기 비밀번호를 입력하게 하라. 내 데스크톱은 그 사람 데스크톱 뒤에 열린 채로 남아 있으며, 그 사람 화면을 잠그고 내 비밀번호를 입력하면 떠났던 그대로 돌아온다. 상단 바 오른쪽 끝에 있는 사람 아이콘은 누가 로그인했는지와 각자 파일이 얼마나 공간을 차지하는지를 보여주며, 거기서 누군가를 선택하면 화면이 잠긴다. 다른 사람이 아직 로그인해 있을 때는 종료하거나 재시작할 때 경고한다.

- **관리자**는 시스템을 변경하고 사람을 추가하거나 삭제할 수 있다. **표준** 사용자는 할 수 없다.
- 각 비밀번호는 다른 모든 사람의 비밀번호와 달라야 한다. 관리자는 _Setup > Users_에서 누구의 비밀번호든 새로 설정할 수 있다. 표준 사용자는 _Update > Password_에서 자기 비밀번호를 바꾸되, 컴퓨터가 암호화된 경우에는 관리자가 대신 한다.
- 암호화된 컴퓨터에서는 모든 사람의 비밀번호가 디스크를 열므로, 디스크는 그중 가장 약한 비밀번호만큼만 안전하다. 계정은 일상적인 사용에서는 서로의 파일에 접근하지 못하게 막아 주지만, 디스크를 열 수 있고 방법을 아는 사람이라면 그 안의 모든 것을 읽을 수 있으니, 믿을 수 있는 사람하고만 컴퓨터를 공유하라.
- 디스크 잠금(아래 참조)은 한 사람만 사용할 수 있다. 두 번째 사람을 추가하면 복구 키와 함께 꺼진다.
- 누군가를 삭제하면 그 비밀번호로는 더 이상 디스크를 열 수 없다. 그 사람의 파일을 남겨 둘 수 있으며, 그러면 그 파일은 내 것이 된다.

## 비밀번호 없는 sudo

`sudo`가 묻지 않기를 바랄 때가 있다. AI 에이전트가 긴 시간 동안 시스템 작업을 대신해 줄 때가 가장 흔하다. _Setup > Security > Passwordless Sudo_를 이용하면 켜지며, 재부팅해도 끄기 전까지 계속 켜진 상태로 유지된다. 대부분의 테마에서 빨간색인 경고 아이콘이 켜져 있는 내내 상단 바의 다른 표시기 옆에 자리한다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 비밀번호 없는 sudo가 꺼진다. 터미널에서는 `omarchy security passwordless sudo`이다.

명령이 권한 부여 또는 정리 오류를 보고하면, 다시 시도하기 전에 먼저 해결하라: 오류가 났다고 비밀번호 없는 sudo가 꺼졌다는 뜻은 아니다.

이 점은 냉정하게 봐야 한다: 켜져 있는 동안에는 내 사용자로 실행되는 무엇이든 묻지도 않고 root로서 무엇이든 할 수 있다. 그게 바로 이 기능의 목적이며, 동시에 전부인 위험이기도 하다.

## 디스크 잠금

TPM 2.0 보안 칩이 있는 컴퓨터에서는 _Setup > Security > Disk Lock_이 암호화된 디스크를 이 컴퓨터에 묶는다. 시작할 때 여전히 같은 디스크 비밀번호를 입력하지만, 그 비밀번호는 칩과 함께일 때만 동작하므로, 누군가 디스크를 빼내거나 복사해도 비밀번호만으로는 열 수 없다. 새 설치는 보통 컴퓨터가 지원하면 스스로 이를 켜지만, 직접 준비한 암호화된 디스크에서는 꺼 둔 채로 둔다.

이를 켜면, 디스크에 이미 복구 키가 있지 않은 한, 복구 키를 받는다. 비밀번호 관리자에 저장하라: 칩이 초기화되거나 교체될 경우 그 키로 디스크를 연다. 끄려면 Disk Lock을 다시 선택하라. 디스크를 다른 컴퓨터로 옮기거나 메인보드를 교체하기 전에는 그렇게 해야 한다. 터미널에서는 `omarchy security tpm`이 같은 일을 한다.

## 비밀번호 없는 로그인

아무도 없어서 디스크 비밀번호를 입력할 수 없이 시작해야 하는 컴퓨터도 있다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇다. _Setup > Security > Passwordless Login_은 디스크 잠금을 푸는 키를 부팅 이미지에 넣어, 컴퓨터가 데스크톱으로 바로 부팅되게 한다. 절전 상태에서 깨우거나 유휴 화면에서 돌아올 때도 비밀번호를 묻지 않으므로, 직접 화면을 잠갔을 때만 묻는다. 상단 바에 경고 아이콘이 표시된 채로 계속 켜져 있으며, 그 아이콘을 클릭하거나 다시 실행해 끄면 디스크에서 키가 제거된다.

켜져 있는 동안에는 암호화가 컴퓨터를 가져간 사람으로부터 더 이상 지켜 주지 않는다: 키가 컴퓨터와 함께 이동하기 때문이다. 필요한 동안만 켜 두라. (그런 컴퓨터를 손대지 않고 설치하는 방법은 [무인 설치](06-unattended-installs.md)를 보라.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는, 그 칩에 묶인 자기만의 SSH 키를 가질 수 있다. 비밀인 것은 내 컴퓨터들 사이에 절대 복사되지 않으며, 노트북을 잃어버려도 키 하나만 제거하면 된다. 이 컴퓨터의 공개 키를 보려면 `omarchy security ssh key`를 실행하라. 처음 실행하면 키를 하나 만든다.

이 키는 암호 문구나 프롬프트 없이 동작하며, 그 파일은 다른 어떤 컴퓨터에서도 쓸모가 없어서 복사해 가 다른 곳에서 사용할 수 없다. 이 컴퓨터에서 내 사용자로 실행 중인 프로그램은 실행되는 동안 여전히 그 키를 사용할 수 있다. TPM 키는 Ed25519가 아니라 ECDSA이며, GitHub와 OpenSSH 둘 다 이를 허용한다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy로부터 키를 받지 못한다. 암호 문구를 걸어 직접 가져오라.

내 컴퓨터들 사이에서 이 키를 사용하려면, `gh auth login`으로 로그인해 SSH 메뉴에서 Publish와 Revoke가 보이게 하라.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish Key to GitHub_를 선택하거나 `omarchy security ssh publish`를 실행하라. 키가 아직 없으면 만들고, 복사한 뒤, GitHub의 키 추가 페이지를 연다. 컴퓨터 이름으로 제목을 달아 서로 구분할 수 있게 하라. 그래야 SSH로 `git push`도 할 수 있다.
2. 로그인하고 싶은 컴퓨터에서는 _Setup > Security > SSH > Allow Logins_를 선택하고 GitHub에서 키를 가져오기로 선택하라.
3. 컴퓨터를 추가하거나 은퇴시킬 때는, 로그인하는 컴퓨터들에서 _Setup > Security > SSH > Sync Keys from GitHub_를 선택하거나(또는 `omarchy security ssh sync`를 실행하라). 그 이후에 게시된 키는 추가하고 GitHub에서 삭제한 키는 제거한다. 손으로 추가한 키는 건드리지 않는다. 각 계정은 GitHub 계정 ID에 고정되어 있어, 다른 사람이 내 사용자 이름을 차지하더라도 동기화가 그 사람의 키를 들이지 않고 거부한다. 내 계정 이름을 바꾼 뒤에는 새 이름으로 동기화하라.

컴퓨터를 은퇴시키거나 잃어버린 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke Key on GitHub_를 선택하거나(또는 `omarchy security ssh revoke`를 실행하라). GitHub의 내 키 페이지를 열고 이 컴퓨터의 지문을 보여 주므로, 올바른 키를 삭제한 뒤 3단계처럼 동기화할 수 있다. GitHub 계정의 마지막 키를 삭제하면 동기화가 잠겨 버리는 일을 막기 위해 거부하므로, `~/.ssh/authorized_keys`에서 `github:` 줄을 손으로 제거하라.

동기화된 계정의 모든 키에 이미 로컬 SSH 제한이 걸려 있으면, 동기화는 GitHub 계정 ID를 `~/.ssh/authorized_keys` 안의 `# omarchy-ssh-sync` 주석에 기록한다. 제한된 키는 유지한 채 동기화를 멈추려면 그 주석을 제거하라.

GitHub는 1년 동안 GitHub와 함께 사용되지 않은 키를 제거한다. 다른 컴퓨터들에 로그인만 하는 컴퓨터는 그런 식으로 떨어져 나가며, 다음 동기화에서 그 접근 권한이 제거된다.

## SSH 에이전트

TPM이 있는 컴퓨터에서 Omarchy는 기본으로 SSH 에이전트를 실행한다: 이 컴퓨터의 키를 보관하는 TPM 에이전트이다. `ssh-add`로 추가하는 다른 키는 그 뒤에 있는 OpenSSH 자체 에이전트로 넘어가므로, 하나의 에이전트가 둘 다 제공하며, 키의 암호 문구는 로그인당 한 번만 입력하면 된다.

예전 gcr 에이전트를 먼저 설정해 두었다면 Omarchy는 그대로 두었다. 넘어가려면 _Setup > Security > SSH > Switch to TPM_을 선택한 뒤 로그아웃했다가 다시 로그인하라. 이 컴퓨터의 키를 만들고, `~/.ssh/config`가 ssh를 gcr로 보낸다면 그 줄을 TPM 에이전트로 가리키게 바꾸며 예전 파일은 `~/.ssh/config.bak`로 남긴다. gcr이 키링에서 잠금을 풀어 주던 키를 풀려면 로그인할 때마다 `ssh-add path/to/private-key`를 실행하라.

1Password를 SSH에 사용한다면, `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 지나쳐 보내며, `omarchy security ssh key`가 그 사실을 알려 준다. TPM 키를 사용하려면 그 줄을 제거하거나, 둘 다 유지하라: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트가 1Password의 키에도 도달할 수 있게 하는 방법을 보여 준다.

## 방화벽

방화벽은 기본으로 켜져 있으며 들어오는 트래픽을 모두 차단하되, 몇 가지 예외가 있다:

| 들어올 수 있는 것 | 이유 |
| --- | --- |
| 포트 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| Multicast DNS (포트 5353) | 네트워크상의 프린터와 다른 장치가 서로를 찾을 수 있게 한다. 거기에 내 컴퓨터 이름도 알린다. |
| Ping, DHCP, UPnP discovery | 라우터에서 주소를 받는 것을 포함해 UFW의 표준 허용 항목 |
| Docker 컨테이너의 DNS 쿼리 | Docker가 컨테이너에 주는 사설 주소 범위에서, 컴퓨터 자체의 리졸버인 Docker 브리지 주소(172.17.0.1)에서만 허용된다 |

열려 있을 것으로 기대할 만한 두 가지가 더 잠겨 있다:

- **SSH는 꺼져 있다.** _Setup > Security > SSH > Allow Logins_로 켜기 전까지는 그렇다. 이 메뉴는 SSH 키를 승인하고, 비밀번호 로그인을 끈 뒤에야 포트 22를 연다(무차별 대입 공격에 대비해 속도 제한이 걸린다). 같은 메뉴의 _Stop Logins_를 이용하면 다시 꺼진다.
- **Docker는 실수로 전 세계에 포트를 열 수 없다.** Omarchy는 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용해 컨테이너가 노출되지 않게 한다.

## 소프트웨어 출처

기본으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지에만 의존한다. 기본 제공 브라우저와 편집기 설치 프로그램도 이 저장소들을 사용한다. _Install > AUR_를 이용해 AUR에서 소프트웨어를 설치할 수도 있다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 Cloudflare의 CDN에서 호스팅되며 그 DDoS 보호 뒤에 있어 계속 사용할 수 있다. 모든 것은 서명되어 있다. [서명 키](#signing-keys)를 보라.

## 이미 사용한 컴퓨터 넘기기

다른 사람에게 컴퓨터를 넘긴다면 재설치할 필요가 없다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하며, 요청하면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하라.

그러면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 추가한 모든 패키지와 시스템 변경이 버려지며, 컴퓨터의 정체성이 지워진다: 네트워크 연결, 호스트 키 등 전부. 다시 켜지면 첫 부팅 때의 설정 마법사가 나타나 새 소유자가 자기 이름과 비밀번호를 입력할 준비가 되며, 암호화된 경우 그 비밀번호로 드라이브 잠금도 풀린다.

먼저 알아 둘 세 가지:

- 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 동작하므로, Omarchy ISO로 설치한 컴퓨터에서만 사용할 수 있다.
- 공장 초기화는 보안 삭제가 아니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 다시 암호화하지 않고 비밀번호만 바꾼다. 데이터가 민감했다면, 재설치하고 컴퓨터를 넘기기 전에 드라이브 제조업체의 보안 삭제 절차를 사용하라.
- Secure Boot를 켰다면 초기화 전에 [끄라](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 옮긴 컴퓨터는 원래 부트로더로 돌아가므로, 다음 소유자는 Secure Boot를 처음부터 설정한다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있다. 모든 ISO 서명과 Omarchy repo 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 들어 있으며, 향후 키 변경이 컴퓨터에 도달하는 경로이다.

모든 ISO 릴리스의 서명은 URL에 `.sig`를 붙여 찾을 수 있다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`가 그렇다. 중국판 ISO는 대신 `omarchy-cn`으로 시작한다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`가 그렇다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명되었는지 확인하게 하므로, 변조된 것은 부팅 시 로드될 수 없다. 일상적인 사용에는 필요 없지만, [Fortnite](23-gaming.md#fortnite)처럼 이를 필요로 하는 게임도 있다.

대부분의 Intel 및 AMD PC에서 동작하고, TPM 2.0, ARM SMMU, 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)이 있는 UEFI ARM64 컴퓨터에서도 동작한다. Mac, Raspberry Pi, Steam Deck, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 사용할 수 없다.

가장 쉬운 설정 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_이며, 설정을 안내하고 재부팅할 때마다 다시 열린다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없다. 아래 단계는 같은 일을 손으로 하는 것이다. MSI 보드에서는 [Secure Boot 켜기](#turn-on-secure-boot)의 4단계에 있는 펌웨어 프리셋도 확인하라.

여러 단계는 예전에는 BIOS라고 불리던 펌웨어 설정 화면인 UEFI 설정에서 일어난다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 재시작한다.

### 시작하기 전에

무엇을 포기하는지 알아 두라:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 동작하지 않는다.
- 일부 오래된 스냅샷은 복원할 수 없다.

그다음 다음을 각각 확인하라:

- **BitLocker를 쓰는 Windows인가?** UEFI 설정에서 무엇이든 바꾸기 전에 [BitLocker를 일시 중단하라](#windows-and-bitlocker).
- **최신 상태인가?** `omarchy update`를 실행하고 요청하면 재부팅하라.
- **TPM 2.0과 IOMMU가 켜져 있는가?** UEFI 설정에서 컴퓨터 안의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 부른다)과, 장치가 메모리의 어디에 닿을 수 있는지를 울타리로 막는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜라.
- **Secure Boot 키를 지울 수 있는가?** UEFI 설정에서 그렇게 할 수 있어야 한다. 많은 Razer Blade처럼 그렇게 할 수 없는 일부 노트북은 아직 Secure Boot를 사용할 수 없다.
- **MBR 디스크에 Limine을 여전히 쓰고 있는가?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하기 전에, EFI 시스템 파티션을 담은 디스크는 GPT를 사용해야 한다. 전환 과정은 MBR(`dos`)을 발견하면 변경을 하기 전에 중단한다.
- **어떤 부트로더인가?** `omarchy boot backend`를 실행하라. `limine`이라고 나오면, 아래 단계가 아니라 메뉴를 사용해야 한다. 먼저 컴퓨터를 Secure Boot에 필요한 부트로더인 systemd-boot로 옮기기 때문이다. 이 이동은 재부팅을 두 번 필요로 하며 되돌릴 수 없다. 이동하면 오래된 스냅샷이 삭제되고, Windows가 부팅 메뉴에서 사라질 수 있으니, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하라.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하라.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것이다. 문제를 보고하면 고치고([문제 해결](#troubleshooting) 참조) 검사를 다시 실행하라.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰라. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 멈추고 그 키를 관리하는 사람과 확인하라. 키를 바꾸면 다른 운영체제가 부팅되지 않을 수 있다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래의 펌웨어별 단계를 따라 Setup Mode에 들어가라. 최종 변경을 저장하고 Omarchy를 부팅하라.

3. Omarchy로 돌아와 Secure Boot 키를 등록하라:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고 Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하라. **Clear All Secure Boot Keys** 직후의 첫 부팅에서는 HP 펌웨어가 새로 등록한 키를 한 번 지울 수 있다(UEFI로 직접 들어가도 그렇다); UEFI에 여전히 **Platform Key: Not Enrolled**라고 나오면 저장하지 않고 나갔다가, 한 번 더 다시 등록한 뒤 UEFI에서 **Secure Boot**를 켜라. 다른 모델에서는 정상적으로 재부팅하라.

4. 대부분의 컴퓨터는 이 뒤에 스스로 Secure Boot를 켠다. 내 컴퓨터가 그렇지 않으면 UEFI 설정에서 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라.

   MSI 보드에서는 UEFI 설정에 **Secure Boot Preset** 옵션이 있으면, Secure Boot가 자동으로 켜졌더라도 반드시 **Maximum Security**로 설정되어 있는지 확인하라. BitLocker를 일시 중단했다면 다시 시작하기 전에 이렇게 하라. **Hardware/OS Compatibility** 프리셋은 서명 검사에 실패하는 부팅 구성 요소를 허용할 수 있다.

5. 동작하는지 확인하라. 모든 줄이 `PASS`라고 나와야 한다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### Secure Boot 키 지우기

펌웨어별 단계를 이용해 Setup Mode에 들어가라. 다른 브랜드에서는 **모든** Secure Boot 키를 지우는 옵션을 선택하라. 그 단계에서 요구할 때만 **Restore Factory Keys**를 선택하라. **Reset All Keys**와 **Reset BIOS Defaults**는 피하라. 메뉴 이름은 모델마다 다르므로, 옵션을 찾을 수 없으면 컴퓨터 설명서를 확인하라.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택하라. Custom Mode는 켠 채로 두라. InsydeH2O _Security_ 메뉴가 있는 모델(예: XPS 13 DX13260)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정하라; 재부팅 시 표시되는 확인 코드가 있으면 수락하라. [문제 해결](#troubleshooting)을 보라. 그래픽 카드가 있는 데스크톱에서 이후 시작 시 화면이 검게 유지되면 모니터를 메인보드에 연결하라. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 전부 지워지지 않는다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤, _Key Management > Delete All Secure Boot Variables_를 선택하라. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_를 선택하라. **Reset without saving**을 제안하면 아니요라고 답하라. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하라. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**를 선택한 뒤 재부팅 시 확인하라. |
| **Framework** | _Security > Secure Boot > PK Options_: **Platform Key (PK)**만 삭제하라. PK를 삭제하는 동안 **Enforce Secure Boot**는 그대로 두라. **Erase all Secure Boot Settings**는 피하라. 영향을 받는 펌웨어에서는 Secure Boot 상태가 Linux에서 보이지 않게 될 수 있다. 이미 키를 지웠다면 **Enforce Secure Boot**를 끄고, **Restore Secure Boot to Factory Settings**를 선택한 뒤, 저장하고 Omarchy를 한 번 부팅하라. 펌웨어로 돌아와 PK를 삭제하고 Omarchy가 키를 등록할 때까지 **Enforce Secure Boot**는 꺼 둔 채로 두라. 등록하고 재부팅한 뒤에도 Secure Boot가 꺼져 있으면 UEFI에서 **Enforce Secure Boot**를 다시 켜라. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 구성이 바뀌면 복구 키를 요구할 수 있다. 그래서 BitLocker와 함께 Windows도 사용한다면 Secure Boot를 설정하는 동안 이를 일시 중단하라. (여기서는 일시 중단으로 충분하다. Windows 옆에 Omarchy를 설치하는 것은 다르다: 그 경우에는 BitLocker를 [완전히 꺼야](04-dual-boot-install.md#bitlocker) 한다.)

먼저, 48자리 복구 키를 이 컴퓨터가 아닌 곳에 저장하라. 그다음 UEFI 설정을 바꾸기 전에 Windows에서 관리자로 터미널을 열고 다음을 실행하라:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하라.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. BitLocker와 함께 Windows를 사용한다면 먼저 [일시 중단하라](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하라.
3. Omarchy로 돌아와 다음을 실행하라:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈이 언급된다 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며, Secure Boot는 이를 로드할 수 없다. 이름이 나온 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하라. Xbox 컨트롤러에 대해서는 `omarchy install gaming xbox-controllers`를 실행하라. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하며 업데이트에서 제외되어 있어서도 안 된다. |
| TPM 2.0이 없다 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜라. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하라. |
| IOMMU를 사용할 수 없다 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜라. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하라. |
| 등록 중 `immutable` 키 오류 | 기존 펌웨어 키가 등록을 막고 있을 수 있다. 새 키로 설정하는 중이라면 [펌웨어별 안내](#clearing-secure-boot-keys)를 따라 Setup Mode에 들어가라. |
| 설정이 계속 키를 지우라고 요구하거나, UEFI에서 **Audit Mode**만 제공한다 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하라. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 뒤, _Expert Key Management_에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고, 재부팅 시 표시되는 확인 코드를 수락하라. 펌웨어가 Audit Mode에 있는 동안에는 Secure Boot 강제 적용이 꺼져 있다. Omarchy를 부팅하고 _Setup > Security > Secure Boot_를 열어라. 제공되면 **Re-enroll Secure Boot keys**를 선택한 뒤 **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 안내를 따르라. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일을 다시 서명했다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하라. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하라. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하라. 그다음 `sudo omarchy boot rebuild`를 실행하라. Omarchy 파일에 `sbctl sign`을 사용하지 마라. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부한다 | 먼저 [Secure Boot를 꺼라](#turn-off-secure-boot). |
