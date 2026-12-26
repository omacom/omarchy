# 보안

Omarchy는 보안을 극도로 진지하게 여긴다. 이건 _Real World_에서 _Real Work_를 할 수 있는 운영체제로 만들어졌고, 노트북을 잃어버려도 보안 비상 사태로 이어지지 않아야 한다. 아무것도 설정할 필요 없이, 상자에서 꺼내자마자 이렇다:

- **현재 Omarchy ISO는 시스템과 파일을 암호화한다.** 표준 Linux 디스크 암호화인 LUKS를 사용한다. 컴퓨터를 잃어버리거나 도난당해도 디스크 비밀번호가 파일을 보호한다. 오래된 설치는 암호화 없이 설정되었을 수 있다.
- **방화벽이 켜져 있다.** 들어오는 모든 트래픽은 차단되며, 가정 네트워크에 필요한 최소한만 예외다. [방화벽](#the-firewall)을 보라.
- **보안 수정은 빠르게 도착한다.** Omarchy가 기반한 배포판 Arch는 롤링 배포판이라, 취약점 수정이 패키징되는 즉시 사용할 수 있다. `omarchy update`를 실행하면 바로 들어온다.
- **소프트웨어는 짧은 출처 목록에서만 온다.** [소프트웨어가 어디서 오는지](#where-your-software-comes-from)를 보라.

이 장의 나머지는 당신이 바꿀 수 있는 것들이다: 비밀번호, 컴퓨터가 언제 비밀번호를 묻는지, 컴퓨터를 다른 사람에게 넘기는 방법, 그리고 Secure Boot. 지문과 FIDO2 로그인은 [하드웨어 인증](38-hardware-authentication.md)을 보라.

## 비밀번호 변경하기

암호화된 설치에는 비밀번호가 두 개 있다: 하나는 부팅 시 드라이브를 잠금 해제하고, 다른 하나는 로그인과 `sudo`에 쓰인다. 설치 과정에서 둘은 같아지고, Omarchy 메뉴(`Super + Space`)의 _Update > Password_가 둘을 함께 바꾸므로 계속 같게 유지된다. 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브 비밀번호를 바꾼 뒤 로그인 비밀번호를 그에 맞게 설정한다.

- 드라이브 암호화가 없는 컴퓨터에서는 로그인 비밀번호만 바꾼다.
- 변경이 중단되면 _Update > Password_를 다시 실행하라. 지금 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 마치고, 로그인 비밀번호를 그 비밀번호로 설정한다.
- 다른 암호화된 드라이브의 비밀번호를 바꾸려면 터미널에서 `omarchy drive password`를 실행하라.

## 비밀번호 없는 sudo

가끔은 `sudo`가 묻는 것을 멈추기를 원할 때가 있다. AI 에이전트가 긴 시스템 작업을 대신하고 있을 때가 가장 흔하다. _Setup > Security > Passwordless Sudo_를 켜면 그 상태가 유지된다. 재부팅해도 마찬가지이고, 끄기 전까지 계속된다. 켜져 있는 내내 상단 바의 다른 표시 옆에 빨간 경고 아이콘이 자리한다. 그 아이콘을 클릭하거나 이 명령을 다시 실행하면 비밀번호 없는 sudo가 꺼진다. 터미널에서는 `omarchy security passwordless sudo`다.

이 명령이 권한 부여 또는 정리 오류를 보고하면, 다시 시도하기 전에 그 오류를 해결하라: 오류가 났다고 해서 비밀번호 없는 sudo가 꺼진 것은 아니다.

이건 눈을 똑바로 뜨고 보라: 켜져 있는 동안, 당신의 사용자로 실행되는 모든 것은 묻지도 않고 root로 무엇이든 할 수 있다. 그게 바로 이 기능의 목적이고, 동시에 바로 그 위험이다.

## 디스크 잠금

TPM 2.0 보안 칩이 있는 컴퓨터에서는 _Setup > Security > Disk Lock_이 암호화된 디스크를 이 컴퓨터에 묶는다. 시작할 때 여전히 같은 디스크 비밀번호를 입력하지만, 그 비밀번호는 칩과 함께일 때만 동작하므로, 누군가 디스크를 빼내거나 복사해도 비밀번호만으로는 열 수 없다. 새 설치는 보통 컴퓨터가 이를 지원하면 스스로 켜지만, 당신이 직접 준비한 암호화 디스크에서는 꺼진 채로 둔다.

켜면 복구 키를 받는다. 디스크에 이미 복구 키가 있지 않은 경우에 한한다. 비밀번호 관리자에 저장하라: 칩이 초기화되거나 교체될 경우 디스크를 열어준다. 끄려면 Disk Lock을 다시 선택하라. 디스크를 다른 컴퓨터로 옮기거나 메인보드를 교체하기 전에는 그렇게 해야 한다. 터미널에서는 `omarchy security tpm`이 같은 일을 한다.

## 비밀번호 없는 로그인

어떤 컴퓨터는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 한다: 원격 컴퓨터, 홈 서버, 또는 에이전트에게 맡긴 컴퓨터가 그렇다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣어, 컴퓨터가 데스크톱으로 바로 부팅되게 한다. 잠자기에서 깨어날 때도 비밀번호를 더 이상 묻지 않는다. 켜진 상태는 상단 바의 빨간 경고 아이콘과 함께 유지되며, 그 아이콘을 클릭하거나 다시 실행해 끄면 디스크에서 키가 제거된다.

켜져 있는 동안에는 누군가 컴퓨터를 가져가도 암호화가 더 이상 컴퓨터를 보호하지 않는다: 키가 함께 따라가기 때문이다. 필요한 동안만 켜두라. (이런 컴퓨터를 손대지 않고 설치하는 방법은 [무인 설치](06-unattended-installs.md)를 보라.)

## SSH 키

2016년 이후 대부분의 노트북에 내장된 보안 칩인 TPM이 있는 모든 컴퓨터는, 그 칩에 묶인 자체 SSH 키를 가질 수 있다. 비밀인 것은 컴퓨터 간에 절대 복사되지 않고, 노트북을 잃어버리면 키 하나를 제거하면 된다. 이 컴퓨터의 공개 키를 보려면 `omarchy security ssh key`를 실행하라. 처음 실행하면 키를 만든다.

이 키는 패스프레이즈나 프롬프트 없이 동작하고, 그 파일은 다른 어떤 컴퓨터에서도 쓸모가 없으므로, 복사해 가서 다른 곳에서 사용할 수 없다. 이 컴퓨터에서 당신의 사용자로 실행되는 프로그램은 실행 중인 동안 여전히 이 키를 사용할 수 있다. TPM 키는 Ed25519가 아니라 ECDSA이며, GitHub와 OpenSSH 모두 이를 허용한다.

Apple Silicon Mac처럼 TPM이 없는 컴퓨터는 Omarchy에서 키를 받지 못한다. 패스프레이즈와 함께 직접 가져와라.

컴퓨터 간에 이 키를 사용하려면 `gh auth login`으로 로그인해 SSH 메뉴에 Publish와 Revoke를 표시하라.

1. 각 컴퓨터에서 _Setup > Security > SSH > Publish Key to GitHub_를 선택하거나 `omarchy security ssh publish`를 실행하라. 아직 키가 없으면 만들고, 복사하고, 키를 추가하는 GitHub 페이지를 연다. 컴퓨터 이름으로 제목을 붙여 서로 구분할 수 있게 하라. 이게 SSH로 `git push`할 수 있게 해주는 것이기도 하다.
2. 로그인하고 싶은 컴퓨터에서는 _Setup > Security > SSH > Allow Logins_를 선택하고 GitHub에서 키를 가져오기를 선택하라.
3. 컴퓨터를 추가하거나 은퇴시킬 때는, 로그인하는 컴퓨터들에서 _Setup > Security > SSH > Sync Keys from GitHub_를 선택하거나(`omarchy security ssh sync` 실행) 하라. 그 이후에 게시된 키를 추가하고 GitHub에서 삭제한 키를 제거한다. 직접 추가한 키는 건드리지 않는다. 각 계정은 GitHub 계정 ID에 고정되므로, 누군가 당신의 사용자명을 가져가도 sync는 그들의 키를 들이지 않고 거부한다. 자신의 계정 이름을 바꾼 뒤에는 새 이름으로 sync하라.

컴퓨터를 은퇴시키거나 잃어버린 컴퓨터를 차단하려면 _Setup > Security > SSH > Revoke Key on GitHub_를 선택하거나(`omarchy security ssh revoke` 실행) 하라. 당신의 키를 보여주는 GitHub 페이지를 열고 이 컴퓨터의 지문을 표시하므로, 올바른 키를 삭제할 수 있고, 그다음 3단계처럼 sync하면 된다. GitHub 계정의 마지막 키를 삭제하면 sync는 당신이 잠겨버리는 것을 막기 위해 거부하므로, `~/.ssh/authorized_keys`에서 그 `github:` 줄을 직접 제거하라.

sync된 계정의 모든 키에 이미 로컬 SSH 제한이 있으면, sync는 그 GitHub 계정 ID를 `~/.ssh/authorized_keys`의 `# omarchy-ssh-sync` 주석에 기록한다. 제한된 키는 유지한 채 sync를 중단하려면 그 주석을 제거하라.

GitHub는 1년 동안 GitHub와 함께 사용되지 않은 키를 제거한다. 당신의 다른 컴퓨터에만 로그인하는 컴퓨터는 그렇게 떨어져 나가고, 다음 sync에서 그 접근 권한이 제거된다.

## SSH 에이전트

TPM이 있는 컴퓨터에서 Omarchy는 기본으로 SSH 에이전트를 실행한다: 이 컴퓨터의 키를 보유하는 TPM 에이전트다. `ssh-add`로 추가하는 다른 키들은 그 뒤에 있는 OpenSSH 자체 에이전트로 넘어가므로, 하나의 에이전트가 둘 다 제공하며, 로그인당 한 번만 키의 패스프레이즈를 입력하면 된다.

이전에 오래된 gcr 에이전트를 설정했다면 Omarchy는 그대로 두었다. 넘어가려면 _Setup > Security > SSH > Switch to TPM_을 선택한 뒤 로그아웃했다가 다시 로그인하라. 이 컴퓨터의 키를 만들고, `~/.ssh/config`가 ssh를 gcr로 보내면 그 줄을 TPM 에이전트로 가리키게 바꾸고, 오래된 파일은 `~/.ssh/config.bak`로 유지한다. gcr가 키링에서 잠금 해제하던 키를 잠금 해제하려면 로그인할 때마다 `ssh-add path/to/private-key`를 실행하라.

SSH에 1Password를 쓰면, `~/.ssh/config`의 `IdentityAgent` 줄이 ssh를 이 컴퓨터의 키를 건너뛰어 보내며, `omarchy security ssh key`가 그렇게 알려준다. TPM 키를 사용하려면 그 줄을 제거하거나, 둘 다 유지하라: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`는 TPM 에이전트가 1Password의 키에도 도달하게 하는 방법을 보여준다.

## 방화벽

방화벽은 기본으로 켜져 있고 들어오는 모든 트래픽을 차단하며, 몇 가지 예외가 있다:

| 들어올 수 있는 것 | 이유 |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) 파일 공유 |
| Multicast DNS (port 5353) | 네트워크의 프린터와 다른 기기가 서로를 찾을 수 있게 한다. 당신의 컴퓨터 이름도 거기에 알린다. |
| Ping, DHCP, and UPnP discovery | 라우터에서 주소를 받는 것을 포함해 UFW의 표준 허용 항목 |
| DNS queries from Docker containers | Docker 브리지 주소(172.17.0.1), 즉 컴퓨터 자체의 리졸버에서만 허용되며, Docker가 컨테이너에 주는 사설 주소 범위에서 온 경우만 허용된다 |

열려 있을 거라 기대할 만한 두 가지가 더 잠겨 있다:

- **SSH는 꺼져 있다.** _Setup > Security > SSH > Allow Logins_로 켜기 전까지는 그렇다. 그 메뉴는 당신의 SSH 키를 승인하고, 비밀번호 로그인을 끄고, 그제야 port 22를 연다(무차별 대입에 대해 속도 제한이 걸린다). 같은 메뉴의 _Stop Logins_는 다시 끈다.
- **Docker는 실수로 전 세계에 포트를 열 수 없다.** Omarchy는 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용해 컨테이너가 노출되지 않게 한다.

## 소프트웨어가 어디서 오는지

기본으로 Omarchy는 Arch 자체의 core/extra/multilib 저장소(ARM 컴퓨터에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만 신뢰한다. AUR에서 소프트웨어를 설치할 수는 있지만, 기본 설치는 그렇게 하지 않는다. 서드파티 브라우저 같은 몇 가지 선택 설치만 AUR에서 가져온다.

Omarchy의 배포 인프라(ISO, Omarchy 패키지, Arch 미러)는 Cloudflare의 CDN에 호스팅되며, 그 DDoS 보호 뒤에 있어 계속 사용할 수 있다. 모든 것은 서명되며, [서명 키](#signing-keys)를 보라.

## 이미 사용한 기계를 다른 사람에게 넘기기

기계를 다른 사람에게 넘긴다면 다시 설치할 필요가 없다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 물으면 드라이브 암호화 비밀번호를 입력하고, 재부팅하라.

그러면 모든 사용자 계정과 `/home`의 모든 것이 지워지고, 설치 이후 당신이 만든 모든 패키지와 시스템 변경이 버려지며, 컴퓨터의 정체성이 지워진다: 네트워크 연결, 호스트 키 등 전부. 다시 올라오는 것은 첫 부팅의 설정 마법사이며, 새 주인이 자신의 이름과 비밀번호를 입력할 준비가 되어 있다. 그 비밀번호는 드라이브가 암호화되어 있으면 드라이브도 잠금 해제한다.

먼저 알아둘 세 가지:

- 이건 설치 프로그램이 찍는 기준 [스냅샷](48-system-snapshots.md)을 복원하는 방식으로 동작하므로, Omarchy ISO로 설치한 컴퓨터에서만 사용할 수 있다.
- 공장 초기화는 보안 삭제가 아니다. 암호화되지 않은 드라이브에서는 파일을 삭제하고, 암호화된 드라이브에서는 기존 내용을 다시 암호화하지 않고 비밀번호만 바꾼다. 데이터가 민감했다면, 다시 설치하고 기계를 넘기기 전에 드라이브 제조사의 보안 삭제 절차를 사용하라.
- Secure Boot를 켰다면, 초기화 전에 [끄라](#turn-off-secure-boot). Secure Boot를 위해 systemd-boot로 옮긴 컴퓨터는 원래 부트로더로 돌아가므로, 다음 주인이 처음부터 Secure Boot를 설정한다.

## 서명 키

모든 Omarchy ISO와 패키지는 서명되어 있어, 다운로드한 것이 Omarchy가 게시한 것인지 확인할 수 있다. 모든 ISO 서명과 Omarchy 저장소 패키지의 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이 키가 들어 있으며, 향후 키 변경이 당신의 컴퓨터에 도달하는 방식이기도 하다.

모든 ISO 릴리스의 서명은 URL에 `.sig`를 붙여 찾을 수 있다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`다. 중국판의 ISO는 대신 `omarchy-cn`으로 시작한다. 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`다.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더(Omarchy를 시작하는 작은 프로그램)와 커널을 시작하기 전에 서명을 확인하게 하므로, 변조된 것은 부팅 시 로드될 수 없다. 일상적인 사용에는 필요 없지만, [Fortnite](23-gaming.md#fortnite) 같은 일부 게임은 필요하다.

대부분의 Intel 및 AMD PC에서 동작하고, TPM 2.0, ARM SMMU, 그리고 서명된 ARM64 커널(`linux-omarchy-efi-signed`, 지원되는 Snapdragon 노트북 등)이 있는 UEFI ARM64 컴퓨터에서도 동작한다. Mac, Raspberry Pi, Steam Deck, 또는 TPM 2.0이나 UEFI Secure Boot 키 관리가 없는 ARM 컴퓨터에서는 사용할 수 없다.

가장 쉽게 설정하는 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_이며, 설정 과정을 안내하고 재부팅할 때마다 다시 열린다. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없다. 아래 단계는 같은 일을 직접 하는 방법이다. MSI 보드에서는 [Secure Boot 켜기](#turn-on-secure-boot)의 4단계에 있는 펌웨어 프리셋도 확인하라.

여러 단계는 UEFI 설정, 과거에 BIOS라 불리던 펌웨어 설정 화면에서 일어난다. `systemctl reboot --firmware-setup`를 실행하면 바로 그 화면으로 재시작한다.

### 시작하기 전에

포기해야 하는 것을 알라:

- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 동작하지 않는다.
- 일부 오래된 스냅샷은 복원할 수 없다.

그다음 다음 항목들을 각각 확인하라:

- **BitLocker가 있는 Windows인가?** UEFI 설정을 무엇이든 바꾸기 전에 [BitLocker를 일시 중단하라](#windows-and-bitlocker).
- **최신 상태인가?** `omarchy update`를 실행하고, 재부팅을 요청하면 재부팅하라.
- **TPM 2.0과 IOMMU가 켜져 있는가?** UEFI 설정에서 컴퓨터의 보안 칩인 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라 불린다)과, 기기가 메모리의 어디에 도달할 수 있는지를 울타리로 막는 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜라.
- **Secure Boot 키를 지울 수 있는가?** UEFI 설정이 이를 허용해야 한다. 많은 Razer Blades 같은 일부 노트북은 허용하지 않아 아직 Secure Boot를 사용할 수 없다.
- **MBR 디스크에서 여전히 Limine을 쓰고 있는가?** Omarchy가 Secure Boot를 위해 systemd-boot로 전환하려면, EFI 시스템 파티션을 담고 있는 디스크가 GPT를 사용해야 한다. 전환은 MBR(`dos`)을 발견하면 변경을 하기 전에 중단한다.
- **어떤 부트로더인가?** `omarchy boot backend`를 실행하라. `limine`이라고 나오면 아래 단계가 아니라 메뉴를 사용해야 한다. 메뉴는 먼저 컴퓨터를 Secure Boot가 필요로 하는 부트로더인 systemd-boot로 옮기기 때문이다. 이는 두 번의 재부팅이 필요하고 되돌릴 수 없다. 이동하면 오래된 스냅샷이 삭제되고, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하라.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하라.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것이다. 문제를 보고하면, 이를 수정하고([문제 해결](#troubleshooting) 참고) 검사를 다시 실행하라.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리하면 3단계로 건너뛰어라. 다른 맞춤형 Secure Boot 키에 의존한다면 여기서 멈추고 그 키를 관리하는 사람에게 확인하라. 키를 지우면 다른 운영체제가 부팅되지 않을 수 있다. 그렇지 않다면 `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 뒤, 저장하고 종료하라.

3. Omarchy로 돌아와서 Secure Boot 키를 등록하라:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14에서는 `systemctl reboot --firmware-setup`로 UEFI 설정으로 바로 재부팅하고, Omarchy를 부팅하기 전에 **Secure Boot**를 **Enabled**로 설정하라. **Clear All Secure Boot Keys** 직후 첫 부팅에서는 (UEFI로 직접 들어가도) HP 펌웨어가 새로 등록된 키를 한 번 지울 수 있다; UEFI에 여전히 **Platform Key: Not Enrolled**라고 표시되면 저장하지 않고 종료하고, 한 번 더 다시 등록한 다음, UEFI에서 **Secure Boot**를 활성화하라. 다른 모델에서는 정상적으로 재부팅하라.

4. 대부분의 컴퓨터는 이 이후에 스스로 Secure Boot를 켠다. 당신의 컴퓨터가 그렇지 않으면 UEFI 설정에서 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라.

   MSI 보드에서는 UEFI 설정에 **Secure Boot Preset** 옵션이 있으면, Secure Boot가 자동으로 켜졌더라도 반드시 **Maximum Security**로 설정하라. BitLocker를 일시 중단했다면, 이를 다시 켜기 전에 이걸 하라. **Hardware/OS Compatibility** 프리셋은 서명 검사에 실패하는 부팅 구성 요소를 허용할 수 있다.

5. 동작하는지 확인하라. 모든 줄이 `PASS`라고 말해야 한다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하라. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마라. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터의 설명서를 확인하라.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 다음 **Delete All Keys**. Custom Mode는 켜둔 채로 둔다. InsydeH2O _Security_ 메뉴가 있는 모델(예: XPS 13 DX13260)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 다음, _Expert Key Management_에서 **Custom Mode**를 활성화하고 **Delete all Keys**를 **YES**로 설정한다; 재부팅 시 표시되는 확인 코드가 있으면 수락한다. [문제 해결](#troubleshooting)을 보라. 그래픽 카드가 있는 데스크톱에서 이후 시작 시 화면이 검게 그대로 있으면, 모니터를 마더보드에 꽂아라. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**가 모두를 지우지 않는다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 다음 _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 다음, _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 다음 _Key Management > Reset to Setup Mode_. **Reset without saving**을 제안하면 아니요라고 답하라. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 다음 _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_(OmniBook에서는 _Boot Options_): **Clear All Secure Boot Keys**, 그다음 재부팅할 때 확인한다. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜둔 채로 둔다. |

### Windows와 BitLocker

BitLocker는 Windows의 디스크 암호화이며, 부팅 설정이 바뀌면 복구 키를 요구할 수 있다. 따라서 Windows를 BitLocker와 함께 사용한다면, Secure Boot를 설정하는 동안 이를 일시 중단하라. (여기서는 일시 중단으로 충분하다. Omarchy를 Windows 옆에 설치하는 것은 다르다: 그 경우에는 BitLocker를 [완전히 꺼야 한다](04-dual-boot-install.md#bitlocker).)

먼저, 48자리 복구 키를 이 컴퓨터가 아닌 곳에 저장하라. 그런 다음 UEFI 설정을 바꾸기 전에 Windows에서 관리자 터미널을 열고 다음을 실행하라:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면, 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하라.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows를 BitLocker와 함께 사용하면, 먼저 [일시 중단하라](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하라.
3. Omarchy로 돌아와서 다음을 실행하라:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜라](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사가 DKMS 모듈을 언급한다 | DKMS 모듈은 컴퓨터가 직접 빌드한 드라이버이며, Secure Boot는 이를 로드할 수 없다. 이름이 언급된 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하라. Xbox 컨트롤러에는 `omarchy install gaming xbox-controllers`를 실행하라. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하고 업데이트에서 보류되어 있지 않아야 한다. |
| TPM 2.0이 없다 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜라. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하라. |
| IOMMU를 사용할 수 없다 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜라. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`를 실행하고 재부팅하라. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키를 하나만 지웠을 수 있다. 새 키로 설정 중이면 **모든** Secure Boot 키를 지우는 옵션을 사용하라. |
| 설정이 계속 키를 지우라고 요구하거나, UEFI가 **Audit Mode**만 제공한다 | 영향을 받는 Dell 펌웨어에서는 모든 Secure Boot 키를 지우고 UEFI에서 **Audit Mode**를 선택하라. XPS 13 DX13260 InsydeH2O 펌웨어(_Security_ 탭)에서는 **Secure Boot**를 **Enabled**로, **Select Secure Mode**를 **Audit Mode**로 설정한 다음, _Expert Key Management_에서 **Custom Mode**를 **Enabled**로, **Delete all Keys**를 **YES**로 설정하고, 재부팅 시 표시되는 확인 코드를 수락하라. 펌웨어가 Audit Mode에 있는 동안 Secure Boot 강제는 꺼진 상태로 유지된다. Omarchy를 부팅하고 _Setup > Security > Secure Boot_를 열어라. 제안되면 **Re-enroll Secure Boot keys**를 선택하고, 그다음 **Enable Secure Boot now?**를 확인하고 마법사의 재부팅 지시를 따르라. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜라. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하라. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로마다 `sudo sbctl remove-file <path>`를 사용하라. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하라. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하라. 그런 다음 `sudo omarchy boot rebuild`를 실행하라. Omarchy 파일에 `sbctl sign`을 사용하지 마라. |
| 공장 초기화나 스냅샷 복원이 실행을 거부한다 | 먼저 [Secure Boot를 꺼라](#turn-off-secure-boot). |
