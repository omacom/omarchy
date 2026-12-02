# 보안

Omarchy는 보안을 극도로 심각하게 받아들인다. 이 운영체제는 _Real World_에서 _Real Work_를 하는 데 사용할 수 있는 운영체제를 지향한다. 노트북을 잃어버려도 보안 비상 사태로 이어지지 않는 운영체제다. 그래서 우리가 하는 일은 다음과 같다:

1. *전체 디스크 암호화는 항상 켜져 있다*: 이는 데이터의 물리적 보호를 확보하는 가장 중요한 단계다. 컴퓨터를 분실하거나 도난당해도, 데이터는 표준 LUKS(Linux Unified Key Setup)를 사용해 완전히 암호화되어 있다.
2. *방화벽은 기본적으로 활성화되어 있다*: 기본적으로 모든 수신 트래픽은 차단되며, 몇 가지 예외가 있다: [LocalSend](https://localsend.org/)를 위한 포트 53317; Docker가 컨테이너에 부여하는 개인 주소 범위에서 허용되는, Docker 브리지 주소(172.17.0.1)에 있는 컴퓨터 자체 리졸버에 대한 DNS 쿼리; 그리고 네트워크상의 프린터와 다른 기기들이 서로를 찾을 수 있게 하고 거기에 당신의 컴퓨터 이름도 알리는 멀티캐스트 DNS(포트 5353). 여기에 더해, 방화벽은 ping, 라우터에서 주소 받기(DHCP), UPnP 탐색에 대한 UFW의 표준 허용을 유지한다. ssh조차 _Setup > Security > SSHD_를 통해 켜기 전까지는 꺼져 있으며, 이를 켜면 SSH 키를 승인하고, 비밀번호 로그인을 끈 뒤에야 포트 22를 연다(무차별 대입에 대비해 속도 제한 적용). 우리는 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용해 Docker 접근까지 잠가, 컨테이너가 실수로 세상에 노출되는 것을 막는다.
3. *Arch는 항상 최신 업데이트를 받는다*: Omarchy가 기반하는 하위 배포판인 Arch는 롤링 배포판이다. 즉 어떤 패키지에서든 보안 취약점이 발견되고 패치되면 `omarchy-update`를 사용해 빠르게 설치할 수 있다는 뜻이다. 그렇게 항상 모든 것의 최신이자 가장 안전한 버전을 실행하게 된다.
4. *Omarchy는 자체 패키지와 미러를 유지한다*: Omarchy는 기본적으로 Arch 자체의 core/extra/multilib 저장소(ARM 기기에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지에만 의존한다. AUR에서 직접 소프트웨어를 설치할 수는 있지만, 기본 설치는 그러지 않는다 — 타사 브라우저 같은 몇 가지 선택 설치 항목만 AUR에서 가져온다.
5. *Cloudflare가 DDoS로부터 우리를 보호한다*: Omarchy 배포 인프라 — ISO, Omarchy 패키지, Arch 미러 — 는 Cloudflare의 강력한 DDoS 방패 뒤에서 보호되며 그들의 CDN에 호스팅된다. 이는 탁월한 가용성을 제공한다.

## 비밀번호 변경하기

암호화된 설치에는 두 개의 비밀번호가 있다: 부팅 시 드라이브를 잠금 해제하는 비밀번호와, 로그인 및 `sudo`에 사용하는 비밀번호다. Setup은 두 비밀번호를 동일하게 만든다. Omarchy 메뉴의 _Update > Password_는 둘을 한 번에 변경하므로 동일하게 유지된다: 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 물어, 드라이브의 비밀번호를 변경한 뒤 로그인 비밀번호를 그에 맞게 설정한다. 드라이브 암호화가 없으면 로그인 비밀번호만 변경한다. 변경이 중단되면 _Update > Password_를 다시 실행하라: 지금 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 완료한 뒤, 로그인 비밀번호를 그 비밀번호로 설정한다. 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy-drive-password`를 실행하라.

## 이미 사용한 기기 넘겨주기

기기를 다른 사람에게 넘긴다면 재설치할 필요는 없다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 요청하면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하라. 그러면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 당신이 만든 모든 패키지와 시스템 변경 사항이 버려지며, 기기의 신원이 지워진다 — 네트워크 연결, 호스트 키, 전부. 다시 켜지면 첫 부팅 때의 설정 마법사가 나타나, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되며, 드라이브가 암호화되어 있으면 그 비밀번호로 드라이브도 잠금 해제된다.

이는 설치 프로그램이 찍어 둔 기준 스냅샷을 복원하는 방식으로 작동하므로, Omarchy ISO로 설치한 기기에서만 사용할 수 있다. 그리고 이전 설치 프로그램이 허용했던 것처럼 암호화 없이 설치된 드라이브에서는, 초기화가 보안 삭제가 아닌 그냥 삭제이므로, 데이터가 민감했다면 대신 새로 설치하라.

## 비밀번호 없는 sudo

때로는 `sudo`가 묻는 것을 멈추기를 원할 때가 있는데, 가장 흔한 경우는 AI 에이전트가 당신을 위해 긴 시간 시스템 작업을 하고 있을 때다. _Setup > Security > Passwordless Sudo_는 접근을 얼마나 허용할지 묻는다: **15분**, **1시간**, **1일**, 또는 **영구적으로**. 접근이 활성화되어 있는 동안 다른 메뉴 바 표시기 옆에 빨간 경고 아이콘이 나타난다. 이를 클릭하거나 명령을 다시 실행해 접근을 끄라. `omarchy-sudo-passwordless 30`으로 자신만의 분 수(1부터 1440까지)를 전달할 수도 있고, `omarchy-sudo-passwordless permanent`를 사용할 수도 있다.

시간 제한 접근은 자동으로 만료되며, 기한을 넘긴 일시 중단에서 복귀한 직후에도 즉시 만료된다. 컴퓨터를 재시작하면 조기에 종료된다. 영구 접근은 재부팅 후에도 유지되며 당신이 비활성화할 때까지 활성화된 상태로 남는다.

Omarchy의 설정 패키지를 업데이트하거나 제거하면, 만료 지원이 변경되기 전에 모든 임시 권한 부여가 종료된다. 명령이 승인 또는 정리 오류를 보고하면, 다른 권한 부여를 활성화하려고 시도하기 전에 이를 해결하라; 오류가 났다고 해서 비밀번호 없는 접근이 비활성화된 것은 아니다.

이 점은 똑똑히 알아두라: 켜져 있는 동안, 당신의 사용자로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있다. 그게 바로 목적 전체이고, 또한 위험 전체이기도 하다.

## 비밀번호 없는 로그인

어떤 기기는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 한다: 원격 기기, 홈 서버, 또는 에이전트에게 맡긴 기기. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣어, 기기가 **다음 부팅**, **다음 3번의 부팅**, 또는 **항상** 데스크톱으로 바로 부팅되게 한다. 절전 모드에서 깨어날 때도 비밀번호를 더 이상 묻지 않는다. 다시 실행해 끄면 디스크에서 키가 제거된다.

켜져 있는 동안에는, 암호화가 기기를 가져가는 사람으로부터 기기를 더 이상 보호하지 않는다: 키가 기기와 함께 다닌다. 필요한 시간만큼만 켜 두라.

## Secure Boot

Omarchy는 x86_64에서 Omarchy가 서명한 부트로더와 커널을 사용하는 선택형 UEFI Secure Boot를 제공한다. 당신은 기기에서 커널 서명 키를 생성, 저장, 또는 교체하지 않는다: Omarchy가 부트로더와 커널을 중앙에서 서명하며, `omarchy-boot-secure`는 Microsoft의 키와 함께 Omarchy의 공개 Root CA를 등록한다.

Secure Boot를 활성화하기 전에, 기기가 다음 요구 사항을 충족하는지 확인하라:

- **x86_64 UEFI 펌웨어**와 **TPM 2.0**, 그리고 UEFI 설정에서 활성화된 **하드웨어 IOMMU**(Intel VT-d 또는 AMD-Vi). BIOS/레거시 부팅, Intel 및 T2 Mac, Steam Deck, HP ZBook Ultra G3a 16, 그리고 ARM(`aarch64`)은 현재 지원되지 않는다.
- **`systemd-boot` 활성화:** `omarchy-boot-backend`로 확인하라. 기기가 Limine을 사용한다면, 먼저 _Update > Secure Bootloader_(`omarchy-update-secure-bootloader`)로 전환하라. 이는 완료하려면 두 번의 성공적인 부팅이 필요하며, `omarchy-boot-switch status`로 `Switch: active`를 확인하라. 전환하면 Limine 스냅샷이 제거되고 부팅 메뉴에서 다른 OS 항목이 사라질 수 있다.
- **활성화된 DKMS 모듈 없음:** 커널 록다운 하에서는, 로컬에서 빌드한 서명되지 않은 DKMS 모듈을 로드할 수 없다. 모든 `*-dkms` 패키지와 `/var/lib/dkms` 아래 남은 트리를 제거하거나, 미리 빌드된 Omarchy 드라이버 패키지(`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`)로 전환하라.
- **UEFI Setup Mode(또는 기존 `sbctl` 키):** `omarchy-boot-secure`가 Omarchy의 Root CA를 등록할 수 있도록, 펌웨어가 Secure Boot 키를 지워 Setup Mode로 들어갈 수 있게 해야 한다. Secure Boot 키 관리를 숨기는 펌웨어를 가진 노트북(많은 Razer Blade 모델 등)은 Omarchy가 Microsoft 서명 shim을 제공할 때까지 사용자 지정 CA를 등록할 수 없다.
- **최대 절전 모드 트레이드오프:** 커널 록다운은 검증되지 않은 최대 절전 모드 이미지의 복원을 차단하므로, Secure Boot가 활성화되어 있는 동안에는 최대 절전 모드를 사용할 수 없다.

### Secure Boot 활성화하기

1. `omarchy update`를 실행하고 새 커널이 설치되었으면 재부팅하라.

2. 설정 도구를 설치하고 UEFI 설정을 건드리기 전에 기기를 확인하라:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. **BitLocker**가 있는 Windows와 듀얼 부팅한다면, Secure Boot 키나 설정(사용자 모드 키 업데이트 포함)을 변경하기 **전에** 관리자 권한 Windows PowerShell에서 BitLocker를 일시 중단하고, 48자리 BitLocker 복구 키를 가까이 두라:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **UEFI Setup Mode로 들어가기(한 번만 하는 BIOS 단계).** 이미 `sbctl`로 User Mode에서 키를 관리하고 있거나 Omarchy의 Root CA가 이미 등록되어 있으면 이 단계를 건너뛰어라. 유지하고 싶은 사용자 지정 키가 있으면 백업하고, `systemctl reboot --firmware-setup`으로 UEFI 설정으로 재부팅한 뒤, **모든** Secure Boot 키를 지워라(_Restore Factory Keys_, Dell의 _Reset All Keys_, 또는 _Reset BIOS Defaults_를 선택하지 마라):

   | 펌웨어 / 벤더 | Setup Mode로 들어가는 위치 |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_(_Enforce Secure Boot_는 활성화된 상태로 유지). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. _Custom Mode_는 활성화된 상태로 두고 _Reset All Keys_는 피하라. 분리형 GPU가 있는 Dell XPS 데스크톱(예: XPS 8950/8960)에서는, 키를 삭제한 뒤 POST 화면이 빈 화면이 되면 모니터를 내장 디스플레이 출력으로 전환하라. |
   | **ThinkPad / Lenovo** | _Security > Secure Boot_ 아래의 모델별 옵션을 사용해 **모든** Secure Boot 키를 지워라. `PK`만 지우면 `KEK`와 `db`가 변경 불가능한 상태로 남을 수 있다. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, 데스크톱)** | _Security_ 또는 _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_(또는 _Delete all Secure Boot variables_). |

5. Omarchy로 다시 부팅하고 Secure Boot를 활성화하라:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. 재부팅하라. 많은 보드는 등록 후 자동으로 Secure Boot를 켠다; 당신의 보드가 꺼진 상태로 두면, UEFI 설정을 열고 **Secure Boot**를 **Enabled**로 설정하라. Omarchy로 다시 부팅한 뒤, 14가지 검사가 모두 통과하는지 확인하라:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Windows와 듀얼 부팅한다면, 펌웨어 부팅 메뉴를 통해 Windows로 부팅해 깨끗하게 시작되는지 확인하라. 3단계에서 BitLocker를 일시 중단했다면, 관리자 권한 PowerShell에서 `Confirm-SecureBootUEFI`가 `True`를 반환하는지 확인하고 BitLocker를 다시 시작해 업데이트된 Secure Boot 데이터베이스에 대해 다시 봉인되게 하라:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Omarchy의 커널이나 `systemd-boot`에 대해 절대로 `sbctl sign`을 실행하지 마라 — 둘 다 Omarchy가 미리 서명한 상태로 도착하며, `omarchy-boot-secure`는 로컬에서 다시 서명한 복사본을 거부한다.

### Secure Boot 비활성화하기

1. BitLocker가 있는 Windows와 듀얼 부팅한다면, UEFI Secure Boot 설정을 변경하거나 공장 키를 복원하기 전에 BitLocker를 일시 중단하라(`Suspend-BitLocker -MountPoint C: -RebootCount 0`).
2. UEFI 펌웨어 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하라.
3. Omarchy로 다시 부팅하고 다음을 실행하라:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable`은 펌웨어가 여전히 Secure Boot가 활성화되었다고 보고하면 거부하므로, 실수로 기기를 부팅할 수 없는 상태로 남길 수 없다. 비활성화한 뒤에는 선택적으로 BIOS에서 공장 키를 복원한 다음 Windows로 부팅해 BitLocker를 다시 시작할 수 있다.

### 문제 해결

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** 나열된 `*-dkms` 패키지와 `/var/lib/dkms` 아래 남은 디렉터리를 제거하거나, `linux-omarchy-nvidia-open`이나 `linux-omarchy-nvidia-580xx`와 같은 미리 빌드된 서명 패키지로 전환한 뒤, `sudo omarchy-boot-secure --check`를 다시 실행하라.
- **`File is immutable: .../KEK-...` 또는 `db-...`:** `PK`만 지워졌다. **모든** Secure Boot 키를 지우는 펌웨어 옵션을 사용하고, 재부팅한 뒤, `sudo omarchy-boot-secure enable`을 다시 시도하라.
- **`Stored kernel image has an extra signature` 또는 `Signed systemd-boot loader has an extra signature`:** `sudo sbctl remove-file <path>`로 보고된 경로의 추적을 해제하고, `linux-omarchy` 또는 `systemd-boot-omarchy-signed`를 재설치하고, `sudo omarchy-boot-rebuild`를 실행한 뒤 다시 시도하라.
- **공장 초기화 또는 오래된 스냅샷 복원 중 `Omarchy Secure Boot is enabled`:** 먼저 펌웨어에서 Secure Boot를 끄고 `sudo omarchy-boot-secure disable`을 실행하라.

## 서명 키

모든 ISO 서명과 Omarchy repo 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`이다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이것이 포함되어 있으며, 잠재적인 업데이트를 원활하게 롤아웃하는 데 사용될 것이다.

어떤 ISO 릴리스의 서명도 그 URL에 `.sig`를 붙여 찾을 수 있다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 또는 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`이다.
