#!/system/bin/sh

# 1. Link sensor thermal CPU (mtktscpu) secara dinamis ke /tmp/cpu_temp
for z in /sys/class/thermal/thermal_zone*; do
    if [ "$(cat "$z/type" 2>/dev/null)" = "mtktscpu" ]; then
        ln -sf "$z/temp" /tmp/cpu_temp
        break
    fi
done

# 2. Reload/wake touchscreen Novatek NT36525 setelah DRM panel siap
sleep 2
if [ -f /vendor/lib/modules/nt36525_spi.ko ]; then
    rmmod nt36525_spi 2>/dev/null
    sleep 0.3
    insmod /vendor/lib/modules/nt36525_spi.ko 2>/dev/null
fi

if [ -e /sys/class/leds/lcd-backlight/brightness ]; then
    echo 0 > /sys/class/leds/lcd-backlight/brightness
    sleep 0.3
    echo 1024 > /sys/class/leds/lcd-backlight/brightness
fi
