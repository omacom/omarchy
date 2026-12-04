# 보안

Omarchy는 보안을 극도로 진지하게 여깁니다. 이는 _Real Work_를 _Real World_에서 하는 데 사용할 수 있는 운영체제를 지향하기 때문입니다. 노트북을 잃어버리는 일이 보안 비상사태로 이어져서는 안 됩니다. 그래서 우리가 하는 일은 다음과 같습니다:

1. *전체 디스크 암호화는 항상 켜져 있습니다*: 이는 데이터의 물리적 보호를 확보하는 가장 중요한 단계입니다. 컴퓨터를 분실하거나 도난당해도 데이터는 표준 LUKS (Linux Unified Key Setup)를 사용해 완전히 암호화되어 있습니다.
2. *방화벽은 기본으로 활성화되어 있습니다*: 들어오는 모든 트래픽은 기본으로 차단되며, 몇 가지 예외가 있습니다: [LocalSend](https://localsend.org/)를 위한 포트 53317; 컴퓨터 자체 리졸버인 Docker 브리지 주소(172.17.0.1)로 향하는 DNS 쿼리로, Docker가 컨테이너에 부여하는 사설 주소 범위에서 오는 경우 허용됩니다; 그리고 멀티캐스트 DNS(포트 5353)로, 네트워크상의 프린터와 다른 기기들이 서로를 찾고 여러분 컴퓨터의 이름도 그곳에 알릴 수 있게 합니다. 그 외에도 방화벽은 ping, 라우터에서 주소를 받아오는 것(DHCP), UPnP 탐색에 대한 UFW의 표준 허용을 유지합니다. ssh조차 _Setup > Security > SSHD_를 통해 켜기 전까지는 꺼져 있으며, 이를 켜면 여러분의 SSH 키가 승인되고, 비밀번호 로그인이 꺼진 뒤에야 포트 22가 열립니다(무차별 대입 공격에 대한 속도 제한 적용). 컨테이너가 실수로 세상에 노출되는 것을 막기 위해 [ufw-docker](https://github.com/chaifeng/ufw-docker) 설정을 사용해 Docker 접근까지 잠급니다.
3. *Arch는 항상 최신 업데이트를 제공합니다*: Omarchy가 기반으로 하는 하위 배포판 Arch는 롤링 배포판입니다. 즉, 어떤 패키지에서든 보안 취약점이 발견되고 패치되면 `omarchy-update`를 사용해 빠르게 설치할 수 있다는 뜻입니다. 그렇게 항상 모든 것의 가장 최신이고 가장 안전한 버전을 실행하게 됩니다.
4. *Omarchy는 자체 패키지와 미러를 유지합니다*: Omarchy는 기본으로 Arch 자체의 core/extra/multilib 저장소(ARM 기기에서는 Arch Linux ARM의 저장소)와 자체 Omarchy Package Repository의 패키지만 사용합니다. AUR에서 직접 소프트웨어를 설치할 수는 있지만, 기본 설치는 그러지 않습니다 — 타사 브라우저 같은 몇 가지 선택 설치만 AUR에서 가져옵니다.
5. *Cloudflare가 DDoS로부터 우리를 보호합니다*: ISO, Omarchy 패키지, Arch 미러를 포함한 Omarchy 배포 인프라는 Cloudflare의 강력한 DDoS 방패 뒤에서 보호되며 그들의 CDN에 호스팅됩니다. 이는 뛰어난 가용성을 제공합니다.

## 비밀번호 변경하기

암호화된 설치에서는 비밀번호가 두 개 있습니다: 부팅 시 드라이브를 잠금 해제하는 비밀번호와, 로그인 및 `sudo`에 사용하는 비밀번호입니다. Setup에서는 둘을 같게 만듭니다. Omarchy 메뉴의 _Update > Password_는 둘을 한 번에 변경하므로 계속 같게 유지됩니다: 현재 드라이브 비밀번호를 묻고, 그다음 새 비밀번호를 묻고, 드라이브 비밀번호를 변경한 뒤 로그인 비밀번호를 그에 맞게 설정합니다. 드라이브 암호화가 없으면 로그인 비밀번호만 변경합니다. 변경이 중단되면 _Update > Password_를 다시 실행하세요: 지금 드라이브를 잠금 해제하는 비밀번호를 묻고, 변경을 마친 뒤 로그인 비밀번호를 그 비밀번호로 설정합니다. 다른 암호화된 드라이브의 비밀번호를 변경하려면 터미널에서 `omarchy-drive-password`를 실행하세요.

## 이미 사용한 기기 넘기기

기기를 다른 사람에게 넘길 때 다시 설치할 필요는 없습니다. Omarchy 메뉴에서 _Remove > Factory Reset_을 실행하고, 확인을 위해 `reset`을 입력하고, 요청되면 드라이브 암호화 비밀번호를 입력한 뒤 재부팅하세요. 그러면 모든 사용자 계정과 `/home` 안의 모든 것이 지워지고, 설치 이후 여러분이 만든 모든 패키지와 시스템 변경이 버려지며, 기기의 신원이 지워집니다 — 네트워크 연결, 호스트 키까지 전부 지워집니다. 다시 부팅되면 첫 부팅 때의 설정 마법사가 나타나며, 새 소유자가 자신의 이름과 비밀번호를 입력할 준비가 됩니다. 이 비밀번호는 드라이브가 암호화되어 있으면 드라이브 잠금 해제에도 사용됩니다.

이는 설치 프로그램이 찍어 둔 기준 스냅샷을 복원하는 방식으로 동작하므로, Omarchy ISO로 설치한 기기에서만 사용할 수 있습니다. 그리고 예전 설치 프로그램이 허용했던 것처럼 암호화 없이 설치한 드라이브에서는 초기화는 안전한 삭제가 아니라 그냥 삭제이므로, 데이터가 민감했다면 대신 새로 설치하세요.

## 비밀번호 없는 sudo

때로는 `sudo`가 묻는 것을 멈추기를 원할 때가 있습니다. AI 에이전트가 여러분을 대신해 긴 시간 시스템 작업을 하고 있을 때가 가장 흔합니다. _Setup > Security > Passwordless Sudo_는 접근을 얼마나 허용할지 묻습니다: **15분**, **1시간**, **1일**, 또는 **영구적으로**. 접근이 활성화되어 있는 동안 다른 메뉴 바 표시기 옆에 빨간 경고 아이콘이 나타납니다. 이를 클릭하거나 명령을 다시 실행하면 접근이 꺼집니다. `omarchy-sudo-passwordless 30`처럼 원하는 분 수(1부터 1440까지)를 직접 전달하거나, `omarchy-sudo-passwordless permanent`를 사용할 수도 있습니다.

시간 제한 접근은 자동으로 만료되며, 기한을 넘긴 절전에서 복귀한 직후에도 즉시 만료됩니다. 컴퓨터를 재시작하면 조기에 종료됩니다. 영구 접근은 재부팅 후에도 유지되며 비활성화할 때까지 계속 활성화됩니다.

Omarchy의 설정 패키지를 업데이트하거나 제거하면 임시 권한은 만료 지원이 변경되기 전에 종료됩니다. 명령이 권한 부여 또는 정리 오류를 보고하면, 다른 권한을 활성화하려 하기 전에 이를 해결하세요; 오류가 났다고 해서 비밀번호 없는 접근이 비활성화된 것은 아닙니다.

이 점은 똑똑히 알아두세요: 이 기능이 켜져 있는 동안 여러분 사용자로 실행되는 모든 것은 묻지 않고 root로서 무엇이든 할 수 있습니다. 그게 바로 이 기능의 목적이며, 동시에 바로 그 위험입니다.

## 비밀번호 없는 로그인

디스크 비밀번호를 입력할 사람이 그곳에 아무도 없어도 시작해야 하는 기기가 있습니다: 원격 기기, 홈 서버, 또는 에이전트에게 맡긴 기기입니다. _Setup > Security > Passwordless Login_은 디스크를 잠금 해제하는 키를 부팅 이미지에 넣어 기기가 데스크톱까지 바로 부팅되게 합니다. 기간은 **다음 부팅**, **다음 3회 부팅**, 또는 **항상** 중에서 선택합니다. 잠자기에서 깨어날 때도 비밀번호를 더 이상 묻지 않습니다. 다시 실행하면 꺼지며, 디스크에서 키가 제거됩니다.

이 기능이 켜져 있는 동안 암호화는 기기를 가져간 사람으로부터 기기를 더 이상 보호하지 못합니다: 키가 기기와 함께 이동하기 때문입니다. 필요한 동안만 켜 두세요.

## Secure Boot

Secure Boot는 컴퓨터가 부트로더와 커널을 시작하기 전에 서명되었는지 확인하게 합니다. [Fortnite](26-gaming.md#fortnite) 같은 일부 게임은 이를 필요로 합니다. 대부분의 Intel 및 AMD PC에서 동작합니다. Mac, Steam Deck, HP ZBook Ultra G3a 16은 제외됩니다. ZBook에는 Secure Boot와 충돌하는 잠자기 우회 방법이 필요합니다.

### 시작하기 전에

- Windows와 BitLocker도 함께 사용한다면, UEFI 설정을 변경하기 전에 [BitLocker를 일시 중단](#windows-and-bitlocker)하세요.
- `omarchy update`를 실행하고 요청하면 재부팅하세요.
- UEFI 설정에서 **TPM 2.0**(종종 Intel PTT 또는 AMD fTPM이라고 불림)과 **IOMMU**(Intel VT-d 또는 AMD-Vi)를 켜세요.
- `omarchy-boot-backend`를 실행하세요. `limine`이라고 나오면, 먼저 Omarchy 메뉴(`Super + Space`)의 _Update > Secure Bootloader_를 사용해 systemd-boot로 전환하고, 요청되면 두 번 재부팅하세요. 전환하면 이전 스냅샷이 삭제되고, Windows가 부팅 메뉴에서 사라질 수 있습니다(컴퓨터 자체 부팅 메뉴에서는 여전히 시작할 수 있습니다). 그 메뉴 항목이 없으면 이 설치에서는 Secure Boot를 사용할 수 없습니다.
- UEFI 설정에서 Secure Boot 키를 지울 수 있어야 합니다. 많은 Razer Blade 같은 일부 노트북은 그렇지 않아 아직 Secure Boot를 사용할 수 없습니다.
- Secure Boot가 켜져 있는 동안 최대 절전 모드는 동작하지 않으며, 일부 오래된 스냅샷은 복원할 수 없습니다.

### Secure Boot 켜기

1. 컴퓨터가 준비되었는지 확인하세요.

   ```bash
   sudo omarchy boot secure --check
   ```

   아무것도 출력되지 않으면 준비된 것입니다. 문제를 보고하면 이를 수정하고([Troubleshooting](#troubleshooting) 참조) 검사를 다시 실행하세요.

2. 이미 Omarchy Secure Boot를 설정하고 그 키를 유지했거나, `sbctl`로 키를 관리한다면 3단계로 건너뛰세요. 다른 사용자 지정 Secure Boot 키에 의존한다면 여기서 멈추고 해당 키를 관리하는 사람에게 확인하세요. 이를 지우면 다른 운영체제가 부팅되지 않을 수 있습니다. 그렇지 않다면 `systemctl reboot --firmware-setup`으로 UEFI 설정으로 재부팅하고, 아래 표에 나온 대로 모든 Secure Boot 키를 지운 뒤 저장하고 종료하세요.

3. Omarchy로 돌아와 Secure Boot를 켜고 재부팅하세요:

   ```bash
   sudo omarchy boot secure enable
   ```

4. 대부분의 컴퓨터는 이 이후 스스로 Secure Boot를 켭니다. 여러분의 컴퓨터가 그렇지 않다면 UEFI 설정에서 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요.

5. 동작하는지 확인하세요. 모든 줄이 `PASS`라고 나와야 합니다:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜세요](#windows-and-bitlocker).

### Secure Boot 키 지우기

**모든** 키를 지우는 옵션을 선택하세요. **Restore Factory Keys**, **Reset All Keys**, 또는 **Reset BIOS Defaults**를 선택하지 마세요. 메뉴 이름은 모델마다 다르므로, 찾을 수 없으면 컴퓨터 설명서를 확인하세요.

| 브랜드 | 위치 |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**를 활성화한 뒤 **Delete All Keys**. Custom Mode는 켜 둔 채로 두세요. 그래픽 카드가 있는 데스크톱에서 이후 시작 시 화면이 검게 유지되면 모니터를 마더보드에 연결하세요. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. 일부 모델에서는 **Reset to Setup Mode**가 모두 지우지 않습니다. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정하고, **Provision Factory Default Keys**를 끈 뒤 _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Reset to Setup Mode_. **Reset without saving**을 제안하면 아니요라고 답하세요. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**를 **Custom**으로 설정한 뒤 _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**를 선택한 뒤 재부팅할 때 확인하세요. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**는 켜 둔 채로 두세요. |

### Windows와 BitLocker

Windows와 BitLocker도 함께 사용한다면 48자리 복구 키를 이 컴퓨터가 아닌 다른 곳에 저장하세요. UEFI 설정을 변경하기 전에 Windows에서 관리자 권한으로 터미널을 열고 다음을 실행하세요:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker를 다시 켤 준비가 되면 컴퓨터 자체 부팅 메뉴에서 Windows를 시작하고 관리자 터미널에서 다음을 실행하세요.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot 끄기

1. Windows와 BitLocker를 사용한다면 먼저 [일시 중단](#windows-and-bitlocker)하세요.
2. `systemctl reboot --firmware-setup`으로 UEFI 설정으로 재부팅하고 **Secure Boot**를 **Disabled**로 설정하세요.
3. Omarchy로 돌아와 다음을 실행하세요:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker를 일시 중단했다면 Windows로 부팅해 [다시 켜세요](#windows-and-bitlocker).

### Troubleshooting

| 문제 | 해결 방법 |
|---|---|
| 검사에서 DKMS 모듈을 언급함 | Secure Boot는 컴퓨터가 스스로 빌드한 드라이버를 로드할 수 없습니다. 검사에서 이름이 나온 `-dkms` 패키지와 `/var/lib/dkms`에 남은 폴더를 제거하거나, `nvidia-open-dkms`에 대한 `linux-omarchy-nvidia-open`처럼 Omarchy의 서명된 버전으로 교체하세요. Xbox 컨트롤러는 `omarchy install gaming xbox-controllers`를 실행하세요. 서명된 드라이버는 `linux-omarchy`가 유일한 커널이어야 하며 업데이트가 보류되어 있지 않아야 합니다. |
| TPM 2.0이 없음 | UEFI 설정에서 **TPM 2.0**(Intel PTT 또는 AMD fTPM)을 켜세요. PCR 뱅크 설정이 있으면 **SHA-256**을 선택하세요. |
| IOMMU를 사용할 수 없음 | UEFI 설정에서 **Intel VT-d** 또는 **AMD-Vi**를 켜세요. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild`를 실행하고 재부팅하세요. |
| 등록 중 `immutable` 키 오류 | 펌웨어가 키 하나만 지웠을 수 있습니다. 새 키로 설정하는 중이라면 **모든** Secure Boot 키를 지우는 옵션을 사용하세요. |
| 재부팅 후 `SecureBoot=0` | UEFI 설정에서 **Secure Boot**를 켜세요. ASUS 보드에서는 **OS Type**도 **Windows UEFI Mode**로 설정하세요. |
| `extra signature` 오류 | `sbctl sign` 같은 다른 도구가 Omarchy의 부팅 파일에 다시 서명했습니다. `sudo omarchy boot secure status`를 실행하고, `sbctl tracking` 줄에 나열된 각 경로에 대해 `sudo sbctl remove-file <path>`를 사용하세요. 오류가 커널을 지목하면 `sudo pacman -S linux-omarchy`로 다시 설치하세요. 로더를 지목하면 `sudo pacman -S systemd-boot-omarchy-signed`를 실행하세요. 그다음 `sudo omarchy-boot-rebuild`를 실행하세요. Omarchy 파일에 `sbctl sign`을 사용하지 마세요. |
| 공장 초기화 또는 스냅샷 복원이 실행을 거부함 | 먼저 [Secure Boot를 끄세요](#turn-off-secure-boot). |

## 서명 키

모든 ISO 서명과 Omarchy repo 패키지에 대한 공개 키는 `40DFB630FF42BCFFB047046CF0134EE680CAC571`입니다([openpgp.org에서 확인](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` 패키지에도 이것이 포함되어 있으며, 잠재적인 업데이트를 원활히 배포하는 데 사용됩니다.

모든 ISO 릴리스의 서명은 URL에 `.sig`를 붙여 찾을 수 있습니다. 예를 들어 `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` 또는 `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`입니다.
