#!/bin/sh
#
# Erststart-Einstellungen (laeuft nur beim ersten Boot)
#
fw_setenv sensor sc4336p
fw_setenv upgrade 'https://github.com/OpenIPC/builder/releases/download/latest/hi3516cv6xx_ultimate_hx-zin-nor.tgz'
fw_setenv wlandev rtl8733bu-hx-zin
#
# IR-Cut: zwei Pins aus dem Stock-Treiber (GPIO 1 und 8). Polaritaet pruefen.
cli -s .nightMode.irCutPin1 8
cli -s .nightMode.irCutPin2 1
cli -s .nightMode.backlightPin 10
cli -s .nightMode.whiteLightPin 11
cli -s .nightMode.lightMonitor true
#
# PTZ ueber majestic-af (gpiostep-Aktor): /ptz, ONVIF und WebUI. Zwei 4-Phasen-Schrittmotoren direkt an
# GPIOs, die Pins stehen in /etc/modules, den Kopf beschreibt /etc/init.d/S31ptzhead.
# Rueckfall ohne Plugin: fw_setenv ptz_control gpio (gpio-motors); vorher rmmod gpiostep.
cli -s .ptz.enabled true
cli -s .ptz.actuator gpiostep
cli -s .ptz.headPanTravel: 430
cli -s .ptz. headTiltTravel: 135
cli -s .ptz. headCalibrate: true
fw_setenv ptz_control gpiostep
fw_setenv ptz_caps 'pan tilt'
#
# Lautsprecher: Verstaerker-Enable an GPIO 12 (Pinmux in muxes.sh). Schluessel wie ihn die GUI schreibt.
cli -s .audio.enabled true
cli -s .audio.outputEnabled true
cli -s .audio.speakerPin 12
#
cli -s .audio.input differential
#
exit 0
