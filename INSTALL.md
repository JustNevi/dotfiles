# Groups

```
sudo usermod -aG audio,video,input,network,storage,bluetooth ${USER}
```

# Brightness

`brightnessctl`

In `/etc/udev/rules.d/90-brightnessctl.rules` add:

```
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chgrp video /sys/class/backlight/%k/brightness"
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chmod g+w /sys/class/backlight/%k/brightness"
```

Add user to video group:

```
sudo usermod -aG video ${USER}
```

and reboot

# Pipewire

https://docs.voidlinux.org/config/media/pipewire.html

# TLP

`/etc/tlp.conf`:

```
START_CHARGE_THRESH_BAT0=75
STOP_CHARGE_THRESH_BAT0=80

START_CHARGE_THRESH_BAT1=75
STOP_CHARGE_THRESH_BAT1=80

DEVICES_TO_DISABLE_ON_STARTUP="bluetooth"
```


# Sleep

## Lock

In `/etc/zzz.d/suspend/00-slock.sh`:

```
#!/bin/sh
export DISPLAY=:0

USER_NAME=$(who | grep -E '(:0|tty)' | awk '{print $1}' | head -n 1)

if [ -n "$USER_NAME" ]; then
    USER_HOME=$(getent passwd "$USER_NAME" | cut -d: -f6)
    export XAUTHORITY="$USER_HOME/.Xauthority"

    su "$USER_NAME" -c "slock" &
    sleep 1
fi
```

## XSS
```
sudo xbps-install xss-lock
```

`xss-lock -- slock &`
