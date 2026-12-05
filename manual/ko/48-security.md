# 보안

Omarchy는 보안을 극도로 진지하게 취급합니다. 이것은 _진짜 세상_에서 _진짜 일_을 하는 데 사용할 수 있는 운영체제를 지향합니다. 노트북을 잃어버리는 일이 보안 비상사태로 이어져서는 안 되는 그런 운영체제 말입니다. 그래서 우리가 하는 일은 다음과 같습니다:

1. *전체 디스크 암호화가 항상 켜져 있습니다*: 이것은 데이터의 물리적 보호를 확보하는 가장 중요한 단계입니다. 컴퓨터를 잃어버리거나 도난당해도, 데이터는 표준 LUKS(Linux Unified Key Setup)를 사용해 완전히 암호화되어 있습니다.
2. *방화벽이 기본으로 활성화되어 있습니다*: 모든 들어오는 트래픽은 기본으로 차단되며, 몇 가지 예외가 있습니다: [LocalSend](https://localsend.org/)를 위한 포트 53317; Docker 브리지 주소(172.17.0.1)에 있는 컴퓨터 자체의 리졸버를 향한 DNS 쿼리로, Docker가 컨테이너에 제공하는 사설 주소 범위에서 들어오는 경우에 허용됩니다; 그리고 멀티캐스트 DNS(포트 5353)로, 네트워크상의 프린터와 다른 기기들이 서로를 찾을 수 있게 하고 컴퓨터 이름도 그곳에 알립니다. 그 외에도 방화벽은 ping, 라우터에서 주소 받기(DHCP), UPnP 검색에 대한 UFW의 표준 허용을 유지합니다. ssh조차 _Setup > Security > SSHD_를 통해 직접 켜기 전까지는 꺼져 있으며, 그 메뉴는 SSH 키를 인증하고, 비밀번호 로그인을 끄고, 그 후에야 포트 22를 엽니다(브루트 포스에 대비해 속도 제한 적용). 우리는 컨테이너가 실수로 세상에 노출되는 것을 막기 위해 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용해 Docker 접근까지 잠급니다.
3. *Arch는 항상 최신 업데이트를 제공합니다*: Omarchy가 기반으로 하는 하위 배포판인 Arch는 롤링 배포판입니다. 즉, 어떤 패키지에서 보안 취약점이 발견되고 패치되면, `omarchy-update`를 사용해 빠르게 설치할 수 있습니다. 그런 방식으로 항상 모든 것의 가장 최신의, 가장 안전한 버전을 실행하게 됩니다.
4. *Omarchy는 자체 패키지와 미러를 유지합니다*: Omarchy는 기본적으로 Arch 자체의 core/extra/multilib 저장소(ARM 기기에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만 신뢰합니다. AUR에서 직접 소프트웨어를 설치할 수는 있지만, 기본 설치는 그러지 않습니다 — 타사 브라우저 같은 몇 가지 선택 설치만 AUR에서 가져옵니다.
5. *Cloudflare가 우리를 DDoS로부터 보호합니다*: Omarchy 배포 인프라 — ISO, Omarchy 패키지, Arch 미러 — 는 Cloudflare의 강력한 DDoS 방어 뒤에서 보호되며 그들의 CDN에 호스팅됩니다. 이것은 탁월한 가용성을 제공합니다.

## 비밀번호 변경

암호화된 설치에서는 두 개의 비밀번호가 있습니다: 부팅 시 드라이브를 잠금 해제하는 비밀번호와, 로그인하고 `sudo`를 사용할 때 쓰는 비밀번호입니다. 설치 과정에서는 둘을 같게 만듭니다. Omarchy 메뉴의 _Update > Password_는 둘을 한 번에 변경하므로 계속 같게 유지됩니다: 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브의 비밀번호를 변경한 후 로그인 비밀번호를 그에 맞게 설정합니다. 드라이브 암호화가 없으면 로그인 비밀번호만 변경합니다. 변경이 중단되면, _Update > Password_를 다시 실행하십시오: 지금 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 완료하고, 로그인 비밀번호를 그 비밀번호로 설정합니다. 다른 암호화된 드라이브의 비밀번호를 변경하려면, 터미널에서 `omarchy-drive-password`를 실행하십시오.

## 이미 사용한 기기를 다른 사람에게 넘기기

기기를 다른 사람에게 넘기려면 재설치할 필요가 없습니다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 요청받으면 드라이브 암호화 비밀번호를 입력하고, 재부팅하십시오. 그러면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 추가한 모든 패키지와 시스템 변경이 제거되며, 기기의 정체성 — 네트워크 연결, 호스트 키 등 모든 것 — 이 지워집니다. 다시 부팅되면 첫 부팅 때의 설치 마법사가 나타나, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되며, 드라이브가 암호화되어 있으면 그 비밀번호로 드라이브도 잠금 해제됩니다.

이것은 설치 프로그램이 찍은 베이스라인 스냅샷을 복원하는 방식으로 동작하므로, Omarchy ISO로 설치한 기기에서만 사용할 수 있습니다. 그리고 예전 설치 프로그램이 허용했던 것처럼 암호화 없이 설치된 드라이브에서는, 재설정이 보안 삭제가 아닌 삭제에 불과하므로, 데이터가 민감했다면 대신 새로 설치하십시오. Secure Boot를 켰다면, 재설정 전에 [Secure Boot 끄기](#turn-off-secure-boot)를 하십시오. Secure Boot를 위해 systemd-boot로 이전한 기기는 원래 부트 로더로 돌아가므로, 다음 소유자는 처음부터 Secure Boot를 설정합니다.

## 비밀번호 없는 sudo

`sudo`가 묻는 것을 멈추기를 원할 때가 있습니다, 가장 흔하게는 AI 에이전트가 당신을 대신해 긴 시간 시스템 작업을 할 때입니다. _Setup > Security > Passwordless Sudo_는 접근을 얼마나 허용할지 묻습니다: **15분**, **1시간**, **1일**, 또는 **영구적으로**. 접근이 활성화되어 있는 동안 다른 메뉴 바 표시기 옆에 빨간 경고 아이콘이 나타납니다. 그 아이콘을 클릭하거나 명령을 다시 실행하면 접근이 꺼집니다. `omarchy-sudo-passwordless 30`으로 자신만의 분 수(1부터 1440까지)를 전달할 수도 있고, `omarchy-sudo-passwordless permanent`를 사용할 수도 있습니다.

시간 제한 접근은 자동으로 만료됩니다, 마감 시한을 넘겨 일시 중단에서 복귀한 직후에도 마찬가지입니다. 컴퓨터를 재시작하면 조기에 종료됩니다. 영구 접근은 재부팅 후에도 유지되며 직접 비활성화하기 전까지 활성화된 상태로 남습니다.

Omarchy의 settings 패키지를 업데이트하거나 제거하면, 만료 지원이 변경되기 전에 임시 권한 부여가 모두 종료됩니다. 명령이 인증 또는 정리 오류를 보고하면, 다른 권한 부여를 활성화하려고 시도하기 전에 그 오류를 해결하십시오; 오류가 있다고 해서 비밀번호 없는 접근이 비활성 상태라는 뜻은 아닙니다.

이 점은 냉정하게 보십시오: 켜져 있는 동안, 당신의 사용자로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있습니다. 그것이 바로 목적이며, 또한 바로 위험입니다.

## 비밀번호 없는 로그인

어떤 기기는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 합니다: 원격 기기, 홈 서버, 또는 에이전트에게 맡긴 기기 같은 경우입니다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣어, 기기가 **다음 부팅**, **다음 3회 부팅**, 또는 **항상** 데스크톱까지 바로 부팅되도록 합니다. 절전 상태에서 깨어날 때도 비밀번호를 묻지 않게 됩니다. 다시 실행하면 꺼지며, 디스크에서 키가 제거됩니다.

켜져 있는 동안, 암호화는 더 이상 기기를 가져간 사람으로부터 기기를 보호하지 않습니다: 키가 기기와 함께 이동합니다. 필요한 동안만 켜 두십시오.

## Secure Boot

Secure Boot는 컴퓨터가 부트 로더와 커널을 시작하기 전에 서명되었는지 확인하게 합니다. [Fortnite](26-gaming.md#fortnite) 같은 일부 게임은 이것을 필요로 합니다. 대부분의 Intel 및 AMD PC에서 동작합니다. ARM 기기(RTX Spark 노트북, DGX Spark, Snapdragon 노트북, Raspberry Pi), Mac, Steam Deck, HP ZBook Ultra G3a 16에서는 사용할 수 없습니다. ZBook은 Secure Boot와 충돌하는 절전 해결책이 필요합니다.

### 시작하기 전에

- Windows에서 BitLocker도 사용한다면, UEFI 설정을 변경하기 전에 [BitLocker 일시 중단](#windows-and-bitlocker)을 하십시오.
- `omarchy update`를 실행하고, 요청받으면 재부팅하십시오.
- UEFI 설정에서 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 불립니다)과 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜십시오.
- UEFI 설정에서 Secure Boot 키를 지울 수 있어야 합니다. 많은 Razer Blade 같은 일부 노트북은 그렇지 않아 아직 Secure Boot를 사용할 수 없습니다.
- 가장 쉬운 방법은 Omarchy 메뉴(`Super + Space`)의 _Setup > Security > Secure Boot_이며, 아래의 모든 과정을 안내하고 각 재부팅 후 다시 열립니다. 그 메뉴 항목이 없으면, 이 설치에서는 Secure Boot를 사용할 수 없습니다.
- 먼저 `omarchy-boot-backend`를 실행하십시오. `limine`이라고 나오면 메뉴를 사용해야 합니다, 왜냐하면 먼저 컴퓨터를 Secure Boot가 필요로 하는 부트 로더인 systemd-boot로 이전하기 때문입니다. 이것은 재부팅이 두 번 필요하고 되돌릴 수 없습니다. 이 이전은 이전 스냅샷을 삭제하고, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하십시오.
- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 동작하지 않으며, 일부 이전 스냅샷은 복원할 수 없습니다.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하십시오.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것입니다. 문제가 보고되면, 그 문제를 해결하고([문제 해결](#troubleshooting) 참조) 검사를 다시 실행하십시오.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면, 3단계로 건너뛰십시오. 다른 사용자 지정 Secure Boot 키에 의존한다면, 여기서 중단하고 그 키를 관리하는 사람과 확인하십시오. 그 키를 지우면 다른 운영체제가 부팅되지 않을 수 있습니다. 그렇지 않다면, `systemctl reboot --firmware-setup`으로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 후, 저장하고 종료하십시오.

3. Omarchy로 돌아와서 Secure Boot를 켜고 재부팅하십시오:

   ```bash
   sudo omarchy boot secure enable
   ```

4. 대부분의 컴퓨터는 이 후 자동으로 Secure Boot를 켭니다. 그렇지 않은 컴퓨터는 UEFI 설정에서 켜십시오. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하십시오.

5. 동작하는지 확인하십시오. 모든 줄에 `PASS`라고 나와야 합니다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면, Windows로 부팅해 [다시 켜십시오](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하십시오. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마십시오. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터 설명서를 확인하십시오.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 후 **Delete All Keys**를 선택하십시오. Custom Mode는 켜 둔 상태로 두십시오. 이후 그래픽 카드가 있는 데스크톱에서 시작 시 화면이 검게 유지되면, 대신 모니터를 마더보드에 연결하십시오. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 모두 지워지지 않습니다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 후 _Key Management > Clear Secure Boot Keys_를 선택하십시오. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 후 _Key Management > Delete All Secure Boot Variables_를 선택하십시오. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 후 _Key Management > Reset to Setup Mode_를 선택하십시오. **Reset without saving**을 제안하면 아니요라고 답하십시오. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 후 _Key Management > Clear Secure Boot Keys_를 선택하십시오. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**를 선택한 후 재부팅할 때 확인하십시오. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 상태로 두십시오. |

### Windows와 BitLocker

Windows에서 BitLocker도 사용한다면, 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하십시오. UEFI 설정을 변경하기 전에, Windows에서 관리자로 터미널을 열고 다음을 실행하십시오:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면, 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하십시오.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows에서 BitLocker를 사용한다면, 먼저 [일시 중단](#windows-and-bitlocker)하십시오.
2. `systemctl reboot --firmware-setup`으로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하십시오.
3. Omarchy로 돌아와서 다음을 실행하십시오:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면, Windows로 부팅해 [다시 켜십시오](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈이 언급됨 | Secure Boot는 컴퓨터가 직접 빌드한 드라이버를 로드할 수 없습니다. 이름이 나온 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open` 같은 Omarchy의 서명된 버전으로 교체하십시오. Xbox 컨트롤러의 경우 `omarchy install gaming xbox-controllers`를 실행하십시오. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하며 업데이트가 보류되지 않아야 합니다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜십시오. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하십시오. |
| IOMMU를 사용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜십시오. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild`를 실행하고 재부팅하십시오. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키를 하나만 지웠을 수 있습니다. 새 키로 설정하는 경우, **모든** Secure Boot 키를 지우는 옵션을 사용하십시오. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜십시오. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하십시오. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했습니다. `sudo omarchy boot secure status`를 실행하고, `sbctl tracking` 줄에 나열된 각 경로마다 `sudo sbctl remove-file <path>`를 사용하십시오. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 재설치하십시오. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하십시오. 그런 다음 `sudo omarchy-boot-rebuild`를 실행하십시오. Omarchy의 파일에 `sbctl sign`을 사용하지 마십시오. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 끄십시오](#turn-off-secure-boot). |

## 서명 키

모든 ISO 서명과 Omarchy 저장소 패키지를 위한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`입니다 ([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이 키가 포함되어 있으며, 잠재적인 업데이트를 원활하게 배포하는 데 사용됩니다.

어떤 ISO 릴리스의 서명이든 그 URL에 `.sig`를 추가해 찾을 수 있습니다, 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, 또는 `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`처럼 말입니다. 중국 에디션의 ISO는 대신 `omarchy-cn`으로 시작합니다, 예를 들어 `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`처럼 말입니다.
