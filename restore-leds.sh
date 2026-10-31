#!/bin/sh
# Restaura numlock e capslock a partir de ~/.led_state

if [ -f "$HOME/.led_state" ]; then
    state=$(cat "$HOME/.led_state" | tr -d ' \n')
    case "$state" in
        *num*caps*)
            /usr/sbin/setleds +num +caps 2>/dev/null || xset led named "Num Lock"
            /usr/sbin/setleds +caps 2>/dev/null || xset led named "Caps Lock"
            ;;
        *num*)
            /usr/sbin/setleds +num 2>/dev/null || xset led named "Num Lock"
            /usr/sbin/setleds -caps 2>/dev/null || xset -led named "Caps Lock"
            ;;
        *caps*)
            /usr/sbin/setleds -num 2>/dev/null || xset -led named "Num Lock"
            /usr/sbin/setleds +caps 2>/dev/null || xset led named "Caps Lock"
            ;;
        *)
            /usr/sbin/setleds -num -caps 2>/dev/null || xset -led 1; xset -led 2
            ;;
    esac
fi
