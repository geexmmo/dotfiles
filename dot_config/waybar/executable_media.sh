#!/bin/sh
# Media control button for waybar: prev | playpause | next
if ! playerctl status >/dev/null 2>&1; then
    printf '{"text":"","tooltip":"","class":"empty"}\n'
    exit 0
fi

case "$1" in
    prev)
        printf '{"text":"\uf048","tooltip":"Previous track","class":"active"}\n'
        ;;
    playpause)
        if [ "$(playerctl status 2>/dev/null)" = "Playing" ]; then
            printf '{"text":"\uf04c","tooltip":"Pause","class":"active playing"}\n'
        else
            printf '{"text":"\uf04b","tooltip":"Play","class":"active paused"}\n'
        fi
        ;;
    next)
        printf '{"text":"\uf051","tooltip":"Next track","class":"active"}\n'
        ;;
    *)
        printf '{"text":"","tooltip":"","class":"empty"}\n'
        ;;
esac
