#!/bin/sh
# Laeuft bei jedem Boot (S30customizer), vor S35modules, S40network und majestic.
# Pinmux-Werte aus dem Stock-Image. Polaritaeten siehe gpio.conf / NOTES.md.
. /usr/share/openipc/gpio.conf 2>/dev/null

devmem 0x11130050 32 0x1005   # WLAN-Enable (GPIO 61)
devmem 0x11130054 32 0x1005   # Relay
devmem 0x17940088 32 0x1000   # Reset-Taste
# Motoren (8 Register)
for r in 0x11130048 0x1113004C 0x11130038; do devmem $r 32 0x1000; done
devmem 0x11130030 32 0x1002
for r in 0x17940014 0x17940010 0x17940008 0x1794000C; do devmem $r 32 0x1001; done
# IR-Cut
devmem 0x10260004 32 0x1000
devmem 0x1113003C 32 0x1000
# LEDs, Audio-Out
devmem 0x11130040 32 0x1000   # RLED
devmem 0x11130044 32 0x1002   # WLED
devmem 0x11130004 32 0x1000   # Audio-Out
# SD-Karte (SDIO0)
devmem 0x10260034 32 0x1261
for r in 0x1026002c 0x10260030 0x10260038 0x1026003c 0x10260040; do devmem $r 32 0x11C1; done
exit 0
