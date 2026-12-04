# 보안

Omarchy는 보안을 극도로 진지하게 생각합니다. 이것은 _진짜 세상_에서 _진짜 일_을 하는 데 사용할 수 있는 운영체제가 되기 위한 것입니다. 노트북을 잃어버려도 보안 비상 사태로 이어질 수 없는 운영체제 말입니다. 그래서 우리가 하는 일은 다음과 같습니다:

1. *전체 디스크 암호화는 항상 켜져 있습니다*: 이는 데이터의 물리적 보호를 확보하는 가장 중요한 단계입니다. 컴퓨터를 분실하거나 도난당해도 데이터는 표준 LUKS (Linux Unified Key Setup)를 사용해 완전히 암호화되어 있습니다.
2. *방화벽은 기본적으로 활성화되어 있습니다*: 들어오는 모든 트래픽은 기본적으로 차단되며, 몇 가지 예외가 있습니다: [LocalSend](https://localsend.org/)를 위한 포트 53317; Docker 브리지 주소(172.17.0.1)에 있는 컴퓨터 자체 리졸버로의 DNS 쿼리로, Docker가 컨테이너에 부여하는 사설 주소 범위에서 들어오는 경우 허용됩니다; 그리고 멀티캐스트 DNS(포트 5353)로, 이를 통해 네트워크상의 프린터와 다른 기기들이 서로를 찾을 수 있고 그곳에 컴퓨터 이름도 알립니다. 여기에 더해 방화벽은 ping, 라우터에서 주소를 받아오는 것(DHCP), 그리고 UPnP 탐색에 대한 UFW의 표준 허용을 유지합니다. ssh조차 _Setup > Security > SSHD_를 통해 켜기 전까지는 꺼져 있으며, 이 메뉴는 SSH 키를 승인하고, 비밀번호 로그인을 끄고, 그 후에야 포트 22를 엽니다(무차별 대입 공격에 대비해 속도 제한이 적용됩니다). 우리는 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용해 Docker 액세스까지 잠가 컨테이너가 실수로 세상에 노출되는 것을 막습니다.
3. *Arch는 항상 최신 업데이트를 유지합니다*: Arch, 즉 Omarchy가 기반으로 하는 하위 배포판은 롤링 배포판입니다. 이는 어떤 패키지에서 보안 취약점이 발견되고 패치되면 `omarchy-update`를 사용해 빠르게 설치할 수 있다는 뜻입니다. 그렇게 항상 모든 것의 최신이자 가장 안전한 버전을 실행하게 됩니다.
4. *Omarchy는 자체 패키지와 미러를 유지합니다*: Omarchy는 기본적으로 Arch 자체의 core/extra/multilib 저장소(ARM 기기에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만 신뢰합니다. AUR에서 직접 소프트웨어를 설치할 수는 있지만 기본 설치는 그렇게 하지 않습니다 — 타사 브라우저 같은 몇 가지 선택 설치만 AUR에서 가져옵니다.
5. *Cloudflare가 DDoS로부터 우리를 보호합니다*: Omarchy 배포 인프라 — ISO, Omarchy 패키지, Arch 미러 — 는 Cloudflare의 강력한 DDoS 방패 뒤에서 보호되고 그들의 CDN에 호스팅됩니다. 이는 뛰어난 가용성을 제공합니다.

## 비밀번호 변경

암호화된 설치에는 두 개의 비밀번호가 있습니다: 부팅 시 드라이브를 잠금 해제하는 비밀번호와 로그인 및 `sudo`에 사용하는 비밀번호입니다. 설정 과정에서는 두 비밀번호를 같게 만듭니다. Omarchy 메뉴의 _Update > Password_는 두 비밀번호를 한 번에 변경하므로 계속 같게 유지됩니다: 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브의 비밀번호를 변경한 뒤 로그인 비밀번호를 그에 맞게 설정합니다. 드라이브 암호화가 없으면 로그인 비밀번호만 변경합니다. 변경이 중단되면 _Update > Password_를 다시 실행하세요: 지금 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 완료하고, 로그인 비밀번호를 그 비밀번호로 설정합니다. 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy-drive-password`를 실행하세요.

## 이미 사용한 기기 넘겨주기

기기를 다른 사람에게 넘겨줄 때 다시 설치할 필요는 없습니다. Omarchy 메뉴에서 _Remove > Factory Reset_를 실행하고, 확인을 위해 `reset`을 입력하고, 요청받으면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하세요. 그러면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 추가한 모든 패키지와 시스템 변경 사항이 버려지며, 네트워크 연결, 호스트 키 등 기기의 정체성 정보가 모두 지워집니다. 다시 부팅되면 첫 부팅 때의 설정 마법사가 나타나 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 되며, 드라이브가 암호화되어 있으면 그 비밀번호로 드라이브도 잠금 해제됩니다.

이는 설치 프로그램이 찍어 둔 기준 스냅샷을 복원하는 방식으로 동작하므로, Omarchy ISO로 설치한 기기에서만 사용할 수 있습니다. 그리고 예전 설치 프로그램이 허용했던 것처럼 암호화 없이 설치한 드라이브에서는 초기화는 보안 삭제가 아니라 단순한 삭제이므로, 데이터가 민감했다면 대신 새로 설치하세요.

## 비밀번호 없는 sudo

때로는 `sudo`가 묻는 것을 멈추기를 원할 때가 있는데, 가장 흔한 경우는 AI 에이전트가 당신을 대신해 긴 시간 동안 시스템 작업을 하고 있을 때입니다. _Setup > Security > Passwordless Sudo_는 액세스를 얼마나 오래 허용할지 묻습니다: **15분**, **1시간**, **1일**, 또는 **영구적으로**. 액세스가 활성화되어 있는 동안 다른 메뉴 바 표시기 옆에 빨간색 경고 아이콘이 나타납니다. 그 아이콘을 클릭하거나 명령을 다시 실행해 액세스를 끄세요. `omarchy-sudo-passwordless 30`으로 자신만의 분 수(1부터 1440까지)를 전달할 수도 있고, `omarchy-sudo-passwordless permanent`를 사용할 수도 있습니다.

시간 제한이 있는 액세스는 자동으로 만료되며, 마감 시간을 넘긴 일시 중단에서 다시 시작된 직후에도 즉시 만료됩니다. 컴퓨터를 다시 시작하면 조기에 종료됩니다. 영구 액세스는 재부팅 후에도 유지되며, 비활성화하기 전까지 계속 활성화된 상태로 남습니다.

Omarchy의 설정 패키지를 업데이트하거나 제거하면 만료 지원이 변경되기 전에 모든 임시 권한 부여가 종료됩니다. 명령이 권한 부여 또는 정리 오류를 보고하면 다른 권한 부여를 활성화하려고 시도하기 전에 이를 해결하세요; 오류가 발생했다고 해서 비밀번호 없는 액세스가 비활성화된 것은 아닙니다.

이 점은 똑똑히 보세요: 켜져 있는 동안에는 사용자로 실행되는 모든 것이 묻지 않고 root로서 무엇이든 할 수 있습니다. 그것이 바로 목적이며, 또한 바로 위험입니다.

## 비밀번호 없는 로그인

일부 기기는 디스크 비밀번호를 입력할 사람이 아무도 없는 상태로 시작해야 합니다: 원격 기기, 홈 서버, 또는 에이전트에게 맡긴 기기 같은 경우입니다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣어 기기가 바탕 화면으로 곧바로 부팅되게 합니다. 기간은 **다음 부팅**, **다음 3회 부팅**, 또는 **항상** 중에서 선택합니다. 절전 상태에서 깨어날 때도 더는 비밀번호를 묻지 않습니다. 다시 실행해 끄면 디스크에서 키가 제거됩니다.

켜져 있는 동안에는 암호화가 기기를 가져간 사람으로부터 기기를 더는 보호하지 않습니다: 키가 기기와 함께 이동하기 때문입니다. 필요한 동안에만 켜 두세요.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더와 커널을 시작하기 전에 그것들이 서명되었는지 검사하게 합니다. [Fortnite](26-gaming.md#fortnite) 같은 일부 게임은 이를 필요로 합니다. 대부분의 Intel 및 AMD PC에서 작동합니다. Mac, Steam Deck, 그리고 HP ZBook Ultra G3a 16은 제외됩니다. ZBook은 Secure Boot와 충돌하는 절전 해결 방법이 필요합니다.

### 시작하기 전에

- Windows와 BitLocker도 함께 사용한다면, UEFI 설정에서 어떤 것도 변경하기 전에 [BitLocker를 일시 중단하세요](#windows-and-bitlocker).
- `omarchy update`를 실행하고, 요청받으면 재부팅하세요.
- UEFI 설정에서 **TPM 2.0**(흔히 Intel PTT 또는 AMD fTPM이라고 불립니다)과 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜세요.
- UEFI 설정에서 Secure Boot 키를 지울 수 있어야 합니다. 많은 Razer Blades 같은 일부 노트북은 그럴 수 없으며, 아직 Secure Boot를 사용할 수 없습니다.
- `omarchy-boot-backend`를 실행하세요. `limine`이라고 나오면 아래 단계 대신 Omarchy 메뉴(`Super + Space`)에서 _Setup > Security > Secure Boot_를 사용하세요. 이는 먼저 컴퓨터를 Secure Boot에 필요한 부트 로더인 systemd-boot로 이동시키는데, 이는 두 번의 재부팅이 필요하고 되돌릴 수 없으며, 그다음 Secure Boot를 켜는 과정을 안내합니다. 이 이동은 이전 스냅샷을 삭제하고, Windows가 부팅 메뉴에서 사라질 수 있으므로, 시작하기 전에 컴퓨터 자체의 부팅 메뉴로 Windows를 시작할 수 있는지 확인하세요. 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없습니다.
- Secure Boot가 켜져 있는 동안에는 최대 절전 모드가 작동하지 않으며, 일부 이전 스냅샷은 복원할 수 없습니다.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하세요.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것입니다. 문제가 보고되면 이를 수정하고( [문제 해결](#troubleshooting) 참조) 검사를 다시 실행하세요.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰세요. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 멈추고 그 키를 관리하는 사람에게 확인하세요. 그 키들을 지우면 다른 운영체제가 부팅되지 않을 수 있습니다. 그렇지 않다면 `systemctl reboot --firmware-setup`으로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 뒤 저장하고 종료하세요.

3. Omarchy로 돌아와서 Secure Boot를 켜고 재부팅하세요:

   ```bash
   sudo omarchy boot secure enable
   ```

4. 대부분의 컴퓨터는 이 이후에 스스로 Secure Boot를 켭니다. 그렇지 않다면 UEFI 설정에서 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요.

5. 작동하는지 확인하세요. 모든 줄이 `PASS`라고 나와야 합니다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜세요](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하세요. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마세요. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터 설명서를 확인하세요.

| 브랜드 | 찾는 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**를 선택하세요. Custom Mode는 켜 둔 채로 두세요. 이후 그래픽 카드가 있는 데스크톱에서 시작 시 화면이 검게 유지되면 모니터를 대신 마더보드에 연결하세요. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**로 모두 지워지지 않습니다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하세요. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤 _Key Management > Delete All Secure Boot Variables_를 선택하세요. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_를 선택하세요. **Reset without saving**을 제안하면 아니요라고 답하세요. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_를 선택하세요. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**를 선택한 뒤, 재부팅할 때 확인하세요. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 두세요. |

### Windows와 BitLocker

Windows와 BitLocker도 함께 사용한다면, 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하세요. UEFI 설정을 변경하기 전에 Windows에서 관리자로 터미널을 열고 다음을 실행하세요:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하세요.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용한다면 먼저 [일시 중단하세요](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup`으로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하세요.
3. Omarchy로 돌아와서 다음을 실행하세요:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜세요](#windows-and-bitlocker).

### 문제 해결

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급함 | Secure Boot는 컴퓨터가 직접 빌드한 드라이버를 로드할 수 없습니다. 언급된 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open` 같은 Omarchy의 서명된 버전으로 교체하세요. Xbox 컨트롤러의 경우 `omarchy install gaming xbox-controllers`를 실행하세요. 서명된 드라이버를 사용하려면 `linux-omarchy`가 유일한 커널이어야 하며, 업데이트에서 제외되어 있어서도 안 됩니다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜세요. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하세요. |
| IOMMU를 사용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜세요. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild`를 실행하고 재부팅하세요. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 하나의 키만 지웠을 수 있습니다. 새 키로 설정하는 중이라면 **모든** Secure Boot 키를 지우는 옵션을 사용하세요. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했습니다. `sudo omarchy boot secure status`를 실행하고 `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하세요. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하세요. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하세요. 그다음 `sudo omarchy-boot-rebuild`를 실행하세요. Omarchy의 파일에 `sbctl sign`을 사용하지 마세요. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 끄세요](#turn-off-secure-boot). |

## 서명 키

모든 ISO 서명과 Omarchy repo 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`입니다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이 키가 포함되어 있으며, 잠재적인 모든 업데이트를 원활하게 배포하는 데 사용될 것입니다.

모든 ISO 릴리스의 서명은 그 URL에 `.sig`를 추가하면 찾을 수 있습니다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 또는 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`와 같습니다.
