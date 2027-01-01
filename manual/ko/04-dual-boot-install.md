# Windows와 듀얼 부팅

같은 드라이브에 Windows(또는 다른 OS) 옆에 Omarchy를 설치하고, 컴퓨터가 시작될 때 둘 중 하나를 선택할 수 있습니다. Omarchy에는 할당되지 않은 공간만 있으면 되며, 이 공간은 Windows를 축소해서 만듭니다. Omarchy 쪽은 전체 드라이브 설치와 똑같이 표준 Linux 디스크 암호화인 LUKS로 암호화됩니다.

전체 과정은 네 단계입니다:

1. 켜져 있다면 Windows에서 [BitLocker](#bitlocker)를 끕니다.
2. Windows 파티션을 축소해서 [공간 만들기](#making-space-on-windows)를 합니다.
3. 빈 공간에 [Omarchy 설치하기](#installing-omarchy)를 합니다.
4. 부팅할 때 [OS 선택하기](#choosing-your-os-at-boot)를 합니다.

시작하기 전에 잃으면 안 되는 것은 모두 백업하세요. 파티션 크기 조정은 일상적인 작업이지만, 그래도 드라이브에 하는 수술입니다.

## BitLocker

BitLocker는 Windows의 디스크 암호화이며, 디스크가 아직 BitLocker를 사용하고 있으면 Omarchy 설치 프로그램이 중단됩니다. 따라서 먼저 BitLocker를 끄세요:

1. Windows에서 **제어판 > BitLocker 드라이브 암호화**에서 해당 디스크의 모든 드라이브에 대해 BitLocker를 끄거나, **설정 > 개인 정보 및 보안 > 장치 암호화**를 끕니다.
2. 볼륨을 축소하기 전에 암호 해독이 끝날 때까지 기다립니다.

여기서는 BitLocker를 일시 중단하는 것만으로는 부족합니다. (일시 중단은 [Secure Boot 설정](49-security.md#windows-and-bitlocker)을 하기 전에 하는 작업으로, 이 작업과는 다릅니다.)

![장치 암호화가 꺼진 Windows 설정](images/dual-boot-7.webp)

## Windows에서 공간 만들기

1. 시작 메뉴에 `disk management`를 입력하고 **하드 디스크 파티션 만들기 및 포맷** 옵션을 선택합니다.

   ![Windows 시작 메뉴에서 "disk management" 검색하기](images/dual-boot-1.webp)

2. Windows 파티션을 마우스 오른쪽 버튼으로 클릭하고 **볼륨 축소**를 선택합니다.

   ![디스크 관리에서 C: 파티션을 마우스 오른쪽 버튼으로 클릭하고 볼륨 축소 선택하기](images/dual-boot-2.webp)

3. 축소할 양을 입력합니다. 이 크기가 부팅 파티션을 포함해 앞으로 설치할 Omarchy의 크기가 됩니다.

   ![축소할 양으로 51200 MB가 입력된 축소 대화 상자](images/dual-boot-3.webp)

완료하면 다음과 비슷한 모습이 되며, 이 예시에서는 50GB 구간에 Omarchy가 설치됩니다.

![C: 파티션 뒤에 50 GB의 할당되지 않은 공간이 표시된 디스크 관리](images/dual-boot-4.webp)

## Omarchy 설치하기

Omarchy USB 스틱으로 부팅하고 [Omarchy 설치하기](02-getting-started.md)에서처럼 설치 프로그램을 진행합니다. 유일한 차이는 디스크를 선택한 뒤에 나타납니다. **Free space install** 옵션이 제공됩니다. 설치 프로그램이 전체 디스크를 지우지 않도록 이 옵션을 선택하세요.

!["Free space install (alongside existing data)"가 선택된 설치 프로그램](images/dual-boot-5.webp)

모든 내용이 올바른지 확인하고 평소처럼 설치가 끝날 때까지 기다립니다.

![50 GB의 빈 공간에 Omarchy를 설치할지 확인하는 설치 프로그램](images/dual-boot-6.webp)

## 부팅할 때 OS 선택하기

Omarchy와 Windows 중 하나를 선택하는 방법은 운영 체제를 시작하는 작은 프로그램인 부트로더에 따라 다릅니다. `omarchy boot backend`를 실행해서 어떤 부트로더를 사용 중인지 확인하세요:

| 출력 결과 | Windows로 이동하는 방법 |
| --- | --- |
| `systemd-boot` | Windows가 부팅 메뉴에 저절로 표시됩니다. 메뉴가 나타나지 않으면 컴퓨터가 시작될 때 `Space`를 길게 누르세요. Windows가 목록에 없으면 대신 컴퓨터 자체의 부팅 메뉴에서 Windows Boot Manager를 선택하세요. |
| `limine` | `limine-scan`을 실행해서 Windows를 메뉴에 추가하세요. Limine이 시작되자마자 아무 키나 눌러 메뉴를 여세요. |

## BitLocker 다시 켜기

나중에 BitLocker를 다시 켜면 Omarchy의 메뉴가 아니라 컴퓨터 자체의 부팅 메뉴에서 Windows를 시작하세요. Omarchy의 메뉴에서 시작하면 Windows가 BitLocker 복구 키를 요구합니다.

그리고 나중에 Secure Boot를 설정한다면, 그 전에 [BitLocker를 일시 중단](49-security.md#windows-and-bitlocker)하세요.

## Windows 재설치

이 컴퓨터가 Windows와 함께 출고되었다면 제품 키가 펌웨어에 저장되어 있습니다. `omarchy windows key`를 실행해서 제품 키를 출력해 두면, 이 컴퓨터에 Windows를 다시 설치할 때 Windows를 다시 정품 인증할 수 있습니다.
