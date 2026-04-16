ATTiny85 Flash Folder
Files to flash: HIDBeacon.ino

1. Arduino IDE:
 - Open HIDBeacon.ino
 - Board: ATtiny85 16MHz internal PLL
 - Edit payload IP
 - Export Compiled Binary (Sketch > Export Compiled Binary) → HIDBeacon.ino.hex generated here
 - Burn bootloader + Upload Using Programmer (USBasp)

2. avrdude direct (after compile hex):
 avrdude -c usbasp -p t85 -U flash:w:HIDBeacon.ino.hex:i

Flash this for rubber ducky payload.

