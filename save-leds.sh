#!/bin/sh
# Salva o estado atual de numlock/capslock em ~/.led_state

state=""
# Tenta consultar via xset (padrão no X11)
if command -v xset >/dev/null 2>&1; then
    mask=$(xset q 2>/dev/null | awk '/LED mask/ {print $NF}')
    case "$mask" in
        00000003|*3*) state="numcaps" ;;
        00000002|*2*) state="caps" ;;
        00000001|*1*) state="num" ;;
        *) state="" ;;
    esac
fi
# Se ainda vazio, tenta setleds -v (algumas versões retornam flags)
if [ -z "$state" ] && command -v /usr/sbin/setleds >/dev/null 2>&1; then
    out=$(/usr/sbin/setleds -v 2>/dev/null)
    if echo "$out" | grep -q "+num"; then
        state="num"
        if echo "$out" | grep -q "+caps"; then
            state="numcaps"
        fi
    elif echo "$out" | grep -q "+caps"; then
        state="caps"
    fi
fi

echo "$state" > "$HOME/.led_state"
