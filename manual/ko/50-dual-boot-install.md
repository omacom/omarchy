# 듀얼 부팅 설치

Windows나 다른 설치와 함께 단일 파티션에 Omarchy를 설치할 수 있습니다.

이 설치 방법도 해당 파티션을 LUKS로 암호화하므로, 사실상 전체 드라이브 설치와 다를 바 없으며 디스크에 빈 공간만 있으면 됩니다.

## Windows에서 공간 만들기

Windows와 함께 설치하려면 시작 메뉴에 `disk management`를 입력하고 **하드 디스크 파티션 만들기 및 포맷** 옵션을 선택하세요.

 ![dual-boot-1](images/dual-boot-1.webp)

Windows에서 BitLocker를 사용 중이라면 먼저 [끄세요](#bitlocker). 그런 다음 파티션을 마우스 오른쪽 버튼으로 클릭하고 **볼륨 축소**를 선택하세요.

![dual-boot-2](images/dual-boot-2.webp)

 축소할 용량을 입력하세요. 이 용량이 부팅 파티션을 포함한 향후 Omarchy 설치 크기가 된다는 점에 유의하세요.

 ![dual-boot-3](images/dual-boot-3.webp)

완료하면 다음과 같이 표시됩니다. 이 예시에서는 50GB 구간에 Omarchy를 설치합니다.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy 설치

Omarchy 설치 과정은 사실상 평소와 동일합니다. 디스크를 선택하면 **빈 공간에 설치** 옵션이 표시됩니다. 전체 디스크가 지워지지 않도록 그 옵션을 선택하세요.

 ![dual-boot-5](images/dual-boot-5.webp)

모든 것이 올바른지 확인하고 평소와 같이 설치가 끝날 때까지 기다리세요.
 ![dual-boot-6](images/dual-boot-6.webp)

## 부팅 시 OS 선택하기

어떤 부팅 메뉴를 사용하는지 확인하려면 `omarchy-boot-backend`를 실행하세요:

- **`systemd-boot`:** 메뉴에 Windows가 저절로 표시됩니다. 메뉴가 나타나지 않으면 컴퓨터가 시작될 때 `Space`를 길게 누르세요. Windows가 목록에 없으면 대신 컴퓨터 자체 부팅 메뉴에서 Windows Boot Manager를 선택하세요.
- **`limine`:** Windows를 메뉴에 추가하려면 `limine-scan`을 실행하세요. 메뉴를 열려면 Limine이 시작되자마자 아무 키나 누르세요.

## BitLocker

디스크에서 여전히 BitLocker를 사용 중이면 설치 프로그램이 중단됩니다. Windows에서 **제어판 > BitLocker Drive Encryption**에서 해당 디스크의 모든 드라이브에 대해 BitLocker를 끄거나, **설정 > 개인정보 및 보안 > 장치 암호화**를 끄세요. 복호화가 완료될 때까지 기다린 후에 볼륨을 축소하세요. BitLocker를 일시 중단하는 것만으로는 충분하지 않습니다.

 ![dual-boot-7](images/dual-boot-7.webp)

나중에 BitLocker를 다시 켜면 Omarchy의 메뉴가 아니라 컴퓨터 자체 부팅 메뉴에서 Windows를 시작하세요. Omarchy의 메뉴에서 시작하면 Windows에서 BitLocker 복구 키를 요구합니다. 그리고 Secure Boot를 설정하기 전에 [BitLocker를 일시 중단하세요](48-security.md#windows-and-bitlocker).

## Windows 재설치

이 컴퓨터에 Windows가 기본 설치되어 출고되었다면 제품 키가 펌웨어에 저장되어 있습니다. `omarchy windows key`를 실행해 출력해 두면 이 컴퓨터에 Windows를 재설치할 때 다시 정품 인증할 수 있습니다.
