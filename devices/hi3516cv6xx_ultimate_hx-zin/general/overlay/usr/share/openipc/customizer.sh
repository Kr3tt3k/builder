#!/bin/sh
#
# Erststart-Einstellungen (laeuft nur beim ersten Boot)
#
fw_setenv sensor sc4336p
fw_setenv upgrade 'https://github.com/OpenIPC/builder/releases/download/latest/hi3516cv6xx_ultimate_hx-zin-nor.tgz'
fw_setenv wlandev rtl8733bu-hx-zin
#
# IR-Cut: zwei Pins aus dem Stock-Treiber (GPIO 1 und 8). Polaritaet pruefen.
cli -s .nightMode.irCutPin1 1
cli -s .nightMode.irCutPin2 8
cli -s .nightMode.backlightPin 10
cli -s .nightMode.WhitelightPin 11
cli -s .nightMode.lightMonitor true
#
# PTZ: zwei 4-Phasen-Schrittmotoren direkt an GPIOs (aus Stock motorpt.ko).
# ptz_gpio: H1 H2 H3 H4 V1 V2 V3 V4. Am Testgeraet stellte sich heraus: horizontal (Pan) = 49 51 48 50,
# vertikal (Tilt) = 9 63 62 6.
fw_setenv ptz_control gpio
fw_setenv ptz_caps 'pan tilt'
fw_setenv ptz_gpio '49 51 48 50 9 63 62 6'
# Die GUI ruft gpio-motors mit festem Delay 10 ms auf (j/ptz.cgi). 5 ms ist etwa doppelt so schnell;
# laeuft ein Motor unruhig oder verliert Schritte, Wert erhoehen. Ein webui-Update ueberschreibt das.
sed -i 's/\(gpio-motors "\$HORIZONTAL" "\$VERTICAL"\) 10$/\1 5/' /var/www/cgi-bin/j/ptz.cgi 2>/dev/null || true
#
# Lautsprecher: Verstaerker-Enable an GPIO 12 (Pinmux in muxes.sh). Schluessel wie ihn die GUI schreibt.
cli -s .audio.enabled true
cli -s .audio.outputEnabled true
cli -s .audio.speakerPin 12
#
exit 0
