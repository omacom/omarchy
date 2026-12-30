# Windows와의 듀얼 부팅

같은 드라이브에 Windows(또는 다른 OS) 옆에 Omarchy를 설치하고, 컴퓨터가 시작될 때 둘 중 하나를 선택할 수 있습니다. Omarchy에는 할당되지 않은 공간만 필요하며, 이 공간은 Windows를 축소해서 만듭니다. Omarchy 쪽은 전체 드라이브 설치와 똑같이 표준 Linux 디스크 암호화인 LUKS로 암호화됩니다.

전체 과정은 네 단계입니다:

1. Windows에서 [BitLocker](#bitlocker)가 켜져 있으면 끕니다.
2. Windows 파티션을 축소해서 [공간을 만듭니다](#making-space-on-windows).
3. 빈 공간에 [Omarchy를 설치합니다](#installing-omarchy).
4. 부팅 시 [OS를 선택합니다](#choosing-your-os-at-boot).

시작하기 전에 잃으면 안 되는 것은 모두 백업하세요. 파티션 크기 조정은 일상적인 작업이지만, 그래도 드라이브에 하는 수술입니다.

## BitLocker

BitLocker는 Windows의 디스크 암호화이며, 디스크가 아직 이를 사용하고 있으면 Omarchy 설치 프로그램이 중단됩니다. 그러니 먼저 끄세요:

1. Windows에서 **Control Panel > BitLocker Drive Encryption**에서 해당 디스크에 있는 모든 드라이브의 BitLocker를 끄거나, **Settings > Privacy & security > Device encryption**을 끕니다.
2. 볼륨을 축소하기 전에 복호화가 완전히 끝날 때까지 기다립니다.

여기서는 BitLocker를 일시 중단하는 것만으로는 부족합니다. (일시 중단은 [Secure Boot를 설정하기](49-security.md#windows-and-bitlocker) 전에 하는 것으로, 그건 다른 작업입니다.)

![Device encryption이 꺼진 Windows Settings](images/dual-boot-7.webp)

## Windows에서 공간 만들기

1. 시작 메뉴에 `disk management`를 입력하고 **Create and format hard disk partitions** 옵션을 선택합니다.

![Windows 시작 메뉴에서 "disk management"를 검색하는 모습](images/dual-boot-1.webp)

2. Windows 파티션을 마우스 오른쪽 버튼으로 클릭하고 **Shrink Volume**을 선택합니다.

![Disk Management에서 C: 파티션을 마우스 오른쪽 버튼으로 클릭하고 Shrink Volume을 선택하는 모습](images/dual-boot-2.webp)

3. 축소할 양을 입력합니다. 이것이 부팅 파티션을 포함한 향후 Omarchy 설치의 크기가 됩니다.

![축소할 양으로 51200 MB가 입력된 Shrink 대화 상자](images/dual-boot-3.webp)

완료하면 다음과 비슷하게 보일 것입니다. 여기서 50GB 섹션이 이 예시에서 Omarchy가 설치될 위치입니다.

![C: 파티션 뒤에 50 GB의 할당되지 않은 공간이 표시된 Disk Management](images/dual-boot-4.webp)

## Omarchy 설치하기

Omarchy USB 스틱으로 부팅하고 [Omarchy 설치하기](02-getting-started.md)에서처럼 설치 프로그램을 진행합니다. 유일한 차이점은 디스크를 선택한 뒤에 나타납니다. **Free space install** 옵션이 제공됩니다. 설치 프로그램이 전체 디스크를 지우지 않도록 이를 선택하세요.

!["Free space install (alongside existing data)"가 선택된 설치 프로그램](images/dual-boot-5.webp)

모든 것이 괜찮아 보이는지 확인하고 평소처럼 설치가 끝날 때까지 기다립니다.

![50 GB의 빈 공간에 Omarchy를 설치할지 확인하는 설치 프로그램](images/dual-boot-6.webp)

## 부팅 시 OS 선택하기

Omarchy와 Windows 중 무엇을 선택할지는 운영 체제를 시작하는 작은 프로그램인 부트로더에 따라 다릅니다. `omarchy boot backend`를 실행해서 어떤 것을 사용 중인지 확인하세요:

| 출력 결과 | Windows로 이동하는 방법 |
| --- | --- |
| `systemd-boot` | Windows가 부팅 메뉴에 저절로 표시됩니다. 메뉴가 나타나지 않으면 컴퓨터가 시작될 때 `Space`를 누르고 계세요. Windows가 목록에 없으면 대신 컴퓨터 자체의 부팅 메뉴에서 Windows Boot Manager를 선택하세요. |
| `limine` | `limine-scan`을 실행해서 Windows를 메뉴에 추가하세요. Limine이 시작되자마자 아무 키나 눌러 메뉴를 여세요. |

## BitLocker 다시 켜기

나중에 BitLocker를 다시 켜면, Omarchy의 메뉴가 아니라 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하세요. Omarchy의 메뉴에서 시작하면 Windows가 BitLocker 복구 키를 요구합니다.

그리고 나중에 Secure Boot를 설정한다면, 그 전에 [BitLocker를 일시 중단하세요](49-security.md#windows-and-bitlocker).

## Windows 재설치하기

이 컴퓨터가 Windows와 함께 출고되었다면 제품 키가 펌웨어에 저장되어 있습니다. `omarchy windows key`를 실행해서 이를 출력해 두세요. 그래야 이 컴퓨터에 Windows를 다시 설치할 일이 생겨도 다시 정품 인증할 수 있습니다.
