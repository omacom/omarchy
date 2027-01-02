# ฮาร์ดแวร์และเครื่องเสมือนที่รองรับ

บน PC ที่ใช้โปรเซสเซอร์ Intel หรือ AMD คุณจะติดตั้ง Omarchy ด้วย ISO แบบ x86 ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md) บทนี้ครอบคลุมทุกอย่างที่เหลือ: เครื่อง ARM และ Mac ที่ Omarchy รองรับ และวิธีลองใช้ในเครื่องเสมือน

## เครื่องที่รองรับ

| เครื่อง | วิธีติดตั้ง | หมายเหตุ |
| --- | --- | --- |
| Mac ที่ใช้ Apple Silicon (M1, M2, M3 และ MacBook Neo) | จาก macOS ติดตั้งควบคู่กับ macOS | ดู [Omarchy สำหรับ Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac ที่ใช้ Intel | ISO แบบ x86 | แทนที่ macOS ดู [Mac ที่ใช้ Intel](05-mac-support.md#intel-macs) |
| แล็ปท็อป NVIDIA RTX Spark | ISO แบบ ARM | ดู [ด้านล่าง](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO แบบ ARM | ดู [ด้านล่าง](#nvidia-dgx-spark) |
| แล็ปท็อป Snapdragon | ISO แบบ Snapdragon | ดู [ด้านล่าง](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO แบบ ARM | Bluetooth และจอแสดงผลสูงสุด 1440p |

### แล็ปท็อป NVIDIA RTX Spark

ASUS ProArt P14 และ Dell XPS 16 Creator Edition รองรับอย่างเต็มรูปแบบ ติดตั้งด้วย ISO แบบ ARM ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md) เรากำลังดำเนินการเพื่อให้เครื่อง RTX Spark จาก MSI, Lenovo และ HP ได้รับการรับรองในเร็ว ๆ นี้เช่นกัน

อัปเดตเฟิร์มแวร์ของแล็ปท็อปก่อน: บนเฟิร์มแวร์รุ่นก่อนวางจำหน่าย NVIDIA GPU จะเริ่มทำงานไม่ได้ และเดสก์ท็อปจะถูกวาดโดยโปรเซสเซอร์แทน

### NVIDIA DGX Spark

DGX Spark รันเดสก์ท็อป Omarchy แบบเต็มรูปแบบ ดังนั้นจึงเป็นคอมพิวเตอร์สำหรับใช้ในชีวิตประจำวันของคุณได้ รวมถึงเป็นเครื่องสำหรับ [โมเดลแบบโลคัล](32-ai.md#local-models) ติดตั้งด้วย ISO แบบ ARM โหมดพักและโหมดจำศีลถูกปิดไว้บนเครื่องนี้ ดู [พลังงาน โหมดพักและโหมดจำศีล](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)

### แล็ปท็อป Snapdragon

ติดตั้งด้วย ISO แบบ Snapdragon Omarchy จะติดตั้งเฟิร์มแวร์เสียง แบตเตอรี่ และกราฟิกสำหรับรุ่นของคุณ ดังนั้นจึงใช้งานได้แม้บนเครื่องที่ไม่เคยมี Windows มาก่อน

รุ่นเรือธงที่แนะนำคือ **ASUS Zenbook A14** และ **Zenbook A16** และ **Lenovo Yoga Slim 7x** รุ่นที่ผ่านการตรวจสอบทั้งหมด:

| เจเนอเรชัน | รุ่น |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) และ Zenbook A16; HP OmniBook Ultra 14 และ OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) และ IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" และ 15") และ Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 และ S 16 และ ProArt PZ13; Dell XPS 13 9345 (รวมถึง Googlebook) และ Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 และ OmniBook 3 (14-hz0 และ 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x และ IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" และ 15"), Surface Pro 11 และ Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" และ 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

ดูข้อมูลเพิ่มเติมที่ [Are We ARM Yet?](https://arewearmyet.com/)

### Raspberry Pi 4

Raspberry Pi 4 Model B รัน Omarchy จาก ISO แบบ ARM พร้อม Bluetooth และจอแสดงผลสูงสุด 1440p

## เครื่องเสมือน

เครื่องเสมือน (VM) ช่วยให้คุณลองใช้ Omarchy ภายในระบบปฏิบัติการที่คุณใช้งานอยู่แล้วได้ โดยไม่ต้องติดตั้งอะไรลงดิสก์ของคุณ

| ที่ไหน | วิธี |
| --- | --- |
| Mac ที่ใช้ Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) รัน Omarchy ในเครื่องเสมือนบน Mac ที่ใช้ Apple Silicon ทุกเครื่องที่ใช้ macOS 15 หรือใหม่กว่า โดยไม่ต้องแบ่งพาร์ติชันหรือติดตั้งอะไรควบคู่กับ macOS |
| VirtualBox | [คุณก็สามารถรัน Omarchy ในนั้นได้เช่นกัน](https://github.com/omacom/omarchy/discussions/176) แต่ประสิทธิภาพอาจจะไม่ค่อยดีนัก |
| VMware Workstation บน Windows 11 | [Omarchy ก็เคยถูกติดตั้งในนั้นเช่นกัน](https://github.com/omacom/omarchy/discussions/572) |

ใช้ Omarchy อยู่แล้วใช่ไหม? Omamox จะรันเครื่อง Omarchy เพิ่มเติมภายในนั้น ซึ่งสะดวกสำหรับการลองอะไรใหม่ ๆ หรือให้ agent มีคอมพิวเตอร์เป็นของตัวเอง ติดตั้งด้วย `omarchy pkg add omamox` จากนั้นรัน `omarchy vm open`

คุณยังสามารถลองใช้ Omarchy บน PC จริงโดยไม่ต้องติดตั้งได้: กด `Space` บนหน้าจอต้อนรับของตัวติดตั้ง ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md)

## อย่างอื่นอีก!

หากคุณกำลังพยายามทำให้ Omarchy ทำงานบนการกำหนดค่าที่ไม่ได้ครอบคลุมในที่นี้ เข้าร่วมช่อง #omarchy-on-other บน [Discord ของชุมชน](https://discord.gg/tXFUdasqhY)
