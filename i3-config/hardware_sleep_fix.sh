#!/bin/bash

# 1. FORCIBLY UNLOAD THE REALTEK DRIVER FROM THE KERNEL BEFORE SLEEP
# This completely cuts the connection to the PCIe lane so the IOC sees absolute silence.
sudo /usr/sbin/modprobe -r rtw89_8852ce || sudo /usr/sbin/modprobe -r rtw89_pci
sleep 0.5

# 2. FORCE THE SYSTEM TO SUSPEND
systemctl suspend

# ---------------------------------------------------------------------
# THE PC IS NOW AWAKENED FROM SUSPEND HERE
# ---------------------------------------------------------------------

# 3. THE HIGHWAY IS COMPLETELY EMPTY: Prime the Audio QoS Block instantly
/usr/bin/paplay /usr/share/sounds/freedesktop/stereo/audio-volume-change.oga &

# Give PipeWire and the Media Block 3 full seconds to lock their clocks in sync
sleep 3

# 4. RE-INJECT THE WI-FI DRIVER BACK INTO THE KERNEL
# Now the audio has its reserved express lane, so the Wi-Fi card can't steal it.
sudo /usr/sbin/modprobe rtw89_8852ce || sudo /usr/sbin/modprobe rtw89_pci
